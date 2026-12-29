import copy
import unittest

from hodge_delta_series_gate import (
    CONTROLS,
    analyze,
    binomial_forward_2,
    binomial_inverse_2,
)


class TestDeltaSeriesGate(unittest.TestCase):
    def test_binomial_round_trip(self):
        u = [1, 0, 3, 2, 5]
        self.assertEqual(binomial_inverse_2(binomial_forward_2(u)), u)
        self.assertEqual(binomial_forward_2([1, 2]), [1, 4])

    def test_trace_control_finds_eligible_detector(self):
        r = analyze(copy.deepcopy(CONTROLS["trace_lowers_to_detector"]))
        self.assertEqual(r["pool"]["status"], "detector_found_in_supplied_pool")
        self.assertEqual(r["pool"]["detector"]["word"],
                         "partial_trace(segre_seed)")
        self.assertEqual(r["pool"]["detector"]["support_dimension"], 1)

    def test_equal_dimensions_do_not_create_detector(self):
        r = analyze(copy.deepcopy(CONTROLS["annihilated_series_pool"]))
        self.assertTrue(r["series"]["dimensions_equal_on_checked_levels"])
        self.assertEqual(r["pool"]["status"], "pool_annihilated_no_detector")
        self.assertTrue(r["pool"]["annihilator_certificate"])
        self.assertIsNone(r["pool"]["detector"])

    def test_support_bound_is_respected(self):
        spec = copy.deepcopy(CONTROLS["trace_lowers_to_detector"])
        spec["operations"][0]["support_delta"] = 0
        r = analyze(spec)
        self.assertNotEqual(r["pool"]["status"],
                            "detector_found_in_supplied_pool")

    def test_float_rejected(self):
        spec = copy.deepcopy(CONTROLS["annihilated_series_pool"])
        spec["detecting_pairing"] = [0.0, 1, 0]
        with self.assertRaises(ValueError):
            analyze(spec)

    def test_undetected_target_rejected(self):
        spec = copy.deepcopy(CONTROLS["annihilated_series_pool"])
        spec["target"] = [1, 0, 0]
        with self.assertRaises(ValueError):
            analyze(spec)

    def test_negative_binomial_inverse_reported_not_promoted(self):
        spec = copy.deepcopy(CONTROLS["annihilated_series_pool"])
        spec["hodge_dimensions"] = [1, 1, 1]
        spec["algebraic_dimensions"] = [1, 1, 1]
        r = analyze(spec)
        self.assertFalse(r["series"]["hodge_inverse_nonnegative"])
        self.assertEqual(r["pool"]["status"], "pool_annihilated_no_detector")


if __name__ == "__main__":
    unittest.main()
