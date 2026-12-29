import unittest

from aoki_degree25_certificate import (
    ALPHA,
    PAIRING_PUBLISHED,
    auxiliary_identity_check,
    build_certificate,
    newton_cofactor_identity,
    pairing_reconstruction,
    x5_identity,
)


class TestAokiDegree25Certificate(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.cert = build_certificate()

    def test_character_residues_20_of_20(self):
        ch = self.cert["character"]
        self.assertEqual(ch["alpha"], ALPHA)
        self.assertTrue(ch["is_hodge_word_25"])
        self.assertEqual(ch["unit_count"], 20)
        self.assertEqual(ch["unit_residue_sums_unique"], [75])
        self.assertTrue(ch["all_units_ok"])

    def test_integral_reconstruction_is_first_distribution_generator(self):
        rec = self.cert["integral_reconstruction"]
        self.assertTrue(rec["equals_distribution_word_W_5_5_1"])
        self.assertEqual(rec["coefficients_in_distribution_basis"],
                         ["1", "0"])
        self.assertTrue(rec["integral_in_basis_lattice"])
        self.assertTrue(rec["in_generated_lattice_all_distribution_words"])

    def test_inclusion_identities(self):
        self.assertTrue(newton_cofactor_identity())
        self.assertTrue(x5_identity())
        self.assertTrue(
            self.cert["geometric_inclusion"]["ideal_membership_verified"])

    def test_number_field_and_support_degrees(self):
        self.assertTrue(self.cert["number_field"]["irreducible_over_QQ"])
        degs = [e["degree"] for e in self.cert["algebraic_support"]["equations"]]
        self.assertEqual(degs, [5, 10, 5])
        self.assertEqual(self.cert["dimension_and_degree"]["degree"], 250)
        self.assertEqual(5 * 10 * 5, 250)
        self.assertTrue(self.cert["dimension_and_degree"]
                        ["smooth_point"]["power_sums_vanish"])

    def test_pairing_reconstruction_from_corollary_3_5(self):
        proj = self.cert["eigenspace_projection"]
        self.assertEqual(PAIRING_PUBLISHED, proj["omega_pairing_unnormalized"])
        blocks = proj["intersection_blocks_corollary_3_5"]
        self.assertEqual(blocks["self_g_in_GY"], 62500)
        self.assertEqual(blocks["other_G0_translates"], -12500)
        self.assertEqual(blocks["distinguished_Gij_Ker"], -12500)
        self.assertEqual(blocks["remaining_Gij"], 6250)
        self.assertEqual(proj["group_orders"]["GY"], 3125)
        self.assertEqual(proj["group_orders"]["G0_over_GY"], 5)
        self.assertEqual(proj["weighted_subgroup_sum_cyclotomic_coeffs_1_z_z2_z3"],
                         [75000, 0, 0, 0])
        self.assertEqual(proj["eta_pairing_prop_4_3_i"], 375000)
        self.assertTrue(proj["eta_formula_check"])
        self.assertEqual(proj["repeated_character_mode_prop_4_3_ii"], 0)
        self.assertTrue(proj["omega_formula_check"])
        self.assertEqual(proj["normalized_projector_pairing"], 125)
        self.assertEqual(proj["omega_pairing_unnormalized"],
                         125 * proj["omega_scale_m_to_p_over_GY"] ** 2)

    def test_pairing_reconstruction_standalone(self):
        rec = pairing_reconstruction()
        self.assertEqual(rec["s_1"], 25)
        self.assertEqual(rec["s_2"], -50)

    def test_auxiliary_g1_g2_identity(self):
        aux = auxiliary_identity_check()
        self.assertTrue(aux["identity_residual_zero"])
        self.assertEqual(aux["complete_intersection_degree_products"]
                         ["Y2_f0_g1_g2"], 1500)


if __name__ == "__main__":
    unittest.main()
