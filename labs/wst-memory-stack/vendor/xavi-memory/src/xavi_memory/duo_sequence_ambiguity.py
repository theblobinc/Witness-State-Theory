from __future__ import annotations

"""Bounded token-only sequence ambiguity for DUO-Math Numerals v0.1.

The returned counts describe representational compatibility only.  They are not
cryptographic entropy/security bits and never grant witness authority.
"""

import math
from collections.abc import Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD, token_ambiguity_window

DUO_TOKEN_SEQUENCE_AMBIGUITY_SCHEMA_VERSION = "xavi-duo-token-sequence-ambiguity/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _pos_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _exact_descriptor(value: int, choice_log2: float) -> dict[str, object]:
    return {
        "finite": True,
        "exact": str(value),
        "safeNumber": value if value <= _MAX_SAFE_INTEGER else None,
        "choiceLog2": choice_log2,
        "choiceLog2Meaning": "combinatorial-choice-log2-not-cryptographic-entropy",
    }


def _product_descriptor(factors: Sequence[int]) -> dict[str, object]:
    value = 1
    choice_log2 = 0.0
    for factor in factors:
        n = _pos_int(factor, "factor")
        value *= n
        choice_log2 += math.log2(n)
    return _exact_descriptor(value, choice_log2)


def _count_descriptor(value: int) -> dict[str, object]:
    n = _pos_int(value, "count")
    return _exact_descriptor(n, math.log2(n))


def token_sequence_ambiguity(
    tokens: Sequence[str],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    mode: str = "independent",
    max_positions: int = 4096,
) -> dict[str, object]:
    if isinstance(tokens, (str, bytes)) or not isinstance(tokens, Sequence) or len(tokens) == 0:
        raise ValueError("tokens must be a nonempty sequence")
    min_m = _pos_int(min_modulus, "min modulus")
    max_m = _pos_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _pos_int(max_positions, "max positions")
    if len(tokens) > position_limit:
        raise ValueError(f"token sequence exceeds max_positions={position_limit}")
    if mode not in {"independent", "shared"}:
        raise ValueError("mode must be 'independent' or 'shared'")

    positions: list[dict[str, object]] = []
    for index, token in enumerate(tokens):
        window = token_ambiguity_window(token, min_modulus=min_m, max_modulus=max_m)
        if window["hand"] != "+":
            raise ValueError("sequence ambiguity is defined for positive-hand DUO tokens")
        if int(window["totalCandidateCount"]) < 1:
            raise ValueError(f"token at position {index} has no valid modulus in the requested window")
        positions.append(
            {
                "index": index,
                "token": window["token"],
                "coreToken": window["coreToken"],
                "hand": window["hand"],
                "leftOrdinal": window["leftOrdinal"],
                "rightIdentityOrdinal": window["rightIdentityOrdinal"],
                "modulusCandidateCount": window["totalCandidateCount"],
                "distinctCountValueCount": window["distinctValueCount"],
                "ambiguityKind": window["ambiguityKind"],
                "mod1": window["mod1"],
                "ordinary": window["ordinary"],
            }
        )

    shared_intersection: dict[str, object] | None = None
    if mode == "independent":
        modulus_histories = _product_descriptor([int(row["modulusCandidateCount"]) for row in positions])
        decoded_sequences = _product_descriptor([int(row["distinctCountValueCount"]) for row in positions])
    else:
        mod1_present = all(bool(row["mod1"]["present"]) for row in positions)  # type: ignore[index]
        ordinary_present = all(bool(row["ordinary"]["present"]) for row in positions)  # type: ignore[index]
        ordinary_start: int | None = None
        ordinary_end: int | None = None
        ordinary_count = 0
        if ordinary_present:
            ordinary_start = max(int(row["ordinary"]["candidateModulusStart"]) for row in positions)  # type: ignore[index]
            ordinary_end = min(int(row["ordinary"]["candidateModulusEnd"]) for row in positions)  # type: ignore[index]
            if ordinary_start > ordinary_end:
                ordinary_start = None
                ordinary_end = None
            else:
                ordinary_count = ordinary_end - ordinary_start + 1
        total_candidate_count = ordinary_count + (1 if mod1_present else 0)
        if total_candidate_count < 1:
            raise ValueError("token sequence has no shared modulus in the requested window")
        modulus_histories = _count_descriptor(total_candidate_count)
        ordinary_value_sequence_count = 0 if ordinary_count == 0 else (
            ordinary_count if any(int(row["rightIdentityOrdinal"]) > 0 for row in positions) else 1
        )
        decoded_sequence_count = ordinary_value_sequence_count + (1 if mod1_present else 0)
        decoded_sequences = _count_descriptor(decoded_sequence_count)
        shared_intersection = {
            "mod1": {"present": mod1_present, "modulus": 1 if mod1_present else None},
            "ordinary": {
                "present": ordinary_count > 0,
                "candidateModulusStart": ordinary_start,
                "candidateModulusEnd": ordinary_end,
                "candidateCount": ordinary_count,
            },
            "totalCandidateCount": total_candidate_count,
        }

    return {
        "schema": DUO_TOKEN_SEQUENCE_AMBIGUITY_SCHEMA_VERSION,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "scheduleModel": "independent-per-position" if mode == "independent" else "one-shared-modulus",
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m},
        "positionCount": len(positions),
        "positions": positions,
        "sharedIntersection": shared_intersection,
        "modulusHistories": modulus_histories,
        "decodedCountSequences": decoded_sequences,
        "modulusHistoryAmbiguous": int(modulus_histories["exact"]) > 1,
        "decodedSequenceAmbiguous": int(decoded_sequences["exact"]) > 1,
        "securityInterpretation": "none-representational-combinatorics-only",
        "authority": False,
    }
