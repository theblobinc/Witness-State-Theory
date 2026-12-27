from xavi_memory.duo_modulus_history_walk_forward_validation import (
    DUO_MODULUS_HISTORY_WALK_FORWARD_VALIDATION_SCHEMA,
    modulus_history_walk_forward_validation,
)


def test_walk_forward_linear_and_quadratic_confirmed():
    linear = modulus_history_walk_forward_validation([3, 5, 7, 9, 1, 3], max_modulus=10, validation_positions=3)
    assert linear["schema"] == DUO_MODULUS_HISTORY_WALK_FORWARD_VALIDATION_SCHEMA
    assert linear["validationStatus"] == "confirmed"
    assert [row["predictedModulus"] for row in linear["steps"]] == [9, 1, 3]
    assert linear["exactWalkForwardValidated"] is True
    quadratic = modulus_history_walk_forward_validation([2, 3, 6, 11, 7, 5, 5], min_modulus=2, max_modulus=12, validation_positions=3)
    assert [row["predictedModulus"] for row in quadratic["steps"]] == [7, 5, 5]
    assert quadratic["validationStatus"] == "confirmed"


def test_walk_forward_blocked_then_qualified_and_opt_in_refutation():
    gated = modulus_history_walk_forward_validation([3, 5, 7, 9], max_modulus=10, validation_positions=2)
    assert gated["validationStatus"] == "partially-confirmed"
    assert gated["blockedCount"] == 1
    assert gated["firstEvidenceValidatedStep"] == 1
    confirmed = modulus_history_walk_forward_validation([3, 5, 7, 9], max_modulus=10, validation_positions=2, allow_interpolation_only_train=True)
    assert confirmed["exactWalkForwardValidated"] is True
    refuted = modulus_history_walk_forward_validation([3, 5, 8], max_modulus=10, validation_positions=1, allow_interpolation_only_train=True)
    assert refuted["validationStatus"] == "refuted"
    assert refuted["firstMismatch"]["predictedModulus"] == 7
    assert refuted["firstMismatch"]["actualModulus"] == 8
