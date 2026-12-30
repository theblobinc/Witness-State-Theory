#!/usr/bin/env python3
"""Tests for the Favero-Kelly frontend and innovation gate.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
from fractions import Fraction
import unittest

import sympy as sp

from favero_kelly_frontend import (
    build_report, complete_intersection_chern, hodge_degree,
    hodge_monomial_count, hodge_monomials,
    matrix_factorization_supertrace, project_hodge_coefficients,
    reduce_jacobian)
from geometric_innovation_gate import (
    batch_descent, deficit, fermat_jacobian_model, innovation)


class FaveroKellyTests(unittest.TestCase):
    def test_hodge_degree_and_count(self):
        self.assertEqual(hodge_degree(33, 2), 93)
        # DP count agrees with enumeration on a small case.
        self.assertEqual(hodge_monomial_count(5, 1),
                         len(hodge_monomials(5, 1)))
        self.assertGreater(hodge_monomial_count(33, 2), 20000)

    def test_jacobian_reduction_and_projection(self):
        # x0^32 term vanishes mod J at m=33 (exponent >= 32).
        poly = {(32, 0, 0, 0, 0, 61): Fraction(3),
                (0, 3, 15, 21, 24, 30): Fraction(2)}
        red = reduce_jacobian(33, poly)
        self.assertNotIn((32, 0, 0, 0, 0, 61), red)
        proj = project_hodge_coefficients(33, 2, poly)
        self.assertEqual(
            proj["nonzero_coefficients"]["(1, 4, 16, 22, 25, 31)"],
            "2")
        self.assertFalse(proj["all_hodge_coefficients_nonzero"])

    def test_w33_control(self):
        rep = build_report()
        self.assertTrue(
            rep["w33_monomial_control"]["coefficient_present"])

    def test_complete_intersection_small(self):
        # k=1, m=3 in P^3: genuine two-pair decomposition
        # Q = x0*x0^2 + (x1^3+x2^3+x3^3)*1 of the Fermat cubic.
        x0, x1, x2, x3 = sp.symbols("x0 x1 x2 x3")
        variables = [x0, x1, x2, x3]
        Q = x0**3 + x1**3 + x2**3 + x3**3
        a_list = [x0, x2**3 + x3**3 + x1**3]
        b_list = [x0**2, sp.Integer(1)]
        out = complete_intersection_chern(3, 1, variables,
                                          a_list, b_list, Q)
        self.assertTrue(out["factorization_identity_Q_eq_sum_ab"])

    def test_matrix_factorization_toy(self):
        # 1x1 toy MF for Q = x0^3 in four variables (algebra only).
        x0, x1, x2, x3 = sp.symbols("x0 x1 x2 x3")
        variables = [x0, x1, x2, x3]
        A = sp.Matrix([[x0]])
        B = sp.Matrix([[x0**2]])
        out = matrix_factorization_supertrace(3, 1, variables,
                                              A, B, x0**3)
        self.assertTrue(out["AB_equals_QI"])
        self.assertTrue(out["BA_equals_QI"])


class InnovationGateTests(unittest.TestCase):
    def test_deficit_and_innovation(self):
        self.assertEqual(deficit([[1, 0], [0, 1]], 3)["deficit"], 1)
        self.assertTrue(innovation([[1, 0]], [0, 1], 2)
                        ["is_innovation"])
        neg = innovation([[1, 0]], [2, 0], 2)
        self.assertFalse(neg["is_innovation"])
        self.assertFalse(neg["detected_by_separator"])
        self.assertTrue(neg["consistency"])

    def test_batch_descent_exhausts(self):
        out = batch_descent([], [[[1, 0]], [[0, 1]]], 2)
        self.assertTrue(out["exhausted"])
        self.assertEqual([r["deficit"] for r in out["ledger"]],
                         [2, 1, 0])

    def test_fermat_model_index(self):
        model = fermat_jacobian_model(
            33, 2, [(1, 4, 16, 22, 25, 31), (1, 1, 1, 1, 1, 1)])
        self.assertTrue(model["index"][0]["in_hodge_monomial_set"])
        self.assertFalse(model["index"][1]["in_hodge_monomial_set"])


if __name__ == "__main__":
    unittest.main()
