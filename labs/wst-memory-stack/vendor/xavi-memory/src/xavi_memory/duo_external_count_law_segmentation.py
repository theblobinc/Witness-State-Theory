from __future__ import annotations

"""External-count evidence adapter for DUO break-reanchored local law segmentation."""

from collections.abc import Mapping, Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_external_count_schedule_order import (
    DUO_EXTERNAL_COUNT_SCHEDULE_ORDER_SCHEMA_VERSION,
    external_count_schedule_order,
)
from .duo_modulus_history_law_segmentation import (
    DUO_MODULUS_HISTORY_LAW_SEGMENTATION_SCHEMA,
    modulus_history_law_segmentation,
)

DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SCHEMA = "xavi-duo-external-count-law-segmentation/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def external_count_law_segmentation(
    observations: Sequence[Mapping[str, object]],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    min_validated_transitions: int = 1,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
    max_stability_aggregate_difference_operations: int = 20_000_000,
    max_monitor_difference_operations: int = 50_000_000,
    max_segmentation_difference_operations: int = 100_000_000,
) -> dict[str, object]:
    if isinstance(observations, (str, bytes)) or not isinstance(observations, Sequence) or len(observations) < 2:
        raise ValueError("observations must contain at least two token/count rows for law segmentation")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    required_transitions = _pos_int(min_validated_transitions, "min validated transitions")
    position_limit = _pos_int(max_positions, "max positions")
    per_fit_limit = _pos_int(max_difference_operations, "max difference operations")
    stability_aggregate_limit = _pos_int(
        max_stability_aggregate_difference_operations, "max stability aggregate difference operations"
    )
    monitor_limit = _pos_int(max_monitor_difference_operations, "max monitor difference operations")
    segmentation_limit = _pos_int(max_segmentation_difference_operations, "max segmentation difference operations")

    resolution = external_count_schedule_order(
        observations,
        min_modulus=min_m,
        max_modulus=max_m,
        max_positions=position_limit,
        max_difference_operations=per_fit_limit,
    )
    history = [int(value) for value in resolution["resolvedModulusHistory"]]  # type: ignore[index]
    segmentation = modulus_history_law_segmentation(
        history,
        min_modulus=min_m,
        max_modulus=max_m,
        min_validated_transitions=required_transitions,
        max_positions=position_limit,
        max_difference_operations=per_fit_limit,
        max_stability_aggregate_difference_operations=stability_aggregate_limit,
        max_monitor_difference_operations=monitor_limit,
        max_segmentation_difference_operations=segmentation_limit,
    )

    return {
        "schema": DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "externalCountResolutionSchema": DUO_EXTERNAL_COUNT_SCHEDULE_ORDER_SCHEMA_VERSION,
        "lawSegmentationSchema": DUO_MODULUS_HISTORY_LAW_SEGMENTATION_SCHEMA,
        "modulusWindow": segmentation["modulusWindow"],
        "observationCount": len(observations),
        "constraints": resolution["constraints"],
        "resolvedModulusHistory": history,
        "resolutionDescriptor": resolution,
        "lawSegmentation": segmentation,
        "segmentCount": segmentation["segmentCount"],
        "changePointCount": segmentation["changePointCount"],
        "locallyStabilizedReplacementCount": segmentation["locallyStabilizedReplacementCount"],
        "segments": segmentation["segments"],
        "changePoints": segmentation["changePoints"],
        "unresolvedTail": segmentation["unresolvedTail"],
        "persistenceDepths": segmentation["persistenceDepths"],
        "maximumPersistenceValidatedTransitionCount": segmentation["maximumPersistenceValidatedTransitionCount"],
        "proof": {
            "method": "unique-token-count-modulus-resolution-then-greedy-break-reanchored-law-segmentation",
            "everyObservationMustResolveUniqueModulus": True,
            "segmentationPrimitiveReused": DUO_MODULUS_HISTORY_LAW_SEGMENTATION_SCHEMA,
            "notationAloneSufficient": False,
            "futureContinuationProved": False,
            "hiddenGeneratorTransitionInstantProved": False,
            "globalOptimalPartitionProved": False,
        },
        "evidenceBoundary": {
            "independentExternalCountsRequired": True,
            "ambiguousModulusResolutionFailsClosed": True,
            "resolvedHistoryIsDiagnosticEvidence": True,
            "changePointsAreObservedBreakBoundaries": True,
            "localReplacementRequiresIndependentSuffixStabilization": True,
            "unresolvedTailPreserved": True,
            "segmentationDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "diagnostic evidence adapter only; no mutation, promotion, configuration, or privileged-action authority",
        "authority": False,
    }
