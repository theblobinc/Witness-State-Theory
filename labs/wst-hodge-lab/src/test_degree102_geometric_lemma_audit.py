#!/usr/bin/env python3
"""Tests for the degree-102 geometric lemma finite replay.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

from degree102_geometric_lemma_audit import (
    build_report, fine_interior_replay, group_field_replay,
    lemma7_eigenspace_table, sk_map_replay, sk_trace_replay,
    weierstrass_geometry_replay)


class GeometricLemmaReplayTests(unittest.TestCase):
    def test_fine_interior(self):
        f = fine_interior_replay()
        self.assertTrue(f["counts_match_paper"])
        self.assertTrue(f["only_zero_congruence_solution"])
        self.assertTrue(f["equality_vectors_congruent"])
        self.assertTrue(f["combination_2a_b_3c_is_6_ones"])
        self.assertTrue(f["determinant_equals_1_over_432"])

    def test_sk_maps_and_trace(self):
        s = sk_map_replay()
        self.assertTrue(s["map_102s_fermat_identity"])
        self.assertTrue(s["sixfold_join_fermat_identity"])
        t = sk_trace_replay()
        self.assertEqual(t["rule_id"], "WST-SHIODA-KATSURA-TRACE-1")
        self.assertTrue(t["second_block_satisfies_fermat"])
        self.assertEqual(t["push_pull_scalar"], 102)
        for row in t["omitted_characters"].values():
            self.assertEqual(row["sum_mod_m"], 0)
            self.assertTrue(row["both_nonzero_mod_m"])

    def test_weierstrass(self):
        w = weierstrass_geometry_replay()
        self.assertTrue(w["fibre_singular_iff_F_zero"])
        self.assertTrue(w["infinity_section"]["smooth"])
        self.assertEqual(
            w["canonical_bundle_arithmetic"]["K_W_equals_pi_star"],
            [1, 7])
        self.assertEqual(w["residue_transform_exponents"],
                         {"b": 1, "c": 7, "factor": "b c^7"})
        for row in w["initial_forms_irreducible"].values():
            self.assertTrue(row["rhs_not_square_by_odd_X_degree"])

    def test_group_field_and_lemma7(self):
        g = group_field_replay()
        self.assertTrue(g["kernel_order_equals_102_cubed"])
        self.assertEqual(g["deck_order"], 102)
        self.assertEqual(g["sigma_exponents"], {"t": 51, "X": 0})
        self.assertTrue(g["sigma_tilde_odd_for_all_units"])
        self.assertTrue(lemma7_eigenspace_table()
                        ["sigma_odd_covered_by_two_invariant_spaces"])

    def test_no_geometric_claim(self):
        self.assertFalse(build_report()["geometric_algebraicity_claimed"])


if __name__ == "__main__":
    unittest.main()
