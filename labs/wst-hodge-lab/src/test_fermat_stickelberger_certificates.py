import unittest

from fermat_stickelberger_certificates import (
    audit_degree,
    construct_certificate,
    decompose_signed_profile,
    distribution_saturation_certificate,
    distribution_words,
    emit_lean_certificate,
    hermite_basis,
    in_generated_lattice,
    integral_coefficients,
    is_hodge_word,
    lattice_index_in_saturation,
    select_distribution_basis,
    select_profile_basis,
    signed_profile,
    units,
    verify_certificate,
    word_of_signed_profile,
)


class TestStickelbergerCertificates(unittest.TestCase):
    def test_construct_small_certificates(self):
        for m in (3, 4, 5, 7, 11, 13):
            cert = construct_certificate(m)
            self.assertIsNotNone(cert, m)
            self.assertTrue(verify_certificate(cert), m)

    def test_m6_has_no_pair_certificate(self):
        self.assertIsNone(construct_certificate(6))
        self.assertTrue(is_hodge_word(6, [1, 3, 4, 4]))
        self.assertEqual(signed_profile(6, [1, 3, 4, 4]), (1, -2))

    def test_emit_uses_decide_not_native_decide(self):
        text = emit_lean_certificate(construct_certificate(7))
        self.assertIn("theorem cert_7", text)
        self.assertIn("theorem fermat_7_allDim", text)
        self.assertNotIn("native_decide", text)

    def test_binomial_series_round_trip(self):
        # Kept here because the same binomial transform is the R3
        # dimension-series convention used by the remainder audit.
        from hodge_delta_series_gate import binomial_forward_2 as f
        from hodge_delta_series_gate import binomial_inverse_2 as inv
        u = [1, 2, 0, 3]
        self.assertEqual(inv(f(u)), u)


class TestCompositeRemainder(unittest.TestCase):
    def test_m6_surface_word_spans_odd_kernel(self):
        row = audit_degree(6, max_word_length=4)
        self.assertFalse(row["pair_certificate_exists"])
        self.assertEqual(row["full_dimension_defect"], 1)
        self.assertEqual(row["odd_kernel_dimension"], 1)
        self.assertEqual(row["first_word_length_spanning_odd_kernel_over_Q"], 4)
        self.assertEqual(row["surface_remainder_conductors"], {})

    def test_m25_needs_length_six_profiles(self):
        row = audit_degree(25, max_word_length=6)
        self.assertFalse(row["pair_certificate_exists"])
        self.assertEqual(row["odd_kernel_dimension"], 2)
        self.assertEqual(
            row["generated_profile_rank_by_word_length"], {"4": 0, "6": 2})
        self.assertEqual(row["surface_remainder_conductors"], {"5": 2})

    def test_m35_needs_length_eight_profiles(self):
        row = audit_degree(35, max_word_length=8)
        self.assertEqual(row["odd_kernel_dimension"], 5)
        self.assertEqual(
            row["generated_profile_rank_by_word_length"],
            {"4": 0, "6": 3, "8": 5})
        self.assertEqual(row["surface_remainder_conductors"], {"5": 2, "7": 3})

    def test_m6_signed_profile_path(self):
        out = decompose_signed_profile(6, [1, 3, 4, 4], max_word_length=4)
        self.assertEqual(out["status"], "scaled_signed_profile_path_found")
        self.assertEqual(out["remainder_word"], [1, 3, 4, 4])
        self.assertEqual(out["sign_chamber"], "+-")
        self.assertEqual(out["steps"][-1]["remaining_profile_after"], [0, 0])

    def test_pair_only_word(self):
        out = decompose_signed_profile(6, [1, 5], max_word_length=4)
        self.assertEqual(out["status"], "pair_only")
        self.assertEqual(out["pair_word"], [1, 5])

    def test_non_hodge_word_rejected(self):
        with self.assertRaises(ValueError):
            decompose_signed_profile(6, [1, 1], max_word_length=4)

    def test_composite_row_count_obstruction_fields(self):
        for m in (6, 8, 9, 25, 35):
            row = audit_degree(m, max_word_length=4)
            self.assertTrue(row["composite"], m)
            self.assertLess(row["odd_matrix_rows_phi_over_2"],
                            row["odd_matrix_columns"], m)
            self.assertTrue(row["row_count_forces_nonzero_odd_kernel"], m)
            self.assertGreater(row["odd_kernel_dimension"], 0, m)
        for m in (4, 5, 43):
            row = audit_degree(m, max_word_length=4)
            self.assertEqual(row["odd_matrix_rows_phi_over_2"],
                             row["odd_matrix_columns"], m)
            self.assertFalse(row["row_count_forces_nonzero_odd_kernel"], m)

    def test_innovation_gate_opens_length6_at_25(self):
        basis, _by_length = select_profile_basis(25, max_word_length=6)
        word = next(item["word"] for item in basis
                    if item["word_length"] == 6)
        out = decompose_signed_profile(25, word, max_word_length=6)
        self.assertEqual([t["innovation_zero_for_this_profile"]
                          for t in out["innovation_tiers"]], [False, True])
        self.assertEqual(out["innovation_gate_first_zero_tier"], 6)

    def test_innovation_gate_opens_length8_at_35(self):
        basis, _by_length = select_profile_basis(35, max_word_length=8)
        word = next(item["word"] for item in basis
                    if item["word_length"] == 8)
        out = decompose_signed_profile(35, word, max_word_length=8)
        self.assertEqual([t["innovation_zero_for_this_profile"]
                          for t in out["innovation_tiers"]],
                         [False, False, True])
        self.assertEqual(out["innovation_gate_first_zero_tier"], 8)


class TestDistributionGenerators(unittest.TestCase):
    def test_distribution_identity_exhaustive_small(self):
        def g(m, t, b):
            return 2 * ((t * b) % m) - m
        for p in (2, 3, 5, 7, 9):
            for q in (2, 3, 5, 7):
                m = p * q
                for t in units(m):
                    for a in range(1, q):
                        self.assertEqual(
                            sum(g(m, t, a + j * q) for j in range(p)),
                            g(m, t, p * a), (p, q, t, a))

    def test_degree25_distribution_basis_saturated(self):
        basis = select_distribution_basis(25)
        words = [sorted(b["word"]) for b in basis]
        self.assertIn([1, 6, 11, 16, 20, 21], words)
        self.assertIn([2, 7, 12, 15, 17, 22], words)
        self.assertEqual(len(basis), 2)
        self.assertEqual(
            lattice_index_in_saturation([b["profile"] for b in basis]), 1)

    def test_degree35_distribution_index_two_and_gamma(self):
        basis = select_distribution_basis(35)
        self.assertEqual(len(basis), 5)
        profiles = [b["profile"] for b in basis]
        self.assertEqual(lattice_index_in_saturation(profiles), 2)
        gamma = [1, 2, 16, 17, 21, 22, 30, 31]
        self.assertTrue(is_hodge_word(35, gamma))
        gp = signed_profile(35, gamma)
        total = [sum(p[i] for p in profiles) for i in range(len(gp))]
        self.assertEqual(total, [2 * v for v in gp])
        coeffs, integral = integral_coefficients(profiles, gp)
        self.assertIsNotNone(coeffs)
        self.assertFalse(integral)  # Gate 1 zero, Gate 2 nonzero
        replaced = [list(gp)] + profiles[1:]
        self.assertEqual(lattice_index_in_saturation(replaced), 1)
        self.assertEqual(word_of_signed_profile(35, gp), gamma)

    def test_lattice_index_redundant_generators(self):
        # (2,0),(0,2),(1,1) generate an index-2 sublattice of Z^2
        self.assertEqual(
            lattice_index_in_saturation([[2, 0], [0, 2], [1, 1]]), 2)
        self.assertEqual(lattice_index_in_saturation([[1, 0], [0, 1]]), 1)

    def test_hermite_gate2_preserves_dependent_generator(self):
        # ChatGPT Gate-2 correction example: (1,1) adds no rank over
        # (2,0),(0,2) but enlarges the integral lattice.
        gens = [[2, 0], [0, 2], [1, 1]]
        self.assertEqual(hermite_basis(gens), [[1, 1], [0, 2]])
        self.assertTrue(in_generated_lattice(gens, [1, 1]))
        self.assertTrue(in_generated_lattice(gens, [3, 1]))
        self.assertFalse(in_generated_lattice([[2, 0], [0, 2]], [1, 1]))
        self.assertFalse(in_generated_lattice(gens, [1, 0]))

    def test_hermite_membership_on_combinations(self):
        gens = [[2, -1, 0], [0, 3, 1], [1, 1, -2]]
        for coeffs in [(1, 0, 0), (2, -1, 3), (0, 0, 0), (-2, 2, 1)]:
            v = [sum(c * g[i] for c, g in zip(coeffs, gens)) for i in range(3)]
            self.assertTrue(in_generated_lattice(gens, v), (coeffs, v))
        basis = hermite_basis(gens)
        for row in basis:
            self.assertTrue(in_generated_lattice(gens, row), row)

    def test_saturation_certificates(self):
        cert25 = distribution_saturation_certificate(25)
        self.assertEqual(cert25["lattice_index_in_saturation"], 1)
        self.assertTrue(cert25["saturated"])
        self.assertIsNone(cert25["missing_saturation_word"])
        cert35 = distribution_saturation_certificate(35)
        self.assertEqual(cert35["lattice_index_in_saturation"], 2)
        self.assertEqual(cert35["missing_saturation_word"],
                         [1, 2, 16, 17, 21, 22, 30, 31])
        self.assertEqual(cert35["index_after_adjoining_missing"], 1)
        cert15 = distribution_saturation_certificate(15)
        self.assertEqual(cert15["lattice_index_in_saturation"], 2)
        self.assertEqual(cert15["index_after_adjoining_missing"], 1)
        self.assertTrue(is_hodge_word(15, cert15["missing_saturation_word"]))

    def test_distribution_words_are_hodge(self):
        for m in (9, 15, 21, 25, 27, 33, 35, 39):
            for item in distribution_words(m):
                self.assertTrue(is_hodge_word(m, item["word"]), item)


if __name__ == "__main__":
    unittest.main()
