from __future__ import annotations

import json
import sqlite3
import time
from pathlib import Path
from typing import Any

from .meta_objects import stable_digest

INVESTIGATION_SCHEMA = "xavi-memory-investigation/v1"


class InvestigationQueue:
    """Durable evidence-gap queue owned by xavi-memory.

    Executors may later be xavi-runtime/router workers, but they never gain memory,
    truth, or checkpoint-promotion authority by claiming a job.
    """

    def __init__(self, path: str | Path) -> None:
        self.path = Path(path)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self._initialize()

    def _connect(self) -> sqlite3.Connection:
        conn = sqlite3.connect(str(self.path), timeout=30.0)
        conn.row_factory = sqlite3.Row
        conn.execute("PRAGMA journal_mode=WAL")
        conn.execute("PRAGMA synchronous=NORMAL")
        conn.execute("PRAGMA busy_timeout=30000")
        return conn

    def _initialize(self) -> None:
        with self._connect() as conn:
            conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS investigations (
                    investigation_id TEXT PRIMARY KEY,
                    schema_version TEXT NOT NULL,
                    base_object_id TEXT NOT NULL,
                    assessment_digest TEXT NOT NULL DEFAULT '',
                    temporal_digest TEXT NOT NULL DEFAULT '',
                    status TEXT NOT NULL,
                    priority INTEGER NOT NULL DEFAULT 50,
                    reason TEXT NOT NULL DEFAULT '',
                    plan_json TEXT NOT NULL,
                    result_json TEXT NOT NULL DEFAULT '{}',
                    executor_id TEXT NOT NULL DEFAULT '',
                    lease_until_ms INTEGER NOT NULL DEFAULT 0,
                    attempts INTEGER NOT NULL DEFAULT 0,
                    created_at_ms INTEGER NOT NULL,
                    updated_at_ms INTEGER NOT NULL
                );
                CREATE INDEX IF NOT EXISTS idx_investigations_status_priority
                    ON investigations(status, priority DESC, created_at_ms);
                CREATE INDEX IF NOT EXISTS idx_investigations_base
                    ON investigations(base_object_id, created_at_ms);
                """
            )

    def enqueue(
        self,
        *,
        base_object_id: str,
        plan: dict[str, Any],
        assessment_digest: str = "",
        temporal_digest: str = "",
        priority: int = 50,
        reason: str = "",
    ) -> dict[str, Any]:
        seed = {
            "schema_version": INVESTIGATION_SCHEMA,
            "base_object_id": str(base_object_id),
            "assessment_digest": str(assessment_digest),
            "temporal_digest": str(temporal_digest),
            "plan": plan,
        }
        investigation_id = stable_digest(seed)
        now = int(time.time() * 1000)
        with self._connect() as conn:
            conn.execute(
                """
                INSERT INTO investigations
                (investigation_id,schema_version,base_object_id,assessment_digest,temporal_digest,
                 status,priority,reason,plan_json,created_at_ms,updated_at_ms)
                VALUES (?,?,?,?,?,'open',?,?,?,?,?)
                ON CONFLICT(investigation_id) DO NOTHING
                """,
                (
                    investigation_id,
                    INVESTIGATION_SCHEMA,
                    str(base_object_id),
                    str(assessment_digest),
                    str(temporal_digest),
                    max(1, min(int(priority), 100)),
                    str(reason),
                    json.dumps(plan, sort_keys=True, separators=(",", ":"), default=str),
                    now,
                    now,
                ),
            )
            conn.commit()
        return self.get(investigation_id)

    def get(self, investigation_id: str) -> dict[str, Any]:
        with self._connect() as conn:
            row = conn.execute(
                "SELECT * FROM investigations WHERE investigation_id=?",
                (str(investigation_id),),
            ).fetchone()
        if row is None:
            raise KeyError(investigation_id)
        return self._row(row)

    @staticmethod
    def _row(row: sqlite3.Row) -> dict[str, Any]:
        item = dict(row)
        item["plan"] = json.loads(item.pop("plan_json") or "{}")
        item["result"] = json.loads(item.pop("result_json") or "{}")
        item["executor_has_truth_authority"] = False
        item["executor_has_promotion_authority"] = False
        return item

    def list(self, *, status: str | None = None, limit: int = 100) -> list[dict[str, Any]]:
        limit = max(1, min(int(limit), 1000))
        with self._connect() as conn:
            if status:
                rows = conn.execute(
                    "SELECT * FROM investigations WHERE status=? ORDER BY priority DESC,created_at_ms LIMIT ?",
                    (str(status), limit),
                ).fetchall()
            else:
                rows = conn.execute(
                    "SELECT * FROM investigations ORDER BY created_at_ms DESC LIMIT ?",
                    (limit,),
                ).fetchall()
        return [self._row(row) for row in rows]

    def claim(self, *, executor_id: str, lease_ms: int = 120_000) -> dict[str, Any] | None:
        now = int(time.time() * 1000)
        lease_until = now + max(5_000, min(int(lease_ms), 3_600_000))
        with self._connect() as conn:
            conn.execute("BEGIN IMMEDIATE")
            row = conn.execute(
                """
                SELECT * FROM investigations
                WHERE status='open'
                   OR (status='leased' AND lease_until_ms < ?)
                ORDER BY priority DESC, created_at_ms
                LIMIT 1
                """,
                (now,),
            ).fetchone()
            if row is None:
                conn.rollback()
                return None
            ident = str(row["investigation_id"])
            conn.execute(
                """
                UPDATE investigations
                SET status='leased',executor_id=?,lease_until_ms=?,attempts=attempts+1,updated_at_ms=?
                WHERE investigation_id=?
                """,
                (str(executor_id), lease_until, now, ident),
            )
            conn.commit()
        return self.get(ident)

    def complete(
        self,
        investigation_id: str,
        *,
        executor_id: str,
        result: dict[str, Any],
    ) -> dict[str, Any]:
        now = int(time.time() * 1000)
        with self._connect() as conn:
            row = conn.execute(
                "SELECT executor_id,status,lease_until_ms FROM investigations WHERE investigation_id=?",
                (str(investigation_id),),
            ).fetchone()
            if row is None:
                raise KeyError(investigation_id)
            if str(row["status"]) != "leased" or str(row["executor_id"]) != str(executor_id):
                raise RuntimeError("investigation completion requires the active lease owner")
            if int(row["lease_until_ms"] or 0) < now:
                raise RuntimeError("investigation lease expired")
            conn.execute(
                """
                UPDATE investigations
                SET status='completed',result_json=?,lease_until_ms=0,updated_at_ms=?
                WHERE investigation_id=?
                """,
                (json.dumps(result, sort_keys=True, separators=(",", ":"), default=str), now, str(investigation_id)),
            )
            conn.commit()
        return self.get(investigation_id)

    def fail(self, investigation_id: str, *, executor_id: str, reason: str) -> dict[str, Any]:
        now = int(time.time() * 1000)
        with self._connect() as conn:
            row = conn.execute(
                "SELECT executor_id,status FROM investigations WHERE investigation_id=?",
                (str(investigation_id),),
            ).fetchone()
            if row is None:
                raise KeyError(investigation_id)
            if str(row["status"]) == "leased" and str(row["executor_id"]) != str(executor_id):
                raise RuntimeError("investigation failure requires the active lease owner")
            conn.execute(
                """
                UPDATE investigations
                SET status='open',reason=?,executor_id='',lease_until_ms=0,updated_at_ms=?
                WHERE investigation_id=?
                """,
                (str(reason), now, str(investigation_id)),
            )
            conn.commit()
        return self.get(investigation_id)

    def status(self) -> dict[str, Any]:
        with self._connect() as conn:
            rows = conn.execute(
                "SELECT status,COUNT(*) AS n FROM investigations GROUP BY status ORDER BY status"
            ).fetchall()
        return {
            "schema_version": INVESTIGATION_SCHEMA,
            "path": str(self.path),
            "counts": {str(row["status"]): int(row["n"]) for row in rows},
            "executor_truth_authority": False,
            "executor_promotion_authority": False,
        }
