import copy

import numpy as np
import pytest

from xavi_memory.learned_core import DistillationSample, LearnedWGRNNCore


def _vector(dim: int, offset: float = 0.0) -> list[float]:
    return [float(np.sin(i * 0.37 + offset) + 0.25 * np.cos(i * 0.11 - offset)) for i in range(dim)]


def test_multitimescale_observe_produces_runtime_candidate_without_parameter_mutation():
    core = LearnedWGRNNCore(state_dim=32, seed=23, min_half_life=2, max_half_life=2048, memory_dim=8)
    before = core.parameter_digest()
    result = core.observe(_vector(32), modality="synthetic", update_state=False)

    assert core.parameter_digest() == before
    assert core.observation_steps == 0
    assert result["updated_state"] is False
    assert result["runtime_candidate"]["observation_steps"] == 1
    assert result["half_life"]["max"] > result["half_life"]["median"] > result["half_life"]["min"]
    assert result["eligibility_trace_rms"] > 0.0
    assert result["associative_memory_norm"] > 0.0
    assert result["prediction"]["prediction_is_not_truth"] is True
    assert result["truth_authority"] is False


def test_runtime_state_roundtrip_is_separate_from_checkpoint_parameters(tmp_path):
    core = LearnedWGRNNCore(state_dim=32, seed=31, memory_dim=8)
    for step in range(5):
        core.observe(_vector(32, offset=step * 0.2), modality="synthetic", update_state=True)

    runtime = copy.deepcopy(core.get_runtime_state())
    runtime_digest = core.runtime_state_digest()
    parameter_digest = core.parameter_digest()

    core.reset_state()
    assert core.observation_steps == 0
    assert core.runtime_state_digest() != runtime_digest
    assert core.parameter_digest() == parameter_digest

    core.set_runtime_state(runtime)
    assert core.runtime_state_digest() == runtime_digest
    assert core.parameter_digest() == parameter_digest

    checkpoint = core.save_checkpoint(tmp_path / "core")
    assert checkpoint["runtime_state_embedded"] is False
    restored = LearnedWGRNNCore.load_checkpoint(tmp_path / "core")
    assert restored.parameter_digest() == parameter_digest
    assert restored.observation_steps == 0
    assert np.allclose(restored.get_state(), np.zeros(32))
    assert restored.runtime_state_digest() != runtime_digest


def test_multi_horizon_prediction_resolves_bounded_future_errors():
    core = LearnedWGRNNCore(state_dim=32, seed=41, memory_dim=8)
    receipt = {}
    for step in range(17):
        result = core.observe(_vector(32, offset=step * 0.13), modality="synthetic", update_state=True)
        receipt = result["prediction"]

    horizons = [item["horizon"] for item in receipt["resolved"]]
    assert horizons == [1, 2, 4, 8, 16]
    assert receipt["resolved_count"] == 5
    assert 0.0 <= receipt["novelty"] <= 2.0
    assert 0.0 <= receipt["max_error"] <= 2.0
    assert receipt["investigation_signal_only"] is True


def test_witnessed_trace_credit_fails_closed_without_learning_gate_and_updates_candidate_with_gate():
    core = LearnedWGRNNCore(state_dim=32, seed=47, memory_dim=8)
    for step in range(6):
        core.observe(_vector(32, offset=step * 0.17), modality="synthetic", update_state=True)

    before = core.parameter_digest()
    target = _vector(32, offset=1.7)
    with pytest.raises(RuntimeError, match="candidate_training_eligible"):
        core.apply_witnessed_trace_credit(
            teacher_vector=target,
            learning_receipt={"candidate_training_eligible": False, "receipt_digest": "deny"},
        )
    assert core.parameter_digest() == before

    result = core.apply_witnessed_trace_credit(
        teacher_vector=target,
        learning_receipt={"candidate_training_eligible": True, "receipt_digest": "witnessed-learning"},
        learning_rate=0.002,
    )
    assert core.parameter_digest() != before
    assert result["authorized_by_external_learning_gate"] is True
    assert result["structured_trace_approximation"] is True
    assert result["full_rtrl_claim"] is False
    assert result["live_runtime_authority"] is False
    assert result["truth_authority"] is False


def test_decay_eligibility_trace_matches_finite_difference_for_pair_parameter():
    core = LearnedWGRNNCore(
        state_dim=4,
        seed=53,
        min_half_life=3,
        max_half_life=23,
        memory_dim=4,
        temporal_gain=1.0,
        associative_gain=0.0,
    )
    sequence = [
        np.asarray([0.2, -0.3, 0.5, 0.1], dtype=np.float64),
        np.asarray([-0.4, 0.6, 0.2, -0.1], dtype=np.float64),
        np.asarray([0.7, 0.1, -0.2, 0.4], dtype=np.float64),
        np.asarray([0.1, -0.5, 0.3, 0.8], dtype=np.float64),
    ]

    state = np.zeros(4, dtype=np.float64)
    traces = {key: np.zeros(4, dtype=np.float64) for key in ("decay", "phase", "write_scale", "write_bias", "phase_scale", "phase_bias")}
    for x in sequence:
        dynamics = core._temporal_dynamics(x, state)
        traces = core._next_eligibility(
            x=x,
            temporal_state=state,
            dynamics=dynamics,
            eligibility=traces,
        )
        state = np.asarray(dynamics["temporal_next"], dtype=np.float64)

    analytic = traces["decay"][:2].copy()
    original = float(core.decay_logits[0])
    epsilon = 1e-6

    def rollout(value: float) -> np.ndarray:
        core.decay_logits[0] = value
        local = np.zeros(4, dtype=np.float64)
        for x in sequence:
            local = np.asarray(core._temporal_dynamics(x, local)["temporal_next"], dtype=np.float64)
        return local

    plus = rollout(original + epsilon)
    minus = rollout(original - epsilon)
    core.decay_logits[0] = original
    numeric = (plus - minus) / (2.0 * epsilon)

    assert np.linalg.norm(numeric[2:]) < 1e-8
    error = np.linalg.norm(analytic - numeric[:2])
    scale = max(np.linalg.norm(numeric[:2]), 1e-12)
    assert error / scale < 2e-5


def test_candidate_training_keeps_trace_claim_bounded_and_does_not_self_authorize():
    core = LearnedWGRNNCore(state_dim=32, seed=61, memory_dim=8)
    sample = DistillationSample.from_vectors(
        modality="synthetic",
        input_vector=_vector(32, 0.3),
        teacher_vector=_vector(32, 1.1),
        teacher_id="test-observer",
        evidence_weight=0.8,
        provenance_digest="source:test",
    )
    result = core.train_step(sample, learning_rate=0.002)

    assert result["structured_trace_gradient"] is True
    assert result["full_rtrl_claim"] is False
    assert result["promotion_authority"] is False
    assert result["truth_authority"] is False
    assert np.isfinite(result["loss_before"])
    assert np.isfinite(result["loss_after"])
