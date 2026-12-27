import pytest

from xavi_memory.duo_modulus_history_law_monitor import modulus_history_law_monitor


def test_constant_or_step_law_stabilizes_and_stays_active():
    r = modulus_history_law_monitor([3, 5, 7, 9, 11], max_modulus=12)
    assert r["currentStatus"] == "stable"
    assert r["currentStable"] is True
    assert r["breakCount"] == 0
    assert [e["event"] for e in r["events"]] == ["stabilized"]
    assert r["currentStableLawSignature"] == {"minimumFiniteDifferenceOrder": 1, "constantDifferenceResidue": 2}


def test_previously_stable_law_breaks_on_incompatible_extension():
    r = modulus_history_law_monitor([1, 1, 1, 2], max_modulus=6)
    assert r["everStabilized"] is True
    assert r["currentStatus"] == "broken"
    assert r["currentStable"] is False
    assert [e["event"] for e in r["events"]] == ["stabilized", "broken"]
    assert r["events"][-1]["observationCount"] == 4
    assert r["events"][-1]["priorStableLawSignature"] == {"minimumFiniteDifferenceOrder": 0, "constantDifferenceResidue": 0}


def test_break_can_later_restabilize_without_erasing_break_evidence():
    # Prefix [1,1,1] is stable order 0. The extension to 2 breaks it. The
    # longer history later satisfies a different whole-history law.
    r = modulus_history_law_monitor([1, 1, 1, 2, 4, 1, 6, 4], max_modulus=6)
    names = [e["event"] for e in r["events"]]
    assert names[0:2] == ["stabilized", "broken"]
    assert "restabilized" in names
    assert r["breakCount"] >= 1
    assert r["restabilizationCount"] >= 1
    assert len(r["stableEpochs"]) >= 2
    assert any(epoch["status"] == "closed" for epoch in r["stableEpochs"])
    assert r["events"][1]["priorStableLawSignature"] == {"minimumFiniteDifferenceOrder": 0, "constantDifferenceResidue": 0}


def test_monitor_is_prefix_causal_and_diagnostic_only():
    history = [1, 1, 1, 2, 4, 1, 6, 4]
    whole = modulus_history_law_monitor(history, max_modulus=6)
    for snap in whole["snapshots"]:
        n = snap["observationCount"]
        prefix = modulus_history_law_monitor(history[:n], max_modulus=6)
        last = prefix["snapshots"][-1]
        assert snap["stabilized"] == last["stabilized"]
        assert snap["stableLawSignature"] == last["stableLawSignature"]
        assert snap["monitorStateAfterObservation"] == last["monitorStateAfterObservation"]
    assert whole["authority"] is False
    assert whole["proof"]["futureContinuationProved"] is False


def test_monitor_work_fence_and_input_validation():
    with pytest.raises(ValueError, match="maxMonitorDifferenceOperations"):
        modulus_history_law_monitor([1, 1, 1, 2, 4, 1], max_modulus=6, max_monitor_difference_operations=1)
    with pytest.raises(ValueError, match="at least two"):
        modulus_history_law_monitor([1], max_modulus=6)
    with pytest.raises(ValueError, match="outside"):
        modulus_history_law_monitor([1, 7], max_modulus=6)
