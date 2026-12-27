import pytest

from xavi_memory.duo_math import decode_mod_count, encode_mod_count
from xavi_memory.duo_relative_modulus import (
    DUO_RELATIVE_MODULUS_RESOLUTION_SCHEMA,
    resolve_relative_modulus,
)


def _candidates(result):
    out = []
    if result["mod1"]["present"]:
        out.append(1)
    ordinary = result["ordinary"]
    if ordinary["present"]:
        assert ordinary["candidateModulusEnd"] is not None
        out.extend(range(ordinary["candidateModulusStart"], ordinary["candidateModulusEnd"] + 1))
    return out


def test_relative_distance_resolves_expected_moduli_and_families():
    r = resolve_relative_modulus("1A", "1Aa", 10)
    assert r["schema"] == DUO_RELATIVE_MODULUS_RESOLUTION_SCHEMA
    assert r["solutionKind"] == "unique"
    assert r["uniqueModulus"] == 11
    assert r["authority"] is False

    assert resolve_relative_modulus("1A", "1a", 10)["uniqueModulus"] == 20

    family = resolve_relative_modulus("1A", "1A", 0)
    assert family["solutionKind"] == "unbounded-family"
    assert family["ordinary"]["candidateModulusStart"] == 11
    assert family["ordinary"]["candidateModulusEnd"] is None

    impossible = resolve_relative_modulus("2b", "1Aa", 0)
    assert impossible["solutionKind"] == "none"


def test_relative_only_mod1_and_mod2_are_degenerate_for_mod1_stream_steps():
    r = resolve_relative_modulus("1a", "1b", 1, max_modulus=10)
    assert r["solutionKind"] == "bounded-family"
    assert r["totalCandidateCount"] == 2
    assert r["mod1"]["present"] is True
    assert r["ordinary"]["exactModulus"] == 2
    assert _candidates(r) == [1, 2]


def test_relative_solver_matches_bruteforce_for_720_generated_pairs():
    counts = (1, 2, 5, 10, 20, 37)
    checked = 0
    for source_modulus in range(1, 21):
        for n1 in counts:
            for n2 in counts:
                token1 = encode_mod_count(n1, source_modulus)
                token2 = encode_mod_count(n2, source_modulus)
                delta = n2 - n1
                result = resolve_relative_modulus(
                    token1, token2, delta, min_modulus=1, max_modulus=40
                )
                got = _candidates(result)
                brute = []
                for modulus in range(1, 41):
                    try:
                        a = decode_mod_count(token1, modulus)
                        b = decode_mod_count(token2, modulus)
                    except ValueError:
                        continue
                    if b - a == delta:
                        brute.append(modulus)
                assert got == brute, (source_modulus, n1, n2, token1, token2, delta, got, brute)
                checked += 1
    assert checked == 720


def test_relative_solver_validates_inputs():
    with pytest.raises(ValueError):
        resolve_relative_modulus("", "1a", 1)
    with pytest.raises(ValueError):
        resolve_relative_modulus("-1a", "1b", 1)
    with pytest.raises(ValueError):
        resolve_relative_modulus("1a", "1b", 1.0)
    with pytest.raises(ValueError):
        resolve_relative_modulus("1a", "1b", 1, min_modulus=0)
    with pytest.raises(ValueError):
        resolve_relative_modulus("1a", "1b", 1, min_modulus=5, max_modulus=4)
