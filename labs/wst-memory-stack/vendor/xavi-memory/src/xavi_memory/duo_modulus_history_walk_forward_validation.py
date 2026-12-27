from __future__ import annotations

"""Chronological walk-forward validation for DUO modulus-history forecasts.

Each validation position is predicted from only the prefix available before
that position. The actual modulus is revealed only after comparison and may
then participate in the next prefix. Diagnostic evidence only; never authority.
"""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_modulus_history_forecast import modulus_history_forecast

DUO_MODULUS_HISTORY_WALK_FORWARD_VALIDATION_SCHEMA = "xavi-duo-modulus-history-walk-forward-validation/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def modulus_history_walk_forward_validation(
    modulus_history: Sequence[int],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    validation_positions: int = 1,
    max_validation_positions: int = 4096,
    allow_interpolation_only_train: bool = False,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
    max_aggregate_difference_operations: int = 20_000_000,
) -> dict[str, object]:
    if isinstance(modulus_history, (str, bytes)) or not isinstance(modulus_history, Sequence) or len(modulus_history) < 2:
        raise ValueError("modulus history must contain at least two positions for walk-forward validation")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(modulus_history) > position_limit:
        raise ValueError(f"modulus history exceeds maxPositions={position_limit}")
    validation = _pos_int(validation_positions, "validation positions")
    validation_limit = _pos_int(max_validation_positions, "max validation positions")
    if validation > validation_limit:
        raise ValueError(f"validation positions exceed maxValidationPositions={validation_limit}")
    if validation >= len(modulus_history):
        raise ValueError("validation positions must leave at least one initial training position")
    if type(allow_interpolation_only_train) is not bool:
        raise ValueError("allowInterpolationOnlyTrain must be boolean")
    per_fit_limit = _pos_int(max_difference_operations, "max difference operations")
    aggregate_limit = _pos_int(max_aggregate_difference_operations, "max aggregate difference operations")
    history: list[int] = []
    for index, value in enumerate(modulus_history):
        m = _pos_int(value, f"modulus at position {index}")
        if m < min_m or m > max_m:
            raise ValueError(f"modulus at position {index} is outside the requested window")
        history.append(m)

    split_index = len(history) - validation
    aggregate_difference_operations = 0
    steps: list[dict[str, object]] = []
    for step in range(validation):
        absolute_index = split_index + step
        train_history = history[:absolute_index]
        actual_modulus = history[absolute_index]
        forecast = modulus_history_forecast(
            train_history,
            min_modulus=min_m,
            max_modulus=max_m,
            forecast_steps=1,
            max_forecast_steps=1,
            allow_interpolation_only=allow_interpolation_only_train,
            max_positions=position_limit,
            max_difference_operations=per_fit_limit,
        )
        order_descriptor = forecast.get("orderDescriptor")
        proof = order_descriptor.get("proof", {}) if isinstance(order_descriptor, dict) else {}
        operations = int(proof.get("differenceOperations", 0)) if isinstance(proof, dict) else 0
        aggregate_difference_operations += operations
        if aggregate_difference_operations > aggregate_limit:
            raise ValueError(f"walk-forward validation exceeds maxAggregateDifferenceOperations={aggregate_limit}")
        attempted = bool(forecast["forecastAllowed"])
        predicted_modulus = forecast["forecastModuli"][0] if attempted else None  # type: ignore[index]
        match = predicted_modulus == actual_modulus if attempted else None
        validation_status = "blocked" if not attempted else "confirmed" if match else "refuted"
        if not attempted:
            validation_basis = "training-order-not-qualified-for-forecast"
        elif bool(forecast["predictiveOrderValidated"]):
            validation_basis = "exact-one-step-holdout-after-evidence-validated-training-order" if match else "one-step-holdout-mismatch-after-evidence-validated-training-order"
        else:
            validation_basis = "exact-one-step-holdout-after-interpolation-only-opt-in" if match else "one-step-holdout-mismatch-after-interpolation-only-opt-in"
        steps.append({
            "step": step,
            "absoluteIndex": absolute_index,
            "trainingCount": len(train_history),
            "trainingModulusHistory": train_history,
            "actualModulus": actual_modulus,
            "forecastAttempted": attempted,
            "predictedModulus": predicted_modulus,
            "match": match,
            "validationStatus": validation_status,
            "validationBasis": validation_basis,
            "trainingMinimumFiniteDifferenceOrder": forecast["minimumFiniteDifferenceOrder"],
            "trainingMinimumEvidenceValidatedOrder": forecast["minimumEvidenceValidatedOrder"],
            "trainingPredictiveOrderValidated": forecast["predictiveOrderValidated"],
            "trainingInterpolationOnly": forecast["interpolationOnly"],
            "differenceOperations": operations,
            "trainingForecast": forecast,
            "actualRevealedAfterPrediction": True,
        })

    attempted_rows = [row for row in steps if row["forecastAttempted"]]
    blocked_rows = [row for row in steps if not row["forecastAttempted"]]
    match_rows = [row for row in attempted_rows if row["match"]]
    mismatch_rows = [row for row in attempted_rows if not row["match"]]
    qualified_rows = [row for row in attempted_rows if row["trainingPredictiveOrderValidated"]]
    qualified_mismatch_rows = [row for row in qualified_rows if not row["match"]]
    interpolation_rows = [row for row in attempted_rows if not row["trainingPredictiveOrderValidated"]]
    orders = [int(row["trainingMinimumFiniteDifferenceOrder"]) for row in steps]
    order_change_count = sum(1 for i in range(1, len(orders)) if orders[i] != orders[i - 1])
    first_mismatch = mismatch_rows[0] if mismatch_rows else None
    first_blocked = blocked_rows[0] if blocked_rows else None
    first_qualified = next((row for row in steps if row["trainingPredictiveOrderValidated"]), None)
    attempted_count = len(attempted_rows)
    blocked_count = len(blocked_rows)
    match_count = len(match_rows)
    mismatch_count = len(mismatch_rows)
    all_attempted_matched = mismatch_count == 0 if attempted_count else None
    all_positions_forecasted = blocked_count == 0
    exact_walk_forward_validated = all_positions_forecasted and mismatch_count == 0 and attempted_count == validation
    qualified_forecasts_validated = len(qualified_rows) > 0 and len(qualified_mismatch_rows) == 0
    if mismatch_count > 0:
        validation_status = "refuted"
    elif attempted_count == 0:
        validation_status = "blocked"
    elif blocked_count == 0:
        validation_status = "confirmed"
    else:
        validation_status = "partially-confirmed"

    return {
        "schema": DUO_MODULUS_HISTORY_WALK_FORWARD_VALIDATION_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": max_m - min_m + 1},
        "observationCount": len(history),
        "initialTrainingCount": split_index,
        "validationCount": validation,
        "splitIndex": split_index,
        "modulusHistory": history,
        "initialTrainingModulusHistory": history[:split_index],
        "validationModulusHistory": history[split_index:],
        "allowInterpolationOnlyTrain": allow_interpolation_only_train,
        "steps": steps,
        "attemptedCount": attempted_count,
        "blockedCount": blocked_count,
        "matchCount": match_count,
        "mismatchCount": mismatch_count,
        "qualifiedAttemptCount": len(qualified_rows),
        "qualifiedMismatchCount": len(qualified_mismatch_rows),
        "interpolationOptInAttemptCount": len(interpolation_rows),
        "coverage": attempted_count / validation,
        "accuracy": match_count / attempted_count if attempted_count else None,
        "allAttemptedMatched": all_attempted_matched,
        "allPositionsForecasted": all_positions_forecasted,
        "exactWalkForwardValidated": exact_walk_forward_validated,
        "qualifiedForecastsValidated": qualified_forecasts_validated,
        "firstMismatch": first_mismatch,
        "firstBlocked": first_blocked,
        "firstEvidenceValidatedStep": int(first_qualified["step"]) if first_qualified else None,
        "firstEvidenceValidatedAbsoluteIndex": int(first_qualified["absoluteIndex"]) if first_qualified else None,
        "modelOrderTrajectory": orders,
        "predictiveQualificationTrajectory": [bool(row["trainingPredictiveOrderValidated"]) for row in steps],
        "orderChangeCount": order_change_count,
        "aggregateDifferenceOperations": aggregate_difference_operations,
        "validationStatus": validation_status,
        "proof": {
            "method": "chronological-one-step-predict-reveal-refit",
            "initialFittingPositions": [0, split_index - 1],
            "validationPositions": [split_index, len(history) - 1],
            "eachValidationModulusExcludedFromItsOwnFit": True,
            "laterValidationModuliExcludedFromEarlierFits": True,
            "priorActualModulusMayEnterNextFitOnlyAfterComparison": True,
            "exactStepCriterion": "predicted modulus from the prior prefix equals the independently supplied next modulus",
        },
        "evidenceBoundary": {
            "independentlySupportedModulusHistoryRequired": True,
            "chronologicalLeakagePrevented": True,
            "blockedStepsMayBecomeQualifiedAfterLaterActualEvidence": True,
            "mismatchRefutesOnlyTheContinuationLawFromThatPriorPrefix": True,
            "refittingAfterARevealedActualMayProduceADifferentLaterLaw": True,
            "exactWalkForwardHistoryDoesNotProveUnseenFutureBeyondValidation": True,
            "interpretation": "walk-forward validation measures repeated out-of-sample survival under chronological reveal/refit without granting perpetual predictive truth",
        },
        "securityInterpretation": "none-chronological-schedule-validation-only",
        "authority": False,
    }
