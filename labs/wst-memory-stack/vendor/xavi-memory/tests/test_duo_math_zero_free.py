import pytest

from xavi_memory.duo_math import (
    DUO_LEFT_ALPHABET,
    DUO_COUNT_MODULUS_BANDS_SCHEMA_VERSION,
    DUO_MATH_PROFILE,
    DUO_NUMERAL_CONTEXT_SCHEMA_VERSION,
    DUO_NUMERAL_STANDARD,
    DUO_TOKEN_AMBIGUITY_WINDOW_SCHEMA_VERSION,
    DUO_TOKEN_COUNT_MODULUS_RESOLUTION_SCHEMA_VERSION,
    DUO_RIGHT_ALPHABET,
    DUO_WITNESS_MODULUS,
    codec_count_from_ordinal,
    count_from_right_identity,
    count_modulus_band_count,
    count_modulus_bands,
    decode_magnitude,
    decode_mod_count,
    decode_signed,
    decompose_mod_count,
    encode_magnitude,
    encode_mod_count,
    encode_signed,
    group_from_left_continuation,
    left_continuation_from_group,
    ordinal_from_codec_count,
    ordinal_label,
    project_mod_count,
    right_identity_from_count,
    resolve_modulus_for_count,
    token_ambiguity_window,
)


def test_profile_and_bounded_alphabets_are_canonical_v01():
    assert DUO_MATH_PROFILE == "xavi-duo-math/numerals-v0.1"
    assert DUO_LEFT_ALPHABET == "ABCDEFGHIJ"
    assert DUO_RIGHT_ALPHABET == "abcdefghij"


def test_raw_one_origin_left_hand_sequence():
    expected = {
        1: "1", 2: "2", 3: "3", 4: "4", 5: "5", 6: "6", 7: "7", 8: "8", 9: "9",
        10: "1A", 11: "2A", 12: "3A", 13: "4A", 14: "5A", 15: "6A", 16: "7A", 17: "8A", 18: "9A",
        19: "1B", 20: "2B", 90: "9I", 91: "1J", 99: "9J", 100: "1AA",
    }
    assert {n: encode_magnitude(n) for n in expected} == expected
    assert {symbol: decode_magnitude(symbol) for symbol in expected.values()} == {v: k for k, v in expected.items()}


def test_left_continuation_is_bijective_A_through_J_only():
    assert left_continuation_from_group(0) == ""
    assert left_continuation_from_group(1) == "A"
    assert left_continuation_from_group(10) == "J"
    assert left_continuation_from_group(11) == "AA"
    assert left_continuation_from_group(20) == "AJ"
    assert group_from_left_continuation("") == 0
    assert group_from_left_continuation("J") == 10
    assert group_from_left_continuation("AA") == 11
    with pytest.raises(ValueError):
        group_from_left_continuation("K")
    with pytest.raises(ValueError):
        group_from_left_continuation("a")


def test_right_identity_is_bijective_a_through_j_only():
    assert right_identity_from_count(0) == ""
    assert right_identity_from_count(1) == "a"
    assert right_identity_from_count(10) == "j"
    assert right_identity_from_count(11) == "aa"
    assert right_identity_from_count(20) == "aj"
    assert count_from_right_identity("") == 0
    assert count_from_right_identity("j") == 10
    assert count_from_right_identity("aa") == 11
    with pytest.raises(ValueError):
        count_from_right_identity("k")
    with pytest.raises(ValueError):
        count_from_right_identity("A")


def test_fixed_mod_examples_match_v01_standard():
    assert [encode_mod_count(n, 5) for n in range(1, 10)] == [
        "1", "2", "3", "4", "1a", "2a", "3a", "4a", "1b",
    ]
    assert [encode_mod_count(n, 10) for n in range(1, 12)] == [
        "1", "2", "3", "4", "5", "6", "7", "8", "9", "1a", "2a",
    ]
    assert [encode_mod_count(n, 11) for n in range(1, 13)] == [
        "1", "2", "3", "4", "5", "6", "7", "8", "9", "1A", "1a", "2a",
    ]


def test_mod_one_uses_1_plus_right_identity():
    assert encode_mod_count(1, 1) == "1a"
    assert encode_mod_count(10, 1) == "1j"
    assert encode_mod_count(11, 1) == "1aa"
    assert decode_mod_count("1a", 1) == 1
    assert decode_mod_count("1j", 1) == 10
    assert decode_mod_count("1aa", 1) == 11
    with pytest.raises(ValueError):
        decode_mod_count("1", 1)


def test_adjustable_mod_roundtrip_and_unique_decomposition():
    for modulus in range(1, 41):
        for count in range(1, 301):
            symbol = encode_mod_count(count, modulus)
            assert "0" not in symbol
            assert decode_mod_count(symbol, modulus) == count
            d = decompose_mod_count(count, modulus)
            assert d["schema_version"] == DUO_NUMERAL_CONTEXT_SCHEMA_VERSION
            assert d["profile"] == DUO_MATH_PROFILE
            assert d["external_count"] == count
            assert d["modulus"] == modulus
            assert d["numeral"] == symbol
            if modulus > 1:
                assert d["mode"] == "adjustable-mod"
                assert count == d["cycle"] * d["span"] + d["remainder"]
                assert d["span"] == modulus - 1
                assert 1 <= d["remainder"] <= modulus - 1
            else:
                assert d["mode"] == "mod1-stream"
                assert d["span"] == 0
                assert d["cycle"] == count
                assert d["left"] == "1"


def test_raw_magnitude_never_accepts_right_identity_letters():
    assert encode_magnitude(10) == "1A"
    with pytest.raises(ValueError):
        decode_magnitude("1a")
    with pytest.raises(ValueError):
        decode_magnitude("1z")
    with pytest.raises(ValueError):
        decode_mod_count("1z", 5)


def test_signed_mirror_uses_new_left_hand_grammar_and_shared_origin():
    assert encode_signed(-19) == "-1B"
    assert encode_signed(-18) == "-9A"
    assert encode_signed(-10) == "-1A"
    assert encode_signed(-9) == "-9"
    assert encode_signed(-2) == "-2"
    assert encode_signed(-1) == "1"
    assert encode_signed(1) == "1"
    assert encode_signed(10) == "1A"
    assert decode_signed("1") == "-1/+1"
    assert decode_signed("-2") == -2
    assert decode_signed("1A") == 10
    with pytest.raises(ValueError):
        decode_signed("1a")


def test_zero_is_not_a_native_duo_count():
    with pytest.raises(ValueError):
        encode_signed(0)
    with pytest.raises(ValueError):
        encode_magnitude(0)
    with pytest.raises(ValueError):
        encode_mod_count(0, 10)
    with pytest.raises(ValueError):
        decode_magnitude("0")


def test_storage_codec_boundary_never_exposes_zero_semantic_ordinal():
    assert ordinal_from_codec_count(0) == 1
    assert ordinal_label(ordinal_from_codec_count(0)) == "1"
    assert codec_count_from_ordinal(1) == 0
    for raw in range(256):
        ordinal = ordinal_from_codec_count(raw)
        assert ordinal >= 1
        label = ordinal_label(ordinal)
        assert "0" not in label
        assert not any(ch in DUO_RIGHT_ALPHABET for ch in label)
        assert decode_magnitude(label) == ordinal


def test_same_external_count_shifts_deterministically_across_moduli():
    projected = project_mod_count(20, (3, 5, 10, 11, 19, 20))
    assert [row["numeral"] for row in projected] == [
        "2i", "4d", "2b", "1Aa", "2a", "1a",
    ]
    assert all(row["external_count"] == 20 for row in projected)
    assert [row["modulus"] for row in projected] == [3, 5, 10, 11, 19, 20]


def test_fixed_symbol_value_is_affine_in_modulus_when_legal():
    # 2b has remainder r=2 and cycle c=2, so N=2(M-1)+2=2M.
    for modulus in range(3, 31):
        assert decode_mod_count("2b", modulus) == 2 * modulus
    with pytest.raises(ValueError):
        decode_mod_count("2b", 2)


def test_left_symbol_legality_depends_on_modulus():
    # 1A is left-state 10. It is legal only when M-1 >= 10.
    for modulus in range(11, 31):
        assert decode_mod_count("1A", modulus) == 10
    for modulus in range(1, 11):
        with pytest.raises(ValueError):
            decode_mod_count("1A", modulus)


def test_memory_witness_uses_explicit_mod1_absolute_transport():
    assert DUO_WITNESS_MODULUS == 1
    assert decompose_mod_count(1, DUO_WITNESS_MODULUS)["numeral"] == "1a"
    assert decompose_mod_count(10, DUO_WITNESS_MODULUS)["numeral"] == "1j"
    assert decompose_mod_count(11, DUO_WITNESS_MODULUS)["numeral"] == "1aa"


def test_token_ambiguity_window_distinguishes_modulus_only_from_value_ambiguity():
    one_a_upper = token_ambiguity_window("1A", min_modulus=1, max_modulus=20)
    assert one_a_upper["schema"] == DUO_TOKEN_AMBIGUITY_WINDOW_SCHEMA_VERSION
    assert one_a_upper["standard"] == DUO_NUMERAL_STANDARD
    assert one_a_upper["totalCandidateCount"] == 10
    assert one_a_upper["distinctValueCount"] == 1
    assert one_a_upper["ambiguityKind"] == "modulus-only"
    assert one_a_upper["ordinary"]["minimumValidModulus"] == 11
    assert one_a_upper["ordinary"]["firstCount"] == 10
    assert one_a_upper["ordinary"]["lastCount"] == 10

    one_a = token_ambiguity_window("1a", min_modulus=1, max_modulus=20)
    assert one_a["totalCandidateCount"] == 20
    assert one_a["distinctValueCount"] == 20
    assert one_a["ambiguityKind"] == "modulus-and-value"
    assert one_a["mod1"] == {"present": True, "count": 1}
    assert one_a["ordinary"]["valueLaw"] == {
        "slope": 1, "intercept": 0, "expression": "N(M)=c(M-1)+r"
    }

    two_b = token_ambiguity_window("2b", min_modulus=1, max_modulus=20)
    assert two_b["ordinary"]["minimumValidModulus"] == 3
    assert two_b["ordinary"]["valueStepPerModulus"] == 2
    assert two_b["ordinary"]["firstCount"] == 6
    assert two_b["ordinary"]["lastCount"] == 40


def test_token_ambiguity_window_matches_direct_decode_over_broad_grid():
    tokens = [
        encode_magnitude(r) + right_identity_from_count(c)
        for r in (1, 2, 3, 9, 10, 11, 19, 37, 100)
        for c in (0, 1, 2, 3, 10, 11, 20)
    ]
    windows = ((1, 1), (1, 2), (1, 10), (2, 10), (5, 37), (1, 100), (11, 137), (50, 257))
    checked = 0
    for token in tokens:
        for minimum, maximum in windows:
            window = token_ambiguity_window(token, min_modulus=minimum, max_modulus=maximum)
            brute = []
            for modulus in range(minimum, maximum + 1):
                try:
                    brute.append((modulus, decode_mod_count(token, modulus)))
                except ValueError:
                    pass
            distinct = {count for _, count in brute}
            assert window["totalCandidateCount"] == len(brute)
            assert window["distinctValueCount"] == len(distinct)
            assert window["modulusAmbiguous"] is (len(brute) > 1)
            assert window["valueAmbiguous"] is (len(distinct) > 1)
            if window["ordinary"]["present"]:
                ordinary = [(m, n) for m, n in brute if m > 1]
                assert window["ordinary"]["candidateModulusStart"] == ordinary[0][0]
                assert window["ordinary"]["candidateModulusEnd"] == ordinary[-1][0]
                assert window["ordinary"]["firstCount"] == ordinary[0][1]
                assert window["ordinary"]["lastCount"] == ordinary[-1][1]
            checked += 1
    assert checked == 504


def test_token_ambiguity_window_is_positive_hand_bounded_metadata():
    with pytest.raises(ValueError):
        token_ambiguity_window("-2b", min_modulus=1, max_modulus=20)
    with pytest.raises(ValueError):
        token_ambiguity_window("2b", min_modulus=20, max_modulus=10)
    with pytest.raises(ValueError):
        token_ambiguity_window("0", min_modulus=1, max_modulus=20)


def test_fixed_count_modulus_bands_expand_exactly_to_the_full_sweep():
    for count in (1, 2, 3, 10, 20, 37, 100, 137, 256, 1000):
        for maximum in (count, count + 7):
            result = count_modulus_bands(count, max_modulus=maximum)
            assert result["schema"] == DUO_COUNT_MODULUS_BANDS_SCHEMA_VERSION
            assert result["standard"] == DUO_NUMERAL_STANDARD
            assert result["authority"] is False
            covered = []
            for band in result["bands"]:
                assert band["authority"] is False
                c = band["rightIdentityOrdinal"]
                for modulus in range(band["startModulus"], band["endModulus"] + 1):
                    expected_left = band["leftLaw"]["slope"] * modulus + band["leftLaw"]["intercept"]
                    direct = decompose_mod_count(count, modulus)
                    assert expected_left == direct["remainder"]
                    assert band["leftDeltaPerModulus"] == -c
                    assert band["leftOrdinalDeltaPerModulus"] == -c
                    assert direct["cycle"] == c
                    assert encode_mod_count(count, modulus) == direct["numeral"]
                    covered.append(modulus)
            assert covered == list(range(2, maximum + 1))


def test_fixed_count_modulus_band_count_has_sqrt_bound_and_exact_partition():
    from math import isqrt

    for count in range(1, 1001):
        expected = count_modulus_band_count(count)
        if count == 1:
            assert expected == 0
        else:
            assert expected <= 2 * isqrt(count - 1)
        result = count_modulus_bands(count)
        assert result["positiveBandCount"] == expected
        assert result["completePositiveBandCount"] == expected
        assert result["expectedBandCount"] == expected
        assert result["quotientBandUpperBound"] == (0 if count == 1 else 2 * isqrt(count - 1))
        assert sum(b["modulusCount"] for b in result["bands"] if b["rightIdentityOrdinal"] > 0) == max(0, count - 1)


def test_fixed_count_modulus_bands_raw_tail_is_constant_after_mod_n():
    for count in (1, 2, 10, 20, 100):
        result = count_modulus_bands(count, max_modulus=count + 25)
        tail = result["bands"][-1]
        assert tail["rightIdentityOrdinal"] == 0
        assert tail["rightIdentity"] == ""
        assert tail["startModulus"] == count + 1
        assert tail["endModulus"] == count + 25
        assert tail["leftDeltaPerModulus"] == 0
        assert tail["startLeftOrdinal"] == count
        assert tail["endLeftOrdinal"] == count
        assert tail["startToken"] == encode_magnitude(count)
        assert tail["endToken"] == encode_magnitude(count)
        assert result["rawOrdinalTail"]["token"] == encode_magnitude(count)
        assert result["zeroRightIdentityTail"]["token"] == encode_magnitude(count)


def test_fixed_count_modulus_band_safety_cap_fails_closed():
    count = 1000
    required = count_modulus_band_count(count)
    assert required > 1
    with pytest.raises(ValueError, match="requires"):
        count_modulus_bands(count, max_modulus=count, max_bands=required - 1)
    # A clipped request may use fewer bands, but still respects the runtime cap.
    with pytest.raises(ValueError, match="exceeds"):
        count_modulus_bands(count, max_modulus=50, max_bands=1)


def test_fixed_count_and_fixed_token_modulus_laws_are_dual():
    count = 20
    result = count_modulus_bands(count)
    assert result["duality"] == {
        "fixedTokenValueDeltaPerModulus": "+c",
        "fixedCountLeftDeltaPerModulus": "-c",
    }
    # Within each fixed-count band, the right identity stays fixed while the
    # left coordinate falls by c for every +1 modulus. Holding H(r)R(c) fixed
    # instead makes its external value rise by c for every +1 modulus.
    for band in result["bands"]:
        c = band["rightIdentityOrdinal"]
        if c == 0:
            continue
        token = band["startToken"]
        window = token_ambiguity_window(
            token, min_modulus=band["startModulus"], max_modulus=band["endModulus"]
        )
        assert window["ordinary"]["valueStepPerModulus"] == c
        assert band["leftDeltaPerModulus"] == -c



def _resolution_candidate_moduli(result: dict[str, object]) -> list[int]:
    out: list[int] = []
    mod1 = result["mod1"]
    ordinary = result["ordinary"]
    if mod1["present"]:
        out.append(1)
    if ordinary["present"]:
        start = ordinary["candidateModulusStart"]
        end = ordinary["candidateModulusEnd"]
        assert start is not None
        assert end is not None, "bounded conformance helper requires max_modulus"
        out.extend(range(start, end + 1))
    return out


def test_token_count_modulus_resolution_covers_unique_family_and_none_cases():
    one_a_upper = resolve_modulus_for_count("1A", 10)
    assert one_a_upper["schema"] == DUO_TOKEN_COUNT_MODULUS_RESOLUTION_SCHEMA_VERSION
    assert one_a_upper["solutionKind"] == "unbounded-family"
    assert one_a_upper["uniqueModulus"] is None
    assert one_a_upper["ordinary"]["kind"] == "family"
    assert one_a_upper["ordinary"]["candidateModulusStart"] == 11
    assert one_a_upper["ordinary"]["candidateModulusEnd"] is None
    assert one_a_upper["authority"] is False

    bounded = resolve_modulus_for_count("1A", 10, max_modulus=20)
    assert bounded["solutionKind"] == "bounded-family"
    assert bounded["ordinary"]["candidateModulusStart"] == 11
    assert bounded["ordinary"]["candidateModulusEnd"] == 20
    assert bounded["ordinary"]["candidateCount"] == 10
    assert bounded["totalCandidateCount"] == 10

    two_b = resolve_modulus_for_count("2b", 20)
    assert two_b["solutionKind"] == "unique"
    assert two_b["uniqueModulus"] == 10
    assert two_b["ordinary"]["equation"] == "N=c(M-1)+r"
    assert two_b["ordinary"]["numerator"] == 18
    assert two_b["ordinary"]["divisibleByCycle"] is True

    one_aa = resolve_modulus_for_count("1Aa", 20)
    assert one_aa["solutionKind"] == "unique"
    assert one_aa["uniqueModulus"] == 11

    mod1 = resolve_modulus_for_count("1a", 1)
    assert mod1["solutionKind"] == "unique"
    assert mod1["uniqueModulus"] == 1
    assert mod1["mod1"]["present"] is True
    assert mod1["ordinary"]["present"] is False

    impossible = resolve_modulus_for_count("1A", 20)
    assert impossible["solutionKind"] == "none"
    assert impossible["totalCandidateCount"] == 0


def test_token_count_modulus_resolution_respects_requested_window():
    assert resolve_modulus_for_count("2b", 20, min_modulus=11, max_modulus=30)["solutionKind"] == "none"
    assert resolve_modulus_for_count("2b", 20, min_modulus=2, max_modulus=9)["solutionKind"] == "none"
    bounded = resolve_modulus_for_count("1A", 10, min_modulus=15, max_modulus=17)
    assert bounded["solutionKind"] == "bounded-family"
    assert bounded["ordinary"]["candidateModulusStart"] == 15
    assert bounded["ordinary"]["candidateModulusEnd"] == 17
    assert bounded["totalCandidateCount"] == 3


def test_token_count_modulus_resolution_matches_bruteforce_encoding_grid():
    tokens = [
        encode_magnitude(r) + right_identity_from_count(c)
        for r in (1, 2, 3, 9, 10, 19, 37)
        for c in (0, 1, 2, 3, 10, 11)
    ]
    counts = (1, 2, 3, 5, 10, 20, 37, 100, 137)
    windows = ((1, 20), (2, 37), (5, 64), (11, 137))
    checked = 0
    for token in tokens:
        for external_count in counts:
            for minimum, maximum in windows:
                result = resolve_modulus_for_count(
                    token,
                    external_count,
                    min_modulus=minimum,
                    max_modulus=maximum,
                )
                brute = [
                    modulus
                    for modulus in range(minimum, maximum + 1)
                    if encode_mod_count(external_count, modulus) == token
                ]
                assert _resolution_candidate_moduli(result) == brute, (token, external_count, minimum, maximum)
                assert result["totalCandidateCount"] == len(brute)
                assert result["solutionKind"] == (
                    "none" if not brute else "unique" if len(brute) == 1 else "bounded-family"
                )
                if len(brute) == 1:
                    assert result["uniqueModulus"] == brute[0]
                checked += 1
    assert checked == 1512


def test_token_count_modulus_resolution_rejects_noncanonical_or_invalid_inputs():
    for token in ("", "-1a", "0a", "1k", "1aA", "K"):
        with pytest.raises(ValueError):
            resolve_modulus_for_count(token, 10, max_modulus=20)
    with pytest.raises(ValueError):
        resolve_modulus_for_count("1a", 0, max_modulus=20)
    with pytest.raises(ValueError):
        resolve_modulus_for_count("1a", 10, min_modulus=10, max_modulus=9)
