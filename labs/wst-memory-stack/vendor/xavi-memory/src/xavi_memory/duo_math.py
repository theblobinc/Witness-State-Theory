from __future__ import annotations

"""Canonical DUO-Math Numerals v0.1 codec for Xavi backend and witness gates.

The active DUO standard is one-origin and deliberately has no native ``0``
digit. Raw realized counts use a decimal-looking 1..9 hand plus a recursive
uppercase A..J continuation. Adjustable-mod notation adds a separate recursive
lowercase a..j modular identity.

Examples (raw): 1,2,...,9,1A,2A,...,9A,1B,...,1J,2J,...,1AA,...
Examples (Mod 5): 1,2,3,4,1a,2a,3a,4a,1b,...

Machine/storage zero-origin offsets may exist only at explicit codec boundaries.
"""

DUO_NUMERAL_STANDARD = "DUO-Math Numerals v0.1"
DUO_MATH_PROFILE = "xavi-duo-math/numerals-v0.1"
DUO_TOKEN_AMBIGUITY_WINDOW_SCHEMA_VERSION = "xavi-duo-token-ambiguity-window/v1"
DUO_COUNT_MODULUS_BANDS_SCHEMA_VERSION = "xavi-duo-count-modulus-bands/v1"
DUO_TOKEN_COUNT_MODULUS_RESOLUTION_SCHEMA_VERSION = "xavi-duo-token-count-modulus-resolution/v1"
DUO_NUMERAL_CONTEXT_SCHEMA_VERSION = "xavi-duo-math/numeral-context/v1"
# Mod 1 is the canonical absolute-count transport for Memory witness ordinals.
# Domain-specific/front-end views must provide their own explicit modulus.
DUO_WITNESS_MODULUS = 1
DUO_LEFT_ALPHABET = "ABCDEFGHIJ"
DUO_RIGHT_ALPHABET = "abcdefghij"


def _bijective_encode(value: int, alphabet: str, *, field: str) -> str:
    if type(value) is not int or value < 0:
        raise ValueError(f"{field} must be a nonnegative codec integer")
    if value == 0:
        return ""
    base = len(alphabet)
    chars: list[str] = []
    while value > 0:
        value -= 1
        chars.append(alphabet[value % base])
        value //= base
    return "".join(reversed(chars))


def _bijective_decode(text: str, alphabet: str, *, field: str) -> int:
    if not isinstance(text, str):
        raise ValueError(f"{field} must be text")
    if text == "":
        return 0
    lookup = {ch: i + 1 for i, ch in enumerate(alphabet)}
    value = 0
    base = len(alphabet)
    for ch in text:
        digit = lookup.get(ch)
        if digit is None:
            raise ValueError(f"{field} must contain only {alphabet[0]}..{alphabet[-1]}")
        value = value * base + digit
    return value


def left_continuation_from_group(group: int) -> str:
    """Encode the zero-origin group after a realized 1..9 hand using A..J."""
    return _bijective_encode(group, DUO_LEFT_ALPHABET, field="left continuation group")


def group_from_left_continuation(text: str) -> int:
    return _bijective_decode(text, DUO_LEFT_ALPHABET, field="left continuation")


def right_identity_from_count(count: int) -> str:
    """R(0) is empty; R(1..10)=a..j; then aa,ab,... bijectively."""
    return _bijective_encode(count, DUO_RIGHT_ALPHABET, field="right identity count")


def count_from_right_identity(text: str) -> int:
    return _bijective_decode(text, DUO_RIGHT_ALPHABET, field="right identity")


def encode_magnitude(magnitude: int) -> str:
    """Encode a positive realized count H(r): 1..9,1A..9A,1B,..."""
    if type(magnitude) is not int or magnitude < 1:
        raise ValueError("magnitude must be >= 1; zero does not exist")
    group = (magnitude - 1) // 9
    digit = ((magnitude - 1) % 9) + 1
    return f"{digit}{left_continuation_from_group(group)}"


def decode_magnitude(symbol: str) -> int:
    if not isinstance(symbol, str) or not symbol:
        raise ValueError("magnitude symbol must be nonempty text")
    if symbol.startswith("-"):
        raise ValueError("magnitude symbol must be unsigned")
    digit_text, continuation = symbol[0], symbol[1:]
    if digit_text not in "123456789":
        raise ValueError("zeroless magnitude digit must be 1..9")
    group = group_from_left_continuation(continuation)
    return group * 9 + int(digit_text)


def encode_mod_count(count: int, modulus: int) -> str:
    """Encode positive count N under DUO Mod M.

    For M>1, S=M-1 and N=c*S+r with 1<=r<=S, then H(r)R(c).
    For M=1, the canonical stream is 1R(N).
    """
    if type(count) is not int or count < 1:
        raise ValueError("count must be >= 1; zero does not exist")
    if type(modulus) is not int or modulus < 1:
        raise ValueError("modulus must be >= 1")
    if modulus == 1:
        return "1" + right_identity_from_count(count)
    span = modulus - 1
    remainder = ((count - 1) % span) + 1
    cycles = (count - 1) // span
    return encode_magnitude(remainder) + right_identity_from_count(cycles)


def decode_mod_count(symbol: str, modulus: int) -> int:
    if not isinstance(symbol, str) or not symbol:
        raise ValueError("DUO numeral must be nonempty text")
    if type(modulus) is not int or modulus < 1:
        raise ValueError("modulus must be >= 1")
    if symbol[0] not in "123456789":
        raise ValueError("DUO numeral must begin with realized digit 1..9")

    i = 1
    while i < len(symbol) and symbol[i] in DUO_LEFT_ALPHABET:
        i += 1
    left = symbol[:i]
    right = symbol[i:]
    if any(ch not in DUO_RIGHT_ALPHABET for ch in right):
        raise ValueError("right modular identity must contain only a..j")

    if modulus == 1:
        if left != "1" or not right:
            raise ValueError("DUO Mod 1 numeral must be exactly 1R(N) with N>=1")
        return count_from_right_identity(right)

    remainder = decode_magnitude(left)
    span = modulus - 1
    if remainder > span:
        raise ValueError("left realized state exceeds modulus span M-1")
    cycles = count_from_right_identity(right)
    return cycles * span + remainder


def decompose_mod_count(count: int, modulus: int) -> dict[str, int | str]:
    """Return the complete modulus-bound identity for one positive count.

    A DUO numeral is not globally identified by its glyph.  Its canonical
    identity is this decomposition together with the selected modulus.
    """
    numeral = encode_mod_count(count, modulus)
    if modulus == 1:
        return {
            "schema_version": DUO_NUMERAL_CONTEXT_SCHEMA_VERSION,
            "profile": DUO_MATH_PROFILE,
            "external_count": count,
            "modulus": 1,
            "mode": "mod1-stream",
            "span": 0,
            "remainder": 1,
            "cycle": count,
            "left": "1",
            "right": right_identity_from_count(count),
            "numeral": numeral,
        }
    span = modulus - 1
    remainder = ((count - 1) % span) + 1
    cycle = (count - 1) // span
    return {
        "schema_version": DUO_NUMERAL_CONTEXT_SCHEMA_VERSION,
        "profile": DUO_MATH_PROFILE,
        "external_count": count,
        "modulus": modulus,
        "mode": "adjustable-mod",
        "span": span,
        "remainder": remainder,
        "cycle": cycle,
        "left": encode_magnitude(remainder),
        "right": right_identity_from_count(cycle),
        "numeral": numeral,
    }


def project_mod_count(count: int, moduli: list[int] | tuple[int, ...]) -> list[dict[str, int | str]]:
    """Project one external count into several explicit DUO modulus contexts."""
    if type(count) is not int or count < 1:
        raise ValueError("count must be >= 1; zero does not exist")
    out: list[dict[str, int | str]] = []
    for modulus in moduli:
        out.append(decompose_mod_count(count, modulus))
    return out


def count_modulus_band_count(count: int) -> int:
    """Exact number of distinct positive quotient bands through DUO Mod N."""
    if type(count) is not int or count < 1:
        raise ValueError("count must be >= 1; zero does not exist")
    n = count - 1
    if n == 0:
        return 0
    from math import isqrt
    root = isqrt(n)
    return 2 * root - (1 if n // root == root else 0)


def count_modulus_bands(
    count: int,
    *,
    max_modulus: int | None = None,
    max_bands: int | None = 100000,
) -> dict[str, object]:
    """Compress one fixed count across changing DUO moduli into quotient bands.

    For n=N-1 and d=M-1, ``cycle=floor(n/d)`` is constant on each
    quotient band. Inside one band the left coordinate is the affine ramp
    ``r(M)=N-cycle*(M-1)`` with slope ``-cycle``. The implementation jumps
    directly between band boundaries instead of scanning every modulus.
    """
    if type(count) is not int or count < 1:
        raise ValueError("count must be >= 1; zero does not exist")
    limit = count if max_modulus is None else max_modulus
    if type(limit) is not int or limit < 1:
        raise ValueError("max modulus must be >= 1")
    cap = 100000 if max_bands is None else max_bands
    if type(cap) is not int or cap < 1:
        raise ValueError("max bands must be >= 1")

    n = count - 1
    bands: list[dict[str, object]] = []
    complete_positive_band_count = count_modulus_band_count(count)
    if limit >= count and complete_positive_band_count > cap:
        raise ValueError(
            f"DUO modulus-band expansion requires {complete_positive_band_count} positive bands, exceeding maxBands {cap}"
        )
    positive_max_d = min(n, max(0, limit - 1))
    d = 1
    while d <= positive_max_d:
        if len(bands) >= cap:
            raise ValueError(f"DUO modulus-band expansion exceeds maxBands {cap}")
        cycle = n // d
        d_end = min(positive_max_d, n // cycle)
        start_modulus = d + 1
        end_modulus = d_end + 1
        start_left = count - cycle * d
        end_left = count - cycle * d_end
        ordinal = len(bands) + 1
        start_token = encode_mod_count(count, start_modulus)
        end_token = encode_mod_count(count, end_modulus)
        bands.append({
            "bandOrdinal": ordinal,
            "bandOrdinalGlyph": encode_magnitude(ordinal),
            "rightIdentityOrdinal": cycle,
            "rightIdentity": right_identity_from_count(cycle),
            "startModulus": start_modulus,
            "modulusStart": start_modulus,
            "startModulusOrdinalGlyph": encode_magnitude(start_modulus),
            "modulusStartOrdinalGlyph": encode_magnitude(start_modulus),
            "endModulus": end_modulus,
            "modulusEnd": end_modulus,
            "endModulusOrdinalGlyph": encode_magnitude(end_modulus),
            "modulusEndOrdinalGlyph": encode_magnitude(end_modulus),
            "modulusSpan": end_modulus - start_modulus + 1,
            "modulusCount": end_modulus - start_modulus + 1,
            "startLeftOrdinal": start_left,
            "leftOrdinalStart": start_left,
            "startLeftOrdinalGlyph": encode_magnitude(start_left),
            "leftOrdinalStartGlyph": encode_magnitude(start_left),
            "endLeftOrdinal": end_left,
            "leftOrdinalEnd": end_left,
            "endLeftOrdinalGlyph": encode_magnitude(end_left),
            "leftOrdinalEndGlyph": encode_magnitude(end_left),
            "leftDeltaPerModulus": -cycle,
            "leftOrdinalDeltaPerModulus": -cycle,
            "leftLaw": {"slope": -cycle, "intercept": count + cycle},
            "startToken": start_token,
            "tokenStart": start_token,
            "endToken": end_token,
            "tokenEnd": end_token,
            "fixedCount": count,
            "fixedCountOrdinalGlyph": encode_magnitude(count),
            "authority": False,
        })
        d = d_end + 1

    if limit > count:
        start_modulus = max(count + 1, 2)
        end_modulus = limit
        if start_modulus <= end_modulus:
            ordinal = len(bands) + 1
            raw_token = encode_magnitude(count)
            bands.append({
                "bandOrdinal": ordinal,
                "bandOrdinalGlyph": encode_magnitude(ordinal),
                "rightIdentityOrdinal": 0,
                "rightIdentity": "",
                "startModulus": start_modulus,
                "modulusStart": start_modulus,
                "startModulusOrdinalGlyph": encode_magnitude(start_modulus),
                "modulusStartOrdinalGlyph": encode_magnitude(start_modulus),
                "endModulus": end_modulus,
                "modulusEnd": end_modulus,
                "endModulusOrdinalGlyph": encode_magnitude(end_modulus),
                "modulusEndOrdinalGlyph": encode_magnitude(end_modulus),
                "modulusSpan": end_modulus - start_modulus + 1,
                "modulusCount": end_modulus - start_modulus + 1,
                "startLeftOrdinal": count,
                "leftOrdinalStart": count,
                "startLeftOrdinalGlyph": raw_token,
                "leftOrdinalStartGlyph": raw_token,
                "endLeftOrdinal": count,
                "leftOrdinalEnd": count,
                "endLeftOrdinalGlyph": raw_token,
                "leftOrdinalEndGlyph": raw_token,
                "leftDeltaPerModulus": 0,
                "leftOrdinalDeltaPerModulus": 0,
                "leftLaw": {"slope": 0, "intercept": count},
                "startToken": raw_token,
                "tokenStart": raw_token,
                "endToken": raw_token,
                "tokenEnd": raw_token,
                "fixedCount": count,
                "fixedCountOrdinalGlyph": raw_token,
                "authority": False,
            })

    positive_band_count = sum(1 for band in bands if int(band["rightIdentityOrdinal"]) > 0)
    from math import isqrt
    quotient_band_upper_bound = 0 if n == 0 else 2 * isqrt(n)
    count_glyph = encode_magnitude(count)
    return {
        "schema": DUO_COUNT_MODULUS_BANDS_SCHEMA_VERSION,
        "standard": DUO_NUMERAL_STANDARD,
        "count": count,
        "countOrdinalGlyph": count_glyph,
        "coordinateKind": "fixed-count-quotient-bands",
        "maxModulus": limit,
        "maxModulusOrdinalGlyph": encode_magnitude(limit),
        "mod1": {
            "modulus": 1,
            "token": encode_mod_count(count, 1),
            "rightIdentityOrdinal": count,
            "rightIdentity": right_identity_from_count(count),
            "authority": False,
        },
        "positiveBandCount": positive_band_count,
        "completePositiveBandCount": complete_positive_band_count,
        "expectedBandCount": complete_positive_band_count,
        "bandCount": len(bands),
        "quotientBandUpperBound": quotient_band_upper_bound,
        "rawOrdinalTail": {
            "fromModulus": count + 1,
            "modulusStart": count + 1,
            "fromModulusOrdinalGlyph": encode_magnitude(count + 1),
            "token": count_glyph,
            "unboundedAbove": True,
            "authority": False,
        },
        "zeroRightIdentityTail": {
            "fromModulus": count + 1,
            "modulusStart": count + 1,
            "fromModulusOrdinalGlyph": encode_magnitude(count + 1),
            "rightIdentityOrdinal": 0,
            "rightIdentity": "",
            "leftOrdinal": count,
            "leftOrdinalGlyph": count_glyph,
            "token": count_glyph,
            "unboundedAbove": True,
            "authority": False,
        },
        "duality": {
            "fixedTokenValueDeltaPerModulus": "+c",
            "fixedCountLeftDeltaPerModulus": "-c",
        },
        "bands": bands,
        "authority": False,
    }


def resolve_modulus_for_count(
    token: str,
    external_count: int,
    *,
    min_modulus: int = 1,
    max_modulus: int | None = None,
) -> dict[str, object]:
    """Resolve the modulus relation compatible with one token/count pair.

    This is diagnostic metadata only.  It may prove a unique compatible modulus,
    a bounded/unbounded constant family, or no solution, but it never supplies
    witness authority and never substitutes for an explicit modulus-bound
    numeral context at the gate.
    """
    if not isinstance(token, str) or not token:
        raise ValueError("DUO token must be nonempty text")
    if token.startswith("-"):
        raise ValueError("modulus resolution is defined for positive-hand DUO tokens")
    if type(external_count) is not int or external_count < 1:
        raise ValueError("external count must be >= 1; zero does not exist")
    if type(min_modulus) is not int or min_modulus < 1:
        raise ValueError("min modulus must be >= 1")
    if max_modulus is not None and (type(max_modulus) is not int or max_modulus < 1):
        raise ValueError("max modulus must be >= 1")
    if max_modulus is not None and max_modulus < min_modulus:
        raise ValueError("max modulus must be >= min modulus")
    if token[0] not in "123456789":
        raise ValueError("DUO token must begin with realized digit 1..9")

    i = 1
    while i < len(token) and token[i] in DUO_LEFT_ALPHABET:
        i += 1
    left = token[:i]
    right = token[i:]
    if any(ch not in DUO_RIGHT_ALPHABET for ch in right):
        raise ValueError("DUO token must use left A..J then right a..j identities")
    remainder = decode_magnitude(left)
    cycle = count_from_right_identity(right)
    minimum_valid_modulus = remainder + 1
    in_mod1_window = min_modulus <= 1 and (max_modulus is None or 1 <= max_modulus)
    mod1_present = in_mod1_window and remainder == 1 and cycle >= 1 and external_count == cycle

    ordinary_kind = "none"
    ordinary_present = False
    exact_modulus: int | None = None
    candidate_start: int | None = None
    candidate_end: int | None = None
    candidate_count: int | None = 0
    ordinary_unbounded = False
    numerator = external_count - remainder
    divisible: bool | None = None

    if cycle == 0:
        if external_count == remainder:
            ordinary_kind = "family"
            start = max(2, minimum_valid_modulus, min_modulus)
            if max_modulus is None:
                ordinary_present = True
                candidate_start = start
                candidate_end = None
                candidate_count = None
                ordinary_unbounded = True
            elif start <= max_modulus:
                ordinary_present = True
                candidate_start = start
                candidate_end = max_modulus
                candidate_count = max_modulus - start + 1
    else:
        divisible = numerator >= 0 and numerator % cycle == 0
        if divisible:
            modulus = numerator // cycle + 1
            if modulus >= max(2, minimum_valid_modulus, min_modulus) and (max_modulus is None or modulus <= max_modulus):
                ordinary_kind = "unique"
                ordinary_present = True
                exact_modulus = modulus
                candidate_start = modulus
                candidate_end = modulus
                candidate_count = 1

    finite_ordinary_count = int(candidate_count or 0) if candidate_count is not None else None
    if ordinary_unbounded:
        total_candidate_count: int | None = None
        solution_kind = "unbounded-family"
        unique_modulus = None
    else:
        total_candidate_count = (1 if mod1_present else 0) + int(finite_ordinary_count or 0)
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
        "schema": DUO_TOKEN_COUNT_MODULUS_RESOLUTION_SCHEMA_VERSION,
        "standard": DUO_NUMERAL_STANDARD,
        "token": token,
        "coreToken": token,
        "hand": "+",
        "externalCount": external_count,
        "externalCountOrdinalGlyph": encode_magnitude(external_count),
        "modulusWindow": {"minModulus": min_modulus, "maxModulus": max_modulus},
        "leftOrdinal": remainder,
        "leftOrdinalGlyph": encode_magnitude(remainder),
        "rightIdentityOrdinal": cycle,
        "rightIdentity": right_identity_from_count(cycle),
        "mod1": {
            "present": mod1_present,
            "modulus": 1 if mod1_present else None,
            "count": cycle if mod1_present else None,
            "token": token if mod1_present else None,
        },
        "ordinary": {
            "kind": ordinary_kind,
            "present": ordinary_present,
            "minimumValidModulus": minimum_valid_modulus,
            "equation": "N=c(M-1)+r",
            "numerator": numerator,
            "divisibleByCycle": divisible,
            "exactModulus": exact_modulus,
            "candidateModulusStart": candidate_start,
            "candidateModulusEnd": candidate_end,
            "candidateCount": candidate_count,
            "unboundedAbove": ordinary_unbounded,
        },
        "solutionKind": solution_kind,
        "uniqueModulus": unique_modulus,
        "totalCandidateCount": total_candidate_count,
        "unbounded": ordinary_unbounded,
        "authority": False,
    }


def token_ambiguity_window(token: str, *, min_modulus: int = 1, max_modulus: int) -> dict[str, object]:
    """Describe every legal meaning of one positive DUO token in a modulus window.

    This is deterministic representation metadata only.  It never supplies a
    modulus to a witness gate and carries no truth/learning authority.
    """
    if not isinstance(token, str) or not token:
        raise ValueError("DUO token must be nonempty text")
    if token.startswith("-"):
        raise ValueError("ambiguity window is defined for positive-hand DUO tokens")
    if type(min_modulus) is not int or min_modulus < 1:
        raise ValueError("min modulus must be >= 1")
    if type(max_modulus) is not int or max_modulus < 1:
        raise ValueError("max modulus must be >= 1")
    if max_modulus < min_modulus:
        raise ValueError("max modulus must be >= min modulus")
    if token[0] not in "123456789":
        raise ValueError("DUO token must begin with realized digit 1..9")

    i = 1
    while i < len(token) and token[i] in DUO_LEFT_ALPHABET:
        i += 1
    left = token[:i]
    right = token[i:]
    if any(ch not in DUO_RIGHT_ALPHABET for ch in right):
        raise ValueError("DUO token must use left A..J then right a..j identities")
    remainder = decode_magnitude(left)
    cycle = count_from_right_identity(right)

    mod1_present = min_modulus <= 1 <= max_modulus and remainder == 1 and cycle >= 1
    ordinary_start = max(2, remainder + 1, min_modulus)
    ordinary_end = max_modulus
    ordinary_candidate_count = max(0, ordinary_end - ordinary_start + 1)
    total_candidate_count = ordinary_candidate_count + (1 if mod1_present else 0)
    ordinary_first_count = cycle * (ordinary_start - 1) + remainder if ordinary_candidate_count else None
    ordinary_last_count = cycle * (ordinary_end - 1) + remainder if ordinary_candidate_count else None
    ordinary_distinct_value_count = 0 if not ordinary_candidate_count else (1 if cycle == 0 else ordinary_candidate_count)
    distinct_value_count = ordinary_distinct_value_count + (1 if mod1_present else 0)

    return {
        "schema": DUO_TOKEN_AMBIGUITY_WINDOW_SCHEMA_VERSION,
        "standard": DUO_NUMERAL_STANDARD,
        "token": token,
        "coreToken": token,
        "hand": "+",
        "modulusWindow": {"minModulus": min_modulus, "maxModulus": max_modulus},
        "leftOrdinal": remainder,
        "leftOrdinalGlyph": encode_magnitude(remainder),
        "rightIdentityOrdinal": cycle,
        "rightIdentity": right_identity_from_count(cycle),
        "ordinary": {
            "present": ordinary_candidate_count > 0,
            "minimumValidModulus": remainder + 1,
            "candidateModulusStart": ordinary_start if ordinary_candidate_count else None,
            "candidateModulusEnd": ordinary_end if ordinary_candidate_count else None,
            "candidateCount": ordinary_candidate_count,
            "valueLaw": {
                "slope": cycle,
                "intercept": remainder - cycle,
                "expression": "N(M)=c(M-1)+r",
            },
            "firstCount": ordinary_first_count,
            "lastCount": ordinary_last_count,
            "valueStepPerModulus": cycle,
            "distinctValueCount": ordinary_distinct_value_count,
        },
        "mod1": {"present": mod1_present, "count": cycle if mod1_present else None},
        "totalCandidateCount": total_candidate_count,
        "distinctValueCount": distinct_value_count,
        "modulusAmbiguous": total_candidate_count > 1,
        "valueAmbiguous": distinct_value_count > 1,
        "ambiguityKind": (
            "none" if total_candidate_count <= 1
            else ("modulus-and-value" if distinct_value_count > 1 else "modulus-only")
        ),
        "unboundedWithoutMaximumModulus": True,
        "authority": False,
    }


def encode_signed(value: int) -> str:
    if type(value) is not int:
        raise ValueError("value must be an exact integer at the conventional codec boundary")
    if value == 0:
        raise ValueError("zero does not exist in DUO-Math")
    if value in (-1, 1):
        return "1"
    symbol = encode_magnitude(abs(value))
    return f"-{symbol}" if value < 0 else symbol


def decode_signed(symbol: str) -> int | str:
    if not isinstance(symbol, str) or not symbol:
        raise ValueError("symbol must be nonempty text")
    if symbol == "1":
        return "-1/+1"
    negative = symbol.startswith("-")
    body = symbol[1:] if negative else symbol
    magnitude = decode_magnitude(body)
    if magnitude == 1:
        raise ValueError("signed unity must be written exactly as shared origin '1'")
    return -magnitude if negative else magnitude


def ordinal_from_codec_count(count: int) -> int:
    """Foreign zero-origin storage count -> strictly positive semantic ordinal."""
    if type(count) is not int or count < 0:
        raise ValueError("codec count must be >= 0")
    return count + 1


def codec_count_from_ordinal(ordinal: int) -> int:
    """Strictly positive semantic ordinal -> foreign zero-origin storage count."""
    if type(ordinal) is not int or ordinal < 1:
        raise ValueError("semantic ordinal must be >= 1")
    return ordinal - 1


def ordinal_label(ordinal: int) -> str:
    if type(ordinal) is not int or ordinal < 1:
        raise ValueError("semantic ordinal must be >= 1")
    return encode_magnitude(ordinal)
