# SPDX-License-Identifier: MIT
"""Tests for the WCAS differential component library (src/wcas_components).

Every fixture is a real specimen from Dec 27, 2026, cited inline. Run from
anywhere:  python3 tests/test_wcas_components.py
"""
import os
import sys
import tempfile
import unittest
from fractions import Fraction

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src"))

from wcas_components import (  # noqa: E402
    READ_ONLY_API,
    CalibratedProbe,
    DiscrepancyAmplifyingGate,
    IsolationChannel,
    IsolationError,
    NonDestructiveObserver,
    SchmittTransition,
    ThresholdDifferenceGate,
    WitnessedPair,
    ZeroDifferenceGate,
    difference,
    pair_difference,
    single_threshold_flips,
    tv,
    typed_match,
)


class TestTypedDelta(unittest.TestCase):
    def test_slack_word_collision_is_not_a_match(self):
        # Dec 27, 2026: the word "slack" names two different referents --
        # Collatz's own SGR slack probes and WCAS's first-drop slack. A
        # word-matcher pairs them falsely; the typed delta must not
        # (DIFFERENTIAL_METHOD.md section 6).
        collatz_sgr = {
            "slack": tv("collatz-sgr-slack", "bulk 0.848 / tail 0.144"),
            "referent": tv("tech-tree-node", "TT-P2-SGR"),
        }
        wcas_firstdrop = {
            "slack": tv("wcas-first-drop-slack", "s>=2 over 100,000 starts"),
            "referent": tv("blank-id", "B-COLLATZ-MERSENNE-DROP"),
        }
        d = difference(collatz_sgr, wcas_firstdrop)
        self.assertFalse(typed_match(d, ["slack"]))
        self.assertNotIn("slack", d.common_fields())
        kinds = {m.field: m.kind for m in d.mismatches}
        self.assertEqual(kinds["slack"], "type-mismatch")

    def test_run200_firstdrop_delta_matches_lastjump_node(self):
        # WCAS run 200 (Dec 27, 2026, 11:33 PM): the penultimate-residue
        # mechanism -- n_prev never 3 mod 4 at a first drop, hence
        # a_last >= 2 -- against the Collatz last-jump node's typed fields.
        wcas_run200 = {
            "quantity": tv("collatz-first-drop", "a_last"),
            "constraint": tv("mechanism-bound", "a_last>=2"),
            "mechanism": tv("residue-exclusion", "n_prev never congruent 3 mod 4"),
        }
        collatz_node = {
            "quantity": tv("collatz-first-drop", "a_last"),
            "constraint": tv("mechanism-bound", "a_last>=2"),
            "state": tv("node-state", "Unresolved"),
        }
        d = difference(wcas_run200, collatz_node)
        self.assertTrue(typed_match(d, ["quantity", "constraint"]))
        self.assertIn("quantity", d.common_fields())
        self.assertIn("constraint", d.common_fields())

    def test_witnessed_pair_carries_both_channels(self):
        p = WitnessedPair({"x": tv("int", 1)}, ("receipt-1",))
        q = p.map_value(lambda v: {"x": tv("int", 2)}, "transform-f")
        self.assertEqual(q.witness, ("receipt-1", "transform-f"))
        self.assertEqual(q.value["x"].value, 2)
        d = pair_difference(p, q)
        self.assertFalse(d.is_empty)
        self.assertEqual(d.provenance, ("receipt-1", "transform-f"))


class TestGates(unittest.TestCase):
    def test_discrepancy_gate_step79(self):
        # Collatz step79 (Dec 27, 2026): the original probe reported
        # closed-form failures; the corrected-logic rerun (step79c) did
        # not. The gate passes neither route and amplifies the discrepancy
        # into a probe; A79 stayed UNDETERMINED (sections 4, 7c).
        route_a = {
            "closed_form_failures": tv("count", 3),
            "A79": tv("threshold-verdict", "candidate-determined"),
        }
        route_b = {
            "closed_form_failures": tv("count", 0),
            "A79": tv("threshold-verdict", "UNDETERMINED"),
        }
        d = difference(
            route_a,
            route_b,
            probe_table={
                "closed_form_failures": "inspect the probe script for index reuse (ns[77] defect)"
            },
        )
        gate = DiscrepancyAmplifyingGate("paired-route-step79")
        r = gate.evaluate("step79-original", "step79c-corrected", d)
        self.assertEqual(r.decision, "escalate")
        self.assertEqual(
            sorted(r.detail["suspended"]), ["step79-original", "step79c-corrected"]
        )
        self.assertIn("index reuse", r.detail["probe"])
        # Agreement passes both routes.
        r2 = gate.evaluate("a", "b", difference(route_b, route_b))
        self.assertEqual(r2.decision, "agree")
        self.assertEqual(r2.detail["suspended"], [])

    def test_zero_difference_gate_catches_truncation(self):
        # Dec 27, 2026: a file landed at 608 of 2,656 bytes under
        # 1,024-byte chunks; the sha-match gate caught it because the
        # difference was measured (section 7a). Simulated here.
        intended = bytes((i * 7) % 256 for i in range(2656))
        landed = intended[:608]
        gate = ZeroDifferenceGate("sha-match-landing")
        r = gate.evaluate_bytes("intended", "landed", intended, landed)
        self.assertEqual(r.decision, "fail")
        self.assertEqual(r.delta_summary["mismatches"], 2)
        r2 = gate.evaluate_bytes("intended", "landed", intended, intended)
        self.assertEqual(r2.decision, "pass")

    def test_threshold_gate_collector_form(self):
        # Prize collector gate (section 7b): incumbent total 228,310
        # (Dec 27, 2026). Ship iff strictly shorter AND exactly verified.
        gate = ThresholdDifferenceGate("prize-collector", threshold=0)
        incumbent = 228310
        r = gate.evaluate("incumbent", "cand-a", incumbent - 228200, 228200, lambda p: True)
        self.assertEqual(r.decision, "pass")
        self.assertEqual(r.detail["signed_difference"], 110)
        r = gate.evaluate("incumbent", "cand-b", incumbent - 228400, 228400, lambda p: True)
        self.assertEqual(r.decision, "hold")  # longer: difference never crosses
        r = gate.evaluate("incumbent", "cand-c", incumbent - 228000, 228000, lambda p: False)
        self.assertEqual(r.decision, "hold")  # shorter but unverified


class TestSchmitt(unittest.TestCase):
    def test_frontdoor_flapping_is_suppressed(self):
        # Dec 27, 2026 front-door specimen (homepage seconds, 30 = timeout
        # cap): sustained trips (Drives 585/644), fast recoveries (587),
        # and single fast samples interrupting slow episodes (636).
        samples = [
            Fraction(s)
            for s in (
                "1.7", "1.5", "3.4", "30", "23.2", "19.6", "1.1", "2.2",
                "30", "1.9", "25.5", "30", "17.6", "1.2", "20.2", "1.7",
                "30", "23.2", "1.1", "1.3",
            )
        ]
        flips = single_threshold_flips(samples, 10)
        self.assertEqual(flips, 10)  # the naive comparator chatters
        sm = SchmittTransition(
            "front-door",
            enter_threshold=10,
            exit_threshold=3,
            enter_dwell=2,
            exit_dwell=2,
            low_state="clear",
            high_state="tripped",
        )
        for x in samples:
            sm.feed(x)
        rec = sm.receipt()
        self.assertEqual(rec["comparator_flips"], 10)
        self.assertEqual(rec["transitions_emitted"], 4)
        self.assertEqual(rec["suppressed_oscillations"], 6)
        self.assertLess(rec["transitions_emitted"], rec["comparator_flips"])
        self.assertEqual(rec["state"], "clear")
        self.assertEqual(
            [(t["from"], t["to"]) for t in rec["transitions"]],
            [("clear", "tripped"), ("tripped", "clear"),
             ("clear", "tripped"), ("tripped", "clear")],
        )

    def test_float_evidence_rejected(self):
        sm = SchmittTransition("x", enter_threshold=10, exit_threshold=3)
        with self.assertRaises(TypeError):
            sm.feed(1.5)


class TestCalibratedProbe(unittest.TestCase):
    def _store(self):
        return [
            {"id": "chunk-a", "score": 91, "text": "alpha"},
            {"id": "chunk-b", "score": 88, "text": "beta"},
            {"id": "control-target", "score": 87, "text": "xx SENTINEL yy"},
            {"id": "chunk-c", "score": 80, "text": "beta"},
            {"id": "chunk-d", "score": 79, "text": "gamma"},
        ]

    def test_positive_control_measurable(self):
        # The corpus positive-control pattern (section 5): a planted known
        # target must be retrievable against the store's common mode.
        probe = CalibratedProbe(
            "corpus-positive-control",
            lambda q: self._store(),
            "control-target",
            sentinel="SENTINEL",
            topk=4,
        )
        rep = probe.measure("first drop slack")
        self.assertTrue(rep.measurable)
        self.assertEqual(rep.rank, 2)
        self.assertEqual(rep.hits, 5)
        # top-4 texts: alpha, beta, xx SENTINEL yy, beta -> one duplicate.
        self.assertEqual(rep.near_duplicate_fraction_topk, Fraction(1, 4))

    def test_absent_target_not_measurable(self):
        probe = CalibratedProbe(
            "corpus-positive-control", lambda q: self._store(), "no-such-chunk"
        )
        rep = probe.measure("q")
        self.assertFalse(rep.measurable)
        self.assertIsNone(rep.rank)


class TestObserver(unittest.TestCase):
    def test_read_only_by_construction(self):
        obs = NonDestructiveObserver("/nonexistent")
        public = {n for n in dir(obs) if not n.startswith("_")}
        self.assertEqual(public, set(READ_ONLY_API))
        for forbidden in ("dispatch", "resubmit", "write", "submit", "delete", "remove"):
            self.assertFalse(hasattr(obs, forbidden), forbidden)

    def test_receipt_collection(self):
        with tempfile.TemporaryDirectory() as td:
            name = "wst-python-abcdef0123456789abcd.json"
            with open(os.path.join(td, name), "w") as f:
                f.write('{"status": "passed", "exit_code": 0}')
            obs = NonDestructiveObserver(td)
            self.assertEqual(obs.glob_receipts("abcdef0123456789abcd"), [name])
            st = obs.read_receipt(name)
            self.assertEqual(st["json"]["status"], "passed")
            self.assertEqual(st["json"]["exit_code"], 0)


class TestIsolation(unittest.TestCase):
    RECORD = {
        "lab": "wcas",
        "date": "2026-12-27",
        "topic": "difflib-test-note",
        "target_lab": "wst-collatz-lab",
        "statement": "a_last >= 2 at a first drop (mechanism).",
        "receipts": ["job-1", "job-2"],
    }

    def test_sibling_tree_path_refused(self):
        with tempfile.TemporaryDirectory() as td:
            ch = IsolationChannel(td)
            sibling = (
                "/datastore2/xavi-wg/math/Witness-State-Theory/labs/"
                "wst-collatz-lab/STATE.md"
            )
            with self.assertRaises(IsolationError):
                ch.validate_target(sibling)
            # Even the WCAS lab root is outside the staging allowlist.
            with self.assertRaises(IsolationError):
                ch.validate_target(os.path.join(td, "STATE.md"))
            with self.assertRaises(IsolationError):
                ch.stage("../escape.md", self.RECORD)

    def test_stage_inside_allowlist(self):
        with tempfile.TemporaryDirectory() as td:
            ch = IsolationChannel(td)
            path, sha, content = ch.stage("wcas-test-note.md", self.RECORD)
            self.assertTrue(os.path.exists(path))
            self.assertIn("Provenance: lab=wcas", content)
            self.assertIn("receipts=job-1, job-2", content)
            payload = ch.handoff_payload(self.RECORD)
            self.assertEqual(payload["target_lab"], "wst-collatz-lab")
            self.assertEqual(payload["receipts"], ["job-1", "job-2"])


if __name__ == "__main__":
    unittest.main(verbosity=2)
