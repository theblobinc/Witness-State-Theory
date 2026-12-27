from __future__ import annotations

"""Token-only schedule identifiability boundary for DUO-Math Numerals v0.1.

A positive DUO token H(r)R(c) is ordinarily legal for every M >= r+1.  In a
bounded common modulus window [L,U], any token that is legal somewhere in the
window is therefore legal at U.  Consequently every individually legal token
stream admits the constant history [U,...,U], so token strings alone cannot
prove a nonzero modulus-schedule order.

This module emits diagnostic representation metadata only.  It never grants
witness authority and its ambiguity counts are not cryptographic entropy.
"""

from collections.abc import Sequence

from .duo_math import (
    DUO_LEFT_ALPHABET,
    DUO_MATH_PROFILE,
    DUO_NUMERAL_STANDARD,
    DUO_RIGHT_ALPHABET,
    decode_mod_count,
    token_ambiguity_window,
)

DUO_TOKEN_ONLY_SCHEDULE_IDENTIFIABILITY_SCHEMA = "xavi-duo-token-only-schedule-identifiability/v1"
DUO_TOKEN_ONLY_SCHEDULE_IDENTIFIABILITY_SCHEMA_VERSION = DUO_TOKEN_ONLY_SCHEDULE_IDENTIFIABILITY_SCHEMA
_MAX_SAFE_INTEGER = (1 << 53) - 1


def _positive_int(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _normalize_positive_token(token: object, index: int) -> str:
    if not isinstance(token, str) or not token:
        raise ValueError(f"token at position {index} must be positive-hand DUO")
    if token.startswith("-"):
        raise ValueError(f"token at position {index} must be positive-hand DUO")
    core = token[1:] if token.startswith("+") else token
    if not core or core[0] not in "123456789":
        raise ValueError(f"token at position {index} must be positive-hand DUO")
    i = 1
    while i < len(core) and core[i] in DUO_LEFT_ALPHABET:
        i += 1
    if any(ch not in DUO_RIGHT_ALPHABET for ch in core[i:]):
        raise ValueError(f"token at position {index} must be positive-hand DUO")
    return core


def token_only_schedule_identifiability(
    tokens: Sequence[str],
    *,
    min_modulus: int = 1,
    max_modulus: int,
    max_positions: int = 4096,
) -> dict[str, object]:
    if isinstance(tokens, (str, bytes)) or not isinstance(tokens, Sequence) or len(tokens) == 0:
        raise ValueError("tokens must be a nonempty array")
    min_m = _positive_int(min_modulus, "min modulus")
    max_m = _positive_int(max_modulus, "max modulus")
    if max_m < min_m:
        raise ValueError("max modulus must be >= min modulus")
    position_limit = _positive_int(max_positions, "max positions")
    if len(tokens) > position_limit:
        raise ValueError(f"token sequence exceeds maxPositions={position_limit}")

    positions: list[dict[str, object]] = []
    for index, token in enumerate(tokens):
        core = _normalize_positive_token(token, index)
        window = token_ambiguity_window(core, min_modulus=min_m, max_modulus=max_m)
        if int(window["totalCandidateCount"]) < 1:
            raise ValueError(f"token at position {index} has no valid modulus in the requested window")
        ordinary = window["ordinary"]
        mod1 = window["mod1"]
        left = int(window["leftOrdinal"])
        positions.append({
            "index": index,
            "token": core,
            "leftOrdinal": left,
            "rightIdentityOrdinal": int(window["rightIdentityOrdinal"]),
            "ordinaryMinimumValidModulus": left + 1,
            "ordinaryCandidateStart": ordinary["candidateModulusStart"] if ordinary["present"] else None,
            "ordinaryCandidateEnd": ordinary["candidateModulusEnd"] if ordinary["present"] else None,
            "ordinaryCandidateCount": int(ordinary["candidateCount"]),
            "mod1Present": bool(mod1["present"]),
            "totalCandidateCount": int(window["totalCandidateCount"]),
        })

    all_ordinary = all(int(row["ordinaryCandidateCount"]) > 0 for row in positions)
    ordinary_shared_start = max(int(row["ordinaryCandidateStart"]) for row in positions) if all_ordinary else None
    ordinary_shared_end = max_m if all_ordinary else None
    ordinary_shared_count = (ordinary_shared_end - ordinary_shared_start + 1) if all_ordinary else 0
    mod1_shared = all(bool(row["mod1Present"]) for row in positions)
    shared_candidate_count = ordinary_shared_count + (1 if mod1_shared else 0)
    if shared_candidate_count < 1:
        raise RuntimeError("DUO token-only collapse invariant violated: individually valid tokens must admit a shared modulus")

    collapse_modulus = max_m
    collapse_counts = [decode_mod_count(str(row["token"]), collapse_modulus) for row in positions]

    return {
        "schema": DUO_TOKEN_ONLY_SCHEDULE_IDENTIFIABILITY_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "modulusWindow": {"minModulus": min_m, "maxModulus": max_m, "width": max_m - min_m + 1},
        "positionCount": len(positions),
        "positions": positions,
        "sharedModulusSet": {
            "mod1Present": mod1_shared,
            "ordinaryPresent": all_ordinary,
            "ordinaryStart": ordinary_shared_start,
            "ordinaryEnd": ordinary_shared_end,
            "ordinaryCount": ordinary_shared_count,
            "totalCandidateCount": shared_candidate_count,
        },
        "collapseWitness": {
            "modulus": collapse_modulus,
            "modulusHistory": [collapse_modulus] * len(positions),
            "decodedCounts": collapse_counts,
            "scheduleOrder": 0,
        },
        "orderZeroCompatible": True,
        "minimumCompatibleFiniteDifferenceOrderFromTokensAlone": 0,
        "nonzeroScheduleOrderIdentifiableFromTokensAlone": False,
        "identifiability": "nonzero-modulus-schedule-not-identifiable-from-tokens-alone",
        "theorem": {
            "ordinaryCandidateSet": "C_i=[max(L,2,r_i+1),U] whenever nonempty",
            "sharedOrdinaryIntersection": "intersection(C_i)=[max_i max(L,2,r_i+1),U]",
            "upperBoundCollapse": "if every token is individually valid in [L,U], U is valid for every token",
            "mod1Boundary": "when U=1, individual validity requires every token to be canonical Mod 1 and the shared modulus is 1",
            "consequence": "token-only evidence cannot exclude the constant order-0 modulus history",
        },
        "additionalEvidenceRequiredForNonzeroOrder": [
            "independently-witnessed-modulus-values",
            "independent-external-counts",
            "known-relative-count-distances",
            "independently-witnessed-schedule-parameters-or-change-constraints",
        ],
        "securityInterpretation": "none-representational-identifiability-boundary-only",
        "authority": False,
    }
