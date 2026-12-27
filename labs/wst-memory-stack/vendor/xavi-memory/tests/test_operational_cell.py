from pathlib import Path

import pytest

from xavi_memory.investigation_queue import InvestigationQueue
from xavi_memory.learned_core import LearnedWGRNNCore
from xavi_memory.learning_authority import LearningPromotionAuthority
from xavi_memory.memory_cell import BaseObjectArchive, FullMemoryCell, assess_evidence
from xavi_memory.meta_objects import FRAGMENT_SCHEMA_VERSION, make_meta_object
from xavi_memory.recurrent_backend import RecurrentBackend
from xavi_memory.temporal_hypergraph import TemporalHypergraphStore
from xavi_memory.temporal_reasoning import TemporalWitnessEngine, event_signature


def test_correlated_observers_do_not_multiply_independent_evidence():
    assessment = assess_evidence(
        [
            {
                "observer_id": "model-a",
                "group_id": "shared-source",
                "stance": "support",
                "confidence": 0.95,
                "reliability": 0.9,
            },
            {
                "observer_id": "model-b",
                "group_id": "shared-source",
                "stance": "support",
                "confidence": 0.99,
                "reliability": 0.95,
            },
        ]
    )
    assert assessment["observer_count"] == 2
    assert assessment["group_count"] == 1
    assert len(assessment["groups"]) == 1
    assert assessment["correlated_observers_collapsed"] is True
    assert assessment["model_agreement_is_not_truth"] is True


def test_contradiction_is_preserved_as_contested_evidence():
    assessment = assess_evidence(
        [
            {
                "observer_id": "supporter",
                "group_id": "source-a",
                "stance": "support",
                "confidence": 0.95,
                "reliability": 0.95,
            },
            {
                "observer_id": "refuter",
                "group_id": "source-b",
                "stance": "refute",
                "confidence": 0.95,
                "reliability": 0.95,
            },
        ]
    )
    assert assessment["group_count"] == 2
    assert assessment["support"] > 0.28
    assert assessment["refute"] > 0.28
    assert assessment["epistemic_status"] == "contested"
    assert assessment["disagreement"] > 0.5


def test_base_object_archive_is_immutable_and_idempotent(tmp_path: Path):
    archive = BaseObjectArchive(tmp_path / "archive")
    item = {
        "modality": "text",
        "text": "same immutable evidence",
        "source_ref": "datalake://example/evidence-1",
        "created_at_ms": 123456,
        "metadata": {"origin": "unit-test"},
    }
    first = archive.preserve(item)
    second = archive.preserve(dict(item))
    assert first["base_object_id"] == second["base_object_id"]
    assert first["source_digest"] == second["source_digest"]
    assert first["created_at_ms"] == 123456

    changed = dict(item)
    changed["metadata"] = {"origin": "tampered"}
    with pytest.raises(ValueError, match="immutable base-object identifier"):
        archive.preserve(changed)


def _event(*, source: str, occurrence: str, event_type: str, at_ms: int):
    return make_meta_object(
        object_class="event",
        modality="structured",
        identity_key={"source": source, "occurrence": occurrence},
        attributes={"event_type": event_type},
        temporal_extent={"start_ms": at_ms, "end_ms": at_ms},
        provenance={"source_ref": source, "created_at_ms": at_ms},
        confidence=0.9,
    )


def test_repeated_temporal_witnesses_support_bounded_prediction(tmp_path: Path):
    store = TemporalHypergraphStore(tmp_path / "temporal.sqlite3")
    engine = TemporalWitnessEngine(store, max_prediction_horizon_ms=100_000)

    a1 = _event(source="source://one", occurrence="a1", event_type="pressure-rise", at_ms=1_000)
    b1 = _event(source="source://one", occurrence="b1", event_type="valve-open", at_ms=2_000)
    a2 = _event(source="source://two", occurrence="a2", event_type="pressure-rise", at_ms=10_000)
    b2 = _event(source="source://two", occurrence="b2", event_type="valve-open", at_ms=12_500)

    fragment = {
        "schema_version": FRAGMENT_SCHEMA_VERSION,
        "objects": [a1, b1, a2, b2],
        "observations": [],
        "edges": [],
        "hyperedges": [],
        "metadata": {},
    }
    derived, receipt = engine.derive(fragment)
    assert receipt["precedence_witness_count"] == 2
    assert receipt["sequence_witness_count"] == 2
    assert receipt["source_unit_count"] == 2
    assert receipt["prediction_is_not_truth"] is True
    assert all(edge["relation_type"] == "temporally_precedes" for edge in derived["edges"])

    counts = engine.commit_fragment(derived)
    assert counts["inserted_edges"] >= 2
    assert counts["existing_edges"] == 0

    prediction = engine.predict(source_signature=event_signature(a1), horizon_ms=10_000)
    assert prediction["prediction_is_not_truth"] is True
    assert prediction["independent_sources_bound_confidence"] is True
    assert prediction["independent_source_count"] == 2
    assert prediction["predictions"]
    best = prediction["predictions"][0]
    assert best["target_signature"] == event_signature(b1)
    assert best["independent_source_count"] == 2
    assert 0.0 < best["prediction_confidence"] < 1.0
    assert 1_000 <= best["median_lag_ms"] <= 2_500


def test_investigation_queue_lease_preserves_authority_boundary(tmp_path: Path):
    queue = InvestigationQueue(tmp_path / "investigations.sqlite3")
    item = queue.enqueue(
        base_object_id="base:1",
        plan={"tasks": [{"task": "internet_search"}]},
        assessment_digest="assessment:1",
        temporal_digest="temporal:1",
        priority=90,
        reason="grouped evidence required",
    )
    assert item["status"] == "open"
    assert item["executor_has_truth_authority"] is False
    assert item["executor_has_promotion_authority"] is False

    leased = queue.claim(executor_id="xavi-runtime:test", lease_ms=60_000)
    assert leased is not None
    assert leased["status"] == "leased"
    with pytest.raises(RuntimeError, match="active lease owner"):
        queue.complete(
            leased["investigation_id"],
            executor_id="wrong-executor",
            result={"observations": []},
        )

    completed = queue.complete(
        leased["investigation_id"],
        executor_id="xavi-runtime:test",
        result={"observations": [{"source": "independent"}]},
    )
    assert completed["status"] == "completed"
    assert completed["result"]["observations"][0]["source"] == "independent"


def test_learned_core_satisfies_model_agnostic_recurrent_contract():
    core = LearnedWGRNNCore(state_dim=256, seed=11)
    assert isinstance(core, RecurrentBackend)
    assert core.backend_profile["recurrent"] is True
    assert core.backend_profile["truth_authority"] is False
    assert core.authority_profile["promotion_authority"] is False

    # First observation deterministically materializes the modality adapter.
    core.observe([0.1, 0.2, 0.3], modality="structured", update_state=False)
    digest_before = core.parameter_digest()
    state = core.observe([0.1, 0.2, 0.3], modality="structured", update_state=True)["state"]
    assert len(state) == 256
    assert core.parameter_digest() == digest_before
    saved_state = core.get_state()
    core.reset_state()
    assert core.get_state() != saved_state
    core.set_state(saved_state, observation_steps=7)
    assert core.get_state() == saved_state
    assert core.observation_steps == 7


def test_non_neural_learning_authority_can_promote_only_verified_candidate(tmp_path: Path):
    candidate_core = LearnedWGRNNCore(state_dim=256, seed=13)
    checkpoint = candidate_core.save_checkpoint(tmp_path / "candidate")
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "learning",
        incumbent_base=tmp_path / "learning" / "incumbent",
        state_dim=256,
        min_holdout_samples=2,
        min_holdout_groups=2,
        max_holdout_regression=0.0,
        min_train_improvement=0.01,
    )
    candidate = {
        "candidate_id": "candidate-1",
        "candidate_qualified_for_further_evaluation": True,
        "train_before": {"mean_loss": 1.0, "sample_count": 4},
        "train_after": {"mean_loss": 0.7, "sample_count": 4},
        "holdout_before": {"mean_loss": 0.8, "sample_count": 2},
        "holdout_after": {"mean_loss": 0.75, "sample_count": 2},
        "evaluation_evidence": {
            "holdout_groups": ["source-a", "source-b"],
            "holdout_provenance_digests": ["digest-a", "digest-b"],
            "holdout_is_separate_split": True,
        },
        "checkpoint": checkpoint,
    }
    receipt = authority.evaluate(candidate)
    assert receipt["authorized"] is True
    assert receipt["model_self_authority"] is False
    assert receipt["candidate_self_promotion"] is False

    promotion = authority.promote(candidate, receipt)
    assert promotion["promoted"] is True
    assert promotion["checkpoint_self_promotion"] is False
    assert Path(promotion["incumbent_checkpoint"]).is_file()
    loaded = LearnedWGRNNCore.load_checkpoint(tmp_path / "learning" / "incumbent")
    assert loaded.state_dim == 256

    insufficient = dict(candidate)
    insufficient["candidate_id"] = "candidate-2"
    insufficient["evaluation_evidence"] = {
        "holdout_groups": ["same-source"],
        "holdout_provenance_digests": ["same-digest"],
        "holdout_is_separate_split": True,
    }
    rejected = authority.evaluate(insufficient)
    assert rejected["authorized"] is False
    assert "insufficient-independent-holdout-groups" in rejected["reasons"]


def test_full_memory_cell_indexes_patterns_only_after_temporal_commit(tmp_path: Path, monkeypatch):
    order: list[str] = []

    class FakeAuthority:
        state_dim = 256

        def step(self, **kwargs):
            return {
                "gates": {"prediction": {}, "learning": {}},
                "fake_authority": True,
            }

    class FakeFaculty:
        def observe_many(self, **kwargs):
            raise AssertionError("observer faculty must not run in this regression")

        def select(self, **kwargs):
            return []

        def list(self):
            return []

    cell = FullMemoryCell(
        authority=FakeAuthority(),
        data_dir=tmp_path / "full-cell",
        faculty=FakeFaculty(),
    )

    def fake_commit(fragment):
        order.append("temporal-commit")
        return {"inserted_objects": 1, "inserted_edges": 0, "existing_edges": 0}

    def fake_pattern_ingest(index, fragment, *, min_steps=1):
        assert order == ["temporal-commit"]
        order.append("pattern-index")
        return {
            "chains_considered": 1,
            "chains_inserted": 1,
            "pattern_index_is_evidence_not_truth": True,
            "truth_authority": False,
            "memory_authority": False,
            "learning_authority": False,
            "promotion_authority": False,
        }

    monkeypatch.setattr(cell.temporal, "commit_fragment", fake_commit)
    monkeypatch.setattr("xavi_memory.memory_cell.ingest_temporal_fragment_patterns", fake_pattern_ingest)

    result = cell.ingest(
        {
            "modality": "text",
            "text": "bounded witnessed observation",
            "source_ref": "unit://witness-chain/post-commit",
            "run_observers": False,
        }
    )

    assert order == ["temporal-commit", "pattern-index"]
    receipt = result["witness_chain_patterns"]
    assert receipt["status"] == "indexed"
    assert receipt["pattern_index_is_evidence_not_truth"] is True
    assert receipt["truth_authority"] is False
    assert receipt["memory_authority"] is False
    assert receipt["learning_authority"] is False
    assert receipt["promotion_authority"] is False
