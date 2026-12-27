import json
import sqlite3
import select
import threading
import subprocess
import sys
import pytest
from pathlib import Path
from types import SimpleNamespace

from xavi_memory.continual_distill import ContinualDistillationRuntime, DistillationReservoir
from xavi_memory.learned_core import LearnedWGRNNCore
from xavi_memory.learning_authority import LearningPromotionAuthority
from xavi_memory.memory_cell import FullMemoryCell
from xavi_memory.semantic_backfill import WitnessSemanticBackfill


def _profile(observer_id: str, model: str):
    return SimpleNamespace(
        observer_id=observer_id,
        model=model,
        endpoint=f"http://{observer_id}",
        enabled=True,
        tasks=("embed",),
    )


class _EmbeddingFaculty:
    def __init__(self, include_micro: bool):
        self.profiles = {
            "bge-large-en": _profile("bge-large-en", "BAAI/bge-large-en-v1.5"),
            "stella-400m": _profile("stella-400m", "NovaSearch/stella_en_400M_v5"),
        }
        if include_micro:
            self.profiles["bge-micro-v2"] = _profile("bge-micro-v2", "SmartComponents/bge-micro-v2")
        self.calls = []

    def observe(self, profile, *, base_object, task):
        self.calls.append((profile.observer_id, task, base_object["text"]))
        dims = {"bge-micro-v2": 3, "bge-large-en": 5, "stella-400m": 7}
        return {"vector": [float(len(self.calls))] * dims[profile.observer_id]}


def test_embedding_pair_prefers_micro_then_bge_large_and_falls_back_to_stella(monkeypatch):
    monkeypatch.delenv("XAVI_MEMORY_LEARN_INPUT_EMBEDDERS", raising=False)
    monkeypatch.delenv("XAVI_MEMORY_LEARN_TEACHER_EMBEDDERS", raising=False)
    cell = object.__new__(FullMemoryCell)
    cell.faculty = _EmbeddingFaculty(include_micro=True)
    pair = cell._paired_text_embeddings(base_object={"modality": "text"}, text="witnessed support: a relates-to b")
    assert pair["input_observer_id"] == "bge-micro-v2"
    assert pair["teacher_observer_id"] == "bge-large-en"
    assert pair["input_dim"] == 3
    assert pair["teacher_dim"] == 5

    cell.faculty = _EmbeddingFaculty(include_micro=False)
    pair = cell._paired_text_embeddings(base_object={"modality": "text"}, text="witnessed support: a relates-to b")
    assert pair["input_observer_id"] == "bge-large-en"
    assert pair["teacher_observer_id"] == "stella-400m"
    assert pair["input_observer_id"] != pair["teacher_observer_id"]


def test_grouped_holdout_and_unconsumed_training_selection(tmp_path):
    reservoir = DistillationReservoir(tmp_path / "reservoir.sqlite3")
    group = next(f"source-{idx}" for idx in range(100) if reservoir.split_for(f"source-{idx}") == "train")
    first = reservoir.admit(
        modality="text", input_vector=[0.1, 0.2], teacher_vector=[0.3, 0.4, 0.5],
        teacher_id="teacher-a", specialty="semantic-witness-replay", provenance_digest="p1", group_id=group,
    )
    second = reservoir.admit(
        modality="text", input_vector=[0.2, 0.3], teacher_vector=[0.4, 0.5, 0.6],
        teacher_id="teacher-a", specialty="semantic-witness-replay", provenance_digest="p2", group_id=group,
    )
    assert first.split == second.split == "train"
    assert reservoir.status()["unconsumed_train_count"] == 2
    reservoir.mark_consumed([first.sample_id])
    rows = reservoir.training_samples(limit=10, unconsumed_only=True)
    assert len(rows) == 1
    assert reservoir.status()["unconsumed_train_count"] == 1


def test_training_samples_respects_admitted_after_ms(tmp_path):
    reservoir = DistillationReservoir(tmp_path / "reservoir.sqlite3")
    group = next(f"fresh-train-{idx}" for idx in range(1000) if reservoir.split_for(f"fresh-train-{idx}") == "train")
    old_row = reservoir.admit(
        modality="text", input_vector=[0.1, 0.2], teacher_vector=[0.3, 0.4, 0.5],
        teacher_id="teacher", specialty="semantic-witness-replay", provenance_digest="prov:old", group_id=group,
    )
    new_row = reservoir.admit(
        modality="text", input_vector=[0.2, 0.3], teacher_vector=[0.4, 0.5, 0.6],
        teacher_id="teacher", specialty="semantic-witness-replay", provenance_digest="prov:new", group_id=group,
    )
    with sqlite3.connect(reservoir.path) as conn:
        conn.execute("UPDATE distillation_samples SET admitted_at_ms = 100 WHERE sample_id = ?", (old_row.sample_id,))
        conn.execute("UPDATE distillation_samples SET admitted_at_ms = 200 WHERE sample_id = ?", (new_row.sample_id,))
    rows = reservoir.training_samples(limit=10, admitted_after_ms=150)
    assert [row.provenance_digest for row in rows] == ["prov:new"]


def _make_witness_db(path: Path):
    conn = sqlite3.connect(path)
    conn.executescript(
        """
        CREATE TABLE chains (chain_id TEXT PRIMARY KEY, inserted_at_ms INTEGER NOT NULL, payload_json TEXT NOT NULL);
        CREATE TABLE steps (chain_id TEXT NOT NULL, ordinal INTEGER NOT NULL, semantic_token TEXT NOT NULL);
        """
    )
    chain = {
        "chain_id": "chain:test",
        "chain_digest": "chain-digest:test",
        "source_ref": "xavi-training://document/test#unit=1",
        "source_digest": "source-digest:test",
        "independence_group": "source:source-digest:test",
        "modality": "text",
        "truth_authority": False,
        "learning_authority": False,
        "promotion_authority": False,
        "steps": [
            {
                "step_digest": "step-digest:test",
                "witness_digest": "witness-digest:test",
                "semantic_role": "earth",
                "relation_type": "has-property",
                "target_role": "mass",
                "modality": "text",
                "observer_id": "observer:test",
                "state_after": "support",
                "raw": {
                    "semantic_claim": True,
                    "confidence": 0.9,
                    "witness_digest": "witness-digest:test",
                    "evidence_bindings": [
                        {
                            "binding_is_evidence_not_truth": True,
                            "observer_evidence_ref": "U1",
                            "source_digest": "unit-source-digest:test",
                        }
                    ],
                },
            }
        ],
    }
    conn.execute("INSERT INTO chains VALUES (?, ?, ?)", (chain["chain_id"], 1, json.dumps(chain)))
    conn.execute("INSERT INTO steps VALUES (?, ?, ?)", (chain["chain_id"], 1, "earth|has-property|mass|unobserved>support"))
    conn.commit()
    conn.close()


def test_witness_backfill_issues_separate_shadow_training_receipt(tmp_path):
    witness_db = tmp_path / "witness.sqlite3"
    _make_witness_db(witness_db)
    reservoir = DistillationReservoir(tmp_path / "reservoir.sqlite3")

    def pair_embeddings(**kwargs):
        return {
            "input_vector": [0.1, 0.2, 0.3],
            "teacher_vector": [0.5, 0.4, 0.3, 0.2],
            "input_observer_id": "bge-micro-v2",
            "teacher_observer_id": "bge-large-en",
            "input_dim": 3,
            "teacher_dim": 4,
        }

    backfill = WitnessSemanticBackfill(
        witness_db=witness_db,
        ledger_path=tmp_path / "backfill.sqlite3",
        reservoir=reservoir,
        pair_embeddings=pair_embeddings,
    )
    result = backfill.process(limit=4)
    assert result["admitted"] == 1
    assert result["truth_authority"] is False
    assert result["promotion_authority"] is False
    status = backfill.status()
    assert status["eligible"] == 1
    assert status["statuses"] == {"admitted": 1}
    assert reservoir.status()["sample_count"] == 1
    # Idempotent ledger: the same witnessed episode is not admitted twice.
    assert backfill.process(limit=4)["inspected"] == 0


def test_promotion_always_has_rollback_and_policy_reversion(tmp_path):
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "authority",
        incumbent_base=tmp_path / "incumbent" / "learned-core",
        state_dim=8,
        min_holdout_samples=1,
        min_holdout_groups=1,
    )
    candidate_base = tmp_path / "candidate" / "learned-core"
    checkpoint = LearnedWGRNNCore(8, seed=123).save_checkpoint(candidate_base)
    candidate = {"candidate_id": "candidate:test", "checkpoint": checkpoint}
    receipt = {"authorized": True, "candidate_id": "candidate:test", "receipt_digest": "receipt:test"}
    promotion = authority.promote(candidate, receipt)
    assert promotion["promoted"] is True
    assert Path(promotion["rollback_checkpoint"]).is_file()
    assert Path(promotion["rollback_metadata"]).is_file()
    assert authority.latest_active_promotion()["promotion_digest"] == promotion["promotion_digest"]

    reversion = authority.revert(promotion, reason="test-regression", evidence={"relative_regression": 0.03})
    assert reversion["reverted"] is True
    assert reversion["candidate_self_demotion"] is False
    assert authority.latest_active_promotion() is None
    assert reversion["restored_checkpoint_digest"] == promotion["rollback_checkpoint_digest"]
    assert reversion["restored_metadata_digest"] == promotion["rollback_metadata_digest"]


def test_legacy_reservoir_schema_migrates_independence_group(tmp_path):
    db = tmp_path / "legacy-reservoir.sqlite3"
    conn = sqlite3.connect(db)
    conn.executescript(
        """
        CREATE TABLE distillation_samples (
            sample_id TEXT PRIMARY KEY,
            modality TEXT NOT NULL,
            input_json TEXT NOT NULL,
            teacher_json TEXT NOT NULL,
            teacher_id TEXT NOT NULL,
            specialty TEXT NOT NULL,
            independence_group TEXT NOT NULL,
            evidence_weight REAL NOT NULL,
            outcome_score REAL,
            provenance_digest TEXT NOT NULL,
            source_kind TEXT NOT NULL,
            split TEXT NOT NULL,
            admitted_at_ms INTEGER NOT NULL,
            consumed_count INTEGER NOT NULL DEFAULT 0,
            last_consumed_at_ms INTEGER
        );
        INSERT INTO distillation_samples (
            sample_id, modality, input_json, teacher_json, teacher_id, specialty,
            independence_group, evidence_weight, outcome_score, provenance_digest,
            source_kind, split, admitted_at_ms, consumed_count
        ) VALUES (
            'legacy-1','text','[0.1]','[0.2]','teacher','semantic-witness-replay',
            'source:legacy',1.0,1.0,'prov:legacy','legacy','train',1,0
        );
        CREATE INDEX idx_distill_teacher ON distillation_samples(teacher_id, independence_group);
        """
    )
    conn.commit()
    conn.close()

    reservoir = DistillationReservoir(db)
    with sqlite3.connect(db) as check:
        columns = {row[1] for row in check.execute("PRAGMA table_info(distillation_samples)")}
        migrated = check.execute("SELECT group_id FROM distillation_samples WHERE sample_id='legacy-1'").fetchone()[0]
        index_sql = check.execute("SELECT sql FROM sqlite_master WHERE type='index' AND name='idx_distill_teacher'").fetchone()[0]
    assert "group_id" in columns
    assert migrated == "source:legacy"
    assert "group_id" in index_sql

    admitted = reservoir.admit(
        modality="text",
        input_vector=[0.3],
        teacher_vector=[0.4],
        teacher_id="teacher",
        specialty="semantic-witness-replay",
        provenance_digest="prov:new",
        group_id="source:new",
    )
    assert admitted.group_id == "source:new"


def test_semantic_backfill_retries_transient_receipts(tmp_path):
    witness_db = tmp_path / "witness.sqlite3"
    sqlite3.connect(witness_db).close()
    reservoir = DistillationReservoir(tmp_path / "reservoir.sqlite3")
    backfill = WitnessSemanticBackfill(
        witness_db=witness_db,
        ledger_path=tmp_path / "backfill.sqlite3",
        reservoir=reservoir,
        pair_embeddings=lambda **_: None,
    )
    now = 1
    rows = [
        ("done", "admitted"),
        ("denied", "rejected"),
        ("retry-error", "error"),
        ("retry-embed", "embedding-pair-unavailable"),
    ]
    with backfill._connect() as conn:
        conn.executemany(
            """
            INSERT INTO semantic_backfill_receipts (
                episode_id,chain_id,chain_digest,step_digest,source_digest,status,
                backfill_eligible,sample_id,split,receipt_json,created_at_ms,updated_at_ms
            ) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)
            """,
            [
                (episode, "chain", "chain-digest", "step", "source", status,
                 1, None, None, "{}", now, now)
                for episode, status in rows
            ],
        )
    assert backfill._processed_ids() == {"done", "denied"}


def test_self_management_blocks_new_training_while_canary_collects(tmp_path):
    rollback = tmp_path / "rollback.npz"
    rollback.write_bytes(b"rollback")

    class _Authority:
        min_holdout_samples = 8
        min_holdout_groups = 2
        def latest_active_promotion(self):
            return {"rollback_checkpoint": str(rollback), "promoted_at_ms": 1234}
        def validate_promotion_state(self, promotion):
            return {"status": "ok", "promotion_digest": "promotion:test"}
        def revert(self, *args, **kwargs):
            raise AssertionError("collecting canary must not revert")

    class _Distillation:
        incumbent_base = tmp_path / "incumbent"
        class _Reservoir:
            def status(self):
                raise AssertionError("collecting canary must block before training eligibility")
        reservoir = _Reservoir()
        def evaluate_checkpoint_pair(self, **kwargs):
            return {
                "sample_count": 6,
                "group_count": 2,
                "provenance_count": 6,
                "candidate": {"mean_loss": 0.9},
                "baseline": {"mean_loss": 1.0},
                "relative_regression": -0.1,
                "authority": False,
            }

    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = _Authority()
    cell.distillation = _Distillation()
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}
    cell.train_candidate = lambda **kwargs: (_ for _ in ()).throw(AssertionError("must not train while canary collects"))

    result = cell.self_manage_learning_once(backfill_limit=1, canary_min_holdout=8)
    assert result["action"] == "canary-collecting"
    assert result["canary"]["status"] == "collecting"
    assert result["canary"]["sample_count"] == 6
    assert result["candidate_self_promotion"] is False
    assert result["candidate_self_demotion"] is False


def test_promotion_receipt_digest_tamper_fails_closed(tmp_path):
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "authority",
        incumbent_base=tmp_path / "incumbent" / "learned-core",
        state_dim=8,
        min_holdout_samples=1,
        min_holdout_groups=1,
    )
    candidate_base = tmp_path / "candidate" / "learned-core"
    checkpoint = LearnedWGRNNCore(8, seed=321).save_checkpoint(candidate_base)
    candidate = {"candidate_id": "candidate:tamper", "checkpoint": checkpoint}
    receipt = {"authorized": True, "candidate_id": "candidate:tamper", "receipt_digest": "receipt:tamper"}
    promotion = authority.promote(candidate, receipt)
    receipt_path = Path(promotion["receipt_path"])
    row = json.loads(receipt_path.read_text())
    row["promotion_authority"] = "tampered-authority"
    receipt_path.write_text(json.dumps(row, sort_keys=True, separators=(",", ":")))

    with pytest.raises(RuntimeError, match="promotion_digest mismatch"):
        authority.latest_active_promotion()


def test_promotion_state_validation_rejects_missing_rollback(tmp_path):
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "authority",
        incumbent_base=tmp_path / "incumbent" / "learned-core",
        state_dim=8,
        min_holdout_samples=1,
        min_holdout_groups=1,
    )
    candidate_base = tmp_path / "candidate" / "learned-core"
    checkpoint = LearnedWGRNNCore(8, seed=222).save_checkpoint(candidate_base)
    candidate = {"candidate_id": "candidate:rollback", "checkpoint": checkpoint}
    receipt = {"authorized": True, "candidate_id": "candidate:rollback", "receipt_digest": "receipt:rollback"}
    promotion = authority.promote(candidate, receipt)
    Path(promotion["rollback_checkpoint"]).unlink()

    with pytest.raises(RuntimeError, match="required promotion safety file is missing"):
        authority.validate_promotion_state(promotion)


def test_self_management_safety_blocks_on_promotion_ledger_integrity_error():
    class _Authority:
        min_holdout_samples = 8
        def latest_active_promotion(self):
            raise RuntimeError("learning authority receipt promotion_digest mismatch")

    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = _Authority()
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}
    cell.train_candidate = lambda **kwargs: (_ for _ in ()).throw(AssertionError("must not train with corrupt promotion ledger"))

    result = cell.self_manage_learning_once(backfill_limit=1)
    assert result["action"] == "safety-blocked"
    assert result["reason"] == "promotion-ledger-integrity-error"
    assert result["promotion_integrity"]["status"] == "error"
    assert result["candidate_self_promotion"] is False


def test_self_management_safety_blocks_on_invalid_active_promotion_evidence():
    class _Authority:
        min_holdout_samples = 8
        def latest_active_promotion(self):
            return {"promotion_digest": "promotion:test"}
        def validate_promotion_state(self, promotion):
            raise RuntimeError("required promotion safety file is missing")

    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = _Authority()
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}
    cell.train_candidate = lambda **kwargs: (_ for _ in ()).throw(AssertionError("must not train without rollback evidence"))

    result = cell.self_manage_learning_once(backfill_limit=1)
    assert result["action"] == "safety-blocked"
    assert result["reason"] == "active-promotion-safety-evidence-invalid"
    assert result["promotion_integrity"]["status"] == "error"
    assert result["candidate_self_demotion"] is False


def test_self_management_safety_blocks_on_canary_evaluation_error(tmp_path):
    class _Authority:
        min_holdout_samples = 8
        def latest_active_promotion(self):
            return {"promotion_digest": "promotion:test", "rollback_checkpoint": str(tmp_path / "rollback.npz"), "promoted_at_ms": 1}
        def validate_promotion_state(self, promotion):
            return {"status": "ok", "promotion_digest": "promotion:test"}

    class _Distillation:
        incumbent_base = tmp_path / "incumbent"
        def evaluate_checkpoint_pair(self, **kwargs):
            raise RuntimeError("holdout evaluation unavailable")

    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = _Authority()
    cell.distillation = _Distillation()
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}
    cell.train_candidate = lambda **kwargs: (_ for _ in ()).throw(AssertionError("must not train when canary evaluation fails"))

    result = cell.self_manage_learning_once(backfill_limit=1)
    assert result["action"] == "safety-blocked"
    assert result["reason"] == "canary-evaluation-error"
    assert result["promotion_integrity"]["status"] == "ok"


def test_checkpoint_pair_reports_fresh_holdout_independence(tmp_path):
    runtime = ContinualDistillationRuntime(data_dir=tmp_path / "distill", state_dim=8, seed=17)
    reservoir = runtime.reservoir
    holdout_groups = [f"holdout-{idx}" for idx in range(1000) if reservoir.split_for(f"holdout-{idx}") == "holdout"][:2]
    assert len(holdout_groups) == 2
    admitted = []
    for idx, (group_id, provenance) in enumerate([
        (holdout_groups[0], "prov:a"),
        (holdout_groups[0], "prov:b"),
        (holdout_groups[1], "prov:c"),
    ]):
        row = reservoir.admit(
            modality="text",
            input_vector=[0.1 + idx * 0.01, 0.2],
            teacher_vector=[0.3, 0.4, 0.5],
            teacher_id="teacher",
            specialty="semantic-witness-replay",
            provenance_digest=provenance,
            group_id=group_id,
        )
        assert row.split == "holdout"
        admitted.append(row)

    candidate_base = tmp_path / "candidate"
    baseline_base = tmp_path / "baseline"
    LearnedWGRNNCore(8, seed=1).save_checkpoint(candidate_base)
    LearnedWGRNNCore(8, seed=2).save_checkpoint(baseline_base)
    result = runtime.evaluate_checkpoint_pair(
        candidate_base=candidate_base,
        baseline_base=baseline_base,
        holdout_limit=10,
    )
    assert result["sample_count"] == 3
    assert result["group_count"] == 2
    assert result["provenance_count"] == 3
    assert result["authority"] is False


def test_self_management_canary_requires_independent_groups(tmp_path):
    class _Authority:
        min_holdout_samples = 8
        min_holdout_groups = 2
        def latest_active_promotion(self):
            return {"promotion_digest": "promotion:test", "rollback_checkpoint": str(tmp_path / "rollback.npz"), "promoted_at_ms": 1}
        def validate_promotion_state(self, promotion):
            return {"status": "ok", "promotion_digest": "promotion:test"}
        def revert(self, *args, **kwargs):
            raise AssertionError("correlated canary evidence must not trigger reversion")

    class _Distillation:
        incumbent_base = tmp_path / "incumbent"
        class _Reservoir:
            def status(self):
                raise AssertionError("canary must remain collecting before training eligibility")
        reservoir = _Reservoir()
        def evaluate_checkpoint_pair(self, **kwargs):
            return {
                "sample_count": 8,
                "group_count": 1,
                "provenance_count": 8,
                "candidate": {"mean_loss": 1.2},
                "baseline": {"mean_loss": 1.0},
                "relative_regression": 0.2,
                "authority": False,
            }

    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = _Authority()
    cell.distillation = _Distillation()
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}
    cell.train_candidate = lambda **kwargs: (_ for _ in ()).throw(AssertionError("must not train on correlated canary evidence"))

    result = cell.self_manage_learning_once(backfill_limit=1, canary_min_holdout=8)
    assert result["action"] == "canary-collecting"
    assert result["canary"]["sample_count"] == 8
    assert result["canary"]["group_count"] == 1
    assert result["canary"]["minimum_groups"] == 2
    assert result["canary"]["independence_satisfied"] is False


def test_self_management_canary_requires_independent_provenance(tmp_path):
    class _Authority:
        min_holdout_samples = 8
        min_holdout_groups = 2
        def latest_active_promotion(self):
            return {"promotion_digest": "promotion:test", "rollback_checkpoint": str(tmp_path / "rollback.npz"), "promoted_at_ms": 1}
        def validate_promotion_state(self, promotion):
            return {"status": "ok", "promotion_digest": "promotion:test"}
        def revert(self, *args, **kwargs):
            raise AssertionError("duplicate provenance must not trigger reversion")

    class _Distillation:
        incumbent_base = tmp_path / "incumbent"
        class _Reservoir:
            def status(self):
                raise AssertionError("canary must remain collecting before training eligibility")
        reservoir = _Reservoir()
        def evaluate_checkpoint_pair(self, **kwargs):
            return {
                "sample_count": 8,
                "group_count": 2,
                "provenance_count": 1,
                "candidate": {"mean_loss": 1.2},
                "baseline": {"mean_loss": 1.0},
                "relative_regression": 0.2,
                "authority": False,
            }

    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = _Authority()
    cell.distillation = _Distillation()
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}
    cell.train_candidate = lambda **kwargs: (_ for _ in ()).throw(AssertionError("must not train on duplicate provenance"))

    result = cell.self_manage_learning_once(backfill_limit=1, canary_min_holdout=8)
    assert result["action"] == "canary-collecting"
    assert result["canary"]["group_count"] == 2
    assert result["canary"]["provenance_count"] == 1
    assert result["canary"]["minimum_provenance"] == 2
    assert result["canary"]["independence_satisfied"] is False


def test_self_management_demotes_only_after_independent_canary_is_ready(tmp_path):
    calls = []

    class _Authority:
        min_holdout_samples = 8
        min_holdout_groups = 2
        def latest_active_promotion(self):
            return {"promotion_digest": "promotion:test", "rollback_checkpoint": str(tmp_path / "rollback.npz"), "promoted_at_ms": 1}
        def validate_promotion_state(self, promotion):
            return {"status": "ok", "promotion_digest": "promotion:test"}
        def revert(self, promotion, *, reason, evidence):
            calls.append((promotion, reason, evidence))
            return {"reverted": True, "reason": reason}

    class _Distillation:
        incumbent_base = tmp_path / "incumbent"
        def evaluate_checkpoint_pair(self, **kwargs):
            return {
                "sample_count": 8,
                "group_count": 2,
                "provenance_count": 8,
                "candidate": {"mean_loss": 1.03},
                "baseline": {"mean_loss": 1.0},
                "relative_regression": 0.03,
                "authority": False,
            }

    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = _Authority()
    cell.distillation = _Distillation()
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}
    cell.train_candidate = lambda **kwargs: (_ for _ in ()).throw(AssertionError("demotion must return before training"))

    result = cell.self_manage_learning_once(backfill_limit=1, canary_min_holdout=8, canary_max_regression=0.02)
    assert result["action"] == "demoted"
    assert result["canary"]["status"] == "evaluated"
    assert result["canary"]["independence_satisfied"] is True
    assert len(calls) == 1
    assert calls[0][1] == "fresh-holdout-canary-regression"
    assert calls[0][2]["group_count"] == 2
    assert calls[0][2]["provenance_count"] == 8


def test_manual_backfill_and_candidate_training_share_learning_lock():
    backfill_entered = threading.Event()
    release_backfill = threading.Event()
    candidate_thread_started = threading.Event()
    candidate_entered = threading.Event()
    errors = []

    class _Backfill:
        def process(self, *, limit):
            backfill_entered.set()
            assert release_backfill.wait(2.0)
            return {"limit": limit}

    class _Distillation:
        def train_candidate(self, **kwargs):
            candidate_entered.set()
            return {"candidate_id": "candidate:serialized"}

    class _Authority:
        def evaluate(self, candidate):
            return {"authorized": False, "candidate_id": candidate["candidate_id"]}
        def promote(self, *args, **kwargs):
            raise AssertionError("unauthorized candidate must not promote")

    cell = object.__new__(FullMemoryCell)
    cell._learning_lock = threading.RLock()
    cell.semantic_backfill = _Backfill()
    cell.distillation = _Distillation()
    cell.learning_authority = _Authority()

    def run_backfill():
        try:
            cell.backfill_semantic_training(limit=1)
        except Exception as exc:
            errors.append(exc)

    def run_candidate():
        candidate_thread_started.set()
        try:
            cell.train_candidate(auto_promote=False)
        except Exception as exc:
            errors.append(exc)

    first = threading.Thread(target=run_backfill, daemon=True)
    second = threading.Thread(target=run_candidate, daemon=True)
    first.start()
    assert backfill_entered.wait(1.0)
    second.start()
    assert candidate_thread_started.wait(1.0)
    try:
        assert candidate_entered.wait(0.1) is False
    finally:
        release_backfill.set()
    assert candidate_entered.wait(1.0), "candidate training must enter after the shared lock is released"
    first.join(2.0)
    second.join(2.0)
    assert not first.is_alive()
    assert not second.is_alive()
    assert not errors
    assert candidate_entered.is_set()


def test_self_management_learning_lock_is_reentrant():
    class _Backfill:
        def process(self, *, limit):
            return {"admitted": 0, "limit": limit}

    class _Reservoir:
        def status(self):
            return {"unconsumed_train_count": 0, "holdout_count": 0}

    class _Distillation:
        reservoir = _Reservoir()

    class _Authority:
        min_holdout_samples = 8
        min_holdout_groups = 2
        def latest_active_promotion(self):
            return None

    cell = object.__new__(FullMemoryCell)
    cell._learning_lock = threading.RLock()
    cell.semantic_backfill = _Backfill()
    cell.distillation = _Distillation()
    cell.learning_authority = _Authority()
    result_box = []
    error_box = []

    def run():
        try:
            result_box.append(cell.self_manage_learning_once(backfill_limit=1))
        except Exception as exc:
            error_box.append(exc)

    worker = threading.Thread(target=run, daemon=True)
    worker.start()
    worker.join(2.0)
    assert not worker.is_alive(), "nested self-management/backfill locking must not deadlock"
    assert not error_box
    assert result_box[0]["action"] == "idle"


def test_diverse_holdout_selection_reaches_late_independent_group(tmp_path):
    runtime = ContinualDistillationRuntime(data_dir=tmp_path / "distill", state_dim=8, seed=23)
    reservoir = runtime.reservoir
    holdout_groups = [
        f"starve-holdout-{idx}"
        for idx in range(5000)
        if reservoir.split_for(f"starve-holdout-{idx}") == "holdout"
    ][:2]
    assert len(holdout_groups) == 2
    early_ids = []
    for idx in range(8):
        row = reservoir.admit(
            modality="text",
            input_vector=[0.10 + idx * 0.001, 0.2],
            teacher_vector=[0.3, 0.4, 0.5],
            teacher_id="teacher",
            specialty="semantic-witness-replay",
            provenance_digest=f"prov:early:{idx}",
            group_id=holdout_groups[0],
        )
        assert row.split == "holdout"
        early_ids.append(row.sample_id)
    late = reservoir.admit(
        modality="text",
        input_vector=[0.9, 0.8],
        teacher_vector=[0.7, 0.6, 0.5],
        teacher_id="teacher",
        specialty="semantic-witness-replay",
        provenance_digest="prov:late-independent",
        group_id=holdout_groups[1],
    )
    assert late.split == "holdout"
    with sqlite3.connect(reservoir.path) as conn:
        for idx, sample_id in enumerate(early_ids):
            conn.execute(
                "UPDATE distillation_samples SET admitted_at_ms = ? WHERE sample_id = ?",
                (100 + idx, sample_id),
            )
        conn.execute(
            "UPDATE distillation_samples SET admitted_at_ms = 1000 WHERE sample_id = ?",
            (late.sample_id,),
        )

    chronological = reservoir._rows("holdout", 4)
    chronological_groups = {str(row["group_id"]) for row in chronological}
    assert chronological_groups == {holdout_groups[0]}

    selected = reservoir.diverse_holdout_rows(4)
    selected_groups = {str(row["group_id"]) for row in selected}
    assert len(selected) == 4
    assert selected_groups == set(holdout_groups)
    assert late.sample_id in {str(row["sample_id"]) for row in selected}

    candidate_base = tmp_path / "candidate-diverse"
    baseline_base = tmp_path / "baseline-diverse"
    LearnedWGRNNCore(8, seed=7).save_checkpoint(candidate_base)
    LearnedWGRNNCore(8, seed=8).save_checkpoint(baseline_base)
    result = runtime.evaluate_checkpoint_pair(
        candidate_base=candidate_base,
        baseline_base=baseline_base,
        holdout_limit=4,
    )
    assert result["sample_count"] == 4
    assert result["group_count"] == 2
    assert result["provenance_count"] == 4
    assert result["selection_limit"] == 4
    assert result["selection_strategy"] == "interleaved-distinct-group-and-provenance-representatives"

    with sqlite3.connect(reservoir.path) as conn:
        indexes = {str(row[1]) for row in conn.execute("PRAGMA index_list(distillation_samples)")}
    assert "idx_distill_split_group" in indexes
    assert "idx_distill_split_provenance" in indexes


def test_self_management_widens_canary_window_for_group_policy(tmp_path):
    observed = {}

    class _Authority:
        min_holdout_samples = 8
        min_holdout_groups = 12
        def latest_active_promotion(self):
            return {
                "promotion_digest": "promotion:wide",
                "rollback_checkpoint": str(tmp_path / "rollback.npz"),
                "promoted_at_ms": 1,
            }
        def validate_promotion_state(self, promotion):
            return {"status": "ok", "promotion_digest": "promotion:wide"}

    class _Distillation:
        incumbent_base = tmp_path / "incumbent"
        def evaluate_checkpoint_pair(self, **kwargs):
            observed.update(kwargs)
            return {
                "sample_count": 0,
                "group_count": 0,
                "provenance_count": 0,
                "candidate": {"mean_loss": None},
                "baseline": {"mean_loss": None},
                "relative_regression": None,
                "authority": False,
            }

    cell = object.__new__(FullMemoryCell)
    cell._learning_lock = threading.RLock()
    cell.learning_authority = _Authority()
    cell.distillation = _Distillation()
    cell.semantic_backfill = type("_Backfill", (), {"process": lambda self, *, limit: {"admitted": 0, "limit": limit}})()

    result = cell.self_manage_learning_once(
        backfill_limit=1,
        holdout_limit=4,
        canary_min_holdout=8,
    )
    assert observed["holdout_limit"] == 12
    assert result["action"] == "canary-collecting"
    assert result["canary"]["minimum_groups"] == 12
    assert result["canary"]["minimum_provenance"] == 12


def test_learning_guard_serializes_across_processes(tmp_path):
    lock_path = tmp_path / "shared-learning.lock"
    cell = object.__new__(FullMemoryCell)
    cell._learning_lock = threading.RLock()
    cell._learning_lock_state = threading.local()
    cell._learning_lock_path = lock_path

    child_code = r'''
import sys
import threading
from pathlib import Path
from xavi_memory.memory_cell import FullMemoryCell
cell = object.__new__(FullMemoryCell)
cell._learning_lock = threading.RLock()
cell._learning_lock_state = threading.local()
cell._learning_lock_path = Path(sys.argv[1])
with cell._learning_operation_guard():
    print("acquired", flush=True)
'''
    proc = None
    try:
        with cell._learning_operation_guard():
            proc = subprocess.Popen(
                [sys.executable, "-c", child_code, str(lock_path)],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
            assert proc.stdout is not None
            ready, _, _ = select.select([proc.stdout], [], [], 0.2)
            assert ready == [], "second process must block on the shared learning flock"
            assert proc.poll() is None
        out, err = proc.communicate(timeout=3.0)
        assert proc.returncode == 0, err
        assert out.strip() == "acquired"
        assert lock_path.is_file()
        assert (lock_path.stat().st_mode & 0o777) == 0o600
    finally:
        if proc is not None and proc.poll() is None:
            proc.kill()
            proc.wait(timeout=2.0)


def test_learning_guard_releases_filesystem_lock_after_exception(tmp_path):
    lock_path = tmp_path / "exception-learning.lock"
    cell = object.__new__(FullMemoryCell)
    cell._learning_lock = threading.RLock()
    cell._learning_lock_state = threading.local()
    cell._learning_lock_path = lock_path

    with pytest.raises(RuntimeError, match="forced failure"):
        with cell._learning_operation_guard():
            raise RuntimeError("forced failure")

    with cell._learning_operation_guard():
        assert getattr(cell._learning_lock_state, "depth", 0) == 1
    assert getattr(cell._learning_lock_state, "depth", 0) == 0
    assert not hasattr(cell._learning_lock_state, "fd")
