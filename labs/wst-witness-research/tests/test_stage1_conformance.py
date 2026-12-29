#!/usr/bin/env python3
"""Stage-1 conformance tests for the WST witness-research lab.

Executable subset of contract-package/v1.0/tests/CONFORMANCE_SUITE_v1_0.md:
  B — goal binding (WR-M2)
  C — immutable source snapshot (WR-M3), incl. the no-HEAD-fallback rule
  D — candidate/proof separation + promotion guard (WR-M5)
  F — failure retention (WR-M7)

Run via tests/run_stage1_tests.py, which writes a JSON receipt.
"""
from __future__ import annotations

import copy
import hashlib
import json
import os
import shutil
import stat
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "src"))

from wr_candidate import attempt_promotion, emit_candidate  # noqa: E402
from wr_goal import bind_goal  # noqa: E402
from wr_schema import validate  # noqa: E402
from wr_snapshot import load_snapshot  # noqa: E402
from wr_store import WitnessStore  # noqa: E402

GOAL_FILE = ROOT / "goals" / "kalmar-boundary-audit-001.json"
CANDIDATE_SCHEMA = json.loads(
    (ROOT / "contract-package" / "v1.0" / "schemas" / "witness_candidate_v1.schema.json").read_text()
)


def _rmtree(path):
    def _fix(func, p, _exc):
        # Unlink permission lives on the PARENT directory; the snapshot
        # tree is chmod 0555/0444 by design, so widen the parent (and the
        # entry itself) before retrying.
        parent = os.path.dirname(p)
        if parent:
            os.chmod(parent, 0o755)
        try:
            os.chmod(p, 0o755)
        except OSError:
            pass
        func(p)

    shutil.rmtree(path, onerror=_fix)


def make_candidate(**overrides):
    candidate = {
        "schema_version": "witness_candidate/v1",
        "candidate_id": "cand-fixture-001",
        "goal_id": "kalmar-boundary-audit-001",
        "candidate_kind": "exact_computation",
        "epistemic_status": "model_proposal",
        "origin": {
            "producer_kind": "exact_worker",
            "producer_id": "fixture-worker",
            "model_asset_id": None,
            "runtime_witness_id": None,
        },
        "claim_statement": "The fixture identity holds on the declared finite box.",
        "formal_statement": None,
        "assumptions": ["fixture only"],
        "scope_limitations": ["test fixture only"],
        "source_refs": [],
        "artifact_refs": ["fixture/computation.py"],
        "verification_receipt_ids": [],
        "model_confidence": None,
        "model_confidence_is_authority": False,
        "unresolved_obligations": [],
        "created_at": "2026-12-28T22:00:00Z",
        "supersedes_candidate_id": None,
    }
    candidate.update(overrides)
    return candidate


def make_receipt(**overrides):
    receipt = {
        "schema_version": "verification_receipt/v1",
        "receipt_id": "receipt-fixture-001",
        "goal_id": "kalmar-boundary-audit-001",
        "candidate_id": "cand-fixture-001",
        "verifier_profile": "exact_computation",
        "verifier_name": "wr-fixture-verifier",
        "verifier_version": "1.0",
        "toolchain_identity": None,
        "source_snapshot_id": "snap-fixture",
        "input_artifacts": [{"path": "fixture/computation.py", "sha256": "0" * 64}],
        "command_argv": ["python3", "fixture/computation.py"],
        "working_directory": "/tmp",
        "resource_limits": {
            "timeout_seconds": 60,
            "cpu_threads": 1,
            "memory_mib": 512,
            "network_disabled": True,
        },
        "exit_code": 0,
        "result": "passed",
        "epistemic_conclusion": "replayed_computation",
        "theorem_name": None,
        "theorem_statement_sha256": None,
        "axioms": [],
        "forbidden_axioms_present": False,
        "sorry_or_admit_present": False,
        "native_decide_present": False,
        "stdout_sha256": "0" * 64,
        "stderr_sha256": "0" * 64,
        "replay_command": "python3 fixture/computation.py",
        "limitations": ["test fixture only"],
        "created_at": "2026-12-28T22:00:00Z",
        "human_review_required": False,
        "human_review_status": "not_requested",
    }
    receipt.update(overrides)
    return receipt


class StoreCase(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.store = WitnessStore(Path(self._tmp.name) / "store")

    def tearDown(self):
        self._tmp.cleanup()


# ---------------------------------------------------------------------------
# B — Goal binding (WR-M2)
# ---------------------------------------------------------------------------

class TestBGoalBinding(StoreCase):
    def _goal(self):
        return json.loads(GOAL_FILE.read_text(encoding="utf-8"))

    def test_B1_valid_goal_binds(self):
        result = bind_goal(GOAL_FILE, self.store)
        self.assertEqual(result["outcome"], "bound")
        self.assertEqual(result["goal_id"], "kalmar-boundary-audit-001")
        expected_sha = hashlib.sha256(GOAL_FILE.read_bytes()).hexdigest()
        self.assertEqual(result["source_goal_sha256"], expected_sha)
        bound = self.store.read_all("goals")
        self.assertEqual(len(bound), 1)
        record = bound[0]["record"]
        self.assertEqual(record["lifecycle_state"], "goal_bound")
        self.assertEqual(record["source_goal_sha256"], expected_sha)
        self.assertEqual(len(record["acceptance_criteria"]), 3)
        self.assertEqual(len(record["stop_conditions"]), 4)
        self.assertIn("resource_budget", record)

    def _rejected(self, mutant):
        path = Path(self._tmp.name) / "mutant.json"
        path.write_text(json.dumps(mutant), encoding="utf-8")
        return bind_goal(path, self.store)

    def test_B2_missing_acceptance_criteria_rejected(self):
        mutant = self._goal()
        del mutant["acceptance_criteria"]
        result = self._rejected(mutant)
        self.assertEqual(result["outcome"], "rejected")
        self.assertTrue(any("acceptance_criteria" in v for v in result["violations"]))
        self.assertEqual(self.store.count("goals"), 0)
        failures = self.store.read_all("failures")
        self.assertEqual(len(failures), 1)
        self.assertEqual(failures[0]["record"]["failure_kind"], "goal_validation_failed")

    def test_B3_missing_verifier_policy_field_rejected(self):
        mutant = self._goal()
        del mutant["verification_policy"]["required_verifiers"]
        result = self._rejected(mutant)
        self.assertEqual(result["outcome"], "rejected")
        self.assertTrue(any("required_verifiers" in v for v in result["violations"]))

    def test_B4_branch_name_instead_of_commit_sha_rejected(self):
        mutant = self._goal()
        mutant["source_snapshots"][0]["commit_sha"] = "main"
        result = self._rejected(mutant)
        self.assertEqual(result["outcome"], "rejected")
        self.assertTrue(any("commit_sha" in v for v in result["violations"]))

    def test_B5_undefined_acceptance_phrasing_not_coerced(self):
        # An empty acceptance list violates minItems=1; the binder must
        # reject, never invent a criterion.
        mutant = self._goal()
        mutant["acceptance_criteria"] = []
        result = self._rejected(mutant)
        self.assertEqual(result["outcome"], "rejected")


# ---------------------------------------------------------------------------
# C — Immutable source snapshot (WR-M3)
# ---------------------------------------------------------------------------

class TestCSnapshot(StoreCase):
    def setUp(self):
        super().setUp()
        self.repo = Path(self._tmp.name) / "repo"
        self.repo.mkdir()
        self._git("init", "-q")
        self._git("config", "user.email", "fixture@example.invalid")
        self._git("config", "user.name", "fixture")
        (self.repo / "a.txt").write_text("one\n", encoding="utf-8")
        (self.repo / "sub").mkdir()
        (self.repo / "sub" / "b.txt").write_text("bee\n", encoding="utf-8")
        self._git("add", "-A")
        self._git("commit", "-q", "-m", "c1")
        self.sha1 = self._git("rev-parse", "HEAD").stdout.strip()
        # Move HEAD: the pinned snapshot must NOT follow.
        (self.repo / "a.txt").write_text("two\n", encoding="utf-8")
        self._git("add", "-A")
        self._git("commit", "-q", "-m", "c2")
        self.sha2 = self._git("rev-parse", "HEAD").stdout.strip()
        self.dest = Path(self._tmp.name) / "snapshots"

    def tearDown(self):
        _rmtree(self._tmp.name)
        super().tearDown()

    def _git(self, *argv):
        return subprocess.run(
            ["git", "-C", str(self.repo), *argv],
            check=True,
            capture_output=True,
            text=True,
        )

    def test_C1_pinned_commit_survives_head_movement(self):
        manifest = load_snapshot(
            self.repo, "fixture/repo", self.sha1, ["a.txt", "sub/b.txt"], self.dest,
            store=self.store,
        )
        self.assertEqual(manifest["outcome"], "bound")
        self.assertEqual(manifest["head_at_load"], self.sha2)
        self.assertFalse(manifest["head_used_for_resolution"])
        files = {f["path"]: f for f in manifest["files"]}
        self.assertEqual(
            files["a.txt"]["sha256"], hashlib.sha256(b"one\n").hexdigest()
        )
        self.assertNotEqual(
            files["a.txt"]["sha256"], hashlib.sha256(b"two\n").hexdigest()
        )
        landed = Path(files["a.txt"]["materialized_path"])
        self.assertEqual(landed.read_bytes(), b"one\n")
        # Immutable by construction: no write permission bits set.
        self.assertEqual(stat.S_IMODE(landed.stat().st_mode) & 0o222, 0)

    def test_C2_branch_name_pin_rejected_no_head_fallback(self):
        manifest = load_snapshot(
            self.repo, "fixture/repo", "main", ["a.txt"], self.dest, store=self.store
        )
        self.assertEqual(manifest["outcome"], "pin_rejected")
        self.assertEqual(manifest["files"], [])

    def test_C3_short_sha_pin_rejected(self):
        manifest = load_snapshot(
            self.repo, "fixture/repo", self.sha1[:12], ["a.txt"], self.dest,
            store=self.store,
        )
        self.assertEqual(manifest["outcome"], "pin_rejected")

    def test_C4_missing_path_is_not_found_in_snapshot(self):
        manifest = load_snapshot(
            self.repo, "fixture/repo", self.sha1, ["a.txt", "nope.txt"], self.dest,
            store=self.store,
        )
        self.assertEqual(manifest["outcome"], "partial_not_found_in_snapshot")
        files = {f["path"]: f for f in manifest["files"]}
        self.assertEqual(files["nope.txt"]["status"], "not_found_in_snapshot")
        # The collapse the contract forbids is a STATUS of does_not_exist;
        # no file status and no outcome may carry it.
        statuses = [f["status"] for f in manifest["files"]] + [manifest["outcome"]]
        self.assertNotIn("does_not_exist", statuses)

    def test_C5_missing_commit_is_snapshot_unavailable(self):
        manifest = load_snapshot(
            self.repo, "fixture/repo", "0" * 40, ["a.txt"], self.dest, store=self.store
        )
        self.assertEqual(manifest["outcome"], "snapshot_unavailable")
        failures = self.store.read_all("failures")
        kinds = [f["record"]["epistemic_status"] for f in failures]
        self.assertIn("snapshot_unavailable", kinds)


# ---------------------------------------------------------------------------
# D — Candidate/proof separation + promotion guard (WR-M5)
# ---------------------------------------------------------------------------

class TestDPromotionGuard(StoreCase):
    def test_D0_package_guard_fixture_is_schema_invalid(self):
        # The exact case the package validator exercises: a kernel_checked
        # candidate with no receipt ids MUST fail schema validation.
        fixture = make_candidate(
            candidate_id="candidate-no-receipt",
            candidate_kind="lean_source",
            epistemic_status="kernel_checked",
            artifact_refs=[],
            verification_receipt_ids=[],
            model_confidence=1.0,
        )
        self.assertTrue(validate(fixture, CANDIDATE_SCHEMA))

    def test_D1_emission_starts_at_proposal_band(self):
        result = emit_candidate(self.store, make_candidate())
        self.assertEqual(result["outcome"], "emitted")
        self.assertEqual(result["epistemic_status"], "model_proposal")

    def test_D2_emission_at_kernel_checked_refused(self):
        result = emit_candidate(
            self.store, make_candidate(epistemic_status="kernel_checked")
        )
        self.assertEqual(result["outcome"], "emission_refused")
        decisions = self.store.read_all("guard_decisions")
        self.assertEqual(len(decisions), 1)
        self.assertEqual(decisions[0]["record"]["decision"], "denied")
        self.assertEqual(self.store.count("candidates"), 0)

    def test_D3_promotion_without_receipt_denied(self):
        candidate = make_candidate()
        emit_candidate(self.store, candidate)
        result = attempt_promotion(self.store, candidate, "kernel_checked")
        self.assertEqual(result["outcome"], "denied")
        self.assertEqual(result["decision"]["reason"], "missing_verification_receipt")

    def test_D4_signals_alone_never_promote(self):
        candidate = make_candidate()
        emit_candidate(self.store, candidate)
        signals = {
            "model_confidence": 1.0,
            "agreement_count": 17,
            "recurrence": 5,
            "activation_score": 0.99,
            "retrieval_rank": 1,
        }
        result = attempt_promotion(
            self.store, candidate, "kernel_checked", receipt=None, signals=signals
        )
        self.assertEqual(result["outcome"], "denied")
        self.assertEqual(result["decision"]["reason"], "missing_verification_receipt")
        self.assertEqual(len(result["decision"]["signals_present"]), 5)

    def test_D5_valid_receipt_promotes_to_its_own_conclusion(self):
        candidate = make_candidate()
        emit_candidate(self.store, candidate)
        receipt = make_receipt()
        self.store.append("receipts", receipt)
        result = attempt_promotion(
            self.store, candidate, "replayed_computation", receipt=receipt
        )
        self.assertEqual(result["outcome"], "allowed")
        records = self.store.read_all("candidates")
        self.assertEqual(len(records), 2)
        promoted = records[1]["record"]
        self.assertEqual(promoted["epistemic_status"], "replayed_computation")
        self.assertEqual(promoted["supersedes_candidate_id"], "cand-fixture-001")
        self.assertIn("receipt-fixture-001", promoted["verification_receipt_ids"])
        # The original record is untouched (immutability).
        self.assertEqual(records[0]["record"]["epistemic_status"], "model_proposal")

    def test_D6_receipt_cannot_promote_above_its_conclusion(self):
        candidate = make_candidate()
        emit_candidate(self.store, candidate)
        receipt = make_receipt()
        self.store.append("receipts", receipt)
        result = attempt_promotion(
            self.store, candidate, "kernel_checked", receipt=receipt
        )
        self.assertEqual(result["outcome"], "denied")
        self.assertEqual(result["decision"]["reason"], "receipt_conclusion_mismatch")

    def test_D7_receipt_for_another_candidate_denied(self):
        candidate = make_candidate()
        emit_candidate(self.store, candidate)
        receipt = make_receipt(candidate_id="cand-other")
        self.store.append("receipts", receipt)
        result = attempt_promotion(
            self.store, candidate, "replayed_computation", receipt=receipt
        )
        self.assertEqual(result["outcome"], "denied")
        self.assertEqual(result["decision"]["reason"], "receipt_candidate_mismatch")

    def test_D8_unregistered_receipt_denied(self):
        candidate = make_candidate()
        emit_candidate(self.store, candidate)
        receipt = make_receipt()  # never appended to the store
        result = attempt_promotion(
            self.store, candidate, "replayed_computation", receipt=receipt
        )
        self.assertEqual(result["outcome"], "denied")
        self.assertEqual(result["decision"]["reason"], "receipt_not_in_store")

    def test_D9_failed_receipt_denied(self):
        candidate = make_candidate()
        emit_candidate(self.store, candidate)
        receipt = make_receipt(result="failed", epistemic_conclusion="no_promotion")
        self.store.append("receipts", receipt)
        result = attempt_promotion(
            self.store, candidate, "replayed_computation", receipt=receipt
        )
        self.assertEqual(result["outcome"], "denied")
        self.assertIn(
            result["decision"]["reason"],
            ("receipt_result_not_passed", "receipt_conclusion_mismatch"),
        )

    def test_D10_valid_lean_receipt_reaches_kernel_checked(self):
        candidate = make_candidate(
            candidate_kind="lean_source",
            artifact_refs=["fixture/Proof.lean"],
        )
        emit_candidate(self.store, candidate)
        receipt = make_receipt(
            receipt_id="receipt-fixture-lean",
            verifier_profile="lean_strict",
            epistemic_conclusion="kernel_checked",
            theorem_name="fixture_theorem",
            theorem_statement_sha256="1" * 64,
            toolchain_identity="lean-4.35.0-fixture",
        )
        self.store.append("receipts", receipt)
        result = attempt_promotion(
            self.store, candidate, "kernel_checked", receipt=receipt
        )
        self.assertEqual(result["outcome"], "allowed")


# ---------------------------------------------------------------------------
# F — Failure retention (WR-M7)
# ---------------------------------------------------------------------------

class TestFFailureRetention(StoreCase):
    def test_F1_failures_are_retained_and_queryable(self):
        failed_receipt = make_receipt(
            receipt_id="receipt-fixture-failed",
            result="failed",
            epistemic_conclusion="no_promotion",
            exit_code=1,
        )
        self.store.append("receipts", failed_receipt)
        self.store.append_failure(
            "verification_failed",
            "cand-fixture-001",
            "fixture verifier exited 1",
            epistemic_status="inconclusive",
        )
        receipts = self.store.read_all("receipts")
        self.assertEqual(receipts[0]["record"]["result"], "failed")
        failures = self.store.read_all("failures")
        self.assertEqual(len(failures), 1)
        self.assertEqual(failures[0]["record"]["failure_kind"], "verification_failed")

    def test_F2_store_is_append_only(self):
        self.store.append_failure("first", "s1", "d1", epistemic_status="unknown")
        path = self.store.root / "failures.jsonl"
        before = path.read_bytes()
        self.store.append_failure("second", "s2", "d2", epistemic_status="blocked")
        after = path.read_bytes()
        self.assertTrue(after.startswith(before))
        self.assertEqual(self.store.count("failures"), 2)

    def test_F3_unknown_is_never_written_as_false(self):
        with self.assertRaises(ValueError):
            self.store.append(
                "failures",
                {
                    "record_kind": "failure",
                    "failure_kind": "bad",
                    "subject_id": "s",
                    "detail": "d",
                    "epistemic_status": "false",
                },
            )
        with self.assertRaises(ValueError):
            self.store.append(
                "failures",
                {
                    "record_kind": "failure",
                    "failure_kind": "bad",
                    "subject_id": "s",
                    "detail": "d",
                    "epistemic_status": "does_not_exist",
                },
            )
        self.assertEqual(self.store.count("failures"), 0)

    def test_F4_record_digests_verify(self):
        from wr_common import canonical_json, sha256_bytes

        envelope = self.store.append_failure(
            "digest_check", "s", "d", epistemic_status="unknown"
        )
        digest = sha256_bytes(canonical_json(envelope["record"]).encode("utf-8"))
        self.assertEqual(digest, envelope["record_sha256"])


if __name__ == "__main__":
    unittest.main()
