import pytest

from xavi_memory.duo_schedule_identifiability import (
    DUO_TOKEN_ONLY_SCHEDULE_IDENTIFIABILITY_SCHEMA,
    token_only_schedule_identifiability,
)


def test_upper_bound_constant_modulus_always_survives_token_only_evidence():
    result = token_only_schedule_identifiability(["1A", "1Aa", "1Aaa"], max_modulus=20)
    assert result["schema"] == DUO_TOKEN_ONLY_SCHEDULE_IDENTIFIABILITY_SCHEMA
    assert result["collapseWitness"] == {
        "modulus": 20,
        "modulusHistory": [20, 20, 20],
        "decodedCounts": [10, 29, 219],
        "scheduleOrder": 0,
    }
    assert result["minimumCompatibleFiniteDifferenceOrderFromTokensAlone"] == 0
    assert result["nonzeroScheduleOrderIdentifiableFromTokensAlone"] is False
    assert result["authority"] is False


def test_mod1_is_degenerate_upper_bound_collapse():
    result = token_only_schedule_identifiability(["1a", "1b", "1j"], max_modulus=1)
    assert result["collapseWitness"]["modulus"] == 1
    assert result["collapseWitness"]["decodedCounts"] == [1, 2, 10]
    assert result["sharedModulusSet"]["mod1Present"] is True
    assert result["sharedModulusSet"]["ordinaryPresent"] is False


def test_shared_ordinary_interval_is_the_intersection_of_token_validity_tails():
    result = token_only_schedule_identifiability(["1A", "2B", "9"], min_modulus=3, max_modulus=30)
    # left ordinals are 10, 20, and 9, so the shared ordinary tail starts at 21.
    assert result["sharedModulusSet"] == {
        "mod1Present": False,
        "ordinaryPresent": True,
        "ordinaryStart": 21,
        "ordinaryEnd": 30,
        "ordinaryCount": 10,
        "totalCandidateCount": 10,
    }
    assert result["collapseWitness"]["modulus"] == 30


def test_explicit_plus_is_normalized_but_negative_hand_is_rejected():
    a = token_only_schedule_identifiability(["+1A", "+1Aa"], max_modulus=20)
    b = token_only_schedule_identifiability(["1A", "1Aa"], max_modulus=20)
    assert a == b
    with pytest.raises(ValueError, match="positive-hand"):
        token_only_schedule_identifiability(["-1A"], max_modulus=20)


def test_invalid_windows_and_impossible_tokens_fail_closed():
    with pytest.raises(ValueError):
        token_only_schedule_identifiability([], max_modulus=20)
    with pytest.raises(ValueError):
        token_only_schedule_identifiability(["1A"], min_modulus=20, max_modulus=10)
    with pytest.raises(ValueError):
        token_only_schedule_identifiability(["1BBA"], max_modulus=100)
    with pytest.raises(ValueError, match="maxPositions"):
        token_only_schedule_identifiability(["1", "2"], max_modulus=10, max_positions=1)
