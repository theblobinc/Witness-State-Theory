"""Regression: factorwise Kunneth equality for the rational level
filtration is false (Kang 2015 Prop. 2.2(iv) disputed proof step)."""
import sys
from pathlib import Path

LAB = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(LAB / "src"))

from tensor_level_filtration_counterexample import (  # noqa: E402
    ELLIPTIC_H1, ELLIPTIC_H1_TENSOR, block_level, build_report,
    factorwise_formula_dim, level_filtration_dim)


def test_elliptic_factor_level_filtration_vanishes_at_p1():
    assert block_level([(1, 0), (0, 1)]) == 1
    assert level_filtration_dim(ELLIPTIC_H1, weight=1, p=1) == 0
    # sanity: at p = 0 the bound is the weight itself and V survives
    assert level_filtration_dim(ELLIPTIC_H1, weight=1, p=0) == 2


def test_tensor_mixed_component_survives_at_p1():
    assert level_filtration_dim(ELLIPTIC_H1_TENSOR, weight=2, p=1) == 1
    assert factorwise_formula_dim(
        ELLIPTIC_H1, ELLIPTIC_H1, 1, 1, p=1) == 0


def test_report_rejects_kunneth_level_equality():
    report = build_report()
    assert report["F1_V_dim"] == 0
    assert report["F1_V_tensor_V_dim"] == 1
    assert report["factorwise_formula_dim"] == 0
    assert report["kunneth_level_equality_holds"] is False
    assert report["F1_tensor_surviving_blocks"] == [
        "wedge^2 H^1(E) = Q(-1)"]
