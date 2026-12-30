#!/usr/bin/env python3
"""Tests for the Hilbert line chart frontend and order-4 probe.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
from fractions import Fraction
import unittest

from fermat_fourfold_deformation import (
    obstruction4_on_radical_basis, obstruction_order4)
from hilbert_line_frontend import build_report


class HilbertLineTests(unittest.TestCase):
    def test_fermat_chart(self):
        rep = build_report()
        jac = rep["fermat_cubic_jacobian_at_centre"]
        self.assertEqual(jac["rank"], 4)
        self.assertEqual(jac["determinant"], "81")
        self.assertTrue(jac["isolated_smooth_chart_point"])
        self.assertEqual(
            rep["fermat_cubic_chart"]["solution_count_in_chart"], 18)
        self.assertTrue(
            rep["fermat_cubic_chart"]["includes_centre_line"])
        self.assertEqual(rep["total_lines_accounted"], 27)


class Order4Tests(unittest.TestCase):
    def test_cross_validated_direction(self):
        G = {(2, 0, 1, 0, 0, 0): Fraction(1),
             (0, 0, 1, 0, 2, 0): Fraction(1)}
        self.assertEqual(obstruction_order4(G),
                         (Fraction(-2, 27), Fraction(0)))

    def test_radical_basis_values_zero(self):
        r = obstruction4_on_radical_basis()
        self.assertEqual(r["radical_dim"], 37)
        self.assertTrue(r["all_basis_values_zero"])


if __name__ == "__main__":
    unittest.main()
