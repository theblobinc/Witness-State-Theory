import pytest

from xavi_memory.duo_math import encode_mod_count
from xavi_memory.duo_shared_modulus import (
    DUO_SHARED_MODULUS_RESOLUTION_SCHEMA_VERSION,
    resolve_shared_modulus,
)


def _candidate_moduli(result):
    out = []
    if result["mod1"]["present"]:
        out.append(1)
    ordinary = result["ordinary"]
    if ordinary["present"]:
        assert ordinary["candidateModulusEnd"] is not None
        out.extend(range(ordinary["candidateModulusStart"], ordinary["candidateModulusEnd"] + 1))
    return out


def test_shared_observations_can_collapse_an_ambiguous_modulus_family_to_one_key():
    mod11 = resolve_shared_modulus([
        {"token": "1A", "external_count": 10},
        {"token": "1Aa", "external_count": 20},
    ])
    assert mod11["schema"] == DUO_SHARED_MODULUS_RESOLUTION_SCHEMA_VERSION
    assert mod11["solutionKind"] == "unique"
    assert mod11["uniqueModulus"] == 11
    assert mod11["observationCount"] == 2
    assert mod11["authority"] is False

    mod20 = resolve_shared_modulus([
        {"token": "1A", "externalCount": 10},
        {"token": "1a", "externalCount": 20},
    ])
    assert mod20["uniqueModulus"] == 20

    mod10 = resolve_shared_modulus([
        {"token": "1a", "external_count": 10},
        {"token": "2b", "external_count": 20},
    ])
    assert mod10["uniqueModulus"] == 10


def test_shared_resolution_preserves_family_mod1_and_conflict_cases():
    family = resolve_shared_modulus([
        {"token": "1A", "external_count": 10},
        {"token": "1A", "external_count": 10},
    ])
    assert family["solutionKind"] == "unbounded-family"
    assert family["ordinary"]["candidateModulusStart"] == 11
    assert family["ordinary"]["candidateModulusEnd"] is None

    bounded = resolve_shared_modulus([
        {"token": "1A", "external_count": 10},
        {"token": "1A", "external_count": 10},
    ], min_modulus=15, max_modulus=17)
    assert bounded["solutionKind"] == "bounded-family"
    assert bounded["ordinary"]["candidateModulusStart"] == 15
    assert bounded["ordinary"]["candidateModulusEnd"] == 17
    assert bounded["totalCandidateCount"] == 3

    mod1 = resolve_shared_modulus([
        {"token": "1a", "external_count": 1},
        {"token": "1b", "external_count": 2},
    ])
    assert mod1["solutionKind"] == "unique"
    assert mod1["uniqueModulus"] == 1

    conflict = resolve_shared_modulus([
        {"token": "2b", "external_count": 20},
        {"token": "1Aa", "external_count": 20},
    ])
    assert conflict["solutionKind"] == "none"


def test_shared_resolution_matches_bruteforce_for_720_generated_pairs():
    counts = (1, 2, 5, 10, 20, 37)
    checked = 0
    for source_modulus in range(1, 21):
        for first in counts:
            for second in counts:
                observations = [
                    {"token": encode_mod_count(first, source_modulus), "external_count": first},
                    {"token": encode_mod_count(second, source_modulus), "external_count": second},
                ]
                result = resolve_shared_modulus(observations, min_modulus=1, max_modulus=40)
                brute = [
                    modulus
                    for modulus in range(1, 41)
                    if all(encode_mod_count(obs["external_count"], modulus) == obs["token"] for obs in observations)
                ]
                assert _candidate_moduli(result) == brute, (source_modulus, first, second)
                assert result["totalCandidateCount"] == len(brute)
                assert result["solutionKind"] == (
                    "none" if not brute else "unique" if len(brute) == 1 else "bounded-family"
                )
                if len(brute) == 1:
                    assert result["uniqueModulus"] == brute[0]
                checked += 1
    assert checked == 720


def test_shared_resolution_rejects_empty_or_malformed_observations():
    with pytest.raises(ValueError):
        resolve_shared_modulus([])
    with pytest.raises(ValueError):
        resolve_shared_modulus({"token": "1a", "external_count": 10})
    with pytest.raises(ValueError):
        resolve_shared_modulus([{"token": "1a"}])
    with pytest.raises(ValueError):
        resolve_shared_modulus(["1a"])
