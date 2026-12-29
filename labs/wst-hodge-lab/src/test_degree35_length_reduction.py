import unittest
from collections import Counter

from degree35_length_reduction import (
    A_LIFT,
    B_REDUCED,
    CANCELLATION_RULE,
    D_FLAT,
    GAMMA35,
    PAIRS,
    WORDS,
    build_certificate,
    finite_map_descent,
    standard_word_audit,
    verify_certificate,
)


class TestDegree35LengthReduction(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.core = verify_certificate()
        cls.full = build_certificate()

    def test_multiset_certificate_exact(self):
        self.assertTrue(self.core["multiset_equality_B_plus_W_equals_A_plus_D"])
        self.assertEqual(self.core["lhs_size"], 40)
        self.assertEqual(self.core["rhs_size"], 40)
        lhs = Counter(B_REDUCED + [x for w in WORDS for x in w["word"]])
        rhs = Counter(A_LIFT + D_FLAT)
        self.assertEqual(lhs, rhs)

    def test_all_characters_hodge_192_comparisons(self):
        self.assertTrue(self.core["all_hodge"])
        self.assertEqual(self.core["unit_residue_comparisons"], 192)
        self.assertEqual(self.full["gamma35_unit_residue_sums_mod35"], [140])
        self.assertEqual(self.full["gamma35_unit_count_mod35"], 24)

    def test_standard_word_classifications(self):
        cls = self.core["word_classifications"]
        self.assertTrue(all(v["matches"] for v in cls.values()))
        self.assertEqual(cls["W1"]["i"], 17)
        self.assertEqual(cls["W2"]["i"], 22)
        self.assertEqual((cls["W3"]["p"], cls["W3"]["q"], cls["W3"]["a"]),
                         (5, 14, 2))
        self.assertEqual((cls["W6"]["p"], cls["W6"]["q"], cls["W6"]["a"]),
                         (7, 10, 4))

    def test_pairs_and_crt(self):
        self.assertEqual(len(PAIRS), 16)
        self.assertTrue(self.core["all_pairs_complementary"])
        crt = {row["entry"]: (row["mod5"], row["mod7"])
               for row in self.full["gamma35_crt_decomposition"]}
        self.assertEqual(crt[21], (1, 0))
        self.assertEqual(crt[30], (0, 2))
        self.assertEqual(A_LIFT, [2 * a for a in GAMMA35])

    def test_verifier_rejects_tampered_certificate(self):
        bad = verify_certificate(b_reduced=[10, 12, 13, 53, 56, 65])
        self.assertFalse(bad["multiset_equality_B_plus_W_equals_A_plus_D"])

    def test_hardened_duplicate_names_rejected(self):
        dup = WORDS + [dict(WORDS[0])]
        with self.assertRaises(ValueError):
            verify_certificate(words=dup)

    def test_hardened_invalid_pair_rejected(self):
        bad_pairs = PAIRS[:-1] + [(0, 70)]
        core = verify_certificate(pairs=bad_pairs)
        self.assertFalse(core["all_pairs_complementary"])

    def test_coefficients_computed_not_assumed(self):
        self.assertTrue(self.core["coefficients_all_plus_one"])
        self.assertEqual(set(self.core["word_coefficients_by_name"].values()),
                         {1})
        doubled = WORDS + [{"name": "W7", "prime_type": 2,
                            "word": list(WORDS[0]["word"])}]
        core = verify_certificate(words=doubled)
        self.assertFalse(core["coefficients_all_plus_one"])
        self.assertEqual(core["word_coefficients_by_name"]["W1"], 2)

    def test_finite_map_descent_inputs(self):
        d = finite_map_descent()
        self.assertEqual(d["generic_degree_enumerated"], 128)
        self.assertTrue(d["character_doubling_A_equals_2_gamma"])
        self.assertEqual(d["galois_orbit_gamma35_size"], 24)
        self.assertEqual(d["galois_orbit_A70_size"], 24)
        self.assertTrue(d["doubling_bijects_rational_orbits"])

    def test_standard_word_audit_w2_rerouted(self):
        rows = {r["name"]: r for r in standard_word_audit()}
        for name in ("W1", "W3", "W4", "W5", "W6"):
            self.assertTrue(
                rows[name]["def37_conditions"]["p_not_divide_i"], name)
            self.assertTrue(
                rows[name]["prop37_lift_reduction"]
                ["gcd_condition_holds"], name)
        w2 = rows["W2"]
        self.assertFalse(w2["def37_conditions"]["p_not_divide_i"])
        self.assertFalse(
            w2["prop37_lift_reduction"]["gcd_condition_holds"])
        self.assertIn("Lefschetz", w2["algebraicity_route"])
        self.assertEqual(CANCELLATION_RULE["rule_id"], "WST-JOIN-DEL-1")

    def test_galois_orbit_and_arithmetic_geometric_separation(self):
        self.assertEqual(self.core["galois_orbit_B_times_37"],
                         [1, 20, 24, 42, 61, 62])
        self.assertTrue(
            self.core["B_in_galois_orbit_of_degree70_rescue_seed"])
        self.assertTrue(self.core["arithmetic_certificate_valid"])
        self.assertFalse(self.core["geometric_realization_verified"])
        statuses = " ".join(
            row["status"]
            for row in self.full["geometric_dependency_ledger"])
        self.assertIn("DISPUTED_PROOF_STEP_NOT_ACCEPTED", statuses)


if __name__ == "__main__":
    unittest.main()
