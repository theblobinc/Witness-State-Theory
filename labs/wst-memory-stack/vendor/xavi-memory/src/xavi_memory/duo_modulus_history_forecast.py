from __future__ import annotations

"""Conditional forecast extension for independently supported DUO modulus histories."""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_modulus_history_schedule_order import modulus_history_schedule_order

DUO_MODULUS_HISTORY_FORECAST_SCHEMA = "xavi-duo-modulus-history-forecast/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _levels(history: list[int], min_modulus: int, width: int, order: int) -> list[list[int]]:
    levels = [[(m - min_modulus) % width for m in history]]
    while len(levels) <= order:
        prev = levels[-1]
        levels.append([(prev[i + 1] - prev[i]) % width for i in range(len(prev) - 1)])
    return levels


def modulus_history_forecast(
    modulus_history: Sequence[int],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    forecast_steps: int = 1,
    max_forecast_steps: int = 4096,
    allow_interpolation_only: bool = False,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
) -> dict[str, object]:
    steps = _pos_int(forecast_steps, "forecast steps")
    step_limit = _pos_int(max_forecast_steps, "max forecast steps")
    if steps > step_limit:
        raise ValueError(f"forecast steps exceed maxForecastSteps={step_limit}")
    if type(allow_interpolation_only) is not bool:
        raise ValueError("allowInterpolationOnly must be boolean")
    order_descriptor = modulus_history_schedule_order(
        modulus_history,
        min_modulus=min_modulus,
        max_modulus=max_modulus,
        max_positions=max_positions,
        max_difference_operations=max_difference_operations,
    )
    min_m = int(order_descriptor["modulusWindow"]["minModulus"])  # type: ignore[index]
    width = int(order_descriptor["modulusWindow"]["width"])  # type: ignore[index]
    history = list(order_descriptor["modulusHistory"])  # type: ignore[arg-type]
    order = int(order_descriptor["minimumFiniteDifferenceOrder"])
    validated = bool(order_descriptor["predictiveOrderValidated"])
    allowed = validated or allow_interpolation_only
    forecast_moduli: list[int] = []
    initial_edge: list[int] | None = None
    final_edge: list[int] | None = None
    if allowed:
        levels = _levels(history, min_m, width, order)
        edge = [level[-1] for level in levels]
        initial_edge = list(edge)
        for _ in range(steps):
            for j in range(order - 1, -1, -1):
                edge[j] = (edge[j] + edge[j + 1]) % width
            forecast_moduli.append(min_m + edge[0])
        final_edge = list(edge)
    basis = (
        "evidence-validated-constant-difference-continuation"
        if validated
        else "explicit-interpolation-only-continuation-assumption"
        if allow_interpolation_only
        else "blocked-interpolation-only"
    )
    return {
        "schema": DUO_MODULUS_HISTORY_FORECAST_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "modulusWindow": order_descriptor["modulusWindow"],
        "observedCount": len(history),
        "observedModulusHistory": history,
        "forecastStepsRequested": steps,
        "minimumFiniteDifferenceOrder": order,
        "minimumEvidenceValidatedOrder": order_descriptor["minimumEvidenceValidatedOrder"],
        "predictiveOrderValidated": validated,
        "interpolationOnly": order_descriptor["interpolationOnly"],
        "forecastAllowed": allowed,
        "forecastStatus": "forecasted" if allowed else "blocked-unvalidated-order",
        "forecastBasis": basis,
        "continuationAssumptionRequired": True,
        "continuationAssumption": {
            "law": "minimum finite-difference order persists into unseen positions",
            "evidence": "redundantly-observed-constant-difference" if validated else "interpolation-only-no-redundant-constancy-check",
            "interpolationOnlyOptIn": bool(allow_interpolation_only and not validated),
        },
        "initialRightEdgeDifferenceResidues": initial_edge,
        "finalRightEdgeDifferenceResidues": final_edge,
        "forecastModuli": forecast_moduli,
        "extendedModulusHistory": history + forecast_moduli if allowed else list(history),
        "orderDescriptor": order_descriptor,
        "proof": {
            "method": "right-edge-modular-forward-difference-continuation",
            "recurrence": "for j=k-1..0: edge[j] <- edge[j] + edge[j+1] mod W",
            "order": order,
            "divisionRequired": False,
            "primeWindowWidthRequired": False,
            "unseenContinuationIsAssumption": True,
        },
        "evidenceBoundary": {
            "independentlySupportedModulusHistoryRequired": True,
            "interpolationOnlyBlockedByDefault": True,
            "validatedConstancyStillDoesNotProveFuture": True,
            "interpretation": "forecast is conditional on persistence of the finite-difference law; redundant observed constancy strengthens but does not authorize the continuation assumption",
        },
        "securityInterpretation": "none-conditional-schedule-forecast-only",
        "authority": False,
    }
