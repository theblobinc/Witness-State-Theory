from xavi_memory.memory_core import (
    prediction_gap_follow_up,
    resolve_prediction_gap_follow_up,
)


def _gate(gap=True):
    return {
        "schema_version": "xavi-memory-prediction-gap/v1",
        "novelty": 0.60 if gap else 0.10,
        "novelty_threshold": 0.45,
        "resolved_count": 3 if gap else 3,
        "minimum_resolved_horizons": 2,
        "evidence_gap_signal": bool(gap),
        "blocks_candidate_training": bool(gap),
        "prediction_is_not_truth": True,
        "authority": "investigation-signal-only",
    }


def test_no_gap_needs_no_follow_up():
    gate = _gate(gap=False)
    follow = prediction_gap_follow_up(gate, base_object_id="obj-1")
    assert follow["required"] is False
    assert follow["status"] == "not_required"
    decision = resolve_prediction_gap_follow_up(gate, None)
    assert decision["status"] == "not_required"
    assert decision["blocks_candidate_training"] is False
    assert decision["readmit_for_validation"] is False


def test_gap_opens_receipted_follow_up():
    follow = prediction_gap_follow_up(_gate(), base_object_id="obj-1")
    assert follow["required"] is True
    assert follow["status"] == "open"
    assert follow["task"] == "prediction_novelty_investigation"
    assert follow["base_object_id"] == "obj-1"
    assert follow["blocks_candidate_training"] is True
    assert follow["novelty"] == 0.60
    assert follow["resolved_count"] == 3


def test_open_investigation_keeps_veto():
    decision = resolve_prediction_gap_follow_up(_gate(), {"status": "open"})
    assert decision["status"] == "pending"
    assert decision["readmit_for_validation"] is False
    assert decision["blocks_candidate_training"] is True
    decision = resolve_prediction_gap_follow_up(_gate(), None)
    assert decision["status"] == "pending"
    assert decision["blocks_candidate_training"] is True


def test_completed_corroborated_with_evidence_readmits():
    inv = {
        "investigation_id": "inv-1",
        "status": "completed",
        "result": {"outcome": "corroborated", "evidence": [{"id": "ev-9"}]},
    }
    decision = resolve_prediction_gap_follow_up(_gate(), inv)
    assert decision["status"] == "resolved_corroborated"
    assert decision["readmit_for_validation"] is True
    assert decision["blocks_candidate_training"] is False
    assert decision["investigation_id"] == "inv-1"


def test_completed_corroborated_without_evidence_stays_blocked():
    inv = {"status": "completed", "result": {"outcome": "corroborated"}}
    decision = resolve_prediction_gap_follow_up(_gate(), inv)
    assert decision["readmit_for_validation"] is False
    assert decision["blocks_candidate_training"] is True


def test_completed_refuted_keeps_veto_as_correction():
    inv = {
        "status": "completed",
        "result": {"outcome": "refuted", "evidence": [{"id": "ev-2"}]},
    }
    decision = resolve_prediction_gap_follow_up(_gate(), inv)
    assert decision["status"] == "resolved_refuted"
    assert decision["readmit_for_validation"] is False
    assert decision["blocks_candidate_training"] is True


def test_completed_inconclusive_keeps_veto():
    inv = {
        "status": "completed",
        "result": {"outcome": "inconclusive", "evidence": [{"id": "ev-3"}]},
    }
    decision = resolve_prediction_gap_follow_up(_gate(), inv)
    assert decision["status"] == "resolved_inconclusive"
    assert decision["readmit_for_validation"] is False
    assert decision["blocks_candidate_training"] is True
