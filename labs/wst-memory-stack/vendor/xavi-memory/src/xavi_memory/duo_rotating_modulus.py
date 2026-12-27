from __future__ import annotations

"""Deterministic fixed-step rotating modulus schedules for DUO-Math Numerals v0.1.

Counts here describe representation-compatible schedule choices. They are not
cryptographic entropy/security bits and never grant witness authority.
"""

import math
from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD, decode_mod_count, token_ambiguity_window

DUO_ROTATING_MODULUS_SEQUENCE_SCHEMA = "xavi-duo-rotating-modulus-sequence/v1"
_MAX_SAFE_INTEGER = (1 << 53) - 1


def _positive_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1:
        raise ValueError(f"{label} must be a positive safe integer")
    if value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _safe_int(value: object, label: str) -> int:
    if type(value) is not int or abs(value) > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a safe integer")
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


def _window_contains_modulus(window: dict[str, object], modulus: int) -> bool:
    mod1 = window["mod1"]
    ordinary = window["ordinary"]
    if modulus == 1:
        return bool(mod1["present"])
    return bool(ordinary["present"]) and int(ordinary["candidateModulusStart"]) <= modulus <= int(ordinary["candidateModulusEnd"])


def _window_moduli(window: dict[str, object]):
    mod1 = window["mod1"]
    ordinary = window["ordinary"]
    if mod1["present"]:
        yield 1
    if ordinary["present"]:
        yield from range(int(ordinary["candidateModulusStart"]), int(ordinary["candidateModulusEnd"]) + 1)


def rotating_modulus_sequence_ambiguity(
    tokens: Sequence[str],
    *,
    min_modulus: int = 1,
    max_modulus: int | None = None,
    start_modulus: int | None = None,
    step: int | None = None,
    wrap: bool = True,
    max_positions: int = 4096,
    max_schedule_states: int = 1_000_000,
    max_examples: int = 16,
) -> dict[str, object]:
    """Analyze one deterministic fixed-step rotating DUO modulus schedule."""
    if isinstance(tokens, (str, bytes)) or not isinstance(tokens, Sequence) or len(tokens) == 0:
        raise ValueError("tokens must be a nonempty array")
    min_m = _positive_int(min_modulus, "min modulus")
    if max_modulus is None:
        raise ValueError("max modulus must be a positive safe integer")
    max_m = _positive_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _positive_int(max_positions, "max positions")
    if len(tokens) > position_limit:
        raise ValueError(f"token sequence exceeds maxPositions={position_limit}")
    max_states = _positive_int(max_schedule_states, "max schedule states")
    example_limit = _positive_int(max_examples, "max examples")
    if type(wrap) is not bool:
        raise ValueError("wrap must be boolean")

    width = max_m - min_m + 1
    normalized_tokens = [_normalize_positive_token(token, index) for index, token in enumerate(tokens)]

    fixed_start: int | None = None
    if start_modulus is not None:
        fixed_start = _positive_int(start_modulus, "start modulus")
        if fixed_start < min_m or fixed_start > max_m:
            raise ValueError("start modulus must lie inside the modulus window")

    requested_step: int | None = None
    canonical_step: int | None = None
    if step is not None:
        requested_step = _safe_int(step, "step")
        canonical_step = requested_step % width if wrap else requested_step
    elif not wrap:
        raise ValueError("step is required when wrap=false; an unbounded linear step domain is not inferred")

    start_count = width if fixed_start is None else 1
    step_count = width if canonical_step is None else 1
    parameter_state_count = start_count * step_count

    # Adjacent-pair theorem: for cyclic x_i=M_i-L, x_1=x_0+s (mod W).
    # Therefore every allowed adjacent pair (M_0,M_1) identifies exactly one
    # canonical step.  With two or more tokens, search S_0 x S_1 instead of
    # the raw W^2 key domain; later tokens are deterministic filters.
    token_windows = [token_ambiguity_window(token, min_modulus=min_m, max_modulus=max_m) for token in normalized_tokens]
    first_window = token_windows[0]
    valid_start_count = (
        int(first_window["totalCandidateCount"])
        if fixed_start is None
        else (1 if _window_contains_modulus(first_window, fixed_start) else 0)
    )
    if (not wrap) or canonical_step is not None:
        search_state_count = valid_start_count
    elif len(normalized_tokens) == 1:
        search_state_count = valid_start_count * width
    else:
        search_state_count = valid_start_count * int(token_windows[1]["totalCandidateCount"])
    if search_state_count > max_states:
        raise ValueError(f"rotating schedule parameter space search {search_state_count} exceeds maxScheduleStates={max_states}")

    compatible_parameters = 0
    history_keys: set[tuple[int, ...]] = set()
    count_keys: set[tuple[int, ...]] = set()
    examples: list[dict[str, object]] = []
    first_history: list[int] | None = None
    first_counts: list[int] | None = None
    first_parameter: dict[str, object] | None = None

    starts = list(_window_moduli(first_window)) if fixed_start is None else ([fixed_start] if _window_contains_modulus(first_window, fixed_start) else [])

    for start in starts:
        if canonical_step is not None:
            steps = [canonical_step]
        elif len(normalized_tokens) == 1:
            steps = range(0, width)
        else:
            steps = sorted((modulus - start) % width for modulus in _window_moduli(token_windows[1]))
        for schedule_step in steps:
            moduli: list[int] = []
            counts: list[int] = []
            valid = True
            for index, token in enumerate(normalized_tokens):
                if wrap:
                    modulus = min_m + ((start - min_m + index * schedule_step) % width)
                else:
                    modulus = start + index * schedule_step
                    if modulus < min_m or modulus > max_m:
                        valid = False
                        break
                try:
                    count = decode_mod_count(token, modulus)
                except ValueError:
                    valid = False
                    break
                moduli.append(modulus)
                counts.append(count)
            if not valid:
                continue
            compatible_parameters += 1
            history_keys.add(tuple(moduli))
            count_keys.add(tuple(counts))
            parameter = {
                "startModulus": start,
                "step": schedule_step if wrap else requested_step,
                "canonicalCyclicStep": schedule_step if wrap else None,
            }
            if first_parameter is None:
                first_parameter = parameter.copy()
                first_history = moduli.copy()
                first_counts = counts.copy()
            if len(examples) < example_limit:
                examples.append({**parameter, "modulusHistory": moduli.copy(), "decodedCounts": counts.copy()})

    if compatible_parameters < 1:
        raise ValueError("token sequence has no compatible fixed-step rotating modulus schedule in the requested domain")

    return {
        "schema": DUO_ROTATING_MODULUS_SEQUENCE_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "scheduleModel": "fixed-step-cyclic-rotation" if wrap else "fixed-step-linear",
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": width},
        "positionCount": len(normalized_tokens),
        "tokens": normalized_tokens,
        "scheduleDomain": {
            "wrap": wrap,
            "startKnown": fixed_start is not None,
            "requestedStartModulus": fixed_start,
            "stepKnown": requested_step is not None,
            "requestedStep": requested_step,
            "canonicalCyclicStep": canonical_step if wrap and requested_step is not None else None,
            "candidateStartCount": start_count,
            "candidateStepCount": step_count,
            "candidateParameterPairs": str(parameter_state_count),
            "maxScheduleStates": max_states,
        },
        "compatibleScheduleParameterPairs": _exact_descriptor(compatible_parameters),
        "distinctModulusHistories": _exact_descriptor(len(history_keys)),
        "distinctDecodedCountSequences": _exact_descriptor(len(count_keys)),
        "scheduleParameterAmbiguous": compatible_parameters > 1,
        "modulusHistoryAmbiguous": len(history_keys) > 1,
        "decodedSequenceAmbiguous": len(count_keys) > 1,
        "uniqueScheduleParameter": first_parameter if compatible_parameters == 1 else None,
        "uniqueModulusHistory": first_history if len(history_keys) == 1 else None,
        "uniqueDecodedCountSequence": first_counts if len(count_keys) == 1 else None,
        "examples": examples,
        "securityInterpretation": "none-representational-schedule-combinatorics-only",
        "authority": False,
    }
