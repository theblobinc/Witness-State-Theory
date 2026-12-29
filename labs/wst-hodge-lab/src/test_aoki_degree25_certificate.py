import unittest

from aoki_degree25_certificate import (
    ALPHA,
    PAIRING_PUBLISHED,
    build_certificate,
    newton_cofactor_identity,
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

    def test_pairing_arithmetic_but_not_recovered(self):
        proj = self.cert["eigenspace_projection"]
        self.assertEqual(PAIRING_PUBLISHED, 1_220_703_125)
        self.assertTrue(proj["arithmetic_matches"])
        self.assertFalse(proj["independently_recovered"])


if __name__ == "__main__":
    unittest.main()
