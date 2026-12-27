from __future__ import annotations

"""Retrospective structural-law stability for supported DUO modulus histories."""

from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD
from .duo_modulus_history_schedule_order import modulus_history_schedule_order
from .duo_modulus_history_forecast import modulus_history_forecast

DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA = "xavi-duo-modulus-history-law-stability/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def modulus_history_law_stability(
    modulus_history: Sequence[int],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    min_validated_transitions: int = 1,
    max_positions: int = 4096,
    max_difference_operations: int = 10_000_000,
    max_aggregate_difference_operations: int = 20_000_000,
) -> dict[str, object]:
    if isinstance(modulus_history, (str, bytes)) or not isinstance(modulus_history, Sequence) or len(modulus_history) < 2:
        raise ValueError("modulus history must contain at least two positions for law stability analysis")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(modulus_history) > position_limit:
        raise ValueError(f"modulus history exceeds maxPositions={position_limit}")
    required_transitions = _pos_int(min_validated_transitions, "min validated transitions")
    if required_transitions >= len(modulus_history):
        raise ValueError("min validated transitions must be smaller than the observation count")
    per_fit_limit = _pos_int(max_difference_operations, "max difference operations")
    aggregate_limit = _pos_int(max_aggregate_difference_operations, "max aggregate difference operations")

    history: list[int] = []
    for index, value in enumerate(modulus_history):
        m = _pos_int(value, f"modulus at position {index}")
        if m < min_m or m > max_m:
            raise ValueError(f"modulus at position {index} is outside the requested window")
        history.append(m)

    aggregate_difference_operations = 0
    prefixes: list[dict[str, object]] = []
    for prefix_length in range(1, len(history) + 1):
        prefix = history[:prefix_length]
        order_descriptor = modulus_history_schedule_order(
            prefix,
            min_modulus=min_m,
            max_modulus=max_m,
            max_positions=position_limit,
            max_difference_operations=per_fit_limit,
        )
        proof = order_descriptor.get("proof", {})
        order_difference_operations = int(proof.get("differenceOperations", 0)) if isinstance(proof, dict) else 0
        forecast_difference_operations = 0
        aggregate_difference_operations += order_difference_operations
        if aggregate_difference_operations > aggregate_limit:
            raise ValueError(f"law stability analysis exceeds maxAggregateDifferenceOperations={aggregate_limit}")
        has_next_observed = prefix_length < len(history)
        predicted_next_modulus = None
        next_match = None
        forecast = None
        if has_next_observed and bool(order_descriptor["predictiveOrderValidated"]):
            forecast = modulus_history_forecast(
                prefix,
                min_modulus=min_m,
                max_modulus=max_m,
                forecast_steps=1,
                max_forecast_steps=1,
                max_positions=position_limit,
                max_difference_operations=per_fit_limit,
            )
            forecast_order = forecast.get("orderDescriptor", {})
            forecast_proof = forecast_order.get("proof", {}) if isinstance(forecast_order, dict) else {}
            forecast_difference_operations = int(forecast_proof.get("differenceOperations", 0)) if isinstance(forecast_proof, dict) else 0
            aggregate_difference_operations += forecast_difference_operations
            if aggregate_difference_operations > aggregate_limit:
                raise ValueError(f"law stability analysis exceeds maxAggregateDifferenceOperations={aggregate_limit}")
            predicted_next_modulus = forecast["forecastModuli"][0]  # type: ignore[index]
            next_match = predicted_next_modulus == history[prefix_length]
        signature = {
            "minimumFiniteDifferenceOrder": order_descriptor["minimumFiniteDifferenceOrder"],
            "constantDifferenceResidue": order_descriptor["constantDifferenceResidue"],
        }
        prefixes.append({
            "prefixLength": prefix_length,
            "prefixEndIndex": prefix_length - 1,
            "observedPrefix": prefix,
            "predictiveOrderValidated": bool(order_descriptor["predictiveOrderValidated"]),
            "interpolationOnly": bool(order_descriptor["interpolationOnly"]),
            "minimumFiniteDifferenceOrder": order_descriptor["minimumFiniteDifferenceOrder"],
            "constantDifferenceResidue": order_descriptor["constantDifferenceResidue"],
            "lawSignature": signature,
            "orderDifferenceOperations": order_difference_operations,
            "forecastDifferenceOperations": forecast_difference_operations,
            "differenceOperations": order_difference_operations + forecast_difference_operations,
            "hasNextObserved": has_next_observed,
            "actualNextModulus": history[prefix_length] if has_next_observed else None,
            "predictedNextModulus": predicted_next_modulus,
            "nextMatch": next_match,
            "orderDescriptor": order_descriptor,
            "forecast": forecast,
        })

    def sig_key(row: dict[str, object]) -> tuple[object, object]:
        return row["minimumFiniteDifferenceOrder"], row["constantDifferenceResidue"]

    stable_start: int | None = None
    for i in range(len(prefixes) - 1):
        validated_transitions = len(history) - 1 - i
        if validated_transitions < required_transitions:
            continue
        key = sig_key(prefixes[i])
        suffix = prefixes[i:]
        structural = all(bool(row["predictiveOrderValidated"]) and sig_key(row) == key for row in suffix)
        predictions = all(row["nextMatch"] is True for row in prefixes[i:-1])
        if structural and predictions:
            stable_start = i
            break

    stabilized = stable_start is not None
    stable_row = prefixes[stable_start] if stable_start is not None else None
    stable_order = int(stable_row["minimumFiniteDifferenceOrder"]) if stable_row else None
    stable_residue = stable_row["constantDifferenceResidue"] if stable_row else None
    stabilization_prefix_length = int(stable_row["prefixLength"]) if stable_row else None
    stable_transition_count = len(history) - int(stable_row["prefixLength"]) if stable_row else 0
    qualified_transitions = [row for row in prefixes[:-1] if row["predictiveOrderValidated"]]
    qualified_matches = [row for row in qualified_transitions if row["nextMatch"] is True]
    qualified_mismatches = [row for row in qualified_transitions if row["nextMatch"] is False]
    qualified_prefixes = [row for row in prefixes if row["predictiveOrderValidated"]]
    signature_keys = [sig_key(row) for row in qualified_prefixes]
    qualified_signature_change_count = sum(1 for i in range(1, len(signature_keys)) if signature_keys[i] != signature_keys[i - 1])
    minimum_qualification_prefix_length_for_stable_order = stable_order + 2 if stable_order is not None else None

    return {
        "schema": DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": max_m - min_m + 1},
        "observationCount": len(history),
        "modulusHistory": history,
        "minValidatedTransitions": required_transitions,
        "prefixes": prefixes,
        "qualifiedPrefixCount": len(qualified_prefixes),
        "qualifiedTransitionCount": len(qualified_transitions),
        "qualifiedTransitionMatchCount": len(qualified_matches),
        "qualifiedTransitionMismatchCount": len(qualified_mismatches),
        "qualifiedSignatureChangeCount": qualified_signature_change_count,
        "firstQualifiedPrefixLength": int(qualified_prefixes[0]["prefixLength"]) if qualified_prefixes else None,
        "stabilized": stabilized,
        "stabilityStatus": "stabilized" if stabilized else "not-stabilized",
        "stabilizationPrefixLength": stabilization_prefix_length,
        "stabilizationPrefixEndIndex": stable_start,
        "stableLawSignature": stable_row["lawSignature"] if stable_row else None,
        "stableMinimumFiniteDifferenceOrder": stable_order,
        "stableConstantDifferenceResidue": stable_residue,
        "stableValidatedTransitionCount": stable_transition_count,
        "minimumQualificationPrefixLengthForStableOrder": minimum_qualification_prefix_length_for_stable_order,
        "stabilizationAtEarliestPossibleQualifiedPrefix": bool(stabilized and stabilization_prefix_length == minimum_qualification_prefix_length_for_stable_order),
        "aggregateDifferenceOperations": aggregate_difference_operations,
        "proof": {
            "method": "retrospective-prefix-law-signature-and-one-step-survival",
            "lawSignature": "(minimum finite-difference order, constant top-difference residue)",
            "stabilityCriterion": "from the stabilization prefix through the complete observed history every prefix is evidence-qualified with the same law signature and every remaining observed one-step forecast matches",
            "minimumQualificationPrefixLengthRule": "order k requires at least k+2 observations for the constant k-th difference to have two observed residues",
            "futureContinuationProved": False,
        },
        "evidenceBoundary": {
            "independentlySupportedModulusHistoryRequired": True,
            "retrospectiveOnly": True,
            "stabilizationRequiresObservedFutureRelativeToCandidatePrefix": True,
            "qualifiedMismatchPreventsStabilityAcrossThatTransition": True,
            "stableObservedLawStillDoesNotProveUnseenFuture": True,
            "interpretation": "stability identifies an observed prefix after which one evidence-qualified finite-difference law survives unchanged through the remainder of the supplied history; it is not perpetual predictive truth",
        },
        "securityInterpretation": "none-retrospective-schedule-law-stability-only",
        "authority": False,
    }
