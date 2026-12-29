#!/usr/bin/env python3
"""Tests for the degree-102 paper-18 Section 9 audit.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

from degree102_paper18_audit import (
    age_audit, aoki_jacobian_coefficient, aoki_surface_identity,
    build_report, field_identity_audit, nu_detector_audit,
    sk_pullback_audit, valuation_audit)


class Paper18AuditTests(unittest.TestCase):
    def test_ages_and_hodge_numbers(self):
        a = age_audit()
        self.assertEqual(a["units_checked"], 32)
        self.assertTrue(a["age_identities_102c_hold_for_all_units"])
        self.assertEqual(a["hodge_numbers_b"], [0, 16, 16, 0])
        self.assertEqual(a["hodge_numbers_c"], [0, 16, 16, 0])
        self.assertTrue(a["alpha_is_stabilized_degree51_carrier"])
        self.assertEqual(a["complementary_cancellation"]
                         ["b_last_plus_c_last"], 102)
        self.assertTrue(a["complementary_cancellation"]
                        ["join_cancels_to_alpha"])

    def test_field_and_weierstrass_identities(self):
        f = field_identity_audit()
        for key in ("R34_equals_x19_over_T60_mod_Z102_relation",
                    "W3_equals_R2_h_z",
                    "weierstrass_eta2_D_minus_HX3",
                    "base_parametrization_102g",
                    "invariant_coordinates_give_F_102i",
                    "cube_coefficient_matches_102h"):
            self.assertTrue(f[key], key)

    def test_valuations(self):
        v = valuation_audit()
        self.assertEqual(v["F_bidegree"], [16, 52])
        self.assertEqual(
            [c["canonical_residue_order"] for c in v["charts"]],
            [-6, -21, -23])
        self.assertEqual(
            [c["equation_multiplicity"] for c in v["charts"]],
            [60, 246, 264])
        self.assertEqual(
            [c["F_order"] for c in v["charts"]], [61, 246, 265])
        self.assertEqual(v["chart2_exceptional_initial_form_in_z"],
                         "16*z**2*(z**4 + 1)**2")
        self.assertTrue(v["contradiction_identity"]["verified"])

    def test_sk_pullback_and_surface(self):
        s = sk_pullback_audit()
        self.assertTrue(s["remaining_is_2standard_i25"])
        self.assertTrue(s["pullback_x_character_equals_c"])
        self.assertTrue(s["pullback_U_character_equals_minus_gamma"])
        self.assertTrue(aoki_surface_identity()
                        ["factor_complement_sum_is_fermat_polynomial"])

    def test_jacobian_coefficient(self):
        j = aoki_jacobian_coefficient()
        self.assertEqual(j["coefficient_by_A_exponent"],
                         {"25": {"re": 0, "im": 530604}})
        self.assertTrue(j["matches_530604_i_A25_up_to_sign"])

    def test_nu_detector(self):
        n = nu_detector_audit()
        self.assertTrue(n["nu_vanishes_on_all_corrected_standard_words"])
        self.assertTrue(n["nu_vanishes_on_linear_pairs"])
        self.assertEqual(n["nu_of_alpha102"], 1)
        self.assertEqual(n["order17_entries_of_alpha"], [60])

    def test_no_geometric_claim(self):
        self.assertFalse(build_report()["geometric_algebraicity_claimed"])


if __name__ == "__main__":
    unittest.main()
