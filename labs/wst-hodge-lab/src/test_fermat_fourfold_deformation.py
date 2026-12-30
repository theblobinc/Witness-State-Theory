#!/usr/bin/env python3
"""Tests for the Fermat fourfold deformation operator.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

from fractions import Fraction

from fermat_fourfold_deformation import (
    build_report, deform_plane, first_order_obstruction_map,
    obstruction2_quadratic_form, obstruction3_on_radical,
    obstruction_order2, obstruction_order3,
    operator_image_characterization, radical_restriction_audit,
    x0, x2, x4)


class FourfoldDeformationTests(unittest.TestCase):
    def test_operator_image(self):
        op = operator_image_characterization()
        self.assertTrue(op["image_equals_uvw_coefficient_zero"])
        self.assertTrue(op["operator_injective"])
        self.assertEqual(op["missing_monomial"], [1, 1, 1])

    def test_first_order_obstruction(self):
        out = deform_plane(x0 * x2 * x4, order=4)
        self.assertEqual(out["obstructed_at_order"], 1)
        self.assertEqual(out["obstruction_uvw_coefficient"], "1")

    def test_first_order_obstruction_map(self):
        m = first_order_obstruction_map()
        self.assertEqual(m["cubic_monomial_directions"], 56)
        self.assertEqual(m["obstructed_count"], 8)
        self.assertEqual(m["kernel_dim_at_order_1"], 55)
        self.assertEqual(
            m["obstructed_directions_at_order_1"]["x0*x2*x4"], "1")

    def test_obstruction_order2_formula(self):
        def G(*terms):
            return {e: Fraction(1) for e in terms}
        zero = (Fraction(0), Fraction(0))
        self.assertEqual(obstruction_order2(
            G((2, 0, 1, 0, 0, 0), (0, 0, 2, 0, 1, 0))), zero)
        with self.assertRaises(ValueError):
            obstruction_order2(G((1, 0, 1, 0, 1, 0)))

    def test_quadratic_form(self):
        q = obstruction2_quadratic_form()
        self.assertEqual(q["hyperplane_dim"], 55)
        self.assertEqual(q["quadratic_form_rank_over_Q_zeta"], 18)
        self.assertEqual(q["kernel_dim"], 37)
        self.assertEqual(q["nonzero_diagonal_count"], 0)
        self.assertIsNotNone(q["nonzero_polar_example"])

    def test_order3_and_radical(self):
        def G(*terms):
            return {e: Fraction(1) for e in terms}
        self.assertEqual(
            obstruction_order3(
                G((2, 0, 1, 0, 0, 0), (0, 0, 2, 0, 1, 0))),
            (Fraction(2, 9), Fraction(0)))
        r = obstruction3_on_radical()
        self.assertEqual(r["radical_dim"], 37)
        self.assertTrue(r["cubic_identically_zero_on_radical"])

    def test_radical_restriction(self):
        r = radical_restriction_audit()
        self.assertTrue(r["radical_basis_restricts_to_zero_on_L0"])
        self.assertEqual(r["restriction_rank"], 10)
        self.assertEqual(r["ker_restriction_dim"], 46)

    def test_unobstructed_and_higher_obstruction(self):
        rep = build_report()
        self.assertTrue(
            rep["G_equals_x0sq_x2"]["residual_zero_through_order"])
        mixed = rep["G_equals_x0sq_x2_plus_x2sq_x4"]
        self.assertEqual(mixed["obstructed_at_order"], 3)
        self.assertEqual(mixed["obstruction_uvw_coefficient"], "2/9")
        self.assertFalse(rep["algebraization_asserted"])


if __name__ == "__main__":
    unittest.main()
