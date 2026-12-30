#!/usr/bin/env python3
"""Tests for FK degree-33 replay and deformation probe.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

import sympy as sp

from favero_kelly_frontend import fk_degree33_replay
from fermat_deformation_probe import build_report, deform_line, x0, x2


class FKDegree33Tests(unittest.TestCase):
    def test_shioda_map_replay(self):
        r = fk_degree33_replay()
        self.assertTrue(r["FA_pullback_is_monomial_times_F33"])
        self.assertEqual(r["loop_cubic_term_permutation"],
                         [0, 1, 2, 3, 4, 5])
        self.assertEqual(r["pullback_monomial_exponents"],
                         [18, 6, 12, 9, 27, 21])
        self.assertTrue(r["pullback_character_equals_alpha"])
        self.assertTrue(r["constant_1185921_equals_33_4"])
        self.assertIn(19, r["alpha_in_w33_galois_orbit_units"])
        self.assertTrue(r["frontend_projection_nonzero"])


class DeformationTests(unittest.TestCase):
    def test_first_order_solution(self):
        out = deform_line(x0**2 * x2, order=1)
        self.assertEqual(out["A_forms"], ["v/3"])
        self.assertEqual(out["B_forms"], ["0"])
        self.assertTrue(out["residual_zero_through_order"])

    def test_report_orders(self):
        rep = build_report()
        for key in ("G_equals_x0sq_x2", "G_equals_x0_x1_x2"):
            self.assertTrue(rep[key]["residual_zero_through_order"])
            self.assertEqual(rep[key]["order"], 4)
        self.assertFalse(rep["algebraization_asserted"])


if __name__ == "__main__":
    unittest.main()
