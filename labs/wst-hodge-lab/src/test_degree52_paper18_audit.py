#!/usr/bin/env python3
"""Tests for the degree-52 paper-18 Section 8 audit.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

from degree52_paper18_audit import (
    age_audit, aoki52_jacobian_coefficient, build_report,
    field_identity_audit, sk52_pullback_audit, weierstrass52_audit)


class Degree52AuditTests(unittest.TestCase):
    def test_ages(self):
        a = age_audit()
        self.assertEqual(a["units_checked"], 24)
        self.assertTrue(a["age_identities_52b_hold"])
        self.assertEqual(a["hodge_numbers_b"], [0, 12, 12, 0])
        self.assertEqual(a["hodge_numbers_c"], [0, 12, 12, 0])
        self.assertTrue(a["join_target_is_alpha52"])

    def test_field_identities(self):
        f = field_identity_audit()
        for key in ("R52_equals_U35_V44",
                    "quadratic_completion_remainder_zero",
                    "toric_R52_matches", "toric_inverse_s",
                    "toric_inverse_t", "invariant_relation_52e"):
            self.assertTrue(f[key], key)
        self.assertEqual(f["deck_exponents"]["sigma_s_exponent"], 26)

    def test_weierstrass(self):
        w = weierstrass52_audit()
        self.assertEqual(w["branch_partial_t"], "-52*t**12")
        self.assertTrue(w["gcd_F_Ft_is_one"])
        self.assertTrue(w["local_equation_at_infinity"])
        self.assertTrue(w["strict_transform_52g"])
        self.assertEqual(w["canonical_pole_order"], -6)

    def test_jacobian_and_pullback(self):
        j = aoki52_jacobian_coefficient()
        self.assertEqual(j["coefficient_by_A_exponent"],
                         {"7": {"re": 0, "im": 70304}})
        s = sk52_pullback_audit()
        self.assertTrue(s["remaining_is_2standard_i7"])
        self.assertTrue(s["pullback_x_equals_b52"])
        self.assertTrue(s["pullback_U_equals_minus_gamma"])

    def test_no_geometric_claim(self):
        self.assertFalse(build_report()["geometric_algebraicity_claimed"])


if __name__ == "__main__":
    unittest.main()
