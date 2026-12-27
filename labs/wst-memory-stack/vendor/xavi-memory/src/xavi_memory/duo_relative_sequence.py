from __future__ import annotations

"""Translation-invariant DUO shared-modulus inference from relative offsets.

This diagnostic layer consumes visible DUO tokens plus signed relative coordinates.
It may recover a common modulus and, when unique, the decoded absolute counts, but
it never supplies witness authority.
"""

from collections.abc import Mapping, Sequence

from .duo_math import DUO_MATH_PROFILE, DUO_NUMERAL_STANDARD, decode_mod_count
from .duo_relative_modulus import resolve_relative_modulus

DUO_RELATIVE_SEQUENCE_RESOLUTION_SCHEMA = "xavi-duo-relative-sequence-resolution/v1"


def resolve_relative_sequence(
    observations: Sequence[Mapping[str, object]],
    *,
    min_modulus: int = 1,
    max_modulus: int | None = None,
) -> dict[str, object]:
    """Resolve one modulus shared by tokens with known relative coordinates.

    Only offset differences matter. For anchor observation 0 and each later i,
    the solver applies the exact pair law to ``offset_i-offset_0`` and intersects
    all compatible modulus sets analytically.
    """
    if type(min_modulus) is not int or min_modulus < 1:
        raise ValueError("min modulus must be >= 1")
    if max_modulus is not None and (type(max_modulus) is not int or max_modulus < 1):
        raise ValueError("max modulus must be >= 1")
    if max_modulus is not None and max_modulus < min_modulus:
        raise ValueError("max modulus must be >= min modulus")
    if isinstance(observations, (str, bytes)) or not isinstance(observations, Sequence) or len(observations) < 2:
        raise ValueError("observations must contain at least two token/offset mappings")

    rows: list[dict[str, object]] = []
    for index, row in enumerate(observations):
        if not isinstance(row, Mapping):
            raise ValueError(f"observation {index} must be a mapping")
        token = row.get("token")
        offset = row.get("offset")
        if not isinstance(token, str) or not token:
            raise ValueError(f"observation {index} token must be nonempty text")
        if type(offset) is not int:
            raise ValueError(f"observation {index} offset must be an integer")
        rows.append({"index": index, "token": token, "offset": offset})

    anchor = rows[0]
    constraints: list[dict[str, object]] = []
    resolutions: list[dict[str, object]] = []
    for row in rows[1:]:
        delta = int(row["offset"]) - int(anchor["offset"])
        resolution = resolve_relative_modulus(
            str(anchor["token"]),
            str(row["token"]),
            delta,
            min_modulus=min_modulus,
            max_modulus=max_modulus,
        )
        resolutions.append(resolution)
        constraints.append(
            {
                "index": row["index"],
                "token": row["token"],
                "offset": row["offset"],
                "deltaFromAnchor": delta,
                "resolution": resolution,
            }
        )

    mod1_present = all(bool(r["mod1"]["present"]) for r in resolutions)  # type: ignore[index]
    ordinary_present = all(bool(r["ordinary"]["present"]) for r in resolutions)  # type: ignore[index]
    ordinary_start: int | None = None
    ordinary_end: int | None = None
    ordinary_count: int | None = 0
    ordinary_unbounded = False

    if ordinary_present:
        starts = [int(r["ordinary"]["candidateModulusStart"]) for r in resolutions]  # type: ignore[index]
        ends = [r["ordinary"]["candidateModulusEnd"] for r in resolutions]  # type: ignore[index]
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
        unique_modulus = None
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

    ordinary_kind = (
        "none"
        if not ordinary_present
        else "family"
        if ordinary_unbounded or int(ordinary_count or 0) > 1
        else "unique"
    )

    decoded_sequence: list[dict[str, object]] | None = None
    translation_constant: int | None = None
    offsets_verified: bool | None = None
    if unique_modulus is not None:
        decoded_sequence = []
        translations: list[int] = []
        for row in rows:
            count = decode_mod_count(str(row["token"]), unique_modulus)
            translation = count - int(row["offset"])
            translations.append(translation)
            decoded_sequence.append({**row, "count": count})
        translation_constant = translations[0]
        offsets_verified = all(value == translation_constant for value in translations)
        if not offsets_verified:
            raise AssertionError("relative-sequence resolution produced inconsistent translated counts")

    return {
        "schema": DUO_RELATIVE_SEQUENCE_RESOLUTION_SCHEMA,
        "standard": DUO_NUMERAL_STANDARD,
        "profile": DUO_MATH_PROFILE,
        "observationCount": len(rows),
        "anchor": anchor,
        "observations": rows,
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
        "decodedSequence": decoded_sequence,
        "translationConstant": translation_constant,
        "offsetsVerified": offsets_verified,
        "translationInvariant": True,
        "authority": False,
    }
