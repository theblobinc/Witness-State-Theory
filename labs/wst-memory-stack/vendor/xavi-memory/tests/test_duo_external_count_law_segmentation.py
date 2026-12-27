from __future__ import annotations

import pytest

from xavi_memory.duo_math import encode_mod_count
from xavi_memory.duo_external_count_law_segmentation import (
    DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SCHEMA,
    external_count_law_segmentation,
)


def observation_for_modulus(modulus: int, index: int = 0) -> dict[str, object]:
    width = modulus - 1
    r = 1 + (index % width) if width > 0 else 1
    count = 3 + index if modulus == 1 else 3 * width + r
    return {"token": encode_mod_count(count, modulus), "externalCount": count}


def observations(history: list[int]) -> list[dict[str, object]]:
    return [observation_for_modulus(modulus, index) for index, modulus in enumerate(history)]


def test_external_counts_expose_break_reanchored_constant_replacement() -> None:
    history = [1, 1, 1, 2, 2, 2, 2]
    result = external_count_law_segmentation(observations(history), max_modulus=6)
    assert result["schema"] == DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SCHEMA
    assert result["resolvedModulusHistory"] == history
    assert result["segmentCount"] == 2
    assert result["changePointCount"] == 1
    assert result["changePoints"][0]["breakObservationIndex"] == 3  # type: ignore[index]
    assert [segment["stableLawSignature"] for segment in result["segments"]] == [  # type: ignore[union-attr]
        {"minimumFiniteDifferenceOrder": 0, "constantDifferenceResidue": 0},
        {"minimumFiniteDifferenceOrder": 0, "constantDifferenceResidue": 1},
    ]
    assert result["authority"] is False


def test_external_counts_expose_local_order_one_replacement() -> None:
    result = external_count_law_segmentation(observations([1, 1, 1, 2, 3, 4, 5]), max_modulus=6)
    assert result["segmentCount"] == 2
    assert result["changePoints"][0]["replacementStatus"] == "locally-stabilized"  # type: ignore[index]
    assert result["segments"][1]["stableLawSignature"] == {  # type: ignore[index]
        "minimumFiniteDifferenceOrder": 1,
        "constantDifferenceResidue": 1,
    }


def test_whole_history_restabilization_does_not_invent_local_replacement() -> None:
    result = external_count_law_segmentation(observations([1, 1, 1, 2, 4, 1, 6, 4]), max_modulus=6)
    assert result["lawSegmentation"]["wholeHistoryMonitorStatus"] == "restabilized"  # type: ignore[index]
    assert result["segmentCount"] == 1
    assert result["changePoints"][0]["replacementStatus"] == "unresolved"  # type: ignore[index]
    assert result["unresolvedTail"]["modulusHistory"] == [2, 4, 1, 6, 4]  # type: ignore[index]
    assert result["proof"]["globalOptimalPartitionProved"] is False  # type: ignore[index]
    assert result["proof"]["hiddenGeneratorTransitionInstantProved"] is False  # type: ignore[index]


def test_adapter_is_exact_reduction_to_resolution_plus_segmentation() -> None:
    history = [3, 5, 7, 9, 11]
    result = external_count_law_segmentation(observations(history), max_modulus=12)
    assert result["resolvedModulusHistory"] == result["lawSegmentation"]["modulusHistory"]  # type: ignore[index]
    assert result["segments"] == result["lawSegmentation"]["segments"]  # type: ignore[index]
    assert result["changePoints"] == result["lawSegmentation"]["changePoints"]  # type: ignore[index]
    assert all(row["resolutionKind"] == "unique" for row in result["constraints"])  # type: ignore[union-attr]
    assert result["proof"]["notationAloneSufficient"] is False  # type: ignore[index]
    assert result["evidenceBoundary"]["independentExternalCountsRequired"] is True  # type: ignore[index]


def test_ambiguous_observation_fails_before_segmentation() -> None:
    with pytest.raises(ValueError, match="does not uniquely resolve"):
        external_count_law_segmentation(
            [{"token": "1A", "externalCount": 10}, {"token": "1A", "externalCount": 10}],
            max_modulus=20,
        )


def test_adapter_requires_two_observations_and_fences_segmentation_work() -> None:
    with pytest.raises(ValueError, match="at least two"):
        external_count_law_segmentation([observation_for_modulus(3)], max_modulus=6)
    with pytest.raises(ValueError, match="maxSegmentationDifferenceOperations"):
        external_count_law_segmentation(
            observations([1, 1, 1, 2, 4, 1]), max_modulus=6, max_segmentation_difference_operations=1
        )
