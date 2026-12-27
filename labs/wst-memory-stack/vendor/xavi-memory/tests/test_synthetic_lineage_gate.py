from xavi_memory.synthetic_lineage import assess_synthetic_lineage
from xavi_memory.witness_gate import WitnessGate


def complete_lineage(family="qwen2.5"):
    return {
        "synthetic": True,
        "generator_model_id": "teacher-1",
        "generator_checkpoint_digest": "sha256:teacher",
        "generator_architecture_family": family,
        "adapter_digests": ["sha256:adapter"],
        "generation_parameters_digest": "shake256:params",
        "prompt_policy_digest": "shake256:policy",
        "route_history_digest": "shake256:route",
        "source_object_ids": ["semantic:source"],
        "witness_ids": ["witness:1"],
    }


def base_gate(**kwargs):
    gate = WitnessGate(expected_state_dim=256)
    return gate.learning_candidate(
        outcome_witnessed=True,
        temporal_credit_available=True,
        dependency_credit_available=True,
        validation_passed=True,
        **kwargs,
    )


def test_non_synthetic_learning_behavior_remains_eligible():
    result = base_gate()
    assert result["candidate_training_eligible"] is True
    assert result["synthetic_lineage_gate"]["latent_contamination_risk"] == "none"


def test_same_architecture_synthetic_data_requires_independent_validation():
    result = base_gate(
        synthetic_lineage=complete_lineage("qwen2.5"),
        learner_architecture_family="qwen2.5",
    )
    assert result["candidate_training_eligible"] is False
    assert result["synthetic_lineage_gate"]["latent_contamination_risk"] == "high"
    assert result["requirements"]["synthetic_lineage_safe"] is False


def test_same_architecture_synthetic_data_can_pass_with_independent_validation():
    result = base_gate(
        synthetic_lineage=complete_lineage("qwen2.5"),
        learner_architecture_family="qwen2.5",
        independent_architecture_validation=True,
    )
    assert result["candidate_training_eligible"] is True
    assert result["synthetic_lineage_gate"]["independent_architecture_validation"] is True


def test_cross_architecture_complete_lineage_is_medium_risk_not_blocked_by_similarity():
    result = base_gate(
        synthetic_lineage=complete_lineage("qwen2.5"),
        learner_architecture_family="rwkv",
    )
    assert result["candidate_training_eligible"] is True
    assert result["synthetic_lineage_gate"]["latent_contamination_risk"] == "medium"


def test_incomplete_synthetic_lineage_is_not_training_eligible():
    result = base_gate(
        synthetic_lineage={"synthetic": True, "generator_model_id": "teacher-1"},
        learner_architecture_family="qwen2.5",
        independent_architecture_validation=True,
    )
    assert result["candidate_training_eligible"] is False
    assert result["synthetic_lineage_gate"]["lineage_complete"] is False
