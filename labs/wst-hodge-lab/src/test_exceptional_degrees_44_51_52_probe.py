import unittest

from exceptional_degrees_44_51_52_probe import build_report


class TestExceptionalDegreesProbe(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.cases = {c["q"]: c for c in build_report()["cases"]}

    def test_representatives_are_hodge_tuples(self):
        for c in self.cases.values():
            self.assertTrue(c["B_hodge_tuple"]["is_hodge_tuple"], c["q"])
        self.assertTrue(
            self.cases[44]["xi_hodge_tuple_at_q"]["is_hodge_tuple"])

    def test_gate1_innovation_over_standard_lanes(self):
        for c in self.cases.values():
            for lane in ("profile_B_gate_prime_standard_lane",
                         "profile_B_gate_Sd_lifted_lane"):
                self.assertFalse(c[lane]["in_rational_span"], (c["q"], lane))
                self.assertEqual(c[lane]["gate1_innovation_dim"], 1)

    def test_surface_lane_spans_but_gate2_fails_for_B(self):
        for c in self.cases.values():
            lane = c["profile_B_gate_Sd_plus_surface_lane"]
            self.assertTrue(lane["in_rational_span"], c["q"])
            self.assertEqual(lane["augmented_rank"],
                             c["odd_kernel_dimension_at_lifted_degree"])
            self.assertFalse(lane["in_generated_integral_lattice"], c["q"])

    def test_q44_difference_integral_in_sd_plus_surface(self):
        diff = self.cases[44]["difference_B_minus_lift_Sd_plus_surface"]
        self.assertTrue(diff["in_rational_span"])
        self.assertTrue(diff["in_generated_integral_lattice"])
        sd = self.cases[44]["difference_B_minus_lift_Sd_lane"]
        self.assertFalse(sd["in_rational_span"])


if __name__ == "__main__":
    unittest.main()
