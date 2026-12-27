from __future__ import annotations

"""Minimum cyclic finite-difference order of an independently supported DUO modulus history.

This layer intentionally does not infer modulus values from notation.  It accepts
an already-supported modulus history in one declared bounded window and proves
its minimum finite-difference order in Z_W.  It is diagnostic only and never
confers witness authority on the supplied history.
"""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD

DUO_MODULUS_HISTORY_SCHEDULE_ORDER_SCHEMA = "xavi-duo-modulus-history-schedule-order/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _positive_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def modulus_history_schedule_order(
    modulus_history: Sequence[int],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
) -> dict[str, object]:
    if isinstance(modulus_history, (str, bytes)) or not isinstance(modulus_history, Sequence) or len(modulus_history) == 0:
        raise ValueError("modulus history must be a nonempty sequence")
    min_m = _positive_int(min_modulus, "min modulus")
    max_m = _positive_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _positive_int(max_positions, "max positions")
    if len(modulus_history) > position_limit:
        raise ValueError(f"modulus history exceeds maxPositions={position_limit}")
    operation_limit = _positive_int(max_difference_operations, "max difference operations")
    n = len(modulus_history)
    worst_case_operations = n * (n - 1) // 2
    if worst_case_operations > operation_limit:
        raise ValueError(
            f"finite-difference order proof requires up to {worst_case_operations} differences, "
            f"exceeding maxDifferenceOperations={operation_limit}"
        )

    history: list[int] = []
    for index, value in enumerate(modulus_history):
        modulus = _positive_int(value, f"modulus at position {index}")
        if modulus < min_m or modulus > max_m:
            raise ValueError(f"modulus at position {index} is outside the requested window")
        history.append(modulus)

    width = max_m - min_m + 1
    initial_residues = [(modulus - min_m) % width for modulus in history]
    level = list(initial_residues)
    summaries: list[dict[str, object]] = []
    operations = 0
    order = 0
    while True:
        distinct = set(level)
        constant = len(distinct) == 1
        summaries.append(
            {
                "order": order,
                "length": len(level),
                "constant": constant,
                "distinctResidueCount": len(distinct),
                "firstResidue": level[0],
                "lastResidue": level[-1],
            }
        )
        if constant:
            minimum_order = order
            constant_residue = level[0]
            break
        level = [(level[i + 1] - level[i]) % width for i in range(len(level) - 1)]
        operations += len(level)
        order += 1

    return {
        "schema": DUO_MODULUS_HISTORY_SCHEDULE_ORDER_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "inputKind": "independently-supported-modulus-history",
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": width},
        "positionCount": n,
        "modulusHistory": history,
        "initialResidues": initial_residues,
        "minimumFiniteDifferenceOrder": minimum_order,
        "constantDifferenceResidue": constant_residue,
        "constantDifferenceSampleCount": len(level),
        "redundantConstancyChecks": max(0, len(level) - 1),
        "minimumEvidenceValidatedOrder": minimum_order if len(level) >= 2 else None,
        "predictiveOrderValidated": len(level) >= 2,
        "interpolationOnly": len(level) < 2,
        "uniqueInterpolationKeyAvailable": True,
        "orderZeroExcludedByHistory": minimum_order > 0,
        "nonzeroScheduleOrderIdentified": minimum_order > 0,
        "differenceLevelSummaries": summaries,
        "proof": {
            "method": "modular-forward-differences-of-supported-modulus-history",
            "minimumCriterion": "first forward-difference level whose residues are all equal",
            "lowerOrderRejection": "every lower difference level has at least two distinct residues",
            "predictiveValidationCriterion": "the first constant difference level contains at least two observed residues",
            "interpolationBoundary": "a one-element terminal difference level determines an interpolation key but does not empirically validate persistence into an unseen position",
            "maximumPossibleOrder": n - 1,
            "divisionRequired": False,
            "primeWindowWidthRequired": False,
            "differenceOperations": operations,
            "maximumDifferenceOperations": worst_case_operations,
        },
        "evidenceBoundary": {
            "tokensRequired": False,
            "externalCountsRequired": False,
            "independentlySupportedModulusHistoryRequired": True,
            "inputAuthorityInherited": False,
            "predictionRequiresModelAssumption": len(level) < 2,
            "interpretation": "the order proof is conditional on the supplied modulus history and window; predictive validation additionally requires at least one redundant constancy check",
        },
        "securityInterpretation": "none-evidence-bound-modulus-history-order-only",
        "authority": False,
    }
