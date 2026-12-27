from xavi_memory.duo_modulus_history_law_stability import (
    DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA,
    modulus_history_law_stability,
)


def test_constant_linear_quadratic_stability():
    constant = modulus_history_law_stability([5,5,5,5], max_modulus=10)
    assert constant["schema"] == DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA
    assert constant["stabilizationPrefixLength"] == 2
    assert constant["stableMinimumFiniteDifferenceOrder"] == 0
    linear = modulus_history_law_stability([3,5,7,9,1,3], max_modulus=10)
    assert linear["stabilizationPrefixLength"] == 3
    assert linear["stableMinimumFiniteDifferenceOrder"] == 1
    assert linear["stableConstantDifferenceResidue"] == 2
    quadratic = modulus_history_law_stability([2,3,6,11,7,5,5], min_modulus=2, max_modulus=12)
    assert quadratic["stabilizationPrefixLength"] == 4
    assert quadratic["stableMinimumFiniteDifferenceOrder"] == 2


def test_short_or_changed_not_stable():
    assert modulus_history_law_stability([3,5], max_modulus=10)["stabilized"] is False
    assert modulus_history_law_stability([3,5,8,9], max_modulus=10)["stabilized"] is False



def test_refutations_changes_and_late_stability_are_retained():
    mismatch = modulus_history_law_stability([1, 1, 1, 2], max_modulus=6)
    assert mismatch["stabilized"] is False
    assert mismatch["qualifiedTransitionMismatchCount"] == 1
    change = modulus_history_law_stability([1, 1, 2, 4], max_modulus=6)
    assert change["stabilized"] is False
    assert change["qualifiedTransitionMismatchCount"] == 1
    assert change["qualifiedSignatureChangeCount"] == 1
    late = modulus_history_law_stability([1, 1, 2, 4, 1], max_modulus=6)
    assert late["stabilized"] is True
    assert late["stabilizationPrefixLength"] == 4
    assert late["stableLawSignature"] == {"minimumFiniteDifferenceOrder": 2, "constantDifferenceResidue": 1}
    assert late["qualifiedTransitionMismatchCount"] == 1
    assert late["qualifiedSignatureChangeCount"] == 1
    assert late["stableValidatedTransitionCount"] == 1


def test_aggregate_work_counts_order_and_forecast_refits():
    r = modulus_history_law_stability([3, 5, 7, 9], max_modulus=10)
    assert r["aggregateDifferenceOperations"] == sum(row["differenceOperations"] for row in r["prefixes"])
    assert all(row["differenceOperations"] == row["orderDifferenceOperations"] + row["forecastDifferenceOperations"] for row in r["prefixes"])
    assert any(row["forecastDifferenceOperations"] > 0 for row in r["prefixes"])
    import pytest
    with pytest.raises(ValueError, match="maxAggregateDifferenceOperations=3"):
        modulus_history_law_stability([3, 5, 7, 9], max_modulus=10, max_aggregate_difference_operations=3)
