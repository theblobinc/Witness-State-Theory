import unittest

from exceptional_degrees_44_51_52_probe import (
    build_report, corrected_standard_generators,
    decomposition_witness, p2_standard_words)


class TestExceptionalDegreesProbe(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.cases = {c["q"]: c for c in build_report()["cases"]}

    def test_representatives_are_hodge_tuples(self):
        for c in self.cases.values():
            self.assertTrue(c["B_hodge_tuple"]["is_hodge_tuple"], c["q"])
        self.assertTrue(
            self.cases[44]["xi_hodge_tuple_at_q"]["is_hodge_tuple"])

    def test_p2_family_enumerated_and_hodge(self):
        ws = p2_standard_words(70)
        self.assertEqual(len(ws), 34)
        self.assertIn([17, 52, 36, 35], [w["word"] for w in ws])
        gens = corrected_standard_generators(102)
        self.assertTrue(any(g["label"].endswith("s2,1@102")
                            or ":s2," in g["label"] for g in gens))

    def test_corrected_lane_full_rank_and_two_torsion(self):
        for q, c in self.cases.items():
            lane = c["CORRECTED_standard_lane_with_p2"]
            self.assertTrue(lane["in_rational_span"], q)
            self.assertEqual(lane["augmented_rank"],
                             c["odd_kernel_dimension_at_lifted_degree"])
            tors = c["two_torsion_summary"]
            self.assertFalse(tors["B_in_corrected_lattice"], q)
            self.assertTrue(tors["2B_in_corrected_lattice"], q)

    def test_smith_saturation_quotients(self):
        expect = {44: ("Z/2 x Z/2 x Z/2", 8, "Z/2 x Z/2"),
                  51: ("Z/2", 2, "trivial"),
                  52: ("Z/2 x Z/2 x Z/2", 8, "Z/2 x Z/2")}
        for q, (struct, index, after) in expect.items():
            c = self.cases[q]
            self.assertEqual(
                c["saturation_quotient_corrected_lane"]
                ["quotient_structure"], struct)
            self.assertEqual(
                c["saturation_quotient_corrected_lane"]
                ["lattice_index"], index)
            self.assertEqual(
                c["saturation_quotient_after_adjoining_B_orbit"]
                ["quotient_structure"], after)

    def test_doubled_witnesses_verify_and_stabilized_carrier(self):
        for q, c in self.cases.items():
            w = c["decomposition_witness_for_2B"]
            self.assertTrue(w["exists"], q)
            self.assertTrue(w["verified_by_direct_reconstruction"], q)
        self.assertEqual(
            self.cases[51]["stabilized_carrier_B_star_epsilon"],
            [7, 19, 25, 51, 60, 68, 87, 91])

    def test_witness_reconstruction_independent(self):
        gens = corrected_standard_generators(102)
        from fermat_stickelberger_certificates import signed_profile
        target = list(signed_profile(
            102, [7, 19, 25, 60, 68, 87, 91] * 2))
        w = decomposition_witness(gens, target)
        self.assertTrue(w["exists"])
        by_label = {g["label"]: g["profile"] for g in gens}
        total = [0] * len(target)
        for label, coeff in w["coefficients_by_label"].items():
            total = [x + coeff * y for x, y in zip(total, by_label[label])]
        self.assertEqual(total, target)

    def test_tampered_witness_rejected(self):
        from exceptional_degrees_44_51_52_probe import (
            verify_decomposition_witness)
        from fermat_stickelberger_certificates import signed_profile
        gens = corrected_standard_generators(102)
        target = list(signed_profile(
            102, [7, 19, 25, 60, 68, 87, 91] * 2))
        w = decomposition_witness(gens, target)
        self.assertTrue(w["exists"])
        coeffs = dict(w["coefficients_by_label"])
        self.assertTrue(
            verify_decomposition_witness(gens, target, coeffs))
        # one altered coefficient must be rejected
        label = next(iter(coeffs))
        tampered = dict(coeffs)
        tampered[label] += 1
        self.assertFalse(
            verify_decomposition_witness(gens, target, tampered))
        # one altered label must be rejected
        tampered_label = dict(coeffs)
        tampered_label["no-such-generator"] = tampered_label.pop(label)
        self.assertFalse(
            verify_decomposition_witness(gens, target, tampered_label))
        # non-integer coefficient must be rejected
        tampered_fraction = dict(coeffs)
        tampered_fraction[label] = tampered_fraction[label] / 2
        self.assertFalse(
            verify_decomposition_witness(gens, target,
                                         tampered_fraction))


if __name__ == "__main__":
    unittest.main()
