import pytest
from xavi_memory.duo_modulus_history_walk_forward_validation import modulus_history_walk_forward_validation
from xavi_memory.duo_modulus_history_rolling_forecast_validation import (
    DUO_MODULUS_HISTORY_ROLLING_FORECAST_VALIDATION_SCHEMA,
    modulus_history_rolling_forecast_validation,
)


def test_repeated_constant_confirmations_without_leakage():
    r = modulus_history_rolling_forecast_validation([5, 5, 5, 5, 5], max_modulus=10)
    assert r["schema"] == DUO_MODULUS_HISTORY_ROLLING_FORECAST_VALIDATION_SCHEMA
    assert r["originCount"] == 4
    assert r["blockedCount"] == 1
    assert r["confirmedCount"] == 3
    assert r["refutedCount"] == 0
    assert r["firstEvidenceQualifiedTargetIndex"] == 2
    assert r["longestConsecutiveConfirmedOrigins"] == 3
    assert r["trailingConsecutiveConfirmedOrigins"] == 3
    assert r["authority"] is False


def test_later_refutation_is_retained():
    r = modulus_history_rolling_forecast_validation([3, 5, 7, 8, 9], max_modulus=10)
    assert r["refutedCount"] >= 1
    assert r["outOfSampleRefutationObserved"] is True
    assert r["rollingEvidenceStatus"] == "contains-refutation"
    assert r["firstRefutedTargetIndex"] is not None
    assert r["evidenceBoundary"]["laterConfirmationErasesEarlierRefutation"] is False


def test_interpolation_opt_in_is_explicit():
    blocked = modulus_history_rolling_forecast_validation([3, 5, 7, 9], max_modulus=10)
    opted = modulus_history_rolling_forecast_validation([3, 5, 7, 9], max_modulus=10, allow_interpolation_only_train=True)
    assert blocked["blockedCount"] > 0
    assert opted["attemptedCount"] == opted["originCount"]
    assert opted["allowInterpolationOnlyTrain"] is True


def test_invalid_inputs_fail_closed():
    with pytest.raises(ValueError, match="at least two"):
        modulus_history_rolling_forecast_validation([5], max_modulus=10)
    with pytest.raises(ValueError, match="leave at least one"):
        modulus_history_rolling_forecast_validation([5, 5], max_modulus=10, min_train_positions=2)
    with pytest.raises(ValueError, match="outside"):
        modulus_history_rolling_forecast_validation([5, 11], max_modulus=10)



def test_rolling_reduces_to_walk_forward_steps():
    for allow in (False, True):
        for history in ([5, 5, 5, 5, 5], [3, 5, 7, 9], [3, 5, 7, 8, 9], [2, 3, 6, 11, 7, 5]):
            rolling = modulus_history_rolling_forecast_validation(history, max_modulus=12, min_train_positions=1, allow_interpolation_only_train=allow)
            walk = modulus_history_walk_forward_validation(history, max_modulus=12, validation_positions=len(history)-1, allow_interpolation_only_train=allow)
            assert len(rolling["origins"]) == len(walk["steps"])
            for a, b in zip(rolling["origins"], walk["steps"]):
                assert a["trainingCount"] == b["trainingCount"]
                assert a["targetIndex"] == b["absoluteIndex"]
                assert a["forecastAttempted"] == b["forecastAttempted"]
                assert a["predictedModulus"] == b["predictedModulus"]
                assert a["match"] == b["match"]
                assert a["validationStatus"] == b["validationStatus"]
                assert a["predictiveOrderValidated"] == b["trainingPredictiveOrderValidated"]
                assert a["interpolationOnly"] == b["trainingInterpolationOnly"]
                assert a["differenceOperations"] == b["differenceOperations"]
            assert rolling["aggregateDifferenceOperations"] == walk["aggregateDifferenceOperations"]


def test_aggregate_work_budget_fails_closed():
    with pytest.raises(ValueError, match="maxAggregateDifferenceOperations=1"):
        modulus_history_rolling_forecast_validation([3, 5, 7, 9], max_modulus=10, max_aggregate_difference_operations=1)
