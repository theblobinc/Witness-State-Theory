from __future__ import annotations

"""Rolling-origin out-of-sample validation for DUO modulus-history forecasts."""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_modulus_history_forecast_validation import modulus_history_forecast_validation

DUO_MODULUS_HISTORY_ROLLING_FORECAST_VALIDATION_SCHEMA = "xavi-duo-modulus-history-rolling-forecast-validation/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991

def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value

def modulus_history_rolling_forecast_validation(
    modulus_history: Sequence[int], *, min_modulus: int = 1, max_modulus: int,
    min_train_positions: int = 1, max_positions: int = 4096,
    allow_interpolation_only_train: bool = False, max_difference_operations: int = 10_000_000,
    max_aggregate_difference_operations: int = 20_000_000,
) -> dict[str, object]:
    if isinstance(modulus_history, (str, bytes)) or not isinstance(modulus_history, Sequence) or len(modulus_history) < 2:
        raise ValueError("modulus history must contain at least two positions for rolling validation")
    min_m = _pos_int(min_modulus, "min modulus"); max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m: raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(modulus_history) > position_limit: raise ValueError(f"modulus history exceeds maxPositions={position_limit}")
    min_train = _pos_int(min_train_positions, "min train positions")
    if min_train >= len(modulus_history): raise ValueError("min train positions must leave at least one rolling target")
    if type(allow_interpolation_only_train) is not bool: raise ValueError("allowInterpolationOnlyTrain must be boolean")
    aggregate_limit = _pos_int(max_aggregate_difference_operations, "max aggregate difference operations")
    aggregate_difference_operations = 0
    history = []
    for index, value in enumerate(modulus_history):
        m = _pos_int(value, f"modulus at position {index}")
        if m < min_m or m > max_m: raise ValueError(f"modulus at position {index} is outside the requested window")
        history.append(m)
    origins = []
    for training_count in range(min_train, len(history)):
        validation = modulus_history_forecast_validation(
            history[:training_count + 1], min_modulus=min_m, max_modulus=max_m,
            holdout_positions=1, max_holdout_positions=1,
            allow_interpolation_only_train=allow_interpolation_only_train,
            max_positions=position_limit, max_difference_operations=max_difference_operations,
        )
        forecast = validation["trainingForecast"]; comparisons = validation["comparisons"]
        difference_operations = int((((forecast.get("orderDescriptor") or {}).get("proof") or {}).get("differenceOperations") or 0))
        aggregate_difference_operations += difference_operations
        if aggregate_difference_operations > aggregate_limit:
            raise ValueError(f"rolling validation exceeds maxAggregateDifferenceOperations={aggregate_limit}")
        comparison = comparisons[0] if comparisons else None
        origins.append({
            "originOrdinal": len(origins) + 1, "trainingCount": training_count,
            "originIndex": training_count - 1, "targetIndex": training_count,
            "trainingModulusHistory": history[:training_count], "actualModulus": history[training_count],
            "predictedModulus": comparison["predictedModulus"] if comparison else None,
            "match": comparison["match"] if comparison else None,
            "validationStatus": validation["validationStatus"], "forecastAttempted": validation["forecastAttempted"],
            "predictiveOrderValidated": forecast["predictiveOrderValidated"], "interpolationOnly": forecast["interpolationOnly"],
            "minimumFiniteDifferenceOrder": forecast["minimumFiniteDifferenceOrder"],
            "minimumEvidenceValidatedOrder": forecast["minimumEvidenceValidatedOrder"], "forecastBasis": forecast["forecastBasis"],
            "differenceOperations": difference_operations, "validation": validation,
        })
    attempted_count = sum(bool(row["forecastAttempted"]) for row in origins)
    confirmed_count = sum(row["validationStatus"] == "confirmed" for row in origins)
    refuted_count = sum(row["validationStatus"] == "refuted" for row in origins)
    blocked_count = sum(row["validationStatus"] == "blocked" for row in origins)
    qualified_count = sum(bool(row["predictiveOrderValidated"]) for row in origins)
    interpolation_count = sum(bool(row["interpolationOnly"]) for row in origins)
    first_attempted = next((row for row in origins if row["forecastAttempted"]), None)
    first_qualified = next((row for row in origins if row["predictiveOrderValidated"]), None)
    first_refuted = next((row for row in origins if row["validationStatus"] == "refuted"), None)
    longest = current = 0
    for row in origins:
        if row["validationStatus"] == "confirmed": current += 1; longest = max(longest, current)
        else: current = 0
    status = "no-forecast-attempts" if attempted_count == 0 else "contains-refutation" if refuted_count else "all-attempted-confirmed"
    return {
        "schema": DUO_MODULUS_HISTORY_ROLLING_FORECAST_VALIDATION_SCHEMA, "standard": DUO_NUMERAL_STANDARD, "profile": DUO_MATH_PROFILE,
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": max_m - min_m + 1},
        "observationCount": len(history), "modulusHistory": history, "minTrainPositions": min_train,
        "allowInterpolationOnlyTrain": allow_interpolation_only_train, "originCount": len(origins),
        "attemptedCount": attempted_count, "confirmedCount": confirmed_count, "refutedCount": refuted_count,
        "blockedCount": blocked_count, "evidenceQualifiedOriginCount": qualified_count, "interpolationOnlyOriginCount": interpolation_count,
        "aggregateDifferenceOperations": aggregate_difference_operations, "maxAggregateDifferenceOperations": aggregate_limit,
        "firstAttemptedTargetIndex": first_attempted["targetIndex"] if first_attempted else None,
        "firstEvidenceQualifiedTargetIndex": first_qualified["targetIndex"] if first_qualified else None,
        "firstRefutedTargetIndex": first_refuted["targetIndex"] if first_refuted else None,
        "longestConsecutiveConfirmedOrigins": longest, "trailingConsecutiveConfirmedOrigins": current,
        "outOfSampleRefutationObserved": refuted_count > 0,
        "allAttemptedOriginsConfirmed": attempted_count > 0 and refuted_count == 0,
        "rollingEvidenceStatus": status, "origins": origins,
        "evidenceBoundary": {
            "eachTargetExcludedFromItsOwnFit": True, "aggregateWorkFenced": True, "rollingOriginsStatisticallyIndependent": False,
            "laterConfirmationErasesEarlierRefutation": False,
            "interpretation": "rolling confirmation measures repeated one-step survival of the fitted continuation law on this observed history; it does not prove unobserved future positions",
        },
        "securityInterpretation": "none-rolling-out-of-sample-validation-only", "authority": False,
    }
