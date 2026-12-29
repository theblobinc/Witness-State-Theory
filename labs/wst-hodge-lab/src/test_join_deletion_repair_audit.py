import unittest

from degree35_length_reduction import (
    is_self_dual_word, validate_cancellation_method, verify_certificate)
from join_deletion_repair_audit import build_report


class TestJoinDeletionRepairAudit(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.r = build_report()

    def test_self_dual_criterion_examples(self):
        self.assertFalse(is_self_dual_word([1, 69]))
        self.assertTrue(is_self_dual_word([35, 35]))
        self.assertFalse(self.r["flaw"]["example_pair_1_69_self_dual"])
        self.assertTrue(self.r["flaw"]["example_pair_35_35_self_dual"])

    def test_all_certificate_factors_non_self_dual(self):
        self.assertFalse(any(self.r["flaw"]["factor_self_dual"].values()))
        audit = self.r["flaw"]["denominator_audit"]
        self.assertEqual(audit["non_self_dual_pair_count"], 15)
        self.assertEqual(audit["pair_count"], 16)
        self.assertFalse(audit["D_joined_tuple_self_dual"])
        self.assertFalse(self.r["flaw"]["statement_disproved"])

    def test_verifier_rejects_zero_denominator_method(self):
        with self.assertRaises(ValueError):
            verify_certificate(cancellation_method="self_intersection")
        core = verify_certificate(cancellation_method="dual_pairing")
        self.assertTrue(core["arithmetic_certificate_valid"])
        self.assertTrue(validate_cancellation_method(
            [[35, 35]], "self_intersection"))
        with self.assertRaises(ValueError):
            validate_cancellation_method([[1, 69]], "self_intersection")
        with self.assertRaises(ValueError):
            validate_cancellation_method([[35, 35]], "bogus")

    def test_blowup_scalar_and_dual_repair(self):
        b = self.r["blowup_reconstruction"]
        self.assertEqual(b["fibre_normal_degree"], -70)
        self.assertEqual(b["RJ_scalar"], -70)
        self.assertEqual(
            b["representative_mechanism"]
            ["vanishing_order_along_opposite_center"], 3)
        self.assertTrue(b["all_factor_entries_nonzero"])
        self.assertTrue(all(
            self.r["dual_repair"]["dual_words_are_hodge_characters"]
            .values()))
        self.assertIn("NOT_FULLY_AUDITED", self.r["rule_status"])
        self.assertEqual(len(self.r["open_substeps_before_admission"]), 5)


if __name__ == "__main__":
    unittest.main()
