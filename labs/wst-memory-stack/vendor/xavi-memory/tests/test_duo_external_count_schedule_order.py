from xavi_memory.duo_math import encode_mod_count
from xavi_memory.duo_external_count_schedule_order import external_count_schedule_order


def _obs(modulus: int, index: int = 0) -> dict[str, object]:
    width = modulus - 1
    remainder = 1 + (index % width) if width > 0 else 1
    count = 3 + index if modulus == 1 else 3 * width + remainder
    return {"token": encode_mod_count(count, modulus), "externalCount": count}


def _observations(history: list[int]) -> list[dict[str, object]]:
    return [_obs(modulus, index) for index, modulus in enumerate(history)]


def test_orders_zero_one_two():
    assert external_count_schedule_order(_observations([5, 5, 5]), max_modulus=10)["minimumFiniteDifferenceOrder"] == 0
    assert external_count_schedule_order(_observations([3, 5, 7, 9]), max_modulus=10)["minimumFiniteDifferenceOrder"] == 1
    assert external_count_schedule_order(_observations([2, 3, 6, 11]), min_modulus=2, max_modulus=12)["minimumFiniteDifferenceOrder"] == 2


def test_cyclic_wrap_is_order_one():
    result = external_count_schedule_order(_observations([9, 1, 3, 5]), max_modulus=10)
    assert result["minimumFiniteDifferenceOrder"] == 1
    assert result["constantDifferenceResidue"] == 2


def test_ambiguous_external_count_is_rejected():
    try:
        external_count_schedule_order([{"token": "1A", "externalCount": 10}], max_modulus=20)
    except ValueError as exc:
        assert "does not uniquely resolve" in str(exc)
    else:
        raise AssertionError("expected ambiguous resolution rejection")
