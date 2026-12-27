from __future__ import annotations

"""Relative-distance modulus inference for DUO-Math Numerals v0.1.

This module is diagnostic only. It infers modulus candidates from two visible
DUO tokens plus a known signed external-count delta, without requiring either
absolute count. It never supplies witness authority.
"""

from .duo_math import (
    DUO_LEFT_ALPHABET,
    DUO_MATH_PROFILE,
    DUO_NUMERAL_STANDARD,
    DUO_RIGHT_ALPHABET,
    count_from_right_identity,
    decode_magnitude,
)

DUO_RELATIVE_MODULUS_RESOLUTION_SCHEMA = "xavi-duo-relative-modulus-resolution/v1"


def _parse_positive_token(token: str) -> dict[str, object]:
    if not isinstance(token, str) or not token:
        raise ValueError("DUO token must be nonempty text")
    if token.startswith("-"):
        raise ValueError("relative modulus resolution is defined for positive-hand DUO tokens")
    if token[0] not in "123456789":
        raise ValueError("DUO token must begin with realized digit 1..9")
    i = 1
    while i < len(token) and token[i] in DUO_LEFT_ALPHABET:
        i += 1
    left = token[:i]
    right = token[i:]
    if any(ch not in DUO_RIGHT_ALPHABET for ch in right):
        raise ValueError("DUO token must use left A..J then right a..j identities")
    return {
        "token": token,
        "leftOrdinal": decode_magnitude(left),
        "leftOrdinalGlyph": left,
        "rightIdentityOrdinal": count_from_right_identity(right),
        "rightIdentity": right,
    }


def resolve_relative_modulus(
    from_token: str,
    to_token: str,
    delta_count: int,
    *,
    min_modulus: int = 1,
    max_modulus: int | None = None,
) -> dict[str, object]:
    """Resolve modulus candidates from two DUO tokens and ``N_to-N_from``.

    For ordinary ``M>1`` tokens ``H(r1)R(c1)`` and ``H(r2)R(c2)``::

        deltaN = (c2-c1)(M-1) + (r2-r1)

    so a nonzero cycle delta gives one algebraic modulus candidate. A zero
    cycle delta gives either an interval family or no ordinary solution. Mod 1
    is evaluated separately under its exact ``1R(N)`` rule.
    """
    if type(delta_count) is not int:
        raise ValueError("delta count must be an integer")
    if type(min_modulus) is not int or min_modulus < 1:
        raise ValueError("min modulus must be >= 1")
    if max_modulus is not None and (type(max_modulus) is not int or max_modulus < 1):
        raise ValueError("max modulus must be >= 1")
    if max_modulus is not None and max_modulus < min_modulus:
        raise ValueError("max modulus must be >= min modulus")

    a = _parse_positive_token(from_token)
    b = _parse_positive_token(to_token)
    r1, c1 = int(a["leftOrdinal"]), int(a["rightIdentityOrdinal"])
    r2, c2 = int(b["leftOrdinal"]), int(b["rightIdentityOrdinal"])
    delta_r = r2 - r1
    delta_c = c2 - c1
    numerator = delta_count - delta_r

    in_mod1_window = min_modulus <= 1 and (max_modulus is None or max_modulus >= 1)
    mod1_present = (
        in_mod1_window
        and r1 == 1
        and r2 == 1
        and c1 >= 1
        and c2 >= 1
        and delta_count == delta_c
    )

    minimum_valid_modulus = max(r1, r2) + 1
    ordinary_kind = "none"
    ordinary_present = False
    exact_modulus: int | None = None
    candidate_start: int | None = None
    candidate_end: int | None = None
    candidate_count: int | None = 0
    ordinary_unbounded = False
    divisible: bool | None = None

    if delta_c == 0:
        if delta_count == delta_r:
            ordinary_kind = "family"
            start = max(2, minimum_valid_modulus, min_modulus)
            if max_modulus is None:
                ordinary_present = True
                candidate_start = start
                candidate_count = None
                ordinary_unbounded = True
            elif start <= max_modulus:
                ordinary_present = True
                candidate_start = start
                candidate_end = max_modulus
                candidate_count = max_modulus - start + 1
    else:
        divisible = numerator % delta_c == 0
        if divisible:
            modulus = numerator // delta_c + 1
            if (
                modulus >= max(2, minimum_valid_modulus, min_modulus)
                and (max_modulus is None or modulus <= max_modulus)
            ):
                ordinary_kind = "unique"
                ordinary_present = True
                exact_modulus = modulus
                candidate_start = modulus
                candidate_end = modulus
                candidate_count = 1

    if ordinary_unbounded:
        total_candidate_count: int | None = None
        solution_kind = "unbounded-family"
        unique_modulus = None
    else:
        total_candidate_count = (1 if mod1_present else 0) + int(candidate_count or 0)
        if total_candidate_count == 0:
            solution_kind = "none"
            unique_modulus = None
        elif total_candidate_count == 1:
            solution_kind = "unique"
            unique_modulus = 1 if mod1_present else candidate_start
        else:
            solution_kind = "bounded-family"
            unique_modulus = None

    return {
        "schema": DUO_RELATIVE_MODULUS_RESOLUTION_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "from": a,
        "to": b,
        "deltaCount": delta_count,
        "delta": {
            "deltaRemainder": delta_r,
            "deltaCycle": delta_c,
            "numerator": numerator,
            "equation": "deltaN=deltaC*(M-1)+deltaR",
        },
        "modulusWindow": {"minModulus": min_modulus, "maxModulus": max_modulus},
        "mod1": {
            "present": mod1_present,
            "modulus": 1 if mod1_present else None,
            "fromCount": c1 if mod1_present else None,
            "toCount": c2 if mod1_present else None,
        },
        "ordinary": {
            "present": ordinary_present,
            "kind": ordinary_kind,
            "minimumValidModulus": minimum_valid_modulus,
            "deltaCycle": delta_c,
            "deltaRemainder": delta_r,
            "numerator": numerator,
            "divisibleByDeltaCycle": divisible,
            "exactModulus": exact_modulus,
            "candidateModulusStart": candidate_start,
            "candidateModulusEnd": candidate_end,
            "candidateCount": candidate_count,
            "unboundedAbove": ordinary_unbounded,
        },
        "solutionKind": solution_kind,
        "totalCandidateCount": total_candidate_count,
        "uniqueModulus": unique_modulus,
        "authority": False,
    }
