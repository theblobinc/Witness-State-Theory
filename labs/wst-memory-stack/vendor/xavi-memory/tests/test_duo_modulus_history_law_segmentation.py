import pytest
from xavi_memory.duo_modulus_history_law_segmentation import modulus_history_law_segmentation


def test_constant_history_stays_one_segment_with_persistence_depth():
    r = modulus_history_law_segmentation([5, 5, 5, 5, 5], max_modulus=10)
    assert r["segmentCount"] == 1 and r["changePointCount"] == 0
    assert r["segments"][0]["persistenceValidatedTransitionCount"] == 3
    assert r["authority"] is False and r["proof"]["futureContinuationProved"] is False


def test_break_reanchors_new_constant_law():
    r = modulus_history_law_segmentation([1, 1, 1, 2, 2, 2, 2], max_modulus=6)
    assert r["segmentCount"] == 2 and r["changePointCount"] == 1
    assert [s["stableMinimumFiniteDifferenceOrder"] for s in r["segments"]] == [0, 0]
    assert r["changePoints"][0]["breakObservationIndex"] == 3
    assert r["changePoints"][0]["replacementStatus"] == "locally-stabilized"


def test_break_reanchors_new_order_one_law():
    r = modulus_history_law_segmentation([1, 1, 1, 2, 3, 4, 5], max_modulus=6)
    assert r["segmentCount"] == 2
    assert r["segments"][1]["stableMinimumFiniteDifferenceOrder"] == 1
    assert r["segments"][1]["stableConstantDifferenceResidue"] == 1


def test_whole_history_restabilization_is_not_local_replacement():
    r = modulus_history_law_segmentation([1, 1, 1, 2, 4, 1, 6, 4], max_modulus=6)
    assert r["wholeHistoryMonitorStatus"] == "restabilized"
    assert r["segmentCount"] == 1
    assert r["changePoints"][0]["replacementStatus"] == "unresolved"
    assert r["unresolvedTail"]["modulusHistory"] == [2, 4, 1, 6, 4]


def test_work_fence_and_input_validation():
    with pytest.raises(ValueError, match="maxSegmentationDifferenceOperations"):
        modulus_history_law_segmentation([1, 1, 1, 2, 2, 2], max_modulus=6, max_segmentation_difference_operations=1)
    with pytest.raises(ValueError, match="at least two"):
        modulus_history_law_segmentation([1], max_modulus=6)
    with pytest.raises(ValueError, match="outside"):
        modulus_history_law_segmentation([1, 7], max_modulus=6)
