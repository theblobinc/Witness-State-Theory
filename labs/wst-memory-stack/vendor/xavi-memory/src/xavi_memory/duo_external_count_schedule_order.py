from __future__ import annotations

"""Evidence-bound finite-difference schedule order for DUO-Math Numerals v0.1.

Visible tokens alone cannot identify nonzero schedule order. This module accepts
independent external counts, requires every token/count pair to resolve one
unique modulus, then delegates the exact minimum cyclic finite-difference proof
to the shared independently-supported modulus-history primitive.
"""

from collections.abc import Mapping, Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD, resolve_modulus_for_count
from .duo_modulus_history_schedule_order import modulus_history_schedule_order

DUO_EXTERNAL_COUNT_SCHEDULE_ORDER_SCHEMA_VERSION = "xavi-duo-external-count-schedule-order/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def external_count_schedule_order(
    observations: Sequence[Mapping[str, object]],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
) -> dict[str, object]:
    if isinstance(observations, (str, bytes)) or not isinstance(observations, Sequence) or len(observations) == 0:
        raise ValueError("observations must be a nonempty sequence")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(observations) > position_limit:
        raise ValueError(f"observation sequence exceeds maxPositions={position_limit}")
    operation_limit = _pos_int(max_difference_operations, "max difference operations")
    n = len(observations)
    worst_case_operations = n * (n - 1) // 2
    if worst_case_operations > operation_limit:
        raise ValueError(
            f"finite-difference order proof requires up to {worst_case_operations} differences, "
            f"exceeding maxDifferenceOperations={operation_limit}"
        )

    constraints: list[dict[str, object]] = []
    history: list[int] = []
    for index, row in enumerate(observations):
        if not isinstance(row, Mapping):
            raise ValueError(f"observation {index} must be a mapping")
        external_count = row.get("external_count") if "external_count" in row else row.get("externalCount")
        resolution = resolve_modulus_for_count(
            row.get("token"),  # type: ignore[arg-type]
            external_count,  # type: ignore[arg-type]
            min_modulus=min_m,
            max_modulus=max_m,
        )
        if resolution["solutionKind"] != "unique" or resolution["uniqueModulus"] is None:
            raise ValueError(
                f"observation {index} does not uniquely resolve a modulus in the requested window: "
                f"{resolution['solutionKind']}"
            )
        modulus = int(resolution["uniqueModulus"])
        history.append(modulus)
        constraints.append(
            {
                "index": index,
                "token": resolution["coreToken"],
                "externalCount": resolution["externalCount"],
                "uniqueModulus": modulus,
                "resolutionKind": resolution["solutionKind"],
                "resolutionSchema": resolution["schema"],
            }
        )

    order_proof = modulus_history_schedule_order(
        history,
        min_modulus=min_m,
        max_modulus=max_m,
        max_positions=position_limit,
        max_difference_operations=operation_limit,
    )
    minimum_order = int(order_proof["minimumFiniteDifferenceOrder"])

    return {
        "schema": DUO_EXTERNAL_COUNT_SCHEDULE_ORDER_SCHEMA_VERSION,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "modulusWindow": order_proof["modulusWindow"],
        "observationCount": n,
        "constraints": constraints,
        "resolvedModulusHistory": history,
        "initialResidues": order_proof["initialResidues"],
        "minimumFiniteDifferenceOrder": minimum_order,
        "constantDifferenceResidue": order_proof["constantDifferenceResidue"],
        "orderZeroExcludedByExternalEvidence": minimum_order > 0,
        "nonzeroScheduleOrderIdentified": minimum_order > 0,
        "differenceLevelSummaries": order_proof["differenceLevelSummaries"],
        "proof": {
            "method": "modular-forward-differences-of-uniquely-resolved-modulus-history",
            "minimumCriterion": "first forward-difference level whose residues are all equal",
            "lowerOrderRejection": "every lower difference level has at least two distinct residues",
            "maximumPossibleOrder": n - 1,
            "divisionRequired": False,
            "primeWindowWidthRequired": False,
            "differenceOperations": order_proof["proof"]["differenceOperations"],  # type: ignore[index]
            "maximumDifferenceOperations": worst_case_operations,
        },
        "evidenceBoundary": {
            "tokensAloneSufficient": False,
            "independentExternalCountsRequired": True,
            "everyObservationMustResolveUniqueModulus": True,
            "interpretation": "minimum order is identified only relative to the supplied independently-supported token/count observations and modulus window",
        },
        "securityInterpretation": "none-evidence-bound-schedule-inference-only",
        "authority": False,
    }
