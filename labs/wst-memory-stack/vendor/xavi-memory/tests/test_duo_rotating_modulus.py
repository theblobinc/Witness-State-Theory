import pytest

from xavi_memory.duo_rotating_modulus import (
    DUO_ROTATING_MODULUS_SEQUENCE_SCHEMA,
    rotating_modulus_sequence_ambiguity,
)
from xavi_memory.duo_sequence_ambiguity import token_sequence_ambiguity


def test_cyclic_rotation_descriptor_and_zero_step_shared_model():
    got=rotating_modulus_sequence_ambiguity(["1A","1Aa","1Aaa"],max_modulus=20)
    assert got["schema"]==DUO_ROTATING_MODULUS_SEQUENCE_SCHEMA
    assert got["authority"] is False
    assert got["securityInterpretation"]=="none-representational-schedule-combinatorics-only"
    for tokens in (["1A","1Aa"],["1A","2A"],["1a","2b"],["1","2","9"]):
        try: shared=token_sequence_ambiguity(tokens,max_modulus=30,mode="shared")
        except ValueError: shared=None
        try: rotating=rotating_modulus_sequence_ambiguity(tokens,max_modulus=30,step=0)
        except ValueError: rotating=None
        assert bool(rotating)==bool(shared)
        if shared:
            assert rotating["distinctModulusHistories"]["exact"]==shared["modulusHistories"]["exact"]
            assert rotating["distinctDecodedCountSequences"]["exact"]==shared["decodedCountSequences"]["exact"]


def test_known_start_step_and_step_canonicalization():
    got=rotating_modulus_sequence_ambiguity(["1A","1Aa","1Aaa"],min_modulus=11,max_modulus=20,start_modulus=11,step=1)
    assert got["compatibleScheduleParameterPairs"]["exact"]=="1"
    assert got["uniqueScheduleParameter"]=={"startModulus":11,"step":1,"canonicalCyclicStep":1}
    assert got["uniqueModulusHistory"]==[11,12,13]
    assert got["uniqueDecodedCountSequence"]==[10,21,142]
    a=rotating_modulus_sequence_ambiguity(["1A","1Aa"],min_modulus=11,max_modulus=20,start_modulus=15,step=-1)
    b=rotating_modulus_sequence_ambiguity(["1A","1Aa"],min_modulus=11,max_modulus=20,start_modulus=15,step=9)
    assert a["uniqueModulusHistory"]==b["uniqueModulusHistory"]
    assert a["scheduleDomain"]["canonicalCyclicStep"]==9


def test_linear_mode_and_state_fence():
    got=rotating_modulus_sequence_ambiguity(["1A","1Aa"],min_modulus=11,max_modulus=20,start_modulus=11,step=1,wrap=False)
    assert got["uniqueModulusHistory"]==[11,12]
    with pytest.raises(ValueError): rotating_modulus_sequence_ambiguity(["1A","1Aa"],min_modulus=11,max_modulus=12,start_modulus=12,step=1,wrap=False)
    with pytest.raises(ValueError): rotating_modulus_sequence_ambiguity(["1A"],max_modulus=20,wrap=False)
    with pytest.raises(ValueError): rotating_modulus_sequence_ambiguity(["1"],max_modulus=2000,max_schedule_states=1_000_000)


def test_adjacent_pair_bijection_allows_narrow_wide_window_search():
    from xavi_memory.duo_math import encode_magnitude
    token = encode_magnitude(1990)
    result = rotating_modulus_sequence_ambiguity(
        [token, token], max_modulus=2000, max_schedule_states=1_000_000, max_examples=2
    )
    assert result["scheduleDomain"]["candidateParameterPairs"] == "4000000"
    assert result["compatibleScheduleParameterPairs"]["exact"] == "100"
    assert result["distinctModulusHistories"]["exact"] == "100"
    assert result["distinctDecodedCountSequences"]["exact"] == "1"
