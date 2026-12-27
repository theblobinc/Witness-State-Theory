from __future__ import annotations

"""Greedy break-reanchored segmentation of supported DUO modulus histories."""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_modulus_history_law_monitor import DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA, modulus_history_law_monitor
from .duo_modulus_history_law_stability import DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA, modulus_history_law_stability

DUO_MODULUS_HISTORY_LAW_SEGMENTATION_SCHEMA = "xavi-duo-modulus-history-law-segmentation/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def modulus_history_law_segmentation(
    modulus_history: Sequence[int], *, min_modulus: int = 1, max_modulus: int,
    min_validated_transitions: int = 1, max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
    max_stability_aggregate_difference_operations: int = 20_000_000,
    max_monitor_difference_operations: int = 50_000_000,
    max_segmentation_difference_operations: int = 100_000_000,
) -> dict[str, object]:
    if isinstance(modulus_history, (str, bytes)) or not isinstance(modulus_history, Sequence) or len(modulus_history) < 2:
        raise ValueError("modulus history must contain at least two positions for law segmentation")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(modulus_history) > position_limit:
        raise ValueError(f"modulus history exceeds maxPositions={position_limit}")
    required_transitions = _pos_int(min_validated_transitions, "min validated transitions")
    per_fit_limit = _pos_int(max_difference_operations, "max difference operations")
    stability_aggregate_limit = _pos_int(max_stability_aggregate_difference_operations, "max stability aggregate difference operations")
    monitor_limit = _pos_int(max_monitor_difference_operations, "max monitor difference operations")
    segmentation_limit = _pos_int(max_segmentation_difference_operations, "max segmentation difference operations")
    history: list[int] = []
    for index, value in enumerate(modulus_history):
        m = _pos_int(value, f"modulus at position {index}")
        if m < min_m or m > max_m:
            raise ValueError(f"modulus at position {index} is outside the requested window")
        history.append(m)

    segments: list[dict[str, object]] = []
    change_points: list[dict[str, object]] = []
    unresolved_tail: dict[str, object] | None = None
    aggregate_work = 0
    anchor_index = 0
    whole_history_monitor_status: str | None = None

    def add_work(value: object) -> None:
        nonlocal aggregate_work
        aggregate_work += int(value or 0)
        if aggregate_work > segmentation_limit:
            raise ValueError(f"law segmentation exceeds maxSegmentationDifferenceOperations={segmentation_limit}")

    while anchor_index < len(history) - 1:
        suffix = history[anchor_index:]
        monitor = modulus_history_law_monitor(
            suffix, min_modulus=min_m, max_modulus=max_m,
            min_validated_transitions=required_transitions, max_positions=position_limit,
            max_difference_operations=per_fit_limit,
            max_stability_aggregate_difference_operations=stability_aggregate_limit,
            max_monitor_difference_operations=monitor_limit,
        )
        add_work(monitor["aggregateDifferenceOperations"])
        if anchor_index == 0:
            whole_history_monitor_status = str(monitor["currentStatus"])
        stable_event = next((e for e in monitor["events"] if e["event"] == "stabilized"), None)
        if stable_event is None:
            unresolved_tail = {
                "reanchorObservationIndex": anchor_index,
                "observationCount": len(suffix),
                "modulusHistory": suffix,
                "status": "unresolved-no-local-stable-law",
            }
            break
        stable_event_pos = monitor["events"].index(stable_event)
        break_event = next((e for e in monitor["events"][stable_event_pos + 1:] if e["event"] == "broken"), None)
        local_break_index = int(break_event["observationIndex"]) if break_event else None
        validated_end_exclusive = local_break_index if local_break_index is not None else len(suffix)
        validated_history = suffix[:validated_end_exclusive]
        stability = modulus_history_law_stability(
            validated_history, min_modulus=min_m, max_modulus=max_m,
            min_validated_transitions=required_transitions, max_positions=position_limit,
            max_difference_operations=per_fit_limit,
            max_aggregate_difference_operations=stability_aggregate_limit,
        )
        add_work(stability["aggregateDifferenceOperations"])
        if not stability["stabilized"]:
            raise RuntimeError("internal segmentation invariant violated: closed local segment is not stabilized")
        segment_index = len(segments)
        global_break_index = anchor_index + local_break_index if local_break_index is not None else None
        segment = {
            "segmentIndex": segment_index,
            "reanchorObservationIndex": anchor_index,
            "reanchorModulus": history[anchor_index],
            "stabilizationDetectedAtObservationIndex": anchor_index + int(stable_event["observationIndex"]),
            "stabilizationPrefixLength": stability["stabilizationPrefixLength"],
            "stabilizationCandidateEndObservationIndex": anchor_index + int(stability["stabilizationPrefixLength"]) - 1,
            "validatedThroughObservationIndex": anchor_index + len(validated_history) - 1,
            "observationCount": len(validated_history),
            "modulusHistory": validated_history,
            "stableLawSignature": stability["stableLawSignature"],
            "stableMinimumFiniteDifferenceOrder": stability["stableMinimumFiniteDifferenceOrder"],
            "stableConstantDifferenceResidue": stability["stableConstantDifferenceResidue"],
            "persistenceValidatedTransitionCount": stability["stableValidatedTransitionCount"],
            "qualifiedTransitionMismatchCountBeforeStableSuffix": stability["qualifiedTransitionMismatchCount"],
            "qualifiedSignatureChangeCountBeforeStableSuffix": stability["qualifiedSignatureChangeCount"],
            "closedByBreak": break_event is not None,
            "breakObservationIndex": global_break_index,
            "status": "closed-by-observed-break" if break_event else "active-through-history-end",
        }
        segments.append(segment)
        if break_event is None:
            break
        change_points.append({
            "changePointIndex": len(change_points),
            "breakObservationIndex": global_break_index,
            "previousSegmentIndex": segment_index,
            "previousStableLawSignature": stability["stableLawSignature"],
            "nextReanchorObservationIndex": global_break_index,
            "breakReason": break_event["reason"],
            "replacementStatus": "unresolved",
            "replacementSegmentIndex": None,
            "replacementStableLawSignature": None,
        })
        anchor_index = int(global_break_index)

    for cp in change_points:
        replacement = next((s for s in segments if s["reanchorObservationIndex"] == cp["nextReanchorObservationIndex"]), None)
        if replacement is not None:
            cp["replacementStatus"] = "locally-stabilized"
            cp["replacementSegmentIndex"] = replacement["segmentIndex"]
            cp["replacementStableLawSignature"] = replacement["stableLawSignature"]

    persistence_depths = [int(s["persistenceValidatedTransitionCount"]) for s in segments]
    return {
        "schema": DUO_MODULUS_HISTORY_LAW_SEGMENTATION_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "monitorSchema": DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA,
        "stabilitySchema": DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA,
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": max_m - min_m + 1},
        "observationCount": len(history),
        "modulusHistory": history,
        "minValidatedTransitions": required_transitions,
        "segmentationPolicy": "greedy-break-observation-reanchor",
        "wholeHistoryMonitorStatus": whole_history_monitor_status,
        "segmentCount": len(segments),
        "changePointCount": len(change_points),
        "locallyStabilizedReplacementCount": sum(1 for c in change_points if c["replacementStatus"] == "locally-stabilized"),
        "segments": segments,
        "changePoints": change_points,
        "unresolvedTail": unresolved_tail,
        "persistenceDepths": persistence_depths,
        "maximumPersistenceValidatedTransitionCount": max(persistence_depths, default=0),
        "aggregateDifferenceOperations": aggregate_work,
        "proof": {
            "method": "greedy-break-reanchor-over-sealed-law-monitor-and-stability",
            "breakBoundaryRule": "the first observation that breaks a locally stabilized segment becomes the re-anchor observation for the next candidate segment",
            "localReplacementRule": "a replacement is reported only when the re-anchored suffix independently satisfies the sealed stability criterion",
            "persistenceRule": "segment persistence depth is the number of observed one-step transitions validated by the final sealed stability descriptor before break or history end",
            "globalOptimalPartitionProved": False,
            "hiddenGeneratorTransitionInstantProved": False,
            "futureContinuationProved": False,
        },
        "evidenceBoundary": {
            "independentlySupportedModulusHistoryRequired": True,
            "changePointsAreObservedEvidenceBoundaries": True,
            "breakObservationMayBelongToUnknownHiddenRegime": True,
            "greedyReanchorIsPolicyNotHiddenProcessIdentification": True,
            "unresolvedTailPreservesFailureToEstablishReplacement": True,
            "segmentationDoesNotAuthorizeModelOrStateMutation": True,
        },
        "securityInterpretation": "none-greedy-local-law-segmentation-only",
        "authority": False,
    }
