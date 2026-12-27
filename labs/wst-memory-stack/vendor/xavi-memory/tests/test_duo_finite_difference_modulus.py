from xavi_memory.duo_finite_difference_modulus import finite_difference_modulus_sequence_ambiguity
from xavi_memory.duo_math import encode_magnitude, encode_mod_count


def test_order_two_sparse_high_window_reduces_raw_key_domain():
    token = encode_magnitude(1990)
    result = finite_difference_modulus_sequence_ambiguity(
        [token, token, token], max_modulus=2000, order=2, max_schedule_states=1_000_000, max_examples=2
    )
    assert result["scheduleDomain"]["conceptualKeyDomain"] == "8000000000"
    assert result["scheduleDomain"]["candidatePrefixTuples"] == "1000"
    assert result["scheduleDomain"]["anchorStartIndex"] == 0
    assert result["scheduleDomain"]["candidateAnchorTuples"] == "1000"
    assert result["compatibleScheduleKeys"]["exact"] == "1000"
    assert result["distinctDecodedCountSequences"]["exact"] == "1"


def test_second_difference_on_composite_window_needs_no_division():
    moduli = [3, 5, 9, 5, 3, 3]
    counts = [3, 7, 11, 19, 31, 47]
    tokens = [encode_mod_count(count, modulus) for count, modulus in zip(counts, moduli)]
    result = finite_difference_modulus_sequence_ambiguity(
        tokens, min_modulus=1, max_modulus=10, order=2, max_examples=1000
    )
    target = next(row for row in result["examples"] if row["modulusHistory"] == moduli)
    assert target["differenceKey"] == {
        "startModulus": 3,
        "differenceResidues": [2, 2],
        "initialDifferenceResidues": [2, 2, 2],
    }
    assert result["algebra"]["divisionRequired"] is False
    assert result["algebra"]["primeModulusRequired"] is False


def test_later_sparse_anchor_reduces_search_and_passes_tighter_fence():
    moduli = [3, 5, 9, 5, 3, 3]
    counts = [3, 7, 11, 19, 31, 47]
    tokens = [encode_mod_count(count, modulus) for count, modulus in zip(counts, moduli)]
    result = finite_difference_modulus_sequence_ambiguity(
        tokens, min_modulus=1, max_modulus=10, order=2, max_schedule_states=400, max_examples=1000
    )
    domain = result["scheduleDomain"]
    assert domain["candidatePrefixTuples"] == "490"
    assert domain["anchorStartIndex"] == 1
    assert domain["anchorEndIndex"] == 3
    assert domain["anchorCandidateCounts"] == [7, 7, 7]
    assert domain["candidateAnchorTuples"] == "343"
    assert domain["candidateSearchStates"] == "343"
    assert result["compatibleScheduleKeys"]["exact"] == "343"
    assert any(row["modulusHistory"] == moduli for row in result["examples"])
