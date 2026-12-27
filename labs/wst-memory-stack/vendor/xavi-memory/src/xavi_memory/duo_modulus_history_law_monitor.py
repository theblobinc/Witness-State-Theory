from __future__ import annotations

"""Prefix-by-prefix continuation monitor for stabilized DUO modulus laws."""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_modulus_history_law_stability import (
    DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA,
    modulus_history_law_stability,
)

DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA = "xavi-duo-modulus-history-law-monitor/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _sig_key(signature: object) -> tuple[object, object] | None:
    if not isinstance(signature, dict):
        return None
    return signature.get("minimumFiniteDifferenceOrder"), signature.get("constantDifferenceResidue")


def modulus_history_law_monitor(
    modulus_history: Sequence[int],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    min_validated_transitions: int = 1,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
    max_stability_aggregate_difference_operations: int = 20_000_000,
    max_monitor_difference_operations: int = 50_000_000,
) -> dict[str, object]:
    if isinstance(modulus_history, (str, bytes)) or not isinstance(modulus_history, Sequence) or len(modulus_history) < 2:
        raise ValueError("modulus history must contain at least two positions for law monitoring")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(modulus_history) > position_limit:
        raise ValueError(f"modulus history exceeds maxPositions={position_limit}")
    required_transitions = _pos_int(min_validated_transitions, "min validated transitions")
    per_fit_limit = _pos_int(max_difference_operations, "max difference operations")
    stability_aggregate_limit = _pos_int(
        max_stability_aggregate_difference_operations, "max stability aggregate difference operations"
    )
    monitor_limit = _pos_int(max_monitor_difference_operations, "max monitor difference operations")

    history: list[int] = []
    for index, value in enumerate(modulus_history):
        m = _pos_int(value, f"modulus at position {index}")
        if m < min_m or m > max_m:
            raise ValueError(f"modulus at position {index} is outside the requested window")
        history.append(m)

    snapshots: list[dict[str, object]] = []
    events: list[dict[str, object]] = []
    epochs: list[dict[str, object]] = []
    active_signature: dict[str, object] | None = None
    active_epoch: dict[str, object] | None = None
    ever_stabilized = False
    aggregate_work = 0

    for observation_count in range(2, len(history) + 1):
        descriptor = modulus_history_law_stability(
            history[:observation_count],
            min_modulus=min_m,
            max_modulus=max_m,
            min_validated_transitions=required_transitions,
            max_positions=position_limit,
            max_difference_operations=per_fit_limit,
            max_aggregate_difference_operations=stability_aggregate_limit,
        )
        work = int(descriptor["aggregateDifferenceOperations"])
        aggregate_work += work
        if aggregate_work > monitor_limit:
            raise ValueError(f"law monitor exceeds maxMonitorDifferenceOperations={monitor_limit}")

        stabilized = bool(descriptor["stabilized"])
        signature = descriptor["stableLawSignature"] if stabilized else None
        signature_key = _sig_key(signature)
        active_key = _sig_key(active_signature)

        snapshot = {
            "observationCount": observation_count,
            "prefixEndIndex": observation_count - 1,
            "stabilized": stabilized,
            "stabilityStatus": descriptor["stabilityStatus"],
            "stableLawSignature": signature,
            "stabilizationPrefixLength": descriptor["stabilizationPrefixLength"],
            "qualifiedTransitionMismatchCount": descriptor["qualifiedTransitionMismatchCount"],
            "qualifiedSignatureChangeCount": descriptor["qualifiedSignatureChangeCount"],
            "stabilityDifferenceOperations": work,
        }

        if active_signature is not None and (not stabilized or signature_key != active_key):
            reason = "stability-lost" if not stabilized else "stable-signature-changed"
            events.append({
                "event": "broken",
                "observationCount": observation_count,
                "observationIndex": observation_count - 1,
                "reason": reason,
                "priorStableLawSignature": active_signature,
                "currentStableLawSignature": signature,
                "qualifiedTransitionMismatchCount": descriptor["qualifiedTransitionMismatchCount"],
                "qualifiedSignatureChangeCount": descriptor["qualifiedSignatureChangeCount"],
            })
            if active_epoch is not None:
                active_epoch["endObservationCount"] = observation_count - 1
                active_epoch["breakObservationCount"] = observation_count
                active_epoch["status"] = "closed"
            active_signature = None
            active_epoch = None

        if active_signature is None and stabilized:
            event_name = "restabilized" if ever_stabilized else "stabilized"
            events.append({
                "event": event_name,
                "observationCount": observation_count,
                "observationIndex": observation_count - 1,
                "stableLawSignature": signature,
                "stabilizationPrefixLength": descriptor["stabilizationPrefixLength"],
                "stableValidatedTransitionCount": descriptor["stableValidatedTransitionCount"],
            })
            active_signature = dict(signature) if isinstance(signature, dict) else None
            active_epoch = {
                "startObservationCount": observation_count,
                "endObservationCount": None,
                "breakObservationCount": None,
                "stableLawSignature": active_signature,
                "stabilizationPrefixLength": descriptor["stabilizationPrefixLength"],
                "status": "active",
            }
            epochs.append(active_epoch)
            ever_stabilized = True

        snapshot["monitorStateAfterObservation"] = (
            "stable" if active_signature is not None and len([e for e in events if e["event"] == "broken"]) == 0
            else "restabilized" if active_signature is not None
            else "broken" if ever_stabilized
            else "not-yet-stable"
        )
        snapshots.append(snapshot)

    if active_epoch is not None:
        active_epoch["endObservationCount"] = len(history)

    break_count = sum(1 for event in events if event["event"] == "broken")
    restabilization_count = sum(1 for event in events if event["event"] == "restabilized")
    if not ever_stabilized:
        current_status = "never-stabilized"
    elif active_signature is None:
        current_status = "broken"
    elif break_count == 0:
        current_status = "stable"
    else:
        current_status = "restabilized"

    return {
        "schema": DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "stabilitySchema": DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA,
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": max_m - min_m + 1},
        "observationCount": len(history),
        "modulusHistory": history,
        "minValidatedTransitions": required_transitions,
        "snapshots": snapshots,
        "events": events,
        "stableEpochs": epochs,
        "everStabilized": ever_stabilized,
        "currentStatus": current_status,
        "currentStable": active_signature is not None,
        "currentStableLawSignature": active_signature,
        "breakCount": break_count,
        "restabilizationCount": restabilization_count,
        "aggregateDifferenceOperations": aggregate_work,
        "proof": {
            "method": "online-prefix-replay-of-sealed-law-stability",
            "snapshotRule": "each monitor snapshot is computed only from observations available through that prefix",
            "breakRule": "an active stable epoch breaks when the next prefix is not stabilized or stabilizes under a different law signature",
            "restabilizationRule": "after a break, a later prefix must independently satisfy the sealed stability criterion before a new epoch opens",
            "futureContinuationProved": False,
        },
        "evidenceBoundary": {
            "independentlySupportedModulusHistoryRequired": True,
            "retrospectiveStabilityPrimitiveReused": True,
            "monitorEventsAreDiagnostic": True,
            "breakDoesNotAuthorizeModelOrStateMutation": True,
            "restabilizationDoesNotErasePriorBreakEvidence": True,
        },
        "securityInterpretation": "none-online-law-continuation-monitor-only",
        "authority": False,
    }
