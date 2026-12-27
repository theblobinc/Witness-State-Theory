from __future__ import annotations

import hashlib
import json
import sqlite3
import time
from pathlib import Path
from typing import Any, Callable
from urllib.error import HTTPError, URLError
from urllib.parse import quote, urlencode
from urllib.request import Request, urlopen

from .internal_network import validate_internal_url


SCHEMA_VERSION = "xavi-memory-distributed-corpus/v1"
PIPELINE_VERSION = "library-index/v1"

_CAPABILITY_BY_MODALITY = {
    "text": "text-index",
    "document": "document-extract",
    "image": "image-describe",
    "audio": "audio-analyze",
    "video": "video-analyze",
    "archive": "archive-extract",
    "data": "data-index",
    "code": "code-index",
    "cad": "cad-analyze",
    "binary": "binary-index",
}

_SPECIALIZED_CAPABILITIES = {"image-describe", "audio-analyze", "video-analyze", "cad-analyze"}


def _now_ms() -> int:
    return int(time.time() * 1000)


def _canonical(value: Any) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str).encode("utf-8")


def _digest(value: Any) -> str:
    return "shake256-512:" + hashlib.shake_256(_canonical(value)).hexdigest(64)


def _storage_safe(value: Any) -> tuple[Any, int]:
    """Normalize values that PostgreSQL JSON/text cannot store without altering work identity."""
    if isinstance(value, str):
        count = value.count("\x00")
        return (value.replace("\x00", "\ufffd") if count else value), count
    if isinstance(value, dict):
        result: dict[str, Any] = {}
        total = 0
        for key, item in value.items():
            safe_key, key_count = _storage_safe(str(key))
            safe_item, item_count = _storage_safe(item)
            result[str(safe_key)] = safe_item
            total += key_count + item_count
        return result, total
    if isinstance(value, list):
        result: list[Any] = []
        total = 0
        for item in value:
            safe_item, item_count = _storage_safe(item)
            result.append(safe_item)
            total += item_count
        return result, total
    if isinstance(value, tuple):
        result: list[Any] = []
        total = 0
        for item in value:
            safe_item, item_count = _storage_safe(item)
            result.append(safe_item)
            total += item_count
        return tuple(result), total
    return value, 0


_MEDIA_LOCAL_PATH_KEYS = {"path", "source_path", "result_path", "local_path", "canonical_ref", "storage_ref"}

def _strip_media_local_paths(value: Any) -> Any:
    if isinstance(value, dict):
        return {str(key): _strip_media_local_paths(item) for key, item in value.items() if str(key).lower() not in _MEDIA_LOCAL_PATH_KEYS}
    if isinstance(value, list):
        return [_strip_media_local_paths(item) for item in value]
    if isinstance(value, tuple):
        return tuple(_strip_media_local_paths(item) for item in value)
    return value


class RouterTransport:
    """Tiny internal-only JSON transport. It never resolves or falls back to a public URL."""

    def __init__(self, base_url: str, *, timeout_seconds: float = 5.0) -> None:
        self.base_url = validate_internal_url(base_url, name="xavi-memory router URL")
        self.timeout_seconds = max(0.2, min(float(timeout_seconds), 60.0))

    def request(self, method: str, path: str, payload: dict[str, Any] | None = None, query: dict[str, Any] | None = None) -> dict[str, Any]:
        suffix = str(path or "")
        if not suffix.startswith("/"):
            suffix = "/" + suffix
        url = self.base_url + suffix
        if query:
            url += "?" + urlencode({k: v for k, v in query.items() if v not in (None, "")})
        body = None if payload is None else _canonical(payload)
        request = Request(url, data=body, method=str(method).upper())
        request.add_header("Accept", "application/json")
        if body is not None:
            request.add_header("Content-Type", "application/json")
        try:
            with urlopen(request, timeout=self.timeout_seconds) as response:
                raw = response.read()
        except (HTTPError, URLError, TimeoutError, OSError) as exc:
            raise RuntimeError(f"private router request failed: {type(exc).__name__}: {exc}") from exc
        try:
            result = json.loads(raw.decode("utf-8")) if raw else {}
        except (UnicodeDecodeError, json.JSONDecodeError) as exc:
            raise RuntimeError("private router returned invalid JSON") from exc
        if not isinstance(result, dict):
            raise RuntimeError("private router returned a non-object response")
        return result


class DistributedCorpusCoordinator:
    """Dispatch corpus indexing work to the LAN router and admit verified receipts.

    Router workers are extractors/observers only. They never receive memory authority.
    Only this coordinator asks FullMemoryCell to admit returned evidence.
    """

    def __init__(
        self,
        *,
        corpus: Any,
        cell: Any,
        state_path: str | Path,
        router_url: str = "http://10.77.0.1:18780",
        request_fn: Callable[[str, str, dict[str, Any] | None, dict[str, Any] | None], dict[str, Any]] | None = None,
        timeout_seconds: float = 5.0,
    ) -> None:
        self.corpus = corpus
        self.cell = cell
        self.state_path = Path(state_path)
        self.state_path.parent.mkdir(parents=True, exist_ok=True)
        self.router_url = validate_internal_url(router_url, name="xavi-memory router URL")
        self._transport = RouterTransport(self.router_url, timeout_seconds=timeout_seconds)
        self._request_fn = request_fn
        self._init_db()

    def _request(self, method: str, path: str, payload: dict[str, Any] | None = None, query: dict[str, Any] | None = None) -> dict[str, Any]:
        if self._request_fn is not None:
            result = self._request_fn(method, path, payload, query)
            if not isinstance(result, dict):
                raise RuntimeError("distributed corpus transport returned non-object response")
            return result
        return self._transport.request(method, path, payload, query)

    def _db(self) -> sqlite3.Connection:
        db = sqlite3.connect(self.state_path, timeout=10)
        db.row_factory = sqlite3.Row
        db.execute("PRAGMA journal_mode=WAL")
        db.execute("PRAGMA synchronous=NORMAL")
        db.execute("PRAGMA busy_timeout=10000")
        return db

    def _init_db(self) -> None:
        with self._db() as db:
            db.executescript(
                """
                CREATE TABLE IF NOT EXISTS distributed_corpus_jobs(
                    source_ref TEXT NOT NULL,
                    source_version TEXT NOT NULL,
                    capability TEXT NOT NULL,
                    router_job_id TEXT NOT NULL DEFAULT '',
                    status TEXT NOT NULL DEFAULT 'pending',
                    result_digest TEXT NOT NULL DEFAULT '',
                    dispatched_ms INTEGER NOT NULL DEFAULT 0,
                    reconciled_ms INTEGER NOT NULL DEFAULT 0,
                    last_error TEXT NOT NULL DEFAULT '',
                    pipeline_version TEXT NOT NULL DEFAULT 'library-index/v1',
                    reprocess_generation INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY(source_ref,source_version,capability)
                );
                CREATE UNIQUE INDEX IF NOT EXISTS distributed_corpus_router_job_idx
                    ON distributed_corpus_jobs(router_job_id) WHERE router_job_id!='';
                CREATE TABLE IF NOT EXISTS distributed_corpus_job_history(
                    history_id INTEGER PRIMARY KEY AUTOINCREMENT,
                    source_ref TEXT NOT NULL,
                    source_version TEXT NOT NULL,
                    capability TEXT NOT NULL,
                    router_job_id TEXT NOT NULL DEFAULT '',
                    status TEXT NOT NULL,
                    result_digest TEXT NOT NULL DEFAULT '',
                    dispatched_ms INTEGER NOT NULL DEFAULT 0,
                    reconciled_ms INTEGER NOT NULL DEFAULT 0,
                    last_error TEXT NOT NULL DEFAULT '',
                    pipeline_version TEXT NOT NULL DEFAULT '',
                    reprocess_generation INTEGER NOT NULL DEFAULT 0,
                    superseded_ms INTEGER NOT NULL,
                    reprocess_reason TEXT NOT NULL DEFAULT ''
                );
                CREATE INDEX IF NOT EXISTS distributed_corpus_history_source_idx
                    ON distributed_corpus_job_history(source_ref,source_version,capability,reprocess_generation);
                CREATE INDEX IF NOT EXISTS distributed_corpus_history_router_job_idx
                    ON distributed_corpus_job_history(router_job_id);
                """
            )
            columns = {str(row[1]) for row in db.execute("PRAGMA table_info(distributed_corpus_jobs)")}
            if "pipeline_version" not in columns:
                db.execute("ALTER TABLE distributed_corpus_jobs ADD COLUMN pipeline_version TEXT NOT NULL DEFAULT 'library-index/v1'")
            if "reprocess_generation" not in columns:
                db.execute("ALTER TABLE distributed_corpus_jobs ADD COLUMN reprocess_generation INTEGER NOT NULL DEFAULT 0")
            db.execute("UPDATE distributed_corpus_jobs SET pipeline_version=? WHERE pipeline_version=''", (PIPELINE_VERSION,))
            db.commit()

    @staticmethod
    def capability_for(modality: str) -> str:
        return _CAPABILITY_BY_MODALITY.get(str(modality or "binary").lower(), "binary-index")

    @staticmethod
    def _source_version(source: dict[str, Any]) -> str:
        return str(source.get("content_digest") or source.get("discovery_fingerprint") or "").strip()

    def _already_tracked(self, source_ref: str, source_version: str, capability: str) -> bool:
        with self._db() as db:
            row = db.execute(
                "SELECT 1 FROM distributed_corpus_jobs WHERE source_ref=? AND source_version=? AND capability=?",
                (source_ref, source_version, capability),
            ).fetchone()
        return row is not None

    def dispatch(self, *, limit: int = 16) -> dict[str, Any]:
        attempt_limit = max(1, min(int(limit), 1000))
        submitted: list[dict[str, Any]] = []
        skipped = 0
        errors: list[dict[str, str]] = []
        inspected = 0
        before_source_id: int | None = None
        page_size = 1000

        while len(submitted) + len(errors) < attempt_limit:
            page = self.corpus.sources(
                status="discovered",
                limit=page_size,
                before_source_id=before_source_id,
            )
            if not page:
                break
            page_ids: list[int] = []
            for source in page:
                inspected += 1
                source_id = int(source.get("source_id") or 0)
                if source_id > 0:
                    page_ids.append(source_id)
                source_ref = str(source.get("source_ref") or "")
                source_version = self._source_version(source)
                modality = str(source.get("modality") or "binary")
                capability = self.capability_for(modality)
                if not source_ref or not source_version:
                    skipped += 1
                    continue
                if self._already_tracked(source_ref, source_version, capability):
                    skipped += 1
                    continue
                idempotency_key = _digest({
                    "schema_version": SCHEMA_VERSION,
                    "pipeline_version": PIPELINE_VERSION,
                    "source_ref": source_ref,
                    "source_version": source_version,
                    "capability": capability,
                })
                payload = {
                    "source_ref": source_ref,
                    "source_digest": source_version,
                    "unit_ref": "",
                    "capability": capability,
                    "modality": modality,
                    "stage": "library-index",
                    "pipeline_version": PIPELINE_VERSION,
                    "idempotency_key": idempotency_key,
                    "priority": 60,
                    "max_attempts": 5,
                    "work": {
                        "relative_path": str(source.get("relative_path") or ""),
                        "canonical_ref": str(source.get("canonical_ref") or ""),
                        "storage_ref": str(source.get("storage_ref") or ""),
                        "mime_type": str(source.get("mime_type") or "application/octet-stream"),
                        "size_bytes": int(source.get("size_bytes") or 0),
                        "mtime_ns": int(source.get("mtime_ns") or 0),
                        "content_digest": (
                            ""
                            if str(source.get("digest_kind") or "").strip() == "discovery-fingerprint"
                            else str(source.get("content_digest") or "")
                        ),
                        "digest_kind": str(source.get("digest_kind") or "discovery-fingerprint"),
                        "discovery_fingerprint": str(source.get("discovery_fingerprint") or ""),
                        "raw_source_is_read_only_evidence": True,
                        "return_summary_topics_entities_and_source_units": True,
                        "memory_authority": False,
                    },
                }
                try:
                    job = self._request("POST", "/v1/ingest/jobs", payload, None)
                    job_id = str(job.get("job_id") or "")
                    if not job_id:
                        raise RuntimeError("router did not return job_id")
                    with self._db() as db:
                        db.execute(
                            """
                            INSERT OR IGNORE INTO distributed_corpus_jobs(
                                source_ref,source_version,capability,router_job_id,status,dispatched_ms,last_error
                            ) VALUES(?,?,?,?,?,?, '')
                            """,
                            (source_ref, source_version, capability, job_id, "submitted", _now_ms()),
                        )
                        db.commit()
                    submitted.append({"source_ref": source_ref, "job_id": job_id, "capability": capability})
                except Exception as exc:
                    errors.append({"source_ref": source_ref, "error": f"{type(exc).__name__}: {exc}"[:1000]})
                if len(submitted) + len(errors) >= attempt_limit:
                    break

            if len(submitted) + len(errors) >= attempt_limit:
                break
            if not page_ids:
                break
            next_before = min(page_ids)
            if before_source_id is not None and next_before >= before_source_id:
                break
            before_source_id = next_before
            if len(page) < page_size:
                break

        return {
            "schema_version": SCHEMA_VERSION,
            "router_url": self.router_url,
            "submitted": submitted,
            "submitted_count": len(submitted),
            "skipped": skipped,
            "inspected": inspected,
            "errors": errors,
            "public_fallback_attempted": False,
        }

    def _router_job_or_none(self, job_id: str) -> dict[str, Any] | None:
        job_id = str(job_id or "").strip()
        if not job_id:
            return None
        try:
            return self._request("GET", f"/v1/ingest/jobs/{quote(job_id, safe='')}", None, None)
        except FileNotFoundError:
            return None
        except RuntimeError as exc:
            cause = exc.__cause__
            if isinstance(cause, HTTPError) and int(getattr(cause, "code", 0) or 0) == 404:
                return None
            raise

    def resume_deferred_specialized(
        self,
        *,
        capability: str,
        limit: int = 16,
        priority: int = 60,
        reason: str = "resume orphaned specialized Router job",
    ) -> dict[str, Any]:
        capability = str(capability or "").strip()
        if capability not in _SPECIALIZED_CAPABILITIES:
            raise ValueError("capability must be a specialized ingest capability")
        try:
            attempt_limit = max(1, min(int(limit), 1000))
            priority = int(priority)
        except (TypeError, ValueError) as exc:
            raise ValueError("limit and priority must be integers") from exc
        if priority < 1 or priority > 100:
            raise ValueError("priority must be between 1 and 100")
        reason = str(reason or "").strip()[:1000]
        if not reason:
            raise ValueError("reason is required")

        with self._db() as db:
            rows = db.execute(
                """
                SELECT * FROM distributed_corpus_jobs
                 WHERE status='deferred-specialized' AND capability=?
                 ORDER BY dispatched_ms, source_ref
                 LIMIT ?
                """,
                (capability, max(64, min(attempt_limit * 8, 4000))),
            ).fetchall()

        resumed: list[dict[str, Any]] = []
        skipped_existing: list[dict[str, Any]] = []
        errors: list[dict[str, str]] = []
        inspected = 0
        for row in rows:
            if len(resumed) >= attempt_limit:
                break
            inspected += 1
            source_ref = str(row["source_ref"] or "")
            source_version = str(row["source_version"] or "")
            old_job_id = str(row["router_job_id"] or "")
            try:
                existing_job = self._router_job_or_none(old_job_id)
            except Exception as exc:
                errors.append({"source_ref": source_ref, "job_id": old_job_id, "error": f"{type(exc).__name__}: {exc}"[:1000]})
                continue
            if existing_job is not None:
                skipped_existing.append({
                    "source_ref": source_ref,
                    "job_id": old_job_id,
                    "router_status": str(existing_job.get("status") or "unknown"),
                })
                continue

            source = self.corpus.source(source_ref)
            if not source:
                errors.append({"source_ref": source_ref, "job_id": old_job_id, "error": "corpus source is missing"})
                continue
            observed_version = self._source_version(source)
            if not observed_version or observed_version != source_version:
                errors.append({"source_ref": source_ref, "job_id": old_job_id, "error": "corpus source version changed while deferred"})
                continue
            modality = str(source.get("modality") or "binary")
            if self.capability_for(modality) != capability:
                errors.append({"source_ref": source_ref, "job_id": old_job_id, "error": "corpus modality no longer matches deferred capability"})
                continue

            pipeline_version = str(row["pipeline_version"] or PIPELINE_VERSION)
            generation = int(row["reprocess_generation"] or 0)
            idempotency_key = _digest({
                "schema_version": "xavi-memory-resume-specialized/v1",
                "pipeline_version": pipeline_version,
                "source_ref": source_ref,
                "source_version": source_version,
                "capability": capability,
                "reprocess_generation": generation,
            })
            payload = {
                "source_ref": source_ref,
                "source_digest": source_version,
                "unit_ref": "",
                "capability": capability,
                "modality": modality,
                "stage": "library-index",
                "pipeline_version": pipeline_version,
                "idempotency_key": idempotency_key,
                "priority": priority,
                "max_attempts": 5,
                "work": {
                    "relative_path": str(source.get("relative_path") or ""),
                    "canonical_ref": str(source.get("canonical_ref") or ""),
                    "storage_ref": str(source.get("storage_ref") or ""),
                    "mime_type": str(source.get("mime_type") or "application/octet-stream"),
                    "size_bytes": int(source.get("size_bytes") or 0),
                    "mtime_ns": int(source.get("mtime_ns") or 0),
                    "content_digest": (
                        ""
                        if str(source.get("digest_kind") or "").strip() == "discovery-fingerprint"
                        else str(source.get("content_digest") or "")
                    ),
                    "digest_kind": str(source.get("digest_kind") or "discovery-fingerprint"),
                    "discovery_fingerprint": str(source.get("discovery_fingerprint") or ""),
                    "raw_source_is_read_only_evidence": True,
                    "return_summary_topics_entities_and_source_units": True,
                    "memory_authority": False,
                    "resume_deferred_specialized": True,
                    "resume_reason": reason,
                    "reprocess_generation": generation,
                },
            }
            try:
                job = self._request("POST", "/v1/ingest/jobs", payload, None)
                new_job_id = str(job.get("job_id") or "").strip()
                if not new_job_id:
                    raise RuntimeError("router did not return job_id for deferred specialized resume")
                now = _now_ms()
                with self._db() as db:
                    db.execute("BEGIN IMMEDIATE")
                    current = db.execute(
                        "SELECT * FROM distributed_corpus_jobs WHERE source_ref=? AND source_version=? AND capability=?",
                        (source_ref, source_version, capability),
                    ).fetchone()
                    if current is None:
                        db.rollback()
                        raise RuntimeError("distributed ledger row disappeared during deferred resume")
                    if str(current["status"] or "") != "deferred-specialized" or str(current["router_job_id"] or "") != old_job_id or int(current["reprocess_generation"] or 0) != generation:
                        db.rollback()
                        raise RuntimeError("distributed ledger changed during deferred resume")
                    db.execute(
                        """
                        INSERT INTO distributed_corpus_job_history(
                            source_ref,source_version,capability,router_job_id,status,result_digest,
                            dispatched_ms,reconciled_ms,last_error,pipeline_version,reprocess_generation,
                            superseded_ms,reprocess_reason
                        ) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)
                        """,
                        (
                            source_ref, source_version, capability, old_job_id, str(current["status"] or ""),
                            str(current["result_digest"] or ""), int(current["dispatched_ms"] or 0),
                            int(current["reconciled_ms"] or 0), str(current["last_error"] or ""),
                            pipeline_version, generation, now, reason,
                        ),
                    )
                    db.execute(
                        """
                        UPDATE distributed_corpus_jobs
                           SET router_job_id=?,status='deferred-specialized',result_digest='',
                               dispatched_ms=?,reconciled_ms=0,last_error=''
                         WHERE source_ref=? AND source_version=? AND capability=?
                        """,
                        (new_job_id, now, source_ref, source_version, capability),
                    )
                    db.commit()
                resumed.append({
                    "source_ref": source_ref,
                    "old_job_id": old_job_id,
                    "job_id": new_job_id,
                    "capability": capability,
                    "pipeline_version": pipeline_version,
                    "reprocess_generation": generation,
                })
            except Exception as exc:
                errors.append({"source_ref": source_ref, "job_id": old_job_id, "error": f"{type(exc).__name__}: {exc}"[:1000]})

        return {
            "schema_version": SCHEMA_VERSION,
            "capability": capability,
            "requested_limit": attempt_limit,
            "inspected": inspected,
            "resumed_count": len(resumed),
            "skipped_existing_count": len(skipped_existing),
            "error_count": len(errors),
            "resumed": resumed,
            "skipped_existing": skipped_existing,
            "errors": errors,
            "memory_authority": False,
            "reprocess_generation_changed": False,
            "public_fallback_attempted": False,
        }

    def reprocess_source(
        self, *, source_ref: str, pipeline_version: str, reason: str, priority: int = 90
    ) -> dict[str, Any]:
        """Dispatch one exact immutable corpus source as a new auditable repair generation.

        The current ledger row remains the compatibility pointer used by existing reconcile/status
        code. Before it moves to a new Router job, the prior generation is copied into an append-only
        history table. The Router idempotency key includes the requested pipeline version and next
        generation, so client retries cannot accidentally create duplicate work.
        """
        source_ref = str(source_ref or "").strip()
        pipeline_version = str(pipeline_version or "").strip()
        reason = str(reason or "").strip()
        try:
            priority = int(priority)
        except (TypeError, ValueError) as exc:
            raise ValueError("priority must be an integer") from exc
        if priority < 1 or priority > 100:
            raise ValueError("priority must be between 1 and 100")
        if not source_ref:
            raise ValueError("source_ref is required")
        if not pipeline_version or len(pipeline_version) > 160:
            raise ValueError("pipeline_version is required and must be <=160 characters")
        if not reason or len(reason) > 1000:
            raise ValueError("reason is required and must be <=1000 characters")

        source = self.corpus.source(source_ref)
        if not source:
            raise ValueError("corpus source does not exist")
        source_version = self._source_version(source)
        modality = str(source.get("modality") or "binary")
        capability = self.capability_for(modality)
        if not source_version:
            raise ValueError("corpus source has no immutable source version")

        with self._db() as db:
            current = db.execute(
                "SELECT * FROM distributed_corpus_jobs WHERE source_ref=? AND source_version=? AND capability=?",
                (source_ref, source_version, capability),
            ).fetchone()
        if current is None:
            raise ValueError("source is not tracked by distributed corpus; run normal discovery/dispatch first")

        current_pipeline = str(current["pipeline_version"] or PIPELINE_VERSION)
        current_generation = int(current["reprocess_generation"] or 0)
        if current_pipeline == pipeline_version and current_generation > 0:
            return {
                "schema_version": SCHEMA_VERSION,
                "source_ref": source_ref,
                "source_version": source_version,
                "capability": capability,
                "pipeline_version": current_pipeline,
                "reprocess_generation": current_generation,
                "job_id": str(current["router_job_id"] or ""),
                "status": str(current["status"] or ""),
                "idempotent": True,
                "public_fallback_attempted": False,
            }

        current_status = str(current["status"] or "")
        if current_status not in {"admitted", "dead", "cancelled"}:
            raise ValueError(f"current distributed generation is not terminal: {current_status or 'unknown'}")

        generation = current_generation + 1
        idempotency_key = _digest({
            "schema_version": SCHEMA_VERSION,
            "pipeline_version": pipeline_version,
            "reprocess_generation": generation,
            "source_ref": source_ref,
            "source_version": source_version,
            "capability": capability,
        })
        payload = {
            "source_ref": source_ref,
            "source_digest": source_version,
            "unit_ref": "",
            "capability": capability,
            "modality": modality,
            "stage": "library-index",
            "pipeline_version": pipeline_version,
            "reprocess_generation": generation,
            "reprocess_reason": reason,
            "idempotency_key": idempotency_key,
            "priority": priority,
            "max_attempts": 5,
            "work": {
                "relative_path": str(source.get("relative_path") or ""),
                "canonical_ref": str(source.get("canonical_ref") or ""),
                "storage_ref": str(source.get("storage_ref") or ""),
                "mime_type": str(source.get("mime_type") or "application/octet-stream"),
                "size_bytes": int(source.get("size_bytes") or 0),
                "mtime_ns": int(source.get("mtime_ns") or 0),
                "content_digest": (
                    ""
                    if str(source.get("digest_kind") or "").strip() == "discovery-fingerprint"
                    else str(source.get("content_digest") or "")
                ),
                "digest_kind": str(source.get("digest_kind") or "discovery-fingerprint"),
                "discovery_fingerprint": str(source.get("discovery_fingerprint") or ""),
                "raw_source_is_read_only_evidence": True,
                "return_summary_topics_entities_and_source_units": True,
                "memory_authority": False,
                "reprocess_generation": generation,
                "reprocess_reason": reason,
            },
        }
        job = self._request("POST", "/v1/ingest/jobs", payload, None)
        job_id = str(job.get("job_id") or "").strip()
        if not job_id:
            raise RuntimeError("router did not return job_id for reprocess generation")
        new_status = "deferred-specialized" if capability in _SPECIALIZED_CAPABILITIES else "submitted"
        now = _now_ms()
        with self._db() as db:
            db.execute("BEGIN IMMEDIATE")
            latest = db.execute(
                "SELECT * FROM distributed_corpus_jobs WHERE source_ref=? AND source_version=? AND capability=?",
                (source_ref, source_version, capability),
            ).fetchone()
            if latest is None:
                db.rollback()
                raise RuntimeError("distributed ledger row disappeared during reprocess")
            latest_pipeline = str(latest["pipeline_version"] or PIPELINE_VERSION)
            latest_generation = int(latest["reprocess_generation"] or 0)
            if latest_pipeline == pipeline_version and latest_generation == generation:
                db.rollback()
                return {
                    "schema_version": SCHEMA_VERSION,
                    "source_ref": source_ref,
                    "source_version": source_version,
                    "capability": capability,
                    "pipeline_version": latest_pipeline,
                    "reprocess_generation": latest_generation,
                    "job_id": str(latest["router_job_id"] or job_id),
                    "status": str(latest["status"] or new_status),
                    "idempotent": True,
                    "public_fallback_attempted": False,
                }
            if latest_generation != current_generation or str(latest["router_job_id"] or "") != str(current["router_job_id"] or ""):
                db.rollback()
                raise RuntimeError("distributed ledger generation changed during reprocess")
            db.execute(
                """
                INSERT INTO distributed_corpus_job_history(
                    source_ref,source_version,capability,router_job_id,status,result_digest,
                    dispatched_ms,reconciled_ms,last_error,pipeline_version,reprocess_generation,
                    superseded_ms,reprocess_reason
                ) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)
                """,
                (
                    str(latest["source_ref"]), str(latest["source_version"]), str(latest["capability"]),
                    str(latest["router_job_id"] or ""), str(latest["status"] or ""), str(latest["result_digest"] or ""),
                    int(latest["dispatched_ms"] or 0), int(latest["reconciled_ms"] or 0), str(latest["last_error"] or ""),
                    latest_pipeline, latest_generation, now, reason,
                ),
            )
            cur = db.execute(
                """
                UPDATE distributed_corpus_jobs
                   SET router_job_id=?,status=?,result_digest='',dispatched_ms=?,reconciled_ms=0,
                       last_error='',pipeline_version=?,reprocess_generation=?
                 WHERE source_ref=? AND source_version=? AND capability=?
                   AND router_job_id=? AND reprocess_generation=?
                """,
                (
                    job_id, new_status, now, pipeline_version, generation,
                    source_ref, source_version, capability, str(current["router_job_id"] or ""), current_generation,
                ),
            )
            if cur.rowcount != 1:
                db.rollback()
                raise RuntimeError("distributed ledger compare-and-swap failed during reprocess")
            db.commit()
        return {
            "schema_version": SCHEMA_VERSION,
            "source_ref": source_ref,
            "source_version": source_version,
            "capability": capability,
            "pipeline_version": pipeline_version,
            "reprocess_generation": generation,
            "job_id": job_id,
            "status": new_status,
            "previous_job_id": str(current["router_job_id"] or ""),
            "previous_status": current_status,
            "idempotent": False,
            "reason": reason,
            "public_fallback_attempted": False,
        }

    @staticmethod
    def _derived_records(receipt: dict[str, Any], *, source_ref: str, source_digest: str, job_id: str) -> list[dict[str, Any]]:
        records: list[dict[str, Any]] = []
        worker_id = str(receipt.get("worker_id") or receipt.get("observer_id") or "distributed-ingest-worker")
        model = str(receipt.get("model") or receipt.get("model_name") or receipt.get("extractor") or worker_id)
        model_version = str(receipt.get("model_version") or receipt.get("version") or "")

        supplied = receipt.get("derived_records")
        if not isinstance(supplied, list):
            supplied = receipt.get("records") if isinstance(receipt.get("records"), list) else []
        for item in supplied:
            if not isinstance(item, dict):
                continue
            record = dict(item)
            record.setdefault("source_ref", source_ref)
            record.setdefault("source_digest", source_digest)
            record.setdefault("observer_id", worker_id)
            record.setdefault("model", model)
            if model_version:
                record.setdefault("model_version", model_version)
            provenance = dict(record.get("provenance") or {})
            provenance.setdefault("parent_source_ref", source_ref)
            provenance.setdefault("parent_source_digest", source_digest)
            provenance.setdefault("router_job_id", job_id)
            provenance.setdefault("worker_result_is_evidence_not_truth", True)
            record["provenance"] = provenance
            records.append(record)

        summary = str(receipt.get("summary") or "").strip()
        if summary:
            records.append({
                "kind": "library_summary",
                "modality": "text",
                "summary": summary,
                "source_ref": source_ref,
                "source_digest": source_digest,
                "observer_id": worker_id,
                "model": model,
                "model_version": model_version,
                "confidence": float(receipt.get("confidence") or 0.5),
                "provenance": {"router_job_id": job_id, "worker_result_is_evidence_not_truth": True},
            })
        for key, kind in (("subjects", "library_subject"), ("categories", "library_category"), ("topics", "library_topic")):
            values = receipt.get(key)
            if isinstance(values, (list, tuple)):
                for value in values:
                    label = str(value.get("label") if isinstance(value, dict) else value).strip()
                    if not label:
                        continue
                    record = dict(value) if isinstance(value, dict) else {}
                    record.update({
                        "kind": kind,
                        "label": label,
                        "source_ref": source_ref,
                        "source_digest": source_digest,
                        "observer_id": str(record.get("observer_id") or worker_id),
                        "model": str(record.get("model") or model),
                    })
                    record.setdefault("confidence", float(receipt.get("confidence") or 0.5))
                    provenance = dict(record.get("provenance") or {})
                    provenance.setdefault("router_job_id", job_id)
                    provenance.setdefault("worker_result_is_evidence_not_truth", True)
                    record["provenance"] = provenance
                    records.append(record)
        entities = receipt.get("entities")
        if isinstance(entities, (list, tuple)):
            for value in entities:
                record = dict(value) if isinstance(value, dict) else {"label": str(value)}
                label = str(record.get("label") or record.get("name") or "").strip()
                if not label:
                    continue
                record.setdefault("kind", "library_entity")
                record.setdefault("label", label)
                record.setdefault("source_ref", source_ref)
                record.setdefault("source_digest", source_digest)
                record.setdefault("observer_id", worker_id)
                record.setdefault("model", model)
                record.setdefault("confidence", float(receipt.get("confidence") or 0.5))
                provenance = dict(record.get("provenance") or {})
                provenance.setdefault("router_job_id", job_id)
                provenance.setdefault("worker_result_is_evidence_not_truth", True)
                record["provenance"] = provenance
                records.append(record)
        return records

    def _base_object_for_admission(
        self,
        source: dict[str, Any],
        *,
        source_ref: str,
        source_version: str,
    ) -> dict[str, Any]:
        modality = str(source.get("modality") or "binary")
        base_object = {
            "kind": "training_corpus_object",
            "modality": modality,
            "mime_type": str(source.get("mime_type") or "application/octet-stream"),
            "source_ref": source_ref,
            "storage_ref": str(source.get("canonical_ref") or source.get("storage_ref") or ""),
            "source_digest": source_version,
            "source_created_at_ms": int(source.get("mtime_ns") or 0) // 1_000_000,
            "metadata": {
                "corpus_source_id": int(source.get("source_id") or 0),
                "digest_kind": str(source.get("digest_kind") or "discovery-fingerprint"),
                "size_bytes": int(source.get("size_bytes") or 0),
                "training_corpus": True,
                "distributed_ingest": True,
                "worker_result_is_evidence_not_truth": True,
                "raw_source_preserved_by_reference": True,
            },
        }

        # The base-object manifest is immutable source identity. Reprocessing may
        # produce a new Router job, model run, or derived evidence set, but those
        # run-specific facts must never rewrite the original source manifest.
        base_object_id = str(source.get("base_object_id") or "").strip()
        archive = getattr(self.cell, "archive", None)
        manifests = getattr(archive, "manifests", None)
        if not base_object_id or manifests is None:
            return base_object

        manifest_path = Path(manifests) / (base_object_id.split(":", 1)[-1] + ".json")
        if not manifest_path.exists():
            raise ValueError("existing corpus base-object manifest is missing")
        try:
            existing = json.loads(manifest_path.read_text(encoding="utf-8"))
        except (OSError, UnicodeDecodeError, json.JSONDecodeError) as exc:
            raise ValueError("existing corpus base-object manifest is unreadable") from exc
        if not isinstance(existing, dict):
            raise ValueError("existing corpus base-object manifest is not an object")

        expected_identity = {
            "base_object_id": base_object_id,
            "source_ref": source_ref,
            "source_digest": source_version,
            "modality": modality,
        }
        for key, expected in expected_identity.items():
            if str(existing.get(key) or "") != str(expected):
                raise ValueError(f"existing corpus base-object manifest identity mismatch: {key}")
        if bool(existing.get("content_preserved")):
            raise ValueError("cannot reuse content-preserved corpus manifest without original bytes")

        return {
            "kind": "training_corpus_object",
            "modality": str(existing.get("modality") or modality),
            "mime_type": str(existing.get("mime_type") or base_object["mime_type"]),
            "source_ref": str(existing.get("source_ref") or source_ref),
            "storage_ref": str(existing.get("storage_ref") or base_object["storage_ref"]),
            "source_digest": str(existing.get("source_digest") or source_version),
            "created_at_ms": int(existing.get("created_at_ms") or 0),
            "metadata": dict(existing.get("metadata") or {}),
        }

    def _admit_done_job(self, ledger: sqlite3.Row, job: dict[str, Any]) -> dict[str, Any]:
        receipt = job.get("receipt") if isinstance(job.get("receipt"), dict) else {}
        if bool(receipt.get("memory_authority")):
            raise ValueError("distributed worker receipt attempted to claim memory authority")
        source_ref = str(ledger["source_ref"])
        source_version = str(ledger["source_version"])
        source = self.corpus.source(source_ref)
        if not source:
            raise ValueError("corpus source no longer exists")
        if self._source_version(source) != source_version:
            raise ValueError("corpus source version changed before receipt reconciliation")
        job_id = str(ledger["router_job_id"])
        derived = self._derived_records(receipt, source_ref=source_ref, source_digest=source_version, job_id=job_id)
        observer_outputs = [dict(x) for x in receipt.get("observer_outputs") or [] if isinstance(x, dict)]
        summary = str(receipt.get("summary") or f"Library-indexed {source.get('modality') or 'binary'} source {source_ref}")
        payload = {
            "base_object": self._base_object_for_admission(
                source,
                source_ref=source_ref,
                source_version=source_version,
            ),
            "summary": summary,
            "derived_records": derived,
            "observer_outputs": observer_outputs,
            "run_observers": False,
            "outcome_witnessed": False,
            "validation_passed": False,
            "memory_tier": "historical",
        }
        payload, storage_sanitized_nul_count = _storage_safe(payload)
        if storage_sanitized_nul_count:
            payload["derived_records"].append({
                "kind": "storage_sanitization",
                "label": "nul-to-u+fffd",
                "value": int(storage_sanitized_nul_count),
                "source_ref": source_ref,
                "source_digest": source_version,
                "observer_id": "wg-rnn-distributed-corpus",
                "confidence": 1.0,
                "provenance": {
                    "router_job_id": job_id,
                    "worker_result_is_evidence_not_truth": True,
                    "storage_boundary_only": True,
                },
            })
        result = self.cell.ingest(payload, agent_id="wg-rnn-distributed-corpus", thread_id="canonical-training-corpus")
        base = result.get("base_object") if isinstance(result.get("base_object"), dict) else {}
        memory = result.get("memory") if isinstance(result.get("memory"), dict) else {}
        update = memory.get("memory_update") if isinstance(memory.get("memory_update"), dict) else {}
        result_digest = _digest({
            "router_job_id": job_id,
            "worker_result_digest": str(receipt.get("result_digest") or ""),
            "base_object_id": base.get("base_object_id"),
            "memory_id": update.get("memory_id"),
            "state_digest": update.get("state_digest"),
        })
        self.corpus.mark_distributed_ingested(
            source_ref,
            content_digest=str(source.get("content_digest") or source_version),
            digest_kind=str(source.get("digest_kind") or "discovery-fingerprint"),
            base_object_id=str(base.get("base_object_id") or ""),
            memory_id=update.get("memory_id"),
            result_digest=result_digest,
        )
        return {"source_ref": source_ref, "job_id": job_id, "result_digest": result_digest}


    def import_media_analysis(
        self,
        *,
        source_ref: str,
        storage_ref: str,
        result_ref: str,
        pipeline_version: str = "media-analysis-import/v1",
        media_job_id: str = "",
    ) -> dict[str, Any]:
        """Admit an existing xavi.media-analysis.v1 artifact without re-running perception.

        The raw media is registered as an external corpus source and remains the base
        object. The analysis JSON contributes evidence only. Imported records are
        rebound to the canonical source identity, local coordinator paths are stripped,
        and all authority claims are forced false before entering the normal Memory gate.
        """
        source_ref = str(source_ref or "").strip()
        storage_ref = str(storage_ref or "").strip()
        result_ref = str(result_ref or "").strip()
        pipeline_version = str(pipeline_version or "media-analysis-import/v1").strip()[:256]
        media_job_id = str(media_job_id or "").strip()[:256]
        if not source_ref or not storage_ref or not result_ref:
            raise ValueError("source_ref, storage_ref, and result_ref are required")
        # Reuse the corpus path containment policy for both raw media and analysis result.
        result_path = self.corpus._allowed_path(result_ref)
        if result_path.stat().st_size > 64 * 1024 * 1024:
            raise ValueError("media analysis result exceeds 64 MiB import limit")
        try:
            analysis = json.loads(result_path.read_text(encoding="utf-8"))
        except (OSError, UnicodeDecodeError, json.JSONDecodeError) as exc:
            raise ValueError(f"invalid media analysis result: {type(exc).__name__}: {exc}") from exc
        if not isinstance(analysis, dict) or str(analysis.get("schema") or "") != "xavi.media-analysis.v1":
            raise ValueError("result_ref is not xavi.media-analysis.v1")
        records = analysis.get("training_records")
        if not isinstance(records, list) or not records:
            raise ValueError("media analysis contains no training_records")
        artifact = analysis.get("artifact") if isinstance(analysis.get("artifact"), dict) else {}
        digests = artifact.get("digests") if isinstance(artifact.get("digests"), dict) else {}
        raw_shake = str(digests.get("shake256_512") or digests.get("shake256-512") or "").strip()
        raw_sha = str(digests.get("sha256") or "").strip()
        if raw_shake:
            source_digest = raw_shake if raw_shake.startswith("shake256-512:") else "shake256-512:" + raw_shake
        elif raw_sha:
            source_digest = raw_sha if raw_sha.startswith("sha256:") else "sha256:" + raw_sha
        else:
            raise ValueError("media analysis artifact is missing a content digest")
        modality = str(analysis.get("media_kind") or "binary").strip().lower() or "binary"
        mime_type = str(artifact.get("mime") or "application/octet-stream").strip() or "application/octet-stream"
        analysis_digest = _digest(analysis)
        source = self.corpus.register_external(
            source_ref=source_ref,
            storage_ref=storage_ref,
            modality=modality,
            mime_type=mime_type,
            source_digest=source_digest,
            metadata={
                "media_analysis_import": True,
                "media_analysis_schema": "xavi.media-analysis.v1",
                "media_analysis_result_ref": result_ref,
                "media_analysis_result_digest": analysis_digest,
                "media_job_id": media_job_id,
            },
        )
        source_version = self._source_version(source)
        if not source_version:
            raise ValueError("registered media source has no source version")
        capability = self.capability_for(modality)
        synthetic_job_digest = _digest({
            "schema_version": "xavi-media-analysis-import/v1",
            "source_ref": source_ref,
            "source_version": source_version,
            "analysis_digest": analysis_digest,
            "pipeline_version": pipeline_version,
        })
        job_id = "media-import-" + hashlib.sha256(synthetic_job_digest.encode("utf-8")).hexdigest()[:32]
        with self._db() as db:
            existing = db.execute(
                "SELECT * FROM distributed_corpus_jobs WHERE source_ref=? AND source_version=? AND capability=?",
                (source_ref, source_version, capability),
            ).fetchone()
            if existing is not None:
                if str(existing["status"] or "") == "admitted":
                    return {
                        "schema_version": SCHEMA_VERSION,
                        "source_ref": source_ref,
                        "source_version": source_version,
                        "capability": capability,
                        "job_id": str(existing["router_job_id"] or job_id),
                        "status": "admitted",
                        "admitted": True,
                        "already_imported": True,
                        "result_digest": str(existing["result_digest"] or ""),
                        "public_fallback_attempted": False,
                    }
                if str(existing["router_job_id"] or "") not in {"", job_id}:
                    raise ValueError("source/version is already tracked by a different distributed job")
            now = _now_ms()
            db.execute(
                """
                INSERT INTO distributed_corpus_jobs(
                    source_ref,source_version,capability,router_job_id,status,result_digest,
                    dispatched_ms,reconciled_ms,last_error,pipeline_version,reprocess_generation
                ) VALUES(?,?,?,?, 'submitted','', ?,0,'',?,0)
                ON CONFLICT(source_ref,source_version,capability) DO UPDATE SET
                    router_job_id=excluded.router_job_id,status='submitted',result_digest='',
                    dispatched_ms=excluded.dispatched_ms,reconciled_ms=0,last_error='',
                    pipeline_version=excluded.pipeline_version
                """,
                (source_ref, source_version, capability, job_id, now, pipeline_version),
            )
            db.commit()
            ledger = db.execute(
                "SELECT * FROM distributed_corpus_jobs WHERE source_ref=? AND source_version=? AND capability=?",
                (source_ref, source_version, capability),
            ).fetchone()
        normalized: list[dict[str, Any]] = []
        for item in records:
            if not isinstance(item, dict):
                continue
            record = _strip_media_local_paths(dict(item))
            analyzer_digest = str(record.get("source_digest") or "").strip()
            record["source_ref"] = source_ref
            record["source_digest"] = source_version
            record["authority"] = False
            record["memory_authority"] = False
            record["truth_authority"] = False
            record["learning_authority"] = False
            record["graph_authority"] = False
            provenance = dict(record.get("provenance") or {})
            provenance["media_analysis_import"] = True
            provenance["media_analysis_result_digest"] = analysis_digest
            provenance["media_job_id"] = media_job_id
            provenance["worker_result_is_evidence_not_truth"] = True
            provenance["worker_result_is_evidence_not_memory_authority"] = True
            provenance["local_source_path_disclosed"] = False
            if analyzer_digest and analyzer_digest != source_version:
                provenance["media_analyzer_source_digest"] = analyzer_digest
            record["provenance"] = _strip_media_local_paths(provenance)
            normalized.append(record)
        if not normalized:
            raise ValueError("media analysis contains no usable training_records")
        receipt = {
            "schema_version": "xavi-media-analysis-import-receipt/v1",
            "worker_id": "xavi-media-analysis-import",
            "model": "xavi-media-analysis",
            "summary": f"Imported {len(normalized)} machine-derived media observations for {source_ref}",
            "derived_records": normalized,
            "result_digest": synthetic_job_digest,
            "memory_authority": False,
            "truth_authority": False,
            "learning_authority": False,
            "graph_authority": False,
            "worker_result_is_evidence_not_truth": True,
            "worker_result_is_evidence_not_memory_authority": True,
            "local_source_path_disclosed": False,
        }
        try:
            admitted = self._admit_done_job(ledger, {"job_id": job_id, "status": "done", "receipt": receipt})
        except Exception as exc:
            with self._db() as db:
                db.execute(
                    "UPDATE distributed_corpus_jobs SET last_error=? WHERE source_ref=? AND source_version=? AND capability=?",
                    (f"{type(exc).__name__}: {exc}"[:4000], source_ref, source_version, capability),
                )
                db.commit()
            raise
        result_digest = str(admitted.get("result_digest") or "")
        reconciled_ms = _now_ms()
        with self._db() as db:
            db.execute(
                """
                UPDATE distributed_corpus_jobs
                SET status='admitted',result_digest=?,reconciled_ms=?,last_error=''
                WHERE source_ref=? AND source_version=? AND capability=?
                """,
                (result_digest, reconciled_ms, source_ref, source_version, capability),
            )
            db.commit()
        return {
            "schema_version": SCHEMA_VERSION,
            "source_ref": source_ref,
            "source_version": source_version,
            "capability": capability,
            "job_id": job_id,
            "status": "admitted",
            "admitted": True,
            "already_imported": False,
            "imported_record_count": len(normalized),
            "result_digest": result_digest,
            "public_fallback_attempted": False,
        }


    def reconcile_job(self, job_id: str) -> dict[str, Any]:
        """Reconcile one exact router job without granting the worker Memory authority.

        This is the completion handshake for dedicated specialized observers. The
        caller supplies only a job id; Memory re-reads router state and admits only
        a completed evidence-only receipt through the canonical admission path.
        """
        job_id = str(job_id or "").strip()
        if not job_id:
            raise ValueError("router job_id is required")
        with self._db() as db:
            row = db.execute(
                "SELECT * FROM distributed_corpus_jobs WHERE router_job_id=?",
                (job_id,),
            ).fetchone()
        if row is None:
            return {
                "schema_version": SCHEMA_VERSION,
                "job_id": job_id,
                "status": "unknown",
                "admitted": False,
                "public_fallback_attempted": False,
            }
        ledger_status = str(row["status"] or "")
        if ledger_status == "admitted":
            return {
                "schema_version": SCHEMA_VERSION,
                "job_id": job_id,
                "status": "admitted",
                "admitted": True,
                "result_digest": str(row["result_digest"] or ""),
                "already_reconciled": True,
                "public_fallback_attempted": False,
            }
        if ledger_status not in {"submitted", "deferred-specialized"}:
            return {
                "schema_version": SCHEMA_VERSION,
                "job_id": job_id,
                "status": ledger_status or "unknown",
                "admitted": False,
                "public_fallback_attempted": False,
            }
        capability = str(row["capability"] or "")
        if ledger_status == "deferred-specialized" and capability not in _SPECIALIZED_CAPABILITIES:
            raise ValueError("only dedicated specialized capabilities may reconcile from deferred-specialized")

        job = self._request("GET", "/v1/ingest/jobs/" + quote(job_id, safe=""), None, None)
        router_status = str(job.get("status") or "")
        if router_status == "done":
            receipt = job.get("receipt") if isinstance(job.get("receipt"), dict) else {}
            if ledger_status == "deferred-specialized":
                if receipt.get("memory_authority") is not False:
                    raise ValueError("specialized receipt must explicitly deny memory authority")
                if receipt.get("truth_authority") is not False:
                    raise ValueError("specialized receipt must explicitly deny truth authority")
                if receipt.get("learning_authority") is not False:
                    raise ValueError("specialized receipt must explicitly deny learning authority")
                if receipt.get("graph_authority") is not False:
                    raise ValueError("specialized receipt must explicitly deny graph authority")
                if receipt.get("worker_result_is_evidence_not_memory_authority") is not True:
                    raise ValueError("specialized receipt is missing evidence-only Memory authority marker")
                if receipt.get("worker_result_is_evidence_not_truth") is not True:
                    raise ValueError("specialized receipt is missing evidence-only truth marker")
                if str(receipt.get("capability") or capability) != capability:
                    raise ValueError("specialized receipt capability does not match ledger")
                if str(receipt.get("source_ref") or row["source_ref"]) != str(row["source_ref"]):
                    raise ValueError("specialized receipt source_ref does not match ledger")
                if str(receipt.get("source_digest") or row["source_version"]) != str(row["source_version"]):
                    raise ValueError("specialized receipt source_digest does not match ledger")
            admitted_item = self._admit_done_job(row, job)
            result_digest = str(admitted_item["result_digest"])
            with self._db() as db:
                cur = db.execute(
                    "UPDATE distributed_corpus_jobs SET status='admitted',result_digest=?,reconciled_ms=?,last_error='' WHERE router_job_id=? AND status=?",
                    (result_digest, _now_ms(), job_id, ledger_status),
                )
                db.commit()
            return {
                "schema_version": SCHEMA_VERSION,
                "job_id": job_id,
                "status": "admitted",
                "admitted": True,
                "transitioned": bool(cur.rowcount),
                "result_digest": result_digest,
                "source_ref": str(admitted_item.get("source_ref") or ""),
                "public_fallback_attempted": False,
            }
        if router_status in {"dead", "cancelled"}:
            with self._db() as db:
                db.execute(
                    "UPDATE distributed_corpus_jobs SET status=?,reconciled_ms=?,last_error=? WHERE router_job_id=? AND status=?",
                    (router_status, _now_ms(), str(job.get("last_error") or router_status)[:1000], job_id, ledger_status),
                )
                db.commit()
            return {
                "schema_version": SCHEMA_VERSION,
                "job_id": job_id,
                "status": router_status,
                "admitted": False,
                "public_fallback_attempted": False,
            }
        return {
            "schema_version": SCHEMA_VERSION,
            "job_id": job_id,
            "status": router_status or "pending",
            "admitted": False,
            "public_fallback_attempted": False,
        }

    def reconcile(self, *, limit: int = 16) -> dict[str, Any]:
        """Reconcile ordinary and specialized jobs through the exact-job authority gate.

        Using reconcile_job() here is intentional: deferred specialized receipts must pass the
        same explicit memory/truth/learning/graph-authority denial checks as the worker callback.
        This also provides eventual recovery when a completion callback arrives while Memory is
        temporarily restarting.
        """
        admitted: list[dict[str, Any]] = []
        pending = 0
        errors: list[dict[str, str]] = []
        with self._db() as db:
            rows = db.execute(
                """
                SELECT router_job_id,status
                  FROM distributed_corpus_jobs
                 WHERE status='submitted'
                    OR (status='deferred-specialized' AND COALESCE(last_error,'')='')
                 ORDER BY CASE status WHEN 'submitted' THEN 0 ELSE 1 END,
                          CASE WHEN reconciled_ms=0 THEN 0 ELSE 1 END,
                          reconciled_ms,
                          dispatched_ms
                 LIMIT ?
                """,
                (max(1, min(int(limit), 1000)),),
            ).fetchall()
        for row in rows:
            job_id = str(row["router_job_id"] or "")
            ledger_status = str(row["status"] or "")
            if not job_id:
                errors.append({"job_id": "", "error": "tracked distributed row has no router_job_id"})
                continue
            try:
                result = self.reconcile_job(job_id)
                status = str(result.get("status") or "")
                if result.get("admitted") is True or status == "admitted":
                    admitted.append(result)
                elif status in {"dead", "cancelled"}:
                    pass
                else:
                    with self._db() as db:
                        db.execute(
                            "UPDATE distributed_corpus_jobs SET reconciled_ms=?,last_error='' WHERE router_job_id=? AND status=?",
                            (_now_ms(), job_id, ledger_status),
                        )
                        db.commit()
                    pending += 1
            except Exception as exc:
                error = f"{type(exc).__name__}: {exc}"[:1000]
                with self._db() as db:
                    db.execute(
                        "UPDATE distributed_corpus_jobs SET reconciled_ms=?,last_error=? WHERE router_job_id=? AND status=?",
                        (_now_ms(), error, job_id, ledger_status),
                    )
                    db.commit()
                errors.append({"job_id": job_id, "error": error})
        return {
            "schema_version": SCHEMA_VERSION,
            "admitted": admitted,
            "admitted_count": len(admitted),
            "pending": pending,
            "errors": errors,
            "public_fallback_attempted": False,
        }

    def cycle(self, *, dispatch_limit: int = 16, reconcile_limit: int = 16) -> dict[str, Any]:
        started = _now_ms()
        dispatch_result: dict[str, Any]
        reconcile_result: dict[str, Any]
        try:
            dispatch_result = self.dispatch(limit=dispatch_limit)
        except Exception as exc:
            dispatch_result = {"errors": [{"error": f"{type(exc).__name__}: {exc}"[:1000]}], "submitted_count": 0, "public_fallback_attempted": False}
        try:
            reconcile_result = self.reconcile(limit=reconcile_limit)
        except Exception as exc:
            reconcile_result = {"errors": [{"error": f"{type(exc).__name__}: {exc}"[:1000]}], "admitted_count": 0, "public_fallback_attempted": False}
        return {
            "schema_version": SCHEMA_VERSION,
            "offline_first": True,
            "router_url": self.router_url,
            "public_internet_required": False,
            "public_fallback_attempted": False,
            "started_ms": started,
            "finished_ms": _now_ms(),
            "dispatch": dispatch_result,
            "reconcile": reconcile_result,
        }

    def status(self) -> dict[str, Any]:
        with self._db() as db:
            counts = {str(row["status"]): int(row["n"]) for row in db.execute("SELECT status,COUNT(*) AS n FROM distributed_corpus_jobs GROUP BY status")}
        return {
            "schema_version": SCHEMA_VERSION,
            "offline_first": True,
            "router_url": self.router_url,
            "public_internet_required": False,
            "public_fallback": False,
            "counts": counts,
        }
