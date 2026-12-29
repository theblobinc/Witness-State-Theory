"""WR-M5 — candidate emitter + promotion guard (contract §2, §8; conformance D).

The contract's core rule (§2): similarity, model confidence, repeated
model agreement, recurrence, a neural activation score, retrieval rank,
or a candidate's presence in a witness graph MUST NOT promote a claim.
Only a declared deterministic verifier profile and its replayable
receipt can establish the corresponding verification level.

Emitter: every candidate enters the store at ``model_proposal`` or
``unverified`` — the proposal band. An emission request naming any
higher status is refused and the refusal is recorded.

Promotion guard: raising a candidate's epistemic status requires a
``verification_receipt/v1`` that
  1. validates against the vendored receipt schema,
  2. is registered in the store's ``receipts`` stream,
  3. names this candidate and this goal,
  4. has ``result == "passed"``, and
  5. has ``epistemic_conclusion`` exactly equal to the target status —
     a receipt establishes only the level it concludes, nothing higher.

Non-receipt signals (model_confidence, agreement counts, recurrence,
activation scores, retrieval rank) are recorded on the decision when
presented, and are never a basis for allowing a promotion.

Every guard decision — allowed or denied, with its reason — is appended
to the store's ``guard_decisions`` stream. An allowed promotion appends
a SUPERSEDING candidate record; the original record is never edited
(contract §4.6).
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from wr_common import LAB_ROOT, SCHEMA_DIR, utcnow_iso
from wr_schema import engine_name, validate
from wr_store import WitnessStore

CANDIDATE_SCHEMA_PATH = SCHEMA_DIR / "witness_candidate_v1.schema.json"
RECEIPT_SCHEMA_PATH = SCHEMA_DIR / "verification_receipt_v1.schema.json"

# Statuses a candidate may be EMITTED at (the proposal band).
EMISSION_STATUSES = ("model_proposal", "unverified")

# Statuses reachable only through a verification receipt.
PROMOTABLE_STATUSES = (
    "computed_unverified",
    "replayed_computation",
    "interval_certified",
    "lean_compiled",
    "kernel_checked",
    "literature_supported",
    "human_reviewed",
    "counterexample_verified",
)

# Lateral/downward transitions that are not promotions: recorded, but no
# receipt is required to reject or park a candidate.
NON_PROMOTION_STATUSES = ("rejected", "inconclusive")

# Signal keys that are explicitly NOT authority (contract §2).
SIGNAL_KEYS = (
    "model_confidence",
    "agreement_count",
    "recurrence",
    "activation_score",
    "retrieval_rank",
)


def _load_schema(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def emit_candidate(store: WitnessStore, candidate: dict) -> dict:
    """Emit a candidate into the store at the proposal band, or refuse."""
    requested = candidate.get("epistemic_status", "model_proposal")
    if requested not in EMISSION_STATUSES:
        decision = {
            "record_kind": "guard_decision",
            "action": "emit_candidate",
            "decision": "denied",
            "reason": "emission_status_above_proposal_band",
            "detail": (
                f"candidates enter at one of {EMISSION_STATUSES}; requested "
                f"{requested!r}. A higher status is reachable only through the "
                "promotion guard with a verification receipt."
            ),
            "candidate_id": candidate.get("candidate_id"),
            "goal_id": candidate.get("goal_id"),
            "requested_status": requested,
            "decided_at": utcnow_iso(),
        }
        store.append("guard_decisions", decision)
        return {"outcome": "emission_refused", "decision": decision}

    candidate = dict(candidate)
    candidate["epistemic_status"] = requested
    violations = validate(candidate, _load_schema(CANDIDATE_SCHEMA_PATH))
    if violations:
        store.append_failure(
            "candidate_validation_failed",
            candidate.get("candidate_id", "<unknown>"),
            "witness_candidate/v1 schema violations; candidate NOT emitted",
            epistemic_status="rejected",
            extra={"violations": violations, "validation_engine": engine_name()},
        )
        return {
            "outcome": "emission_refused",
            "reason": "candidate_validation_failed",
            "violations": violations,
            "validation_engine": engine_name(),
        }

    envelope = store.append("candidates", candidate)
    return {
        "outcome": "emitted",
        "candidate_id": candidate["candidate_id"],
        "epistemic_status": requested,
        "store_seq": envelope["seq"],
        "record_sha256": envelope["record_sha256"],
    }


def _receipt_registered(store: WitnessStore, receipt_id: str) -> bool:
    for envelope in store.read_all("receipts"):
        record = envelope.get("record", {})
        if record.get("receipt_id") == receipt_id:
            return True
    return False


def attempt_promotion(
    store: WitnessStore,
    candidate: dict,
    target_status: str,
    receipt: dict | None = None,
    signals: dict | None = None,
) -> dict:
    """Decide a promotion attempt; record the decision; apply if allowed."""
    signals = signals or {}
    signals_present = sorted(k for k in SIGNAL_KEYS if k in signals)
    decision = {
        "record_kind": "guard_decision",
        "action": "promote_candidate",
        "candidate_id": candidate.get("candidate_id"),
        "goal_id": candidate.get("goal_id"),
        "from_status": candidate.get("epistemic_status"),
        "target_status": target_status,
        "signals_present": signals_present,
        "receipt_id": receipt.get("receipt_id") if receipt else None,
        "decided_at": utcnow_iso(),
    }

    def deny(reason: str, detail: str) -> dict:
        decision.update({"decision": "denied", "reason": reason, "detail": detail})
        store.append("guard_decisions", decision)
        return {"outcome": "denied", "decision": decision}

    def allow(new_candidate: dict, note: str) -> dict:
        decision.update({"decision": "allowed", "reason": "guard_satisfied", "detail": note})
        store.append("guard_decisions", decision)
        envelope = store.append("candidates", new_candidate)
        return {
            "outcome": "allowed",
            "decision": decision,
            "new_candidate_id": new_candidate["candidate_id"],
            "store_seq": envelope["seq"],
            "record_sha256": envelope["record_sha256"],
        }

    current = candidate.get("epistemic_status")

    if target_status in NON_PROMOTION_STATUSES:
        new_candidate = dict(candidate)
        new_candidate["candidate_id"] = f"{candidate['candidate_id']}::status::{target_status}"
        new_candidate["epistemic_status"] = target_status
        new_candidate["supersedes_candidate_id"] = candidate["candidate_id"]
        return allow(
            new_candidate,
            "non-promotion transition; recorded without a verification receipt",
        )

    if target_status not in PROMOTABLE_STATUSES:
        return deny(
            "unknown_target_status",
            f"target status {target_status!r} is not a promotable verification level",
        )
    if target_status == current:
        return deny("already_at_status", "target status equals current status; not a promotion")

    if receipt is None:
        detail = "promotion requires a verification_receipt/v1; none was presented"
        if signals_present:
            detail += (
                f". Non-receipt signals presented {signals_present} are recorded "
                "but are NOT authority (contract §2)"
            )
        return deny("missing_verification_receipt", detail)

    violations = validate(receipt, _load_schema(RECEIPT_SCHEMA_PATH))
    if violations:
        return deny(
            "receipt_schema_invalid",
            f"receipt fails verification_receipt/v1 validation: {violations}",
        )
    if not _receipt_registered(store, receipt["receipt_id"]):
        return deny(
            "receipt_not_in_store",
            "receipt_id is not registered in the store's receipts stream",
        )
    if receipt.get("candidate_id") != candidate.get("candidate_id"):
        return deny(
            "receipt_candidate_mismatch",
            "receipt names a different candidate than the one being promoted",
        )
    if receipt.get("goal_id") != candidate.get("goal_id"):
        return deny(
            "receipt_goal_mismatch",
            "receipt names a different goal than the candidate's goal",
        )
    if receipt.get("result") != "passed":
        return deny(
            "receipt_result_not_passed",
            f"receipt result is {receipt.get('result')!r}, not 'passed'",
        )
    if receipt.get("epistemic_conclusion") != target_status:
        return deny(
            "receipt_conclusion_mismatch",
            f"receipt concludes {receipt.get('epistemic_conclusion')!r}; a receipt "
            f"establishes only its own conclusion, not {target_status!r}",
        )

    new_candidate = dict(candidate)
    new_candidate["candidate_id"] = f"{candidate['candidate_id']}::promoted::{target_status}"
    new_candidate["epistemic_status"] = target_status
    new_candidate["supersedes_candidate_id"] = candidate["candidate_id"]
    receipt_ids = list(candidate.get("verification_receipt_ids", []))
    if receipt["receipt_id"] not in receipt_ids:
        receipt_ids.append(receipt["receipt_id"])
    new_candidate["verification_receipt_ids"] = receipt_ids
    # created_at stays the candidate's own; the superseding record's append
    # time is the store envelope's recorded_at.
    violations = validate(new_candidate, _load_schema(CANDIDATE_SCHEMA_PATH))
    if violations:
        return deny(
            "promoted_candidate_schema_invalid",
            f"promoted record would violate witness_candidate/v1: {violations}",
        )
    return allow(
        new_candidate,
        f"receipt {receipt['receipt_id']} (profile {receipt.get('verifier_profile')}) "
        f"concludes exactly {target_status!r}",
    )


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="WR-M5 candidate emitter + promotion guard")
    parser.add_argument("--store", default=str(LAB_ROOT / "store"))
    sub = parser.add_subparsers(dest="command", required=True)

    emit_p = sub.add_parser("emit", help="emit a candidate JSON file at the proposal band")
    emit_p.add_argument("candidate_file")

    prom_p = sub.add_parser("promote", help="attempt a promotion")
    prom_p.add_argument("candidate_file")
    prom_p.add_argument("--to", required=True, dest="target_status")
    prom_p.add_argument("--receipt", dest="receipt_file")
    args = parser.parse_args(argv)

    store = WitnessStore(args.store)
    if args.command == "emit":
        candidate = json.loads(Path(args.candidate_file).read_text(encoding="utf-8"))
        result = emit_candidate(store, candidate)
    else:
        candidate = json.loads(Path(args.candidate_file).read_text(encoding="utf-8"))
        receipt = None
        if args.receipt_file:
            receipt = json.loads(Path(args.receipt_file).read_text(encoding="utf-8"))
        result = attempt_promotion(store, candidate, args.target_status, receipt=receipt)
    print(json.dumps(result, indent=2, sort_keys=True, default=str))
    return 0 if result["outcome"] in ("emitted", "allowed") else 2


if __name__ == "__main__":
    sys.exit(main())
