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

    def test_normality_certificate_fields(self):
        n = self.r["normality_certificate"]
        self.assertEqual(n["affine_cone_dimension"], 5)
        self.assertEqual(n["affine_singular_locus_dimension"], 2)
        self.assertEqual(n["singular_codimension_lower_bound"], 3)
        self.assertTrue(n["serre_normality_inputs_verified"])
        self.assertFalse(n["normalization_required"])

    def test_canonical_intersection_fields(self):
        c = self.r["canonical_intersection_certificate"]
        self.assertEqual(c["weighted_hyperplane_top_intersection"], "5/12")
        self.assertEqual(c["canonical_curve_intersection_coefficient"], -90)

    def test_coarse_stabilizer_strata_not_conflated(self):
        a = self.r["coarse_projective_analysis"]
        self.assertEqual(a["coarse_singular_dimension_upper_bound"], 1)
        self.assertEqual(
            a["ambient_singular_meet_Y_dimension_upper_bound"], 1)
        self.assertTrue(a["no_prime_divisor_of_Y_in_singular_loci"])
        strata = {tuple(e["support"]): e["stabilizer"] for e in
                  a["potentially_coarse_singular_strata_dim_ge_1"]}
        self.assertEqual(strata, {(0, 5): 1, (1, 4): 2})

    def test_exceptional_singular_equation_symbolic(self):
        checks = self.r["gradient_spot_checks_sympy"]
        self.assertTrue(
            checks["stratum_{0,1,5}_dFdy4_equals_y1*(y5^2+y0^2*y1^2)"])
        entry = self.r["singular_stratification_of_cone"][
            "singular_sublocus_strata"][0]
        self.assertIn("y5^2 + y0^2*y1^2 = 0",
                      entry["singular_equation_on_stratum"])

    def test_rational_galois_orbit_size_24(self):
        o = self.r["rational_galois_orbit"]
        self.assertEqual(o["orbit_size_sorted_words"], 24)
        self.assertTrue(o["B_in_alpha_orbit"])
        self.assertTrue(o["unit_53_is_inverse_of_37_mod_70"])

    def test_character_inputs_and_orbit(self):
        c = self.r["theoremA_character_inputs"]
        self.assertTrue(c["alpha_in_B4_70"])
        self.assertEqual(c["unit_residue_sums"], [210])
        self.assertEqual(self.r["galois_orbit_B_times_37_sorted"],
                         self.r["alpha_rescue_seed"])


if __name__ == "__main__":
    unittest.main()
