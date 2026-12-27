from __future__ import annotations

"""Out-of-sample holdout validation for DUO modulus-history forecasts."""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_modulus_history_forecast import modulus_history_forecast

DUO_MODULUS_HISTORY_FORECAST_VALIDATION_SCHEMA = "xavi-duo-modulus-history-forecast-validation/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def modulus_history_forecast_validation(
    modulus_history: Sequence[int],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    holdout_positions: int = 1,
    max_holdout_positions: int = 4096,
    allow_interpolation_only_train: bool = False,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
) -> dict[str, object]:
    if isinstance(modulus_history, (str, bytes)) or not isinstance(modulus_history, Sequence) or len(modulus_history) < 2:
        raise ValueError("modulus history must contain at least two positions for holdout validation")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(modulus_history) > position_limit:
        raise ValueError(f"modulus history exceeds maxPositions={position_limit}")
    holdout = _pos_int(holdout_positions, "holdout positions")
    holdout_limit = _pos_int(max_holdout_positions, "max holdout positions")
    if holdout > holdout_limit:
        raise ValueError(f"holdout positions exceed maxHoldoutPositions={holdout_limit}")
    if holdout >= len(modulus_history):
        raise ValueError("holdout positions must leave at least one training position")
    if type(allow_interpolation_only_train) is not bool:
        raise ValueError("allowInterpolationOnlyTrain must be boolean")
    history: list[int] = []
    for index,value in enumerate(modulus_history):
        modulus = _pos_int(value, f"modulus at position {index}")
        if modulus < min_m or modulus > max_m:
            raise ValueError(f"modulus at position {index} is outside the requested window")
        history.append(modulus)
    split_index = len(history) - holdout
    train_history = history[:split_index]
    holdout_history = history[split_index:]
    forecast = modulus_history_forecast(
        train_history,
        min_modulus=min_m,max_modulus=max_m,forecast_steps=holdout,
        allow_interpolation_only=allow_interpolation_only_train,
        max_forecast_steps=holdout_limit,max_positions=position_limit,max_difference_operations=max_difference_operations,
    )
    attempted = bool(forecast["forecastAllowed"])
    comparisons: list[dict[str, object]] = []
    if attempted:
        predicted = list(forecast["forecastModuli"])  # type: ignore[arg-type]
        for index,actual in enumerate(holdout_history):
            comparisons.append({"index":index,"absoluteIndex":split_index+index,"predictedModulus":predicted[index],"actualModulus":actual,"match":predicted[index]==actual})
    match_count = sum(1 for row in comparisons if row["match"])
    mismatch_count = len(comparisons)-match_count
    exact_match: bool | None = mismatch_count == 0 if attempted else None
    first_mismatch = next((row for row in comparisons if not row["match"]),None)
    out_of_sample_validated = attempted and exact_match is True
    out_of_sample_refuted = attempted and exact_match is False
    if not attempted:
        validation_status="blocked"; validation_basis="training-order-not-qualified-for-forecast"
    elif out_of_sample_validated:
        validation_status="confirmed"
        validation_basis="exact-holdout-after-evidence-validated-training-order" if forecast["predictiveOrderValidated"] else "exact-holdout-after-interpolation-only-opt-in"
    else:
        validation_status="refuted"
        validation_basis="holdout-mismatch-after-evidence-validated-training-order" if forecast["predictiveOrderValidated"] else "holdout-mismatch-after-interpolation-only-opt-in"
    return {
        "schema":DUO_MODULUS_HISTORY_FORECAST_VALIDATION_SCHEMA,
        "standard":DUO_NUMERAL_STANDARD,
        "profile":DUO_MATH_PROFILE,
        "modulusWindow":{"minModulus":min_m,"maxModulus":max_m,"width":max_m-min_m+1},
        "observationCount":len(history),"trainingCount":len(train_history),"holdoutCount":len(holdout_history),"splitIndex":split_index,
        "modulusHistory":history,"trainingModulusHistory":train_history,"holdoutModulusHistory":holdout_history,
        "allowInterpolationOnlyTrain":allow_interpolation_only_train,
        "trainingForecast":forecast,"forecastAttempted":attempted,
        "predictedHoldoutModuli":list(forecast["forecastModuli"]) if attempted else [],
        "comparisons":comparisons,"matchCount":match_count,"mismatchCount":mismatch_count,
        "accuracy":match_count/holdout if attempted else None,"exactMatch":exact_match,"firstMismatch":first_mismatch,
        "outOfSampleValidated":out_of_sample_validated,"outOfSampleRefuted":out_of_sample_refuted,
        "validationStatus":validation_status,"validationBasis":validation_basis,
        "holdoutLeakagePrevented":True,"futureBeyondHoldoutStillAssumption":True,
        "proof":{"method":"prefix-fit-then-held-out-suffix-comparison","fittingPositions":[0,split_index-1],"heldOutPositions":[split_index,len(history)-1],"holdoutUsedForOrderFit":False,"exactValidationCriterion":"every forecasted held-out modulus equals the independently supplied held-out modulus"},
        "evidenceBoundary":{"independentlySupportedModulusHistoryRequired":True,"holdoutConfirmsOnlyObservedHeldOutPositions":True,"holdoutMismatchRefutesThisContinuationFromThisTrainingPrefix":True,"exactHoldoutDoesNotProveUnseenFutureBeyondHoldout":True,"interpretation":"holdout validation tests a continuation law out of sample without granting authority or perpetual predictive truth"},
        "securityInterpretation":"none-out-of-sample-schedule-validation-only","authority":False,
    }
