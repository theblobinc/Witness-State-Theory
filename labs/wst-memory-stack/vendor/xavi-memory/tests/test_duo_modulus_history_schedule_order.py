import pytest

from xavi_memory.duo_modulus_history_schedule_order import (
    DUO_MODULUS_HISTORY_SCHEDULE_ORDER_SCHEMA,
    modulus_history_schedule_order,
)


def test_orders_zero_one_two_and_wrap():
    cases = [
        ([5, 5, 5], 1, 10, 0, 4),
        ([3, 5, 7, 9], 1, 10, 1, 2),
        ([9, 1, 3, 5], 1, 10, 1, 2),
        ([2, 3, 6, 11], 2, 12, 2, 2),
    ]
    for history, lo, hi, order, residue in cases:
        result = modulus_history_schedule_order(history, min_modulus=lo, max_modulus=hi)
        assert result["schema"] == DUO_MODULUS_HISTORY_SCHEDULE_ORDER_SCHEMA
        assert result["minimumFiniteDifferenceOrder"] == order
        assert result["constantDifferenceResidue"] == residue
        assert result["authority"] is False


def test_single_position_is_order_zero():
    result = modulus_history_schedule_order([17], min_modulus=10, max_modulus=20)
    assert result["minimumFiniteDifferenceOrder"] == 0
    assert result["constantDifferenceResidue"] == 7
    assert result["proof"]["differenceOperations"] == 0


def test_bounds_and_operation_fence_fail_closed():
    with pytest.raises(ValueError):
        modulus_history_schedule_order([], max_modulus=10)
    with pytest.raises(ValueError, match="outside"):
        modulus_history_schedule_order([1, 11], max_modulus=10)
    with pytest.raises(ValueError, match="maxPositions"):
        modulus_history_schedule_order([1, 2], max_modulus=10, max_positions=1)
    with pytest.raises(ValueError, match="maxDifferenceOperations"):
        modulus_history_schedule_order([1, 2, 3], max_modulus=10, max_difference_operations=2)


def test_interpolation_only_is_not_predictive_validation():
    one = modulus_history_schedule_order([5], min_modulus=1, max_modulus=10)
    assert one["minimumFiniteDifferenceOrder"] == 0
    assert one["constantDifferenceSampleCount"] == 1
    assert one["minimumEvidenceValidatedOrder"] is None
    assert one["predictiveOrderValidated"] is False
    assert one["interpolationOnly"] is True

    two = modulus_history_schedule_order([3, 5], min_modulus=1, max_modulus=10)
    assert two["minimumFiniteDifferenceOrder"] == 1
    assert two["minimumEvidenceValidatedOrder"] is None

    linear = modulus_history_schedule_order([3, 5, 7], min_modulus=1, max_modulus=10)
    assert linear["minimumEvidenceValidatedOrder"] == 1
    assert linear["redundantConstancyChecks"] == 1
    assert linear["predictiveOrderValidated"] is True

    short_q = modulus_history_schedule_order([2, 3, 6], min_modulus=2, max_modulus=12)
    assert short_q["minimumFiniteDifferenceOrder"] == 2
    assert short_q["minimumEvidenceValidatedOrder"] is None
    validated_q = modulus_history_schedule_order([2, 3, 6, 11], min_modulus=2, max_modulus=12)
    assert validated_q["minimumEvidenceValidatedOrder"] == 2
