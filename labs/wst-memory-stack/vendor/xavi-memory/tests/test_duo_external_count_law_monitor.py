import pytest

from xavi_memory.duo_math import encode_mod_count
from xavi_memory.duo_external_count_law_monitor import external_count_law_monitor


def _obs(modulus: int, index: int = 0) -> dict[str, object]:
    width = modulus - 1
    remainder = 1 + (index % width) if width > 0 else 1
    count = 3 + index if modulus == 1 else 3 * width + remainder
    return {"token": encode_mod_count(count, modulus), "externalCount": count}


def _observations(history: list[int]) -> list[dict[str, object]]:
    return [_obs(modulus, index) for index, modulus in enumerate(history)]


def test_external_counts_drive_stable_law_monitor():
    h = [3, 5, 7, 9, 11]
    r = external_count_law_monitor(_observations(h), max_modulus=12)
    assert r["resolvedModulusHistory"] == h
    assert r["currentStatus"] == "stable"
    assert r["currentStableLawSignature"] == {"minimumFiniteDifferenceOrder": 1, "constantDifferenceResidue": 2}
    assert r["authority"] is False


def test_external_counts_preserve_break_and_restabilization_timeline():
    h = [1, 1, 1, 2, 4, 1, 6, 4]
    r = external_count_law_monitor(_observations(h), max_modulus=6)
    assert r["resolvedModulusHistory"] == h
    assert [e["event"] for e in r["events"]] == ["stabilized", "broken", "restabilized"]
    assert r["currentStatus"] == "restabilized"
    assert r["breakCount"] == 1
    assert r["restabilizationCount"] == 1


def test_adapter_is_exact_reduction_to_resolution_and_monitor():
    h = [2, 3, 6, 11, 7, 5]
    r = external_count_law_monitor(_observations(h), min_modulus=1, max_modulus=12)
    assert r["resolvedModulusHistory"] == r["lawMonitor"]["modulusHistory"]
    assert r["currentStatus"] == r["lawMonitor"]["currentStatus"]
    assert r["events"] == r["lawMonitor"]["events"]
    assert all(row["resolutionKind"] == "unique" for row in r["constraints"])
    assert r["proof"]["notationAloneSufficient"] is False


def test_ambiguous_observation_fails_before_monitoring():
    with pytest.raises(ValueError, match="does not uniquely resolve"):
        external_count_law_monitor([
            {"token": "1A", "externalCount": 10},
            {"token": "1A", "externalCount": 10},
        ], max_modulus=20)


def test_requires_two_observations_and_fences_monitor_work():
    with pytest.raises(ValueError, match="at least two"):
        external_count_law_monitor([_obs(3)], max_modulus=6)
    with pytest.raises(ValueError, match="maxMonitorDifferenceOperations"):
        external_count_law_monitor(_observations([1, 1, 1, 2, 4, 1]), max_modulus=6, max_monitor_difference_operations=1)
