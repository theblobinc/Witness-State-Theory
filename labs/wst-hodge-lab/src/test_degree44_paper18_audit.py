#!/usr/bin/env python3
"""Tests for the degree-44 paper-18 Sections 3-7 audit.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

from degree44_paper18_audit import (
    build_report, curve_data_audit, fermat_covers_audit,
    lemma2_audit, proposition4_audit, quotient_field_audit,
    section7_audit)


class Degree44AuditTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = curve_data_audit()

    def test_curves(self):
        d = self.data
        self.assertEqual(d["genera"], {"A": 5, "D": 21, "C": 16})
        self.assertEqual(d["automorphism_orders"],
                         {"gamma": 22, "k": 44, "h": 44})
        self.assertTrue(d["A_full_is_odd_residues_except_11"])
        self.assertTrue(d["D_characters_match_paper"])
        self.assertTrue(d["D_full_H1_all_except_0_22"])
        self.assertEqual(d["C_holomorphic_count"], 16)
        self.assertTrue(d["C_primitive_match_paper"])

    def test_lemma2(self):
        lem = lemma2_audit(self.data)
        self.assertEqual(lem["group_G_order"], 968)
        self.assertTrue(
            lem["annihilator_lines_in_H1_cube_are_exactly_units"])
        self.assertTrue(lem["type10_match_paper"])
        self.assertTrue(lem["negatives_give_C_primitive_set"])
        self.assertEqual(
            lem["residual_action_exponent_7_times_19_mod44"], 1)

    def test_quotient_field(self):
        q = quotient_field_audit()
        self.assertTrue(q["all_G_invariant"])
        self.assertTrue(q["F_equals_P2_over_P1_5"])
        self.assertTrue(q["K_equals_P1_times_P2"])
        self.assertEqual(q["field_degree_choice_count"], 968)
        self.assertTrue(q["weierstrass_change_14"])

    def test_proposition4(self):
        p = proposition4_audit()
        self.assertTrue(p["discriminant_nonzero_polynomial"])
        self.assertTrue(p["local_equation_16"])
        self.assertTrue(p["strict_transform_17"])
        self.assertEqual(p["discrepancy"], -1)
        self.assertEqual(p["residue_pole_exponent"], -1)

    def test_section7(self):
        s = section7_audit(self.data)
        self.assertTrue(s["C_to_A_lands"])
        self.assertTrue(s["qb_lands_on_Kb"])
        self.assertTrue(s["qc_lands_on_Sc"])
        self.assertTrue(s["qb_form_matches"])
        self.assertTrue(s["qc_form_matches"])
        self.assertEqual(s["form_characters_h_k"],
                         {"qb": [6, 13], "qc": [1, 7]})
        self.assertEqual(s["embedding_type_pair_6_13"], [1, 18, 1])
        self.assertEqual(s["embedding_type_pair_1_7"], [1, 18, 1])

    def test_fermat_covers(self):
        f = fermat_covers_audit()
        self.assertTrue(f["cover28_identity_modulo_fermat"])
        self.assertTrue(f["cover29_lands_on_Sc_modulo_fermat"])
        self.assertEqual(f["cover29_exponent_determinant"], -176)
        self.assertTrue(f["thirty_nine_alpha44_equals_b_join_minus_c"])
        self.assertEqual(f["kappa_alpha44"], 1)
        self.assertTrue(f["kappa_vanishes_on_direct_standards_44"])

    def test_no_geometric_claim(self):
        self.assertFalse(build_report()["geometric_algebraicity_claimed"])


if __name__ == "__main__":
    unittest.main()
