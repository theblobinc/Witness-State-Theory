import unittest

from degree70_weighted_quotient_audit import build_report


class TestDegree70WeightedQuotientAudit(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.r = build_report()

    def test_theorem_b_hypotheses_exact(self):
        h = self.r["theoremB_hypotheses"]
        self.assertEqual(h["det_A"], 1400)
        self.assertTrue(h["q_equals_w_over_10"])
        self.assertEqual(h["sum_q"], "11/10")
        self.assertTrue(h["B_70_A_inverse_integral"])
        self.assertTrue(h["AB_equals_70I"])
        self.assertEqual(h["alpha_A"], [490, 210, 210, 140, 210, 70])
        self.assertTrue(h["alpha_A_mod_70_zero"])

    def test_toric_class_degree_minus_one(self):
        t = self.r["toric_class_inputs"]
        self.assertEqual(t["wellformed_gcd_omit_one"], [1] * 6)
        self.assertEqual(t["column_minima_mu"], [0] * 6)
        self.assertEqual(t["monomial_weighted_degrees"], [10] * 6)
        self.assertEqual(t["deg_KP_plus_Z_by_source_formula"], -1)

    def test_polynomial_reduced_irreducible_data(self):
        p = self.r["polynomial_F_A"]
        self.assertTrue(p["unique_y2_monomial_is_y2_pow_5"])
        self.assertEqual(p["G_degree_in_y3"], 7)
        self.assertTrue(p["G_degree_in_y3_not_divisible_by_5"])

    def test_singular_stratification_complete_not_quasismooth(self):
        s = self.r["singular_stratification_of_cone"]
        self.assertEqual(len(s["smooth_strata"]), 56)
        self.assertEqual(s["singular_entire_strata"],
                         [[0], [1], [4], [5], [0, 5], [1, 4]])
        self.assertEqual(
            [x["support"] for x in s["singular_sublocus_strata"]],
            [[0, 1, 5]])
        self.assertEqual(s["unresolved_strata"], [])
        self.assertFalse(self.r["quasismooth"])
        self.assertTrue(
            all(self.r["gradient_spot_checks_sympy"].values()))

    def test_character_inputs_and_orbit(self):
        c = self.r["theoremA_character_inputs"]
        self.assertTrue(c["alpha_in_B4_70"])
        self.assertEqual(c["unit_residue_sums"], [210])
        self.assertEqual(self.r["galois_orbit_B_times_37_sorted"],
                         self.r["alpha_rescue_seed"])


if __name__ == "__main__":
    unittest.main()
