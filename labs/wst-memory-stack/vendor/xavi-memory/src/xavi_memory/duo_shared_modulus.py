from __future__ import annotations

"""Analytic shared-modulus inference for DUO-Math Numerals v0.1.

This module is deliberately downstream of the canonical DUO codec.  It can
intersect independently witnessed token/count constraints, but it never grants
truth authority and never substitutes for an explicit modulus-bound numeral
context at a witness gate.
"""

from collections.abc import Iterable, Mapping

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD, resolve_modulus_for_count

DUO_SHARED_MODULUS_RESOLUTION_SCHEMA_VERSION = "xavi-duo-shared-modulus-resolution/v1"


def resolve_shared_modulus(
    observations: Iterable[Mapping[str, object]],
    *,
    min_modulus: int = 1,
    max_modulus: int | None = None,
) -> dict[str, object]:
    """Intersect modulus constraints for observations that share one DUO context."""
    if type(min_modulus) is not int or min_modulus < 1:
        raise ValueError("min modulus must be >= 1")
    if max_modulus is not None and (type(max_modulus) is not int or max_modulus < 1):
        raise ValueError("max modulus must be >= 1")
    if max_modulus is not None and max_modulus < min_modulus:
        raise ValueError("max modulus must be >= min modulus")
    if isinstance(observations, (str, bytes, Mapping)):
        raise ValueError("observations must be a nonempty iterable of mappings")
    try:
        rows = list(observations)
    except TypeError as exc:
        raise ValueError("observations must be a nonempty iterable of mappings") from exc
    if not rows:
        raise ValueError("observations must not be empty")

    constraints: list[dict[str, object]] = []
    resolutions: list[dict[str, object]] = []
    for index, row in enumerate(rows):
        if not isinstance(row, Mapping):
            raise ValueError(f"observation {index} must be a mapping")
        token = row.get("token")
        external_count = row.get("external_count") if "external_count" in row else row.get("externalCount")
        resolution = resolve_modulus_for_count(
            token,  # type: ignore[arg-type]
            external_count,  # type: ignore[arg-type]
            min_modulus=min_modulus,
            max_modulus=max_modulus,
        )
        resolutions.append(resolution)
        constraints.append(
            {
                "index": index,
                "token": resolution["coreToken"],
                "externalCount": resolution["externalCount"],
                "solutionKind": resolution["solutionKind"],
                "resolution": resolution,
            }
        )

    mod1_present = all(bool(result["mod1"]["present"]) for result in resolutions)  # type: ignore[index]
    ordinary_present = all(bool(result["ordinary"]["present"]) for result in resolutions)  # type: ignore[index]
    ordinary_start: int | None = None
    ordinary_end: int | None = None
    ordinary_count: int | None = 0
    ordinary_unbounded = False

    if ordinary_present:
        starts = [int(result["ordinary"]["candidateModulusStart"]) for result in resolutions]  # type: ignore[index]
        ends = [result["ordinary"]["candidateModulusEnd"] for result in resolutions]  # type: ignore[index]
        ordinary_start = max(starts)
        finite_ends = [int(end) for end in ends if end is not None]
        ordinary_end = min(finite_ends) if finite_ends else None
        if ordinary_end is not None and ordinary_start > ordinary_end:
            ordinary_present = False
            ordinary_start = None
            ordinary_end = None
            ordinary_count = 0
        elif ordinary_end is None:
            ordinary_count = None
            ordinary_unbounded = True
        else:
            ordinary_count = ordinary_end - ordinary_start + 1

    if not ordinary_present:
        ordinary_start = None
        ordinary_end = None
        ordinary_count = 0
        ordinary_unbounded = False

    if ordinary_unbounded:
        total_candidate_count: int | None = None
        solution_kind = "unbounded-family"
        unique_modulus: int | None = None
    else:
        total_candidate_count = (1 if mod1_present else 0) + int(ordinary_count or 0)
        if total_candidate_count == 0:
            solution_kind = "none"
            unique_modulus = None
        elif total_candidate_count == 1:
            solution_kind = "unique"
            unique_modulus = 1 if mod1_present else ordinary_start
        else:
            solution_kind = "bounded-family"
            unique_modulus = None

    if not ordinary_present:
        ordinary_kind = "none"
    elif ordinary_unbounded or int(ordinary_count or 0) > 1:
        ordinary_kind = "family"
    else:
        ordinary_kind = "unique"

    return {
        "schema": DUO_SHARED_MODULUS_RESOLUTION_SCHEMA_VERSION,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "observationCount": len(constraints),
        "modulusWindow": {"minModulus": min_modulus, "maxModulus": max_modulus},
        "constraints": constraints,
        "mod1": {"present": mod1_present, "modulus": 1 if mod1_present else None},
        "ordinary": {
            "kind": ordinary_kind,
            "present": ordinary_present,
            "candidateModulusStart": ordinary_start,
            "candidateModulusEnd": ordinary_end,
            "candidateCount": ordinary_count,
            "unboundedAbove": ordinary_unbounded,
        },
        "solutionKind": solution_kind,
        "uniqueModulus": unique_modulus,
        "totalCandidateCount": total_candidate_count,
        "unbounded": ordinary_unbounded,
        "authority": False,
    }
