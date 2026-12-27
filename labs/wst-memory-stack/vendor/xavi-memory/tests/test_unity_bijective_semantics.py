from xavi_memory.meta_graph import _token_occurrences


def test_token_occurrences_are_one_origin():
    rows = _token_occurrences("alpha bravo charlie", limit=8)
    assert rows
    assert rows[0][0] == 1
    assert all(i >= 1 for i, _ in rows)
    assert not any(i == 0 for i, _ in rows)


def test_memory_core_has_unity_origin_source_contract():
    import inspect
    from xavi_memory.memory_core import XaviMemoryAuthority
    source = inspect.getsource(XaviMemoryAuthority._unity_state_payload)
    assert 'ordinal_from_codec_count(codec_observation_count)' in source
    assert '"step_ordinal": semantic_step' in source
    assert 'decompose_mod_count(semantic_step, DUO_WITNESS_MODULUS)' in source
    assert '"step_numeral_profile": DUO_MATH_PROFILE' in source
    assert '"step_numeral_modulus": DUO_WITNESS_MODULUS' in source
    assert '"step_numeral": step_numeral' in source
