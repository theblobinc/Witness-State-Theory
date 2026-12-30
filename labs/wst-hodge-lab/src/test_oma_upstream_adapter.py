# SPDX-License-Identifier: MIT
"""Offline tests for oma_upstream_adapter (both directions).

No network: network subcommands are exercised only through their pure
helpers (export restore, frontier fixpoint, target extraction, DUO tokens).
Run from anywhere:  python3 src/test_oma_upstream_adapter.py
"""
import hashlib
import unittest

import oma_upstream_adapter as ad


def sha(b):
    return hashlib.sha256(b).hexdigest()


class TestDuo(unittest.TestCase):
    def test_encoder_vectors(self):
        # Verified against /datastore3/math/numbers/encoder/runtime/duo-meta-codec.mjs.
        self.assertEqual([ad.duo(i) for i in (1, 9, 10, 20, 21, 25)],
                         ["1", "9", "a", "k", "11", "15"])

    def test_zero_rejected(self):
        with self.assertRaises(ValueError):
            ad.duo(0)


class TestExportRestore(unittest.TestCase):
    def test_strips_exactly_the_audit_line(self):
        original = b"theorem OMA.solution : T := by\n  exact x\n"
        staged = original + b"\n#print axioms OMA.solution\n"
        # Staged draft bytes are original + "\n#print..." appended directly,
        # so original here already ends with \n; restore must reproduce the
        # pre-append bytes exactly as recorded at intake.
        pre = staged[: -len(b"\n#print axioms OMA.solution\n")]
        data, ok = ad.export_one("x.lean", staged, sha(pre))
        self.assertTrue(ok)
        self.assertEqual(data, pre)

    def test_hash_mismatch_not_restored(self):
        staged = b"theorem OMA.solution : T := by\n  exact x\n\n#print axioms OMA.solution\n"
        _data, ok = ad.export_one("x.lean", staged, "0" * 64)
        self.assertFalse(ok)

    def test_no_audit_line_passes_through(self):
        data, ok = ad.export_one("x.lean", b"plain\n", sha(b"plain\n"))
        self.assertTrue(ok)
        self.assertEqual(data, b"plain\n")


class TestFrontier(unittest.TestCase):
    MODS = {
        "R_root": {"H": ["H1", "H2"], "target": "type_of% @OMA.S_wp_hodge_conjecture.main"},
        "R_root_H1_R1": {"H": ["H1"], "target": "OMA.R_root.H1"},
    }

    def test_nothing_closes_without_all_hyps(self):
        closed, open_nodes = ad.frontier(self.MODS, {"OMA.R_root_H1_R1.H1"})
        self.assertIn("OMA.R_root.H1", closed)
        self.assertNotIn("OMA.R_root.H2", closed)
        self.assertFalse(any("S_wp_hodge_conjecture.main" in c for c in closed))
        self.assertIn("OMA.R_root.H2", open_nodes)

    def test_root_closes_when_all_hyps_proved(self):
        closed, open_nodes = ad.frontier(
            self.MODS, {"OMA.R_root_H1_R1.H1", "OMA.R_root.H2"})
        self.assertTrue(any("S_wp_hodge_conjecture.main" in c for c in closed))
        self.assertEqual(open_nodes, [])


class TestExtractTarget(unittest.TestCase):
    def test_solution_and_main(self):
        self.assertEqual(
            ad.extract_target("theorem OMA.solution : OMA.R_x.H1 := by\n  exact y"),
            "OMA.R_x.H1")
        self.assertEqual(
            ad.extract_target("theorem main : H1 → H2 → OMA.R_y.H2 := by"),
            "reduction-main -> OMA.R_y.H2")
        self.assertIsNone(ad.extract_target("def f := 1"))


class TestManifestBinding(unittest.TestCase):
    def test_latest_manifest_and_draft_hashes(self):
        _p, manifest = ad.frontier_manifest()
        drafts = [d for d in manifest["staged_drafts"] if d.get("draft")]
        self.assertGreaterEqual(len(drafts), 13)
        for d in drafts:
            data = (ad.LAB / "lean/drafts" / d["draft"]).read_bytes()
            self.assertEqual(sha(data), d["staged_sha256"], d["draft"])
            restored, ok = ad.export_one(d["draft"], data, d["original_sha256"])
            self.assertTrue(ok, d["draft"])


if __name__ == "__main__":
    unittest.main(verbosity=2)
