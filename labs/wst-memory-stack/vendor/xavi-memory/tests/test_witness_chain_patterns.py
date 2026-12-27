from __future__ import annotations

import pytest

from xavi_memory.witness_chain_patterns import (
    UNOBSERVED,
    WitnessChainPatternIndex,
    normalise_witness_chain,
)


def _throw_chain(*, source: str, digest: str, group: str, modality: str, object_name: str, full: bool = True):
    steps = [
        {
            "semantic_role": "agent",
            "relation_type": "contacts",
            "target_role": "movable-object",
            "state_before": "separate",
            "state_after": "contact",
            "meta_object_id": f"person:{object_name}",
            "target_id": f"object:{object_name}",
            "observer_id": f"observer:{group}",
            "group_id": group,
            "start_ms": 100,
            "end_ms": 120,
            "modality": modality,
        },
        {
            "semantic_role": "agent-object-pair",
            "relation_type": "joint-motion",
            "target_role": "movable-object",
            "state_before": "contact",
            "state_after": "moving-together",
            "meta_object_id": f"pair:{object_name}",
            "observer_id": f"observer:{group}",
            "group_id": group,
            "start_ms": 121,
            "end_ms": 160,
            "modality": modality,
        },
        {
            "semantic_role": "movable-object",
            "relation_type": "separates-from-agent",
            "target_role": "agent",
            "state_before": "moving-together",
            "state_after": "separate",
            "meta_object_id": f"object:{object_name}",
            "observer_id": f"observer:{group}",
            "group_id": group,
            "start_ms": 161,
            "end_ms": 180,
            "modality": modality,
        },
    ]
    if full:
        steps.append(
            {
                "semantic_role": "movable-object",
                "relation_type": "independent-trajectory",
                "target_role": "environment",
                "state_before": "separate",
                "state_after": "ballistic-motion",
                "meta_object_id": f"object:{object_name}",
                "observer_id": f"observer:{group}",
                "group_id": group,
                "start_ms": 181,
                "end_ms": 260,
                "modality": modality,
            }
        )
    return {
        "source_ref": source,
        "source_digest": digest,
        "group_id": group,
        "modality": modality,
        "steps": steps,
    }


def test_normalisation_is_one_origin_and_does_not_use_zero_as_missing_semantics():
    chain = normalise_witness_chain(
        {
            "source_ref": "fixture://one",
            "source_digest": "shake256-512:fixture",
            "steps": [
                {"semantic_role": "door", "relation_type": "state-change"},
                {"semantic_role": "door", "relation_type": "opened", "state_after": "open"},
            ],
        }
    )

    assert [step["ordinal"] for step in chain["steps"]] == [1, 2]
    assert chain["steps"][0]["start_ms"] is None
    assert chain["steps"][0]["state_before"] == UNOBSERVED.lower()
    assert chain["steps"][0]["state_after"] == UNOBSERVED.lower()
    assert "0" not in chain["steps"][0]["semantic_token"]
    assert chain["truth_authority"] is False
    assert chain["promotion_authority"] is False


def test_instance_identity_is_not_part_of_pattern_token():
    ball = normalise_witness_chain(
        _throw_chain(source="video://ball", digest="digest-ball", group="cam-a", modality="video", object_name="ball")
    )
    rock = normalise_witness_chain(
        _throw_chain(source="video://rock", digest="digest-rock", group="cam-b", modality="video", object_name="rock")
    )

    assert ball["pattern_tokens"] == rock["pattern_tokens"]
    assert ball["steps"][0]["meta_object_id"] != rock["steps"][0]["meta_object_id"]


def test_cross_modal_chains_match_by_witnessed_structure(tmp_path):
    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3")
    video = _throw_chain(source="video://throw-1", digest="digest-video", group="vision-a", modality="video", object_name="ball")
    text = _throw_chain(source="text://incident-1", digest="digest-text", group="document-a", modality="text", object_name="rock")
    query = _throw_chain(source="audio://description", digest="digest-audio", group="audio-a", modality="audio", object_name="package")

    index.ingest_chain(video)
    index.ingest_chain(text)
    matches = index.find_similar(query)

    assert len(matches) == 2
    assert {item["modality"] for item in matches} == {"video", "text"}
    assert all(item["similarity"] > 0 for item in matches)
    assert all(item["truth_authority"] is False for item in matches)
    assert all(item["memory_authority"] is False for item in matches)


def test_prefix_predicts_next_transition_from_independent_witness_chains(tmp_path):
    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3")
    index.ingest_chain(
        _throw_chain(source="video://throw-1", digest="digest-one", group="camera-family", modality="video", object_name="ball")
    )
    index.ingest_chain(
        _throw_chain(source="text://throw-2", digest="digest-two", group="document-family", modality="text", object_name="rock")
    )

    partial = _throw_chain(
        source="live://current",
        digest="digest-current",
        group="live-camera",
        modality="video",
        object_name="package",
        full=False,
    )
    predictions = index.predict_next(partial)

    assert predictions
    top = predictions[0]
    assert "independent-trajectory" in top["predicted_semantic_token"]
    assert top["support_chain_count"] == 2
    assert top["independent_support_count"] == 2
    assert set(top["modalities"]) == {"text", "video"}
    assert top["epistemic_class"] == "pattern_prediction"
    assert top["requires_future_witness"] is True
    assert top["truth_authority"] is False
    assert top["memory_authority"] is False
    assert top["learning_authority"] is False
    assert top["graph_authority"] is False
    assert top["promotion_authority"] is False


def test_same_source_can_be_excluded_from_prediction_support(tmp_path):
    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3")
    historical = _throw_chain(
        source="video://same",
        digest="digest-same",
        group="camera-a",
        modality="video",
        object_name="ball",
    )
    index.ingest_chain(historical)
    partial = _throw_chain(
        source="video://same",
        digest="digest-same",
        group="camera-a",
        modality="video",
        object_name="ball-current",
        full=False,
    )

    assert index.predict_next(partial, exclude_same_source=True) == []
    assert index.predict_next(partial, exclude_same_source=False)


def test_chain_identifier_is_immutable(tmp_path):
    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3")
    first = _throw_chain(source="video://one", digest="digest-one", group="a", modality="video", object_name="ball")
    first["chain_id"] = "chain:fixed"
    index.ingest_chain(first)

    changed = _throw_chain(source="video://two", digest="digest-two", group="b", modality="video", object_name="rock")
    changed["chain_id"] = "chain:fixed"
    changed["steps"][0]["relation_type"] = "different-transition"

    with pytest.raises(ValueError, match="immutable witness chain identifier"):
        index.ingest_chain(changed)


def test_stats_report_persistent_cheap_index(tmp_path):
    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3", max_ngram=4)
    index.ingest_chain(
        _throw_chain(source="video://one", digest="digest-one", group="camera-a", modality="video", object_name="ball")
    )
    stats = index.stats()

    assert stats["chains"] == 1
    assert stats["steps"] == 4
    assert stats["ngrams"] == 10  # 4 + 3 + 2 + 1 contiguous signatures
    assert stats["one_origin_ordinals"] is True
    assert stats["prediction_is_evidence_not_truth"] is True


def test_pattern_hypothesis_is_supported_only_by_later_matching_witness(tmp_path):
    from xavi_memory.witness_chain_patterns import assess_pattern_hypothesis

    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3")
    index.ingest_chain(
        _throw_chain(source="video://one", digest="digest-one", group="camera-a", modality="video", object_name="ball")
    )
    index.ingest_chain(
        _throw_chain(source="text://two", digest="digest-two", group="document-a", modality="text", object_name="rock")
    )
    partial = _throw_chain(
        source="live://current", digest="digest-current", group="live-a", modality="video", object_name="package", full=False
    )
    hypothesis = index.predict_next(partial)[0]
    observed = _throw_chain(
        source="live://current", digest="digest-current-next", group="live-a", modality="video", object_name="package"
    )["steps"][-1]
    observed["witness_digest"] = "shake256-512:observed-next"

    assessment = assess_pattern_hypothesis(hypothesis, observed)
    assert assessment["stance"] == "support"
    assert assessment["witness_gate_required"] is True
    assert assessment["observed_witness_digest"] == "shake256-512:observed-next"
    assert assessment["assessment_digest"].startswith("shake256-512:")
    assert assessment["truth_authority"] is False
    assert assessment["memory_authority"] is False
    assert assessment["learning_authority"] is False
    assert assessment["promotion_authority"] is False


def test_pattern_hypothesis_is_refuted_by_different_later_witness(tmp_path):
    from xavi_memory.witness_chain_patterns import assess_pattern_hypothesis

    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3")
    index.ingest_chain(
        _throw_chain(source="video://one", digest="digest-one", group="camera-a", modality="video", object_name="ball")
    )
    partial = _throw_chain(
        source="live://current", digest="digest-current", group="live-a", modality="video", object_name="package", full=False
    )
    hypothesis = index.predict_next(partial)[0]
    contradictory = {
        "semantic_role": "movable-object",
        "relation_type": "returns-to-agent",
        "target_role": "agent",
        "state_before": "separate",
        "state_after": "contact",
        "source_ref": "live://current",
        "source_digest": "digest-current-next",
        "observer_id": "camera-live",
        "group_id": "live-a",
        "witness_digest": "shake256-512:observed-contradiction",
    }

    assessment = assess_pattern_hypothesis(hypothesis, contradictory)
    assert assessment["stance"] == "refute"
    assert assessment["predicted_semantic_token"] != assessment["observed_semantic_token"]
    assert assessment["assessment_is_evidence_not_truth"] is True
    assert assessment["witness_gate_required"] is True
    assert assessment["truth_authority"] is False
