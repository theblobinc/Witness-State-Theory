import unittest

from fermat_stickelberger_certificates import (
    audit_degree,
    construct_certificate,
    decompose_signed_profile,
    emit_lean_certificate,
    is_hodge_word,
    select_profile_basis,
    signed_profile,
    verify_certificate,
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


if __name__ == "__main__":
    unittest.main()
