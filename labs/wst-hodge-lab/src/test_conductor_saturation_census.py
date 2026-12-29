#!/usr/bin/env python3
"""Tests for the conductor saturation census.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

from conductor_saturation_census import (
    aoki_gap_prediction, census_degree, lower_conductor_saturation,
    representative_audit)


class ConductorCensusTests(unittest.TestCase):
    def test_aoki_formula_reference_values(self):
        self.assertEqual(aoki_gap_prediction(15)
                         ["predicted_copies_of_Z2"], 1)
        self.assertEqual(aoki_gap_prediction(60)
                         ["predicted_copies_of_Z2"], 3)
        self.assertEqual(aoki_gap_prediction(102)
                         ["predicted_copies_of_Z2"], 1)
        self.assertEqual(aoki_gap_prediction(132)
                         ["predicted_copies_of_Z2"], 3)

    def test_sample_degrees_match_formula(self):
        for degree in (15, 30, 60, 21, 84, 51, 102, 204):
            row = census_degree(degree)
            self.assertTrue(row["matches_aoki_formula"], degree)
            self.assertTrue(row["all_invariants_equal_2"], degree)

    def test_representatives_are_order_two(self):
        reps = representative_audit()
        for deg, row in reps.items():
            self.assertTrue(row["is_hodge_word"], deg)
            self.assertFalse(row["in_own_corrected_lattice"], deg)
            self.assertTrue(row["double_in_own_corrected_lattice"], deg)

    def test_lower_conductor_lifts_saturate(self):
        sat = lower_conductor_saturation()
        self.assertEqual(
            [c["index"] for c in sat["132"]
             ["sequential_adjunction_chain"]], [8, 4, 2, 1])
        self.assertEqual(
            [c["index"] for c in sat["156"]
             ["sequential_adjunction_chain"]], [8, 4, 2, 1])
        self.assertEqual(
            [c["index"] for c in sat["102"]
             ["sequential_adjunction_chain"]], [2, 1])
        for row in sat.values():
            self.assertTrue(row["fully_saturated_by_plan"])


if __name__ == "__main__":
    unittest.main()
