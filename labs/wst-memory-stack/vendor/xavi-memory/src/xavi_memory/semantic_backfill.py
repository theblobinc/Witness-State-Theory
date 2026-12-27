from __future__ import annotations

"""Witness-gated semantic replay/backfill for learned-core shadow training.

Witness chains remain evidence, never truth/learning/promotion authority.  This
module issues a separate deterministic backfill-eligibility receipt and only
admits qualifying semantic episodes to the shadow distillation reservoir.
"""

import hashlib
import json
import os
import sqlite3
import time
from pathlib import Path
from typing import Any, Callable

from .continual_distill import DistillationReservoir

SCHEMA_VERSION = "xavi-memory-semantic-backfill/v1"


def _now_ms() -> int:
    return int(time.time() * 1000)


def _digest(value: Any) -> str:
    encoded = json.dumps(value, sort_keys=True, separators=(",", ":"), default=str).encode("utf-8")
    return "shake256-512:" + hashlib.shake_256(encoded).hexdigest(64)


class WitnessSemanticBackfill:
    def __init__(
        self,
        *,
        witness_db: str | Path,
        ledger_path: str | Path,
        reservoir: DistillationReservoir,
        pair_embeddings: Callable[..., dict[str, Any] | None],
        min_confidence: float | None = None,
    ) -> None:
        self.witness_db = Path(witness_db)
        self.ledger_path = Path(ledger_path)
        self.ledger_path.parent.mkdir(parents=True, exist_ok=True)
        self.reservoir = reservoir
        self.pair_embeddings = pair_embeddings
        raw_min = os.environ.get("XAVI_MEMORY_SEMANTIC_BACKFILL_MIN_CONFIDENCE", "0.60")
        self.min_confidence = max(0.0, min(float(raw_min if min_confidence is None else min_confidence), 1.0))
        self._init_ledger()

    def _connect(self) -> sqlite3.Connection:
        conn = sqlite3.connect(str(self.ledger_path), timeout=30)
        conn.row_factory = sqlite3.Row
        conn.execute("PRAGMA journal_mode=WAL")
        conn.execute("PRAGMA synchronous=NORMAL")
        return conn

    def _init_ledger(self) -> None:
        with self._connect() as conn:
            conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS semantic_backfill_receipts (
                    episode_id TEXT PRIMARY KEY,
                    chain_id TEXT NOT NULL,
                    chain_digest TEXT NOT NULL,
                    step_digest TEXT NOT NULL,
                    source_digest TEXT NOT NULL,
                    status TEXT NOT NULL,
                    backfill_eligible INTEGER NOT NULL,
                    sample_id TEXT,
                    split TEXT,
                    receipt_json TEXT NOT NULL,
                    created_at_ms INTEGER NOT NULL,
                    updated_at_ms INTEGER NOT NULL
                );
                CREATE INDEX IF NOT EXISTS idx_semantic_backfill_status
                    ON semantic_backfill_receipts(status, updated_at_ms);
                CREATE INDEX IF NOT EXISTS idx_semantic_backfill_source
                    ON semantic_backfill_receipts(source_digest, status);
                """
            )

    def _processed_ids(self) -> set[str]:
        # Only terminal decisions suppress future work. Transient embedding/service errors
        # and persistence errors must remain retryable after the underlying fault clears.
        with self._connect() as conn:
            return {
                str(row[0])
                for row in conn.execute(
                    "SELECT episode_id FROM semantic_backfill_receipts "
                    "WHERE status IN ('admitted','rejected')"
                )
            }

    def _write_receipt(self, receipt: dict[str, Any]) -> None:
        payload = dict(receipt)
        payload["receipt_digest"] = _digest({k: v for k, v in payload.items() if k != "receipt_digest"})
        now = _now_ms()
        with self._connect() as conn:
            conn.execute(
                """
                INSERT INTO semantic_backfill_receipts (
                    episode_id, chain_id, chain_digest, step_digest, source_digest,
                    status, backfill_eligible, sample_id, split, receipt_json,
                    created_at_ms, updated_at_ms
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                ON CONFLICT(episode_id) DO UPDATE SET
                    status=excluded.status,
                    backfill_eligible=excluded.backfill_eligible,
                    sample_id=excluded.sample_id,
                    split=excluded.split,
                    receipt_json=excluded.receipt_json,
                    updated_at_ms=excluded.updated_at_ms
                """,
                (
                    str(payload["episode_id"]),
                    str(payload.get("chain_id") or ""),
                    str(payload.get("chain_digest") or ""),
                    str(payload.get("step_digest") or ""),
                    str(payload.get("source_digest") or ""),
                    str(payload.get("status") or "unknown"),
                    1 if payload.get("backfill_eligible") else 0,
                    str(payload.get("sample_id") or "") or None,
                    str(payload.get("split") or "") or None,
                    json.dumps(payload, sort_keys=True, separators=(",", ":"), default=str),
                    int(payload.get("created_at_ms") or now),
                    now,
                ),
            )

    @staticmethod
    def _evidence_bindings(raw: dict[str, Any]) -> list[dict[str, Any]]:
        return [dict(item) for item in raw.get("evidence_bindings") or [] if isinstance(item, dict)]

    def _qualify(self, chain: dict[str, Any], step: dict[str, Any]) -> dict[str, Any]:
        raw = dict(step.get("raw") or {})
        bindings = self._evidence_bindings(raw)
        state_after = str(step.get("state_after") or raw.get("state_after") or "").lower()
        confidence = max(0.0, min(float(raw.get("confidence") or 0.0), 1.0))
        source_digest = str(chain.get("source_digest") or step.get("source_digest") or raw.get("source_digest") or "")
        witness_digest = str(step.get("witness_digest") or raw.get("witness_digest") or "")
        explicit_binding = any(
            bool(item.get("binding_is_evidence_not_truth"))
            and bool(item.get("observer_evidence_ref"))
            and bool(item.get("source_digest"))
            for item in bindings
        )
        requirements = {
            "semantic_claim": bool(raw.get("semantic_claim")),
            "resolved_witness_state": state_after in {"support", "refute"},
            "witness_digest_present": bool(witness_digest),
            "source_digest_present": bool(source_digest),
            "explicit_evidence_binding": explicit_binding,
            "confidence_threshold": confidence >= self.min_confidence,
            "input_chain_has_no_truth_authority": not bool(chain.get("truth_authority")),
            "input_chain_has_no_learning_authority": not bool(chain.get("learning_authority")),
            "input_chain_has_no_promotion_authority": not bool(chain.get("promotion_authority")),
        }
        episode_id = _digest(
            {
                "chain_id": str(chain.get("chain_id") or ""),
                "step_digest": str(step.get("step_digest") or ""),
                "witness_digest": witness_digest,
            }
        )
        return {
            "schema_version": SCHEMA_VERSION,
            "episode_id": episode_id,
            "chain_id": str(chain.get("chain_id") or ""),
            "chain_digest": str(chain.get("chain_digest") or ""),
            "step_digest": str(step.get("step_digest") or ""),
            "source_digest": source_digest,
            "source_ref": str(chain.get("source_ref") or step.get("source_ref") or raw.get("source_ref") or ""),
            "independence_group": str(chain.get("independence_group") or step.get("independence_group") or source_digest),
            "modality": str(step.get("modality") or chain.get("modality") or "text"),
            "observer_id": str(step.get("observer_id") or raw.get("observer_id") or ""),
            "confidence": confidence,
            "state_after": state_after,
            "witness_digest": witness_digest,
            "requirements": requirements,
            "backfill_eligible": all(requirements.values()),
            "training_scope": "shadow-candidate-only",
            "authority": False,
            "truth_authority": False,
            "promotion_authority": False,
            "created_at_ms": _now_ms(),
        }

    @staticmethod
    def _episode_text(receipt: dict[str, Any], step: dict[str, Any]) -> str:
        role = str(step.get("semantic_role") or "entity").strip()
        relation = str(step.get("relation_type") or "related-to").strip()
        target = str(step.get("target_role") or "entity").strip()
        stance = str(receipt.get("state_after") or "observed").strip()
        return f"witnessed {stance}: {role} {relation} {target}"[:4096]

    def _candidate_rows(self, *, scan_limit: int = 10000) -> list[tuple[dict[str, Any], dict[str, Any]]]:
        if not self.witness_db.is_file():
            return []
        processed = self._processed_ids()
        result: list[tuple[dict[str, Any], dict[str, Any]]] = []
        conn = sqlite3.connect(str(self.witness_db), timeout=30)
        conn.row_factory = sqlite3.Row
        try:
            rows = conn.execute(
                """
                SELECT c.payload_json
                FROM chains c
                JOIN steps s ON s.chain_id=c.chain_id
                WHERE s.semantic_token LIKE '%>support' OR s.semantic_token LIKE '%>refute'
                ORDER BY c.inserted_at_ms ASC, c.chain_id ASC, s.ordinal ASC
                LIMIT ?
                """,
                (max(1, min(int(scan_limit), 100000)),),
            ).fetchall()
            seen: set[str] = set()
            for row in rows:
                chain = json.loads(str(row["payload_json"]))
                for step in chain.get("steps") or []:
                    if not isinstance(step, dict):
                        continue
                    state_after = str(step.get("state_after") or "").lower()
                    if state_after not in {"support", "refute"}:
                        continue
                    receipt = self._qualify(chain, step)
                    episode_id = str(receipt["episode_id"])
                    if episode_id in processed or episode_id in seen:
                        continue
                    seen.add(episode_id)
                    result.append((receipt, dict(step)))
        finally:
            conn.close()
        return result

    def process(self, *, limit: int = 16) -> dict[str, Any]:
        limit = max(1, min(int(limit), 512))
        candidates = self._candidate_rows(scan_limit=max(4096, limit * 32))
        counters = {"inspected": 0, "eligible": 0, "admitted": 0, "rejected": 0, "unavailable": 0, "errors": 0}
        samples: list[dict[str, Any]] = []
        for receipt, step in candidates[:limit]:
            counters["inspected"] += 1
            if not receipt["backfill_eligible"]:
                counters["rejected"] += 1
                receipt["status"] = "rejected"
                self._write_receipt(receipt)
                continue
            counters["eligible"] += 1
            text = self._episode_text(receipt, step)
            base_object = {
                "modality": "text",
                "source_ref": receipt["source_ref"],
                "source_digest": receipt["source_digest"],
            }
            try:
                pair = self.pair_embeddings(base_object=base_object, text=text)
                if not pair:
                    counters["unavailable"] += 1
                    receipt["status"] = "embedding-pair-unavailable"
                    self._write_receipt(receipt)
                    continue
                record = self.reservoir.admit(
                    modality="text",
                    input_vector=pair["input_vector"],
                    teacher_vector=pair["teacher_vector"],
                    teacher_id=f"semantic:{pair['teacher_observer_id']}",
                    specialty="semantic-witness-replay",
                    provenance_digest=str(receipt["episode_id"]),
                    group_id=str(receipt["source_digest"] or receipt["independence_group"]),
                    evidence_weight=float(receipt["confidence"]),
                    outcome_score=1.0,
                    source_kind=(
                        "witnessed-semantic-backfill:"
                        f"{pair['input_observer_id']}->{pair['teacher_observer_id']}"
                    ),
                )
                counters["admitted"] += 1
                receipt.update(
                    {
                        "status": "admitted",
                        "sample_id": record.sample_id,
                        "split": record.split,
                        "input_observer_id": pair["input_observer_id"],
                        "teacher_observer_id": pair["teacher_observer_id"],
                        "input_dim": pair["input_dim"],
                        "teacher_dim": pair["teacher_dim"],
                        "embedding_pair_is_evidence_not_truth": True,
                    }
                )
                self._write_receipt(receipt)
                samples.append({**record.__dict__, "episode_id": receipt["episode_id"]})
            except Exception as exc:
                counters["errors"] += 1
                receipt.update({"status": "error", "error_type": type(exc).__name__, "error": str(exc)[:512]})
                self._write_receipt(receipt)
        return {
            "schema_version": SCHEMA_VERSION,
            **counters,
            "samples": samples,
            "authority": False,
            "truth_authority": False,
            "promotion_authority": False,
        }

    def status(self) -> dict[str, Any]:
        with self._connect() as conn:
            rows = conn.execute(
                "SELECT status, COUNT(*) AS n FROM semantic_backfill_receipts GROUP BY status ORDER BY status"
            ).fetchall()
            total = int(conn.execute("SELECT COUNT(*) FROM semantic_backfill_receipts").fetchone()[0])
            eligible = int(conn.execute(
                "SELECT COUNT(*) FROM semantic_backfill_receipts WHERE backfill_eligible=1"
            ).fetchone()[0])
        return {
            "schema_version": SCHEMA_VERSION,
            "witness_db": str(self.witness_db),
            "ledger_path": str(self.ledger_path),
            "processed": total,
            "eligible": eligible,
            "statuses": {str(row["status"]): int(row["n"]) for row in rows},
            "min_confidence": self.min_confidence,
            "authority": False,
        }
