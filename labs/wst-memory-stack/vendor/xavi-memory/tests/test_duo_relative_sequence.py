import pytest

from xavi_memory.duo_math import decode_mod_count, encode_mod_count
from xavi_memory.duo_relative_sequence import (
    DUO_RELATIVE_SEQUENCE_RESOLUTION_SCHEMA,
    resolve_relative_sequence,
)


def _candidates(result):
    out=[]
    if result["mod1"]["present"]:
        out.append(1)
    ordinary=result["ordinary"]
    if ordinary["present"]:
        assert ordinary["candidateModulusEnd"] is not None
        out.extend(range(ordinary["candidateModulusStart"],ordinary["candidateModulusEnd"]+1))
    return out


def test_relative_sequence_recovers_mod11_without_absolute_counts():
    counts=[10,20,30]
    obs=[{"token":encode_mod_count(n,11),"offset":n-counts[0]+700} for n in counts]
    result=resolve_relative_sequence(obs,max_modulus=50)
    assert result["schema"]==DUO_RELATIVE_SEQUENCE_RESOLUTION_SCHEMA
    assert result["uniqueModulus"]==11
    assert [x["count"] for x in result["decodedSequence"]]==counts
    assert result["translationConstant"]==counts[0]-700
    assert result["offsetsVerified"] is True
    assert result["translationInvariant"] is True
    assert result["authority"] is False


def test_relative_sequence_preserves_family_and_contradiction():
    family=resolve_relative_sequence([{"token":"1A","offset":7},{"token":"1A","offset":7}],max_modulus=20)
    assert family["solutionKind"]=="bounded-family"
    assert family["ordinary"]["candidateModulusStart"]==11
    assert family["ordinary"]["candidateModulusEnd"]==20
    bad=resolve_relative_sequence([{"token":"2b","offset":0},{"token":"1Aa","offset":0}],max_modulus=100)
    assert bad["solutionKind"]=="none"


def test_relative_sequence_equals_bruteforce_for_generated_triples():
    checked=0
    counts_grid=((1,5,10),(2,11,20),(5,20,37),(10,20,61),(1,19,62))
    for source_m in range(1,31):
        for counts in counts_grid:
            base_offset=137-source_m
            obs=[{"token":encode_mod_count(n,source_m),"offset":base_offset+n-counts[0]} for n in counts]
            result=resolve_relative_sequence(obs,min_modulus=1,max_modulus=50)
            got=_candidates(result)
            brute=[]
            for modulus in range(1,51):
                try:
                    decoded=[decode_mod_count(row["token"],modulus) for row in obs]
                except ValueError:
                    continue
                translations=[decoded[i]-obs[i]["offset"] for i in range(len(obs))]
                if len(set(translations))==1:
                    brute.append(modulus)
            assert got==brute,(source_m,counts,obs,got,brute,result)
            checked+=1
    assert checked==150


def test_relative_sequence_rejects_invalid_inputs():
    with pytest.raises(ValueError): resolve_relative_sequence([])
    with pytest.raises(ValueError): resolve_relative_sequence([{"token":"1a","offset":0}])
    with pytest.raises(ValueError): resolve_relative_sequence([{"token":"1a","offset":0},{"token":"1b","offset":1.5}])
    with pytest.raises(ValueError): resolve_relative_sequence([{"token":"1a","offset":0},{"token":"1b","offset":1}],min_modulus=5,max_modulus=4)
