import unittest

from aoki_standard_projections_replay import (
    build_report, pairing_replay_general, standard_tuple)


class TestAokiStandardProjectionsReplay(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.r = build_report()

    def test_degree25_positive_control_regression(self):
        self.assertTrue(self.r["control_matches_degree25_certificate"])
        c = self.r["positive_control_degree25"]
        self.assertEqual(c["eta_pairing_prop_4_3_i"], 375000)
        self.assertEqual(c["normalized_projector_pairing"], 125)
        self.assertEqual(c["group_orders"]["G0_over_GY"], 5)

    def test_base_case_formulas_and_groups(self):
        b57 = self.r["base_replays"]["p5_d7"]
        self.assertEqual(b57["group_orders"]["G0"], 84035)
        self.assertEqual(b57["group_orders"]["GY"], 12005)
        self.assertEqual(b57["group_orders"]["G0_over_GY"], 7)
        self.assertEqual(b57["normalized_projector_pairing"], 343)
        b75 = self.r["base_replays"]["p7_d5"]
        self.assertEqual(b75["group_orders"]["G0_over_GY"], 5)
        self.assertEqual(b75["normalized_projector_pairing"], -3125)
        for b in (b57, b75):
            self.assertTrue(b["eta_formula_check"])
            self.assertTrue(b["omega_formula_check"])
            self.assertTrue(b["normalized_formula_check"])
            self.assertEqual(b["repeated_character_mode_prop_4_3_ii"], 0)
            self.assertTrue(b["projection_nonzero"])

    def test_wi_chains_exact(self):
        self.assertTrue(self.r["all_four_projections_nonzero_via_chain"])
        rows = {r["name"]: r
                for r in self.r["wi_projection_chains_W3_to_W6"]}
        self.assertEqual(set(rows), {"W3", "W4", "W5", "W6"})
        for r in rows.values():
            self.assertTrue(r["lift_equals_Wi_exactly"])
            self.assertTrue(r["s_p_j_is_permutation_of_j_times_s_p_1"])
            self.assertTrue(r["s_p_j_is_hodge_at_reduced_degree"])
        self.assertEqual(standard_tuple(5, 35, 1),
                         [1, 8, 15, 22, 29, 30])
        self.assertEqual(standard_tuple(7, 35, 2),
                         [2, 7, 12, 17, 22, 27, 32, 21])

    def test_general_replay_rejects_nonunit_a(self):
        with self.assertRaises(AssertionError):
            pairing_replay_general(5, 7, a=7)


if __name__ == "__main__":
    unittest.main()
