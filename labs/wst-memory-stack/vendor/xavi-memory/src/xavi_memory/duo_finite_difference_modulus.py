from __future__ import annotations

"""Cyclic finite-difference modulus schedules for DUO-Math Numerals v0.1.

An order-k schedule is keyed by [x0, Δx0, ..., Δ^k x0] in Z_W.  The first
k+1 modulus values determine that key by repeated subtraction.  No modular
division and no prime-modulus assumption are required.
"""

import math
from collections.abc import Iterator, Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD, decode_mod_count, token_ambiguity_window

DUO_FINITE_DIFFERENCE_MODULUS_SEQUENCE_SCHEMA = "xavi-duo-finite-difference-modulus-sequence/v1"
_MAX_SAFE_INTEGER = (1 << 53) - 1


def _positive_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _nonnegative_int(value: object, label: str) -> int:
    if type(value) is not int or value < 0 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a nonnegative safe integer")
    return value


def _exact_descriptor(value: int) -> dict[str, object]:
    if value < 1:
        raise ValueError("exact descriptor value must be positive")
    return {
        "finite": True,
        "exact": str(value),
        "safeNumber": value if value <= _MAX_SAFE_INTEGER else None,
        "choiceLog2": math.log2(value),
        "choiceLog2Meaning": "combinatorial-choice-log2-not-cryptographic-entropy",
    }


def _normalize_positive_token(token: object, index: int) -> str:
    if not isinstance(token, str) or not token:
        raise ValueError(f"token at position {index} must be positive-hand DUO")
    core = token[1:] if token.startswith("+") else token
    if token.startswith("-") or not core or core[0] not in "123456789":
        raise ValueError(f"token at position {index} must be positive-hand DUO")
    i = 1
    while i < len(core) and core[i] in "ABCDEFGHIJ":
        i += 1
    if any(ch not in "abcdefghij" for ch in core[i:]):
        raise ValueError(f"token at position {index} must be positive-hand DUO")
    return core


def _window_moduli(window: dict[str, object]) -> Iterator[int]:
    mod1 = window["mod1"]
    ordinary = window["ordinary"]
    if mod1["present"]:
        yield 1
    if ordinary["present"]:
        yield from range(int(ordinary["candidateModulusStart"]), int(ordinary["candidateModulusEnd"]) + 1)


def _difference_key_from_prefix(prefix: Sequence[int], min_modulus: int, width: int) -> list[int]:
    level = [modulus - min_modulus for modulus in prefix]
    residues: list[int] = []
    while level:
        residues.append(level[0] % width)
        level = [(level[i + 1] - level[i]) % width for i in range(len(level) - 1)]
    return residues


def _rewind_difference_key(residues: Sequence[int], steps: int, width: int) -> list[int]:
    state = list(residues)
    for _ in range(steps):
        # Inverse of d_j(n+1)=d_j(n)+d_(j+1)(n): recover high to low.
        for j in range(len(state) - 2, -1, -1):
            state[j] = (state[j] - state[j + 1]) % width
    return state


def _modulus_history_from_difference_key(
    residues: Sequence[int], length: int, min_modulus: int, width: int
) -> list[int]:
    state = list(residues)
    history: list[int] = []
    for _ in range(length):
        history.append(min_modulus + state[0])
        for j in range(len(state) - 1):
            state[j] = (state[j] + state[j + 1]) % width
    return history


def _key_descriptor(residues: Sequence[int], min_modulus: int) -> dict[str, object]:
    return {
        "startModulus": min_modulus + residues[0],
        "differenceResidues": list(residues[1:]),
        "initialDifferenceResidues": list(residues),
    }


def _cartesian_window_prefixes(windows: Sequence[dict[str, object]], index: int = 0, prefix: list[int] | None = None):
    if prefix is None:
        prefix = []
    if index == len(windows):
        yield prefix.copy()
        return
    for modulus in _window_moduli(windows[index]):
        prefix.append(modulus)
        yield from _cartesian_window_prefixes(windows, index + 1, prefix)
        prefix.pop()


def finite_difference_modulus_sequence_ambiguity(
    tokens: Sequence[str],
    *,
    min_modulus: int = 1,
    max_modulus: int | None = None,
    order: int = 2,
    max_order: int = 8,
    max_positions: int = 4096,
    max_schedule_states: int = 1_000_000,
    max_examples: int = 16,
) -> dict[str, object]:
    if isinstance(tokens, (str, bytes)) or not isinstance(tokens, Sequence) or len(tokens) == 0:
        raise ValueError("tokens must be a nonempty array")
    min_m = _positive_int(min_modulus, "min modulus")
    if max_modulus is None:
        raise ValueError("max modulus must be a positive safe integer")
    max_m = _positive_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    k = _nonnegative_int(order, "order")
    order_limit = _nonnegative_int(max_order, "max order")
    if k > order_limit:
        raise ValueError(f"order exceeds maxOrder={order_limit}")
    key_arity = k + 1
    if len(tokens) < key_arity:
        raise ValueError(f"order {k} requires at least {key_arity} tokens to recover the hidden difference key")
    position_limit = _positive_int(max_positions, "max positions")
    if len(tokens) > position_limit:
        raise ValueError(f"token sequence exceeds maxPositions={position_limit}")
    max_states = _positive_int(max_schedule_states, "max schedule states")
    example_limit = _positive_int(max_examples, "max examples")
    width = max_m - min_m + 1

    normalized_tokens = [_normalize_positive_token(token, index) for index, token in enumerate(tokens)]
    token_windows = [
        token_ambiguity_window(token, min_modulus=min_m, max_modulus=max_m) for token in normalized_tokens
    ]
    candidate_counts = [int(window["totalCandidateCount"]) for window in token_windows]
    impossible_index = next((index for index, count in enumerate(candidate_counts) if count < 1), None)
    if impossible_index is not None:
        raise ValueError(f"token at position {impossible_index} has no compatible modulus in the requested window")

    prefix_windows = token_windows[:key_arity]
    prefix_candidate_counts = candidate_counts[:key_arity]
    prefix_state_count = 1
    for count in prefix_candidate_counts:
        prefix_state_count *= count

    # Any consecutive k+1 modulus values determine the local order-k forward-
    # difference state. Choose the sparsest block and rewind it to index 0.
    # Earliest start wins ties for deterministic parity with JavaScript.
    anchor_start_index = 0
    anchor_candidate_counts = prefix_candidate_counts.copy()
    reduced_state_count = prefix_state_count
    for start in range(1, len(token_windows) - key_arity + 1):
        counts = candidate_counts[start : start + key_arity]
        product = 1
        for count in counts:
            product *= count
        if product < reduced_state_count:
            anchor_start_index = start
            anchor_candidate_counts = counts
            reduced_state_count = product
    anchor_windows = token_windows[anchor_start_index : anchor_start_index + key_arity]
    conceptual_key_domain = width**key_arity
    if reduced_state_count > max_states:
        raise ValueError(
            f"finite-difference schedule anchor candidate search {reduced_state_count} exceeds maxScheduleStates={max_states}"
        )

    compatible_keys = 0
    history_keys: set[tuple[int, ...]] = set()
    count_keys: set[tuple[int, ...]] = set()
    examples: list[dict[str, object]] = []
    first_difference_key: dict[str, object] | None = None
    first_history: list[int] | None = None
    first_counts: list[int] | None = None

    for anchor_moduli in _cartesian_window_prefixes(anchor_windows):
        local_residues = _difference_key_from_prefix(anchor_moduli, min_m, width)
        residues = _rewind_difference_key(local_residues, anchor_start_index, width)
        history = _modulus_history_from_difference_key(residues, len(normalized_tokens), min_m, width)
        counts: list[int] = []
        valid = True
        for index, token in enumerate(normalized_tokens):
            try:
                counts.append(decode_mod_count(token, history[index]))
            except ValueError:
                valid = False
                break
        if not valid:
            continue
        compatible_keys += 1
        history_keys.add(tuple(history))
        count_keys.add(tuple(counts))
        difference_key = _key_descriptor(residues, min_m)
        if first_difference_key is None:
            first_difference_key = difference_key.copy()
            first_history = history.copy()
            first_counts = counts.copy()
        if len(examples) < example_limit:
            examples.append(
                {
                    "anchorStartIndex": anchor_start_index,
                    "anchorModuli": anchor_moduli.copy(),
                    "prefixModuli": history[:key_arity],
                    "differenceKey": difference_key,
                    "modulusHistory": history.copy(),
                    "decodedCounts": counts.copy(),
                }
            )

    if compatible_keys < 1:
        raise ValueError("token sequence has no compatible finite-difference modulus schedule in the requested domain")

    return {
        "schema": DUO_FINITE_DIFFERENCE_MODULUS_SEQUENCE_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "scheduleModel": f"cyclic-finite-difference-order-{k}",
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": width},
        "order": k,
        "keyArity": key_arity,
        "positionCount": len(normalized_tokens),
        "tokens": normalized_tokens,
        "scheduleDomain": {
            "conceptualKeyDomain": str(conceptual_key_domain),
            "prefixCandidateCounts": prefix_candidate_counts,
            "candidatePrefixTuples": str(prefix_state_count),
            "anchorStartIndex": anchor_start_index,
            "anchorEndIndex": anchor_start_index + key_arity - 1,
            "anchorCandidateCounts": anchor_candidate_counts,
            "candidateAnchorTuples": str(reduced_state_count),
            "candidateSearchStates": str(reduced_state_count),
            "anchorSelection": "minimum-consecutive-k-plus-one-candidate-product-earliest-tie",
            "maxScheduleStates": max_states,
            "keyBasis": "initial-forward-differences-mod-W",
        },
        "compatibleScheduleKeys": _exact_descriptor(compatible_keys),
        "distinctModulusHistories": _exact_descriptor(len(history_keys)),
        "distinctDecodedCountSequences": _exact_descriptor(len(count_keys)),
        "scheduleKeyAmbiguous": compatible_keys > 1,
        "modulusHistoryAmbiguous": len(history_keys) > 1,
        "decodedSequenceAmbiguous": len(count_keys) > 1,
        "uniqueDifferenceKey": first_difference_key if compatible_keys == 1 else None,
        "uniqueModulusHistory": first_history if len(history_keys) == 1 else None,
        "uniqueDecodedCountSequence": first_counts if len(count_keys) == 1 else None,
        "examples": examples,
        "algebra": {
            "relation": "Delta^k x_i is constant in Z_W",
            "keyRecovery": "any consecutive k+1 moduli -> local forward differences -> reversible recurrence to index 0",
            "anchorRecovery": "inverse recurrence d_j(n)=d_j(n+1)-d_(j+1)(n), high-to-low",
            "divisionRequired": False,
            "primeModulusRequired": False,
            "transform": "unitriangular-forward-difference",
        },
        "securityInterpretation": "none-representational-schedule-combinatorics-only",
        "authority": False,
    }
