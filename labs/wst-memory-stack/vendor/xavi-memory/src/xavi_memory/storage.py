from __future__ import annotations

import json
import os
from dataclasses import dataclass
from typing import Any, Iterable
from urllib.parse import quote

import httpx
import psycopg
from psycopg.rows import dict_row

from .postgres_graph import GRAPH_DDL, graph_stats_cursor, upsert_fragment_cursor


@dataclass(frozen=True)
class MemoryStorageConfig:
    postgres_dsn: str
    qdrant_url: str
    qdrant_api_key: str = ""
    qdrant_collection: str = "xavi_memory_records_v1"

    @classmethod
    def from_env(cls) -> "MemoryStorageConfig":
        dsn = os.environ.get("XAVI_MEMORY_POSTGRES_DSN", "").strip()
        if not dsn:
            password = os.environ.get("POSTGRES_PASSWORD", "")
            host = os.environ.get("XAVI_MEMORY_POSTGRES_HOST", "10.77.0.2")
            port = int(os.environ.get("XAVI_MEMORY_POSTGRES_PORT", "15434"))
            user = os.environ.get("XAVI_MEMORY_POSTGRES_USER", "postgres")
            database = os.environ.get("XAVI_MEMORY_POSTGRES_DB", "postgres")
            if password:
                dsn = f"postgresql://{quote(user, safe='')}:{quote(password, safe='')}@{host}:{port}/{quote(database, safe='')}"
        if not dsn:
            raise RuntimeError("Xavi Memory PostgreSQL configuration is missing")
        return cls(
            postgres_dsn=dsn,
            qdrant_url=os.environ.get("XAVI_MEMORY_QDRANT_URL", "http://10.77.0.2:16333").rstrip("/"),
            qdrant_api_key=os.environ.get("QDRANT__SERVICE__API_KEY", os.environ.get("XAVI_MEMORY_QDRANT_API_KEY", "")),
            qdrant_collection=os.environ.get("XAVI_MEMORY_QDRANT_COLLECTION", "xavi_memory_records_v1"),
        )


class PostgresMemoryStore:
    """Canonical structured storage for Xavi Memory.

    PostgreSQL is authoritative for structured memory records and commit metadata.
    Vector search can be rebuilt from the vectors persisted here.
    """

    def __init__(self, dsn: str) -> None:
        self.dsn = str(dsn)
        self.initialize()

    def connect(self):
        return psycopg.connect(self.dsn, row_factory=dict_row, autocommit=False)

    def initialize(self) -> None:
        ddl = """
        CREATE TABLE IF NOT EXISTS xavi_memory_state (
            namespace TEXT PRIMARY KEY,
            schema_version TEXT NOT NULL,
            state_dim INTEGER NOT NULL CHECK (state_dim > 0),
            state_vector JSONB NOT NULL,
            state_digest TEXT NOT NULL,
            checkpoint_digest TEXT NOT NULL DEFAULT '',
            graph_root_digest TEXT NOT NULL DEFAULT '',
            step_count BIGINT NOT NULL DEFAULT 0,
            updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
        );
        CREATE TABLE IF NOT EXISTS xavi_memory_records (
            memory_id BIGSERIAL PRIMARY KEY,
            namespace TEXT NOT NULL,
            schema_version TEXT NOT NULL,
            modality TEXT NOT NULL,
            trust_status TEXT NOT NULL,
            confidence DOUBLE PRECISION NOT NULL,
            content JSONB NOT NULL,
            vector JSONB NOT NULL,
            graph_fragment JSONB NOT NULL DEFAULT '{}'::jsonb,
            provenance JSONB NOT NULL DEFAULT '{}'::jsonb,
            witness_digest TEXT NOT NULL DEFAULT '',
            state_digest TEXT NOT NULL,
            checkpoint_digest TEXT NOT NULL DEFAULT '',
            created_at TIMESTAMPTZ NOT NULL DEFAULT now()
        );
        ALTER TABLE xavi_memory_records ADD COLUMN IF NOT EXISTS memory_tier TEXT NOT NULL DEFAULT 'recent';
        ALTER TABLE xavi_memory_records ADD COLUMN IF NOT EXISTS epistemic_status TEXT NOT NULL DEFAULT 'observed';
        ALTER TABLE xavi_memory_records ADD COLUMN IF NOT EXISTS evidence JSONB NOT NULL DEFAULT '{}'::jsonb;
        ALTER TABLE xavi_memory_records ADD COLUMN IF NOT EXISTS freshness JSONB NOT NULL DEFAULT '{}'::jsonb;
        ALTER TABLE xavi_memory_records ADD COLUMN IF NOT EXISTS dependencies JSONB NOT NULL DEFAULT '[]'::jsonb;
        ALTER TABLE xavi_memory_records ADD COLUMN IF NOT EXISTS claim_contract JSONB NOT NULL DEFAULT '{}'::jsonb;
        ALTER TABLE xavi_memory_records ADD COLUMN IF NOT EXISTS health_receipt JSONB NOT NULL DEFAULT '{}'::jsonb;
        CREATE INDEX IF NOT EXISTS xavi_memory_records_namespace_id_idx
            ON xavi_memory_records(namespace, memory_id DESC);
        CREATE INDEX IF NOT EXISTS xavi_memory_records_trust_idx
            ON xavi_memory_records(namespace, trust_status, memory_id DESC);
        CREATE INDEX IF NOT EXISTS xavi_memory_records_tier_idx
            ON xavi_memory_records(namespace, memory_tier, memory_id DESC);
        CREATE UNIQUE INDEX IF NOT EXISTS xavi_memory_records_admission_id_idx
            ON xavi_memory_records(namespace, (provenance->>'admission_id'))
            WHERE provenance ? 'admission_id' AND length(provenance->>'admission_id') > 0;
        CREATE TABLE IF NOT EXISTS xavi_memory_commits (
            commit_id BIGSERIAL PRIMARY KEY,
            namespace TEXT NOT NULL,
            schema_version TEXT NOT NULL,
            operation TEXT NOT NULL,
            status TEXT NOT NULL,
            parent_state_digest TEXT NOT NULL,
            new_state_digest TEXT NOT NULL,
            checkpoint_digest TEXT NOT NULL DEFAULT '',
            graph_root_digest TEXT NOT NULL DEFAULT '',
            memory_id BIGINT REFERENCES xavi_memory_records(memory_id),
            precommit_witness_id TEXT NOT NULL DEFAULT '',
            authority_context JSONB NOT NULL DEFAULT '{}'::jsonb,
            payload JSONB NOT NULL DEFAULT '{}'::jsonb,
            created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
            committed_at TIMESTAMPTZ
        );
        CREATE INDEX IF NOT EXISTS xavi_memory_commits_namespace_idx
            ON xavi_memory_commits(namespace, commit_id DESC);
        """
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(ddl)
                cur.execute(GRAPH_DDL)
            conn.commit()

    def load_state(self, namespace: str) -> dict[str, Any] | None:
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT * FROM xavi_memory_state WHERE namespace=%s", (namespace,))
                row = cur.fetchone()
            conn.rollback()
        return dict(row) if row else None

    def create_pending_commit(
        self,
        *,
        namespace: str,
        schema_version: str,
        operation: str,
        parent_state_digest: str,
        new_state_digest: str,
        checkpoint_digest: str,
        graph_root_digest: str,
        authority_context: dict[str, Any],
        payload: dict[str, Any],
    ) -> int:
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    """INSERT INTO xavi_memory_commits
                    (namespace,schema_version,operation,status,parent_state_digest,new_state_digest,
                     checkpoint_digest,graph_root_digest,precommit_witness_id,authority_context,payload)
                    VALUES (%s,%s,%s,'pending',%s,%s,%s,%s,%s,%s::jsonb,%s::jsonb)
                    RETURNING commit_id""",
                    (
                        namespace, schema_version, operation, parent_state_digest, new_state_digest,
                        checkpoint_digest, graph_root_digest,
                        str(authority_context.get("precommit_witness_id") or ""),
                        json.dumps(authority_context, separators=(",", ":"), sort_keys=True),
                        json.dumps(payload, separators=(",", ":"), sort_keys=True),
                    ),
                )
                commit_id = int(cur.fetchone()["commit_id"])
            conn.commit()
        return commit_id

    @staticmethod
    def _finalize_state_cas(cur, *, commit_id, namespace, schema_version,
                            state_dim, vector, state_digest, checkpoint_digest,
                            graph_root_digest, step_count, operation,
                            trust_memory_id=None, trust_status=None):
        """Compare and commit the exact pending successor in the caller transaction.

        Row locks serialize existing heads; a conditional upsert also fences the
        concurrent absent-head/genesis race. Any rejection rolls back associated
        record and graph writes with the enclosing transaction.
        """
        import hashlib

        if type(state_dim) is not int or state_dim <= 0 or len(vector) != state_dim:
            raise RuntimeError("memory_state_dimension_mismatch")
        if type(step_count) is not int or step_count < 0:
            raise RuntimeError("memory_state_step_count_mismatch")
        cur.execute(
            """SELECT namespace,schema_version,operation,status,parent_state_digest,
                      new_state_digest,checkpoint_digest,graph_root_digest,payload
               FROM xavi_memory_commits WHERE commit_id=%s FOR UPDATE""",
            (int(commit_id),),
        )
        pending = cur.fetchone()
        expected = dict(namespace=namespace, schema_version=schema_version,
                        operation=operation, status="pending",
                        new_state_digest=state_digest, checkpoint_digest=checkpoint_digest,
                        graph_root_digest=graph_root_digest)
        if not pending or any(pending[k] != v for k, v in expected.items()):
            raise RuntimeError("memory_pending_commit_mismatch")
        parent = pending["parent_state_digest"]
        if not parent or not state_digest or parent == state_digest:
            raise RuntimeError("memory_invalid_successor")
        if trust_memory_id is not None:
            details = pending["payload"].get("details", {})
            if (details.get("memory_id") != int(trust_memory_id)
                    or details.get("trust_status") != trust_status):
                raise RuntimeError("memory_pending_trust_mismatch")
        cur.execute(
            """SELECT schema_version,state_dim,state_digest,step_count
               FROM xavi_memory_state WHERE namespace=%s FOR UPDATE""",
            (namespace,),
        )
        current = cur.fetchone()
        if current is None:
            genesis = dict(schema_version=schema_version, namespace=namespace,
                           state_dim=state_dim, state_vector=[0.0] * state_dim, step_count=0)
            raw = json.dumps(genesis, sort_keys=True, separators=(",", ":"),
                             ensure_ascii=False).encode("utf-8")
            genesis_ref = "shake256-512:" + hashlib.shake_256(raw).hexdigest(64)
            if operation != "memory.step" or parent != genesis_ref or step_count != 1:
                raise RuntimeError("memory_genesis_predecessor_mismatch")
        else:
            if (current["state_digest"] != parent or current["schema_version"] != schema_version
                    or current["state_dim"] != state_dim):
                raise RuntimeError("memory_stale_predecessor")
            increment = 1 if operation == "memory.step" else 0
            if step_count != current["step_count"] + increment:
                raise RuntimeError("memory_state_step_count_mismatch")
        cur.execute(
            """INSERT INTO xavi_memory_state
            (namespace,schema_version,state_dim,state_vector,state_digest,checkpoint_digest,graph_root_digest,step_count)
            VALUES (%s,%s,%s,%s::jsonb,%s,%s,%s,%s)
            ON CONFLICT(namespace) DO UPDATE SET
              schema_version=excluded.schema_version,
              state_dim=excluded.state_dim,
              state_vector=excluded.state_vector,
              state_digest=excluded.state_digest,
              checkpoint_digest=excluded.checkpoint_digest,
              graph_root_digest=excluded.graph_root_digest,
              step_count=excluded.step_count,
              updated_at=now()
            WHERE xavi_memory_state.state_digest=%s
              AND xavi_memory_state.schema_version=excluded.schema_version
              AND xavi_memory_state.state_dim=excluded.state_dim
              AND xavi_memory_state.step_count=%s""",
            (namespace, schema_version, state_dim, json.dumps(vector), state_digest,
             checkpoint_digest, graph_root_digest, step_count, parent,
             step_count - (1 if operation == "memory.step" else 0)),
        )
        if cur.rowcount != 1:
            raise RuntimeError("memory_stale_predecessor")

    def finalize_commit(
        self,
        *,
        commit_id: int,
        namespace: str,
        schema_version: str,
        state_dim: int,
        state_vector: Iterable[float],
        state_digest: str,
        checkpoint_digest: str,
        graph_root_digest: str,
        step_count: int,
        record: dict[str, Any] | None,
    ) -> int | None:
        memory_id: int | None = None
        vector = [float(v) for v in state_vector]
        with self.connect() as conn:
            with conn.cursor() as cur:
                if record is not None:
                    graph_fragment = record.get("graph_fragment") or {}
                    upsert_fragment_cursor(cur, namespace=namespace, fragment=graph_fragment)
                    cur.execute(
                        """INSERT INTO xavi_memory_records
                        (namespace,schema_version,modality,trust_status,confidence,content,vector,
                         graph_fragment,provenance,witness_digest,state_digest,checkpoint_digest,
                         memory_tier,epistemic_status,evidence,freshness,dependencies,claim_contract,health_receipt)
                        VALUES (%s,%s,%s,%s,%s,%s::jsonb,%s::jsonb,%s::jsonb,%s::jsonb,%s,%s,%s,
                                %s,%s,%s::jsonb,%s::jsonb,%s::jsonb,%s::jsonb,%s::jsonb)
                        RETURNING memory_id""",
                        (
                            namespace, schema_version, str(record.get("modality") or "unknown"),
                            str(record.get("trust_status") or "candidate"), float(record.get("confidence") or 0.0),
                            json.dumps(record.get("content") or {}, separators=(",", ":"), sort_keys=True),
                            json.dumps(record.get("vector") or vector, separators=(",", ":")),
                            json.dumps(record.get("graph_fragment") or {}, separators=(",", ":"), sort_keys=True),
                            json.dumps(record.get("provenance") or {}, separators=(",", ":"), sort_keys=True),
                            str(record.get("witness_digest") or ""), state_digest, checkpoint_digest,
                            str(record.get("memory_tier") or "recent"),
                            str(record.get("epistemic_status") or "observed"),
                            json.dumps(record.get("evidence") or {}, separators=(",", ":"), sort_keys=True),
                            json.dumps(record.get("freshness") or {}, separators=(",", ":"), sort_keys=True),
                            json.dumps(record.get("dependencies") or [], separators=(",", ":"), sort_keys=True),
                            json.dumps(record.get("claim_contract") or {}, separators=(",", ":"), sort_keys=True),
                            json.dumps(record.get("health_receipt") or {}, separators=(",", ":"), sort_keys=True),
                        ),
                    )
                    memory_id = int(cur.fetchone()["memory_id"])
                self._finalize_state_cas(
                    cur, commit_id=commit_id, namespace=namespace, schema_version=schema_version,
                    state_dim=state_dim, vector=vector, state_digest=state_digest,
                    checkpoint_digest=checkpoint_digest, graph_root_digest=graph_root_digest,
                    step_count=step_count, operation="memory.step",
                )
                cur.execute(
                    "UPDATE xavi_memory_commits SET status='committed', memory_id=%s, committed_at=now() WHERE commit_id=%s AND status='pending'",
                    (memory_id, int(commit_id)),
                )
                if cur.rowcount != 1:
                    raise RuntimeError("pending Xavi Memory commit disappeared before finalization")
            conn.commit()
        return memory_id

    def bind_prepared_witness(self, *, commit_id, receipt):
        """Persist the exact prepared witness on a pending row; not a commit."""
        from .container_authority import prepared_witness_binding
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    """SELECT status,precommit_witness_id,new_state_digest,payload
                       FROM xavi_memory_commits WHERE commit_id=%s FOR UPDATE""",
                    (int(commit_id),),
                )
                row = cur.fetchone()
                if not row or row["status"] != "pending":
                    raise RuntimeError("prepared_witness_pending_required")
                ref = prepared_witness_binding(
                    receipt, precommit_witness_id=row["precommit_witness_id"],
                    new_state_digest=row["new_state_digest"],
                    state_receipt=row["payload"].get("state_receipt"))
                existing = row["payload"].get("prepared_witness")
                if existing is not None and existing != receipt:
                    raise RuntimeError("prepared_witness_already_bound")
                cur.execute(
                    """UPDATE xavi_memory_commits SET payload=payload || %s::jsonb
                       WHERE commit_id=%s AND status='pending'""",
                    (json.dumps({"prepared_witness": receipt}, sort_keys=True), int(commit_id)),
                )
                if cur.rowcount != 1:
                    raise RuntimeError("prepared_witness_pending_required")
            conn.commit()
        return ref

    def terminal_witness_readback(self, *, commit_id, namespace, new_state_digest, receipt):
        """Require the actual terminal SQL row and its previously bound receipt.

        Historical committed rows need not remain the current namespace head.
        This readback is not independent custody, truth or training authority.
        """
        from .container_authority import prepared_witness_binding, _shake
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    """SELECT status,namespace,new_state_digest,parent_state_digest,
                              operation,precommit_witness_id,payload,committed_at,memory_id
                       FROM xavi_memory_commits WHERE commit_id=%s""",
                    (int(commit_id),),
                )
                row = cur.fetchone()
            conn.rollback()
        if (not row or row["status"] != "committed" or row["committed_at"] is None
                or row["namespace"] != namespace or row["new_state_digest"] != new_state_digest):
            raise RuntimeError("terminal_witness_committed_row_required")
        ref = prepared_witness_binding(
            receipt, precommit_witness_id=row["precommit_witness_id"],
            new_state_digest=row["new_state_digest"],
            state_receipt=row["payload"].get("state_receipt"))
        if row["payload"].get("prepared_witness") != receipt:
            raise RuntimeError("terminal_witness_binding_mismatch")
        body = dict(schema_version="xavi-memory-terminal-witness-readback/v1",
                    commit_id=int(commit_id), namespace=namespace,
                    operation=row["operation"], parent_state_digest=row["parent_state_digest"],
                    new_state_digest=new_state_digest, memory_id=row["memory_id"],
                    prepared_witness_ref=ref, postgres_commit_verified=True,
                    terminal_commit=True, independent_custody_verified=False,
                    training_authority=False, production_authority=False)
        return dict(body, terminal_readback_ref=_shake(body))

    def recover_observation_witness(self, *, namespace, memory_id, state_digest):
        """Recover a previously committed v2 observation without applying it again.

        Legacy observations without a prepared witness return None. Multiple
        matching commit rows are an integrity conflict, never a selection rule.
        """
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    """SELECT commit_id,payload
                       FROM xavi_memory_commits
                       WHERE namespace=%s AND memory_id=%s AND new_state_digest=%s
                         AND operation='memory.step' AND status='committed'
                       ORDER BY commit_id LIMIT 2""",
                    (namespace, int(memory_id), state_digest),
                )
                rows = cur.fetchall()
            conn.rollback()
        if len(rows) != 1:
            raise RuntimeError("observation_terminal_commit_ambiguous_or_missing")
        row = rows[0]
        receipt = row["payload"].get("prepared_witness")
        if receipt is None:
            return None
        terminal = self.terminal_witness_readback(
            commit_id=row["commit_id"], namespace=namespace,
            new_state_digest=state_digest, receipt=receipt)
        return {"prepared_witness": receipt, "terminal_readback": terminal}

    def mark_failed(self, commit_id: int, reason: str) -> None:
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    "UPDATE xavi_memory_commits SET status='failed', payload=payload || %s::jsonb WHERE commit_id=%s AND status='pending'",
                    (json.dumps({"failure_reason": str(reason)}), int(commit_id)),
                )
            conn.commit()

    def records(self, *, namespace: str, trust_status: str | None = None, limit: int = 50) -> list[dict[str, Any]]:
        limit = max(1, min(int(limit), 500))
        sql = "SELECT * FROM xavi_memory_records WHERE namespace=%s"
        params: list[Any] = [namespace]
        if trust_status:
            sql += " AND trust_status=%s"
            params.append(str(trust_status))
        sql += " ORDER BY memory_id DESC LIMIT %s"
        params.append(limit)
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(sql, tuple(params))
                rows = [dict(row) for row in cur.fetchall()]
            conn.rollback()
        return rows

    def record(self, *, memory_id: int) -> dict[str, Any]:
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT * FROM xavi_memory_records WHERE memory_id=%s", (int(memory_id),))
                row = cur.fetchone()
            conn.rollback()
        if not row:
            raise KeyError(f"memory_id {memory_id} not found")
        return dict(row)

    def records_by_ids(self, *, memory_ids: Iterable[int]) -> dict[int, dict[str, Any]]:
        ids = sorted({int(memory_id) for memory_id in memory_ids})
        if not ids:
            return {}
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT * FROM xavi_memory_records WHERE memory_id = ANY(%s)", (ids,))
                rows = [dict(row) for row in cur.fetchall()]
            conn.rollback()
        return {int(row["memory_id"]): row for row in rows}

    def record_by_admission_id(self, *, namespace: str, admission_id: str) -> dict[str, Any] | None:
        key = str(admission_id or "").strip()
        if not key:
            return None
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    """SELECT * FROM xavi_memory_records
                    WHERE namespace=%s AND provenance->>'admission_id'=%s
                    ORDER BY memory_id DESC LIMIT 1""",
                    (str(namespace), key),
                )
                row = cur.fetchone()
            conn.rollback()
        return dict(row) if row else None

    def coordination_admission_readback(self, *, namespace: str, admission_id: str) -> dict[str, Any] | None:
        """Exact committed projection; preserve the existing idempotency lookup API."""
        if namespace != "system/coordination-bridge/xavi-wg":
            raise ValueError("coordination readback namespace mismatch")
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    """SELECT memory_id, namespace, trust_status, state_digest,
                              jsonb_build_object('admission_id', provenance->>'admission_id') AS provenance,
                              jsonb_build_object('prompt', content->>'prompt',
                                                 'response_text', content->>'response_text',
                                                 'requested_action', content->>'requested_action') AS content
                    FROM xavi_memory_records
                    WHERE namespace=%s AND provenance ? 'admission_id'
                      AND length(provenance->>'admission_id') > 0
                      AND provenance->>'admission_id'=%s
                    ORDER BY memory_id DESC LIMIT 2""",
                    (namespace, admission_id),
                )
                rows = cur.fetchall()
            conn.rollback()
        if len(rows) > 1:
            raise RuntimeError("ambiguous coordination admission identity")
        return dict(rows[0]) if rows else None

    def finalize_trust_commit(
        self,
        *,
        commit_id: int,
        memory_id: int,
        namespace: str,
        trust_status: str,
        schema_version: str,
        state_dim: int,
        state_vector: Iterable[float],
        state_digest: str,
        checkpoint_digest: str,
        graph_root_digest: str,
        step_count: int,
    ) -> dict[str, Any]:
        vector = [float(v) for v in state_vector]
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    "UPDATE xavi_memory_records SET trust_status=%s WHERE memory_id=%s AND namespace=%s RETURNING *",
                    (str(trust_status), int(memory_id), str(namespace)),
                )
                row = cur.fetchone()
                if not row:
                    raise KeyError(f"memory_id {memory_id} not found in namespace {namespace}")
                self._finalize_state_cas(
                    cur, commit_id=commit_id, namespace=namespace, schema_version=schema_version,
                    state_dim=state_dim, vector=vector, state_digest=state_digest,
                    checkpoint_digest=checkpoint_digest, graph_root_digest=graph_root_digest,
                    step_count=step_count, operation={"promoted": "memory.promote", "rejected": "memory.reject",
                                                   "quarantined": "memory.quarantine"}[trust_status],
                    trust_memory_id=memory_id, trust_status=trust_status,
                )
                cur.execute(
                    "UPDATE xavi_memory_commits SET status='committed', memory_id=%s, committed_at=now() WHERE commit_id=%s AND status='pending'",
                    (int(memory_id), int(commit_id)),
                )
                if cur.rowcount != 1:
                    raise RuntimeError("pending Xavi Memory trust commit disappeared before finalization")
            conn.commit()
        return dict(row)

    def commit_tail(self, *, namespace: str, limit: int = 50) -> list[dict[str, Any]]:
        with self.connect() as conn:
            with conn.cursor() as cur:
                cur.execute(
                    "SELECT * FROM xavi_memory_commits WHERE namespace=%s ORDER BY commit_id DESC LIMIT %s",
                    (namespace, max(1, min(int(limit), 500))),
                )
                rows = [dict(row) for row in cur.fetchall()]
            conn.rollback()
        return rows


class QdrantVectorStore:
    """Rebuildable vector index for Xavi Memory records."""

    def __init__(self, *, base_url: str, api_key: str, collection: str, state_dim: int) -> None:
        self.base_url = base_url.rstrip("/")
        self.api_key = api_key
        self.collection = collection
        self.state_dim = int(state_dim)
        self._headers = {"api-key": api_key} if api_key else {}
        self.ensure_collection()

    def ensure_collection(self) -> None:
        with httpx.Client(timeout=8.0, headers=self._headers) as client:
            response = client.get(f"{self.base_url}/collections/{self.collection}")
            if response.status_code == 404:
                created = client.put(
                    f"{self.base_url}/collections/{self.collection}",
                    json={"vectors": {"size": self.state_dim, "distance": "Cosine"}},
                )
                created.raise_for_status()
                return
            response.raise_for_status()
            data = response.json()
            params = (((data.get("result") or {}).get("config") or {}).get("params") or {}).get("vectors") or {}
            size = params.get("size") if isinstance(params, dict) else None
            if size is not None and int(size) != self.state_dim:
                raise RuntimeError(f"Qdrant collection dimension {size} != Xavi Memory state_dim {self.state_dim}")

    def upsert(self, *, memory_id: int, vector: Iterable[float], payload: dict[str, Any]) -> None:
        point = {"id": int(memory_id), "vector": [float(v) for v in vector], "payload": payload}
        with httpx.Client(timeout=8.0, headers=self._headers) as client:
            response = client.put(
                f"{self.base_url}/collections/{self.collection}/points",
                params={"wait": "true"},
                json={"points": [point]},
            )
            response.raise_for_status()

    def search(
        self,
        *,
        vector: Iterable[float],
        limit: int = 12,
        namespace: str | None = None,
        retrieval_vector_version: str | None = None,
    ) -> list[dict[str, Any]]:
        body: dict[str, Any] = {"vector": [float(v) for v in vector], "limit": max(1, min(int(limit), 100)), "with_payload": True}
        must: list[dict[str, Any]] = []
        if namespace:
            must.append({"key": "namespace", "match": {"value": namespace}})
        if retrieval_vector_version:
            must.append({"key": "retrieval_vector_version", "match": {"value": str(retrieval_vector_version)}})
        if must:
            body["filter"] = {"must": must}
        with httpx.Client(timeout=8.0, headers=self._headers) as client:
            response = client.post(f"{self.base_url}/collections/{self.collection}/points/search", json=body)
            response.raise_for_status()
            result = response.json().get("result") or []
        return [dict(item) for item in result if isinstance(item, dict)]
