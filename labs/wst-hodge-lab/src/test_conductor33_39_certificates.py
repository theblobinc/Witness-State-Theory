#!/usr/bin/env python3
"""Tests for conductor 33/39 certificates.

SPDX-License-Identifier: MIT OR Apache-2.0
"""
import unittest

from conductor33_39_certificates import (
    build_report, degree33_certificate, degree39_certificate,
    saturation_with_geometric_reps, W39A, W39B)


class Conductor3339Tests(unittest.TestCase):
    def test_degree33(self):
        d = degree33_certificate()
        self.assertTrue(all(d["surface_tuples_age_two"].values()))
        self.assertTrue(all(d["fourfold_tuples_age_three"].values()))
        self.assertTrue(d["multiset_identity"])
        self.assertTrue(d["padding_is_two_inverse_pairs"])
        self.assertEqual(d["descent"]["degree"], 32)
        self.assertFalse(d["lattice_status_w33_at_33"]
                         ["in_corrected_lattice"])
        self.assertTrue(d["lattice_status_w33_at_33"]
                        ["double_in_corrected_lattice"])
        self.assertTrue(d["same_missing_class_as_R33"])

    def test_degree39_both(self):
        a = degree39_certificate(W39A, ((1, 16, 22), (7, 34, 37)))
        b = degree39_certificate(W39B, ((1, 16, 22), (14, 29, 35)))
        for cert in (a, b):
            self.assertTrue(cert["total_age_three_all_units"])
            self.assertTrue(cert["each_age_in_one_two"])
            self.assertEqual(cert["triple_sums_mod39"], [0, 0])
        self.assertFalse(a["lattice_status_at_39"]
                         ["in_corrected_lattice"])
        # Second seed has lambda = 0: already in standard lattice.
        self.assertTrue(b["lattice_status_at_39"]
                        ["in_corrected_lattice"])

    def test_saturation_chains(self):
        chains = saturation_with_geometric_reps()
        self.assertEqual([c["index"] for c in chains["132"]],
                         [8, 4, 2, 1])
        self.assertEqual([c["index"] for c in chains["156"]],
                         [8, 4, 2, 1])

    def test_no_geometric_claim(self):
        self.assertFalse(build_report()["geometric_algebraicity_claimed"])


if __name__ == "__main__":
    unittest.main()
