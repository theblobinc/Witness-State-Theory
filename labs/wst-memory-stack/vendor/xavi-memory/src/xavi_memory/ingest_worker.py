from __future__ import annotations

import argparse
import hashlib
import json
import os
import socket
import threading
import time
from pathlib import Path
from typing import Any, Callable, Iterable
from urllib.parse import quote, unquote, urlparse

from .content_extract import EXTRACT_SCHEMA_VERSION, SourceUnit, extract_source_units
from .distributed_corpus import RouterTransport
from .internal_network import validate_internal_url


SCHEMA_VERSION = "xavi-memory-ingest-worker/v1"
DEFAULT_ROUTER_URL = "http://10.77.0.1:18780"
DEFAULT_CAPABILITIES = ("text-index", "document-extract", "archive-extract")
DETERMINISTIC_CAPABILITIES = {
    "text-index",
    "document-extract",
    "archive-extract",
    "data-index",
    "code-index",
    "binary-index",
}
SPECIALIZED_CAPABILITIES = {
    "image-describe",
    "audio-analyze",
    "video-analyze",
    "cad-analyze",
}


def _canonical(value: Any) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str).encode("utf-8")


def _digest(value: Any) -> str:
    return "shake256-512:" + hashlib.shake_256(_canonical(value)).hexdigest(64)


def _file_digest(path: Path) -> str:
    h = hashlib.shake_256()
    with path.open("rb") as handle:
        while True:
            block = handle.read(1024 * 1024)
            if not block:
                break
            h.update(block)
    return "shake256-512:" + h.hexdigest(64)


def _normalise_capabilities(values: Iterable[str]) -> tuple[str, ...]:
    return tuple(sorted({str(value).strip().lower() for value in values if str(value).strip()}))


def _normalise_roots(values: Iterable[str | Path]) -> tuple[Path, ...]:
    roots: list[Path] = []
    seen: set[str] = set()
    for value in values:
        text = str(value or "").strip()
        if not text:
            continue
        root = Path(text).expanduser().resolve()
        key = str(root)
        if key in seen:
            continue
        seen.add(key)
        roots.append(root)
    if not roots:
        raise ValueError("at least one ingest source root is required")
    return tuple(roots)


def _path_from_ref(value: str) -> Path | None:
    text = str(value or "").strip()
    if not text:
        return None
    if text.startswith("file://"):
        parsed = urlparse(text)
        if parsed.scheme != "file" or parsed.netloc not in {"", "localhost"}:
            return None
        return Path(unquote(parsed.path))
    path = Path(text)
    return path if path.is_absolute() else None


class IngestWorker:
    """Capability-scoped distributed corpus extraction worker.

    This process has no memory, truth, graph, or learning authority. It reads one
    preserved corpus source, produces deterministic source-unit evidence, and
    returns the receipt to the private router. Xavi Memory alone reconciles the
    receipt through its canonical meta-ingest and witness-gated admission path.
    """

    def __init__(
        self,
        *,
        worker_id: str,
        capabilities: Iterable[str],
        source_roots: Iterable[str | Path],
        router_url: str = DEFAULT_ROUTER_URL,
        request_fn: Callable[[str, str, dict[str, Any] | None, dict[str, Any] | None], dict[str, Any]] | None = None,
        timeout_seconds: float = 10.0,
        lease_seconds: int = 300,
        heartbeat_seconds: float | None = None,
        lease_limit: int = 1,
        min_priority: int = 0,
        max_priority: int = 100,
        max_chars: int = 24000,
        max_units: int = 128,
        max_member_bytes: int = 64 * 1024 * 1024,
        allow_specialized_capabilities: bool = False,
    ) -> None:
        self.worker_id = str(worker_id or "").strip()
        if not self.worker_id:
            raise ValueError("worker_id is required")
        self.capabilities = _normalise_capabilities(capabilities)
        if not self.capabilities:
            raise ValueError("at least one worker capability is required")
        unknown = set(self.capabilities) - DETERMINISTIC_CAPABILITIES - SPECIALIZED_CAPABILITIES
        if unknown:
            raise ValueError("unknown ingest capabilities: " + ",".join(sorted(unknown)))
        unsupported = set(self.capabilities) & SPECIALIZED_CAPABILITIES
        if unsupported and not allow_specialized_capabilities:
            raise ValueError(
                "specialized observer capabilities require dedicated adapters and cannot be advertised by the deterministic worker: "
                + ",".join(sorted(unsupported))
            )
        self.source_roots = _normalise_roots(source_roots)
        self.router_url = validate_internal_url(router_url, name="xavi-memory ingest worker router URL")
        self._transport = RouterTransport(self.router_url, timeout_seconds=timeout_seconds)
        self._request_fn = request_fn
        self.lease_seconds = max(15, min(int(lease_seconds), 3600))
        default_heartbeat = max(5.0, min(float(self.lease_seconds) / 3.0, 120.0))
        self.heartbeat_seconds = max(2.0, min(float(heartbeat_seconds or default_heartbeat), max(2.0, self.lease_seconds / 2.0)))
        self.lease_limit = max(1, min(int(lease_limit), 64))
        try:
            self.min_priority = int(min_priority)
        except (TypeError, ValueError) as exc:
            raise ValueError("min_priority must be an integer between 0 and 100") from exc
        if self.min_priority < 0 or self.min_priority > 100:
            raise ValueError("min_priority must be between 0 and 100")
        try:
            self.max_priority = int(max_priority)
        except (TypeError, ValueError) as exc:
            raise ValueError("max_priority must be an integer between 0 and 100") from exc
        if self.max_priority < 0 or self.max_priority > 100:
            raise ValueError("max_priority must be between 0 and 100")
        if self.max_priority < self.min_priority:
            raise ValueError("max_priority must be greater than or equal to min_priority")
        self.max_chars = max(1000, int(max_chars))
        self.max_units = max(1, min(int(max_units), 4096))
        self.max_member_bytes = max(1024, int(max_member_bytes))

    def _request(
        self,
        method: str,
        path: str,
        payload: dict[str, Any] | None = None,
        query: dict[str, Any] | None = None,
    ) -> dict[str, Any]:
        if self._request_fn is not None:
            result = self._request_fn(method, path, payload, query)
            if not isinstance(result, dict):
                raise RuntimeError("ingest worker transport returned non-object response")
            return result
        return self._transport.request(method, path, payload, query)

    def _inside_root(self, path: Path) -> bool:
        resolved = path.expanduser().resolve()
        return any(resolved == root or resolved.is_relative_to(root) for root in self.source_roots)

    def _resolve_source_path(self, work: dict[str, Any]) -> Path:
        candidates: list[Path] = []
        for key in ("canonical_ref", "storage_ref"):
            candidate = _path_from_ref(str(work.get(key) or ""))
            if candidate is not None:
                candidates.append(candidate)
        relative = str(work.get("relative_path") or "").strip()
        if relative:
            rel = Path(relative)
            if rel.is_absolute() or ".." in rel.parts:
                raise ValueError("relative_path must be a contained relative path")
            candidates.extend(root / rel for root in self.source_roots)
        for candidate in candidates:
            resolved = candidate.expanduser().resolve()
            if not self._inside_root(resolved):
                continue
            if resolved.is_file():
                return resolved
        raise FileNotFoundError("source is not an existing file inside configured ingest roots")

    @staticmethod
    def _validate_job_shape(job: dict[str, Any]) -> tuple[dict[str, Any], dict[str, Any]]:
        payload = job.get("payload") if isinstance(job.get("payload"), dict) else {}
        work = payload.get("work") if isinstance(payload.get("work"), dict) else {}
        job_id = str(job.get("job_id") or "").strip()
        if not job_id:
            raise ValueError("leased job is missing job_id")
        for key in ("source_ref", "source_digest", "capability", "modality"):
            outer = str(job.get(key) or "")
            inner = str(payload.get(key) or "")
            if inner and outer != inner:
                raise ValueError(f"router job {key} does not match immutable payload")
        if work.get("raw_source_is_read_only_evidence") is not True:
            raise ValueError("worker requires raw_source_is_read_only_evidence=true")
        if work.get("memory_authority") is not False:
            raise ValueError("worker payload must explicitly deny memory authority")
        if job.get("worker_result_is_evidence_not_memory_authority") is not True:
            raise ValueError("router did not mark worker result as evidence-only")
        return payload, work

    def _verify_source(self, path: Path, job: dict[str, Any], work: dict[str, Any]) -> dict[str, Any]:
        stat = path.stat()
        expected_size = int(work.get("size_bytes") or 0)
        if expected_size > 0 and int(stat.st_size) != expected_size:
            raise ValueError(f"source size changed: expected {expected_size}, observed {stat.st_size}")
        expected_mtime_ns = int(work.get("mtime_ns") or 0)
        if expected_mtime_ns > 0 and int(stat.st_mtime_ns) != expected_mtime_ns:
            raise ValueError("source mtime changed before worker extraction")
        source_digest = str(job.get("source_digest") or "")
        discovery_fingerprint = str(work.get("discovery_fingerprint") or "")
        if discovery_fingerprint and not str(work.get("content_digest") or "") and source_digest != discovery_fingerprint:
            raise ValueError("job source digest no longer matches discovery fingerprint")
        observed_content_digest = _file_digest(path)
        digest_kind = str(work.get("digest_kind") or "").strip().lower()
        expected_content_digest = str(work.get("content_digest") or "").strip()
        # Discovery/reference fingerprints bind metadata identity, not full file bytes.
        # Older repair payloads could mirror that fingerprint into content_digest; do
        # not reinterpret it as a cryptographic file digest. Size+mtime and the
        # immutable discovery_fingerprint/source_digest equality above remain binding.
        if digest_kind in {"discovery-fingerprint", "reference-metadata-fingerprint"}:
            expected_content_digest = ""
        if expected_content_digest and observed_content_digest != expected_content_digest:
            raise ValueError("source content digest changed before worker extraction")
        return {
            "size_bytes": int(stat.st_size),
            "mtime_ns": int(stat.st_mtime_ns),
            "observed_content_digest": observed_content_digest,
        }

    def _build_receipt(self, job: dict[str, Any]) -> dict[str, Any]:
        payload, work = self._validate_job_shape(job)
        capability = str(job.get("capability") or "").strip().lower()
        if capability not in self.capabilities:
            raise ValueError(f"leased capability {capability!r} is not advertised by this worker")
        if capability not in DETERMINISTIC_CAPABILITIES:
            raise ValueError(f"capability {capability!r} requires a specialized observer worker")
        source_ref = str(job.get("source_ref") or "").strip()
        source_digest = str(job.get("source_digest") or "").strip()
        if not source_ref or not source_digest:
            raise ValueError("leased job requires immutable source_ref and source_digest")
        path = self._resolve_source_path(work)
        source_facts = self._verify_source(path, job, work)
        extraction = extract_source_units(
            path,
            source_ref=source_ref,
            source_digest=source_digest,
            max_chars=self.max_chars,
            max_units=self.max_units,
            max_member_bytes=self.max_member_bytes,
        )
        manifest = extraction.get("manifest") if isinstance(extraction.get("manifest"), dict) else {}
        units_raw = extraction.get("units") if isinstance(extraction.get("units"), list) else []
        if manifest.get("extractor_error"):
            raise RuntimeError(str(manifest.get("extractor_error")))
        derived_records: list[dict[str, Any]] = []
        source_units: list[dict[str, Any]] = []
        for item in units_raw:
            if not isinstance(item, dict):
                continue
            unit = SourceUnit(
                unit_ref=str(item.get("unit_ref") or ""),
                unit_kind=str(item.get("unit_kind") or "source-unit"),
                modality=str(item.get("modality") or "unknown"),
                sequence_index=max(1, int(item.get("sequence_index") or 1)),
                locator=dict(item.get("locator") or {}),
                text=str(item.get("text") or ""),
                metadata=dict(item.get("metadata") or {}),
                content_digest=str(item.get("content_digest") or ""),
            )
            source_units.append(unit.as_dict())
            derived_records.append(
                unit.as_meta_record(
                    parent_source_ref=source_ref,
                    parent_source_digest=source_digest,
                    observer_id=self.worker_id,
                )
            )
        extractor = str(manifest.get("extractor") or "reference")
        summary = f"Deterministically extracted {len(source_units)} source unit(s) from {source_ref} using {extractor}."
        receipt: dict[str, Any] = {
            "schema_version": SCHEMA_VERSION,
            "worker_id": self.worker_id,
            "observer_id": self.worker_id,
            "observer_kind": "deterministic_extractor",
            "capability": capability,
            "modality": str(job.get("modality") or payload.get("modality") or "unknown"),
            "source_ref": source_ref,
            "source_digest": source_digest,
            "source_content_digest": source_facts["observed_content_digest"],
            "source_size_bytes": source_facts["size_bytes"],
            "source_mtime_ns": source_facts["mtime_ns"],
            "extractor": extractor,
            "extract_schema_version": EXTRACT_SCHEMA_VERSION,
            "extract_manifest": manifest,
            "source_units": source_units,
            "derived_records": derived_records,
            "summary": summary,
            "subjects": [],
            "categories": [],
            "topics": [],
            "entities": [],
            "observer_outputs": [],
            "confidence": 1.0,
            "raw_source_is_read_only_evidence": True,
            "raw_source_preserved_by_reference": True,
            "worker_result_is_evidence_not_truth": True,
            "worker_result_is_evidence_not_memory_authority": True,
            "memory_authority": False,
            "truth_authority": False,
            "learning_authority": False,
            "graph_authority": False,
            "local_source_path_disclosed": False,
        }
        receipt["result_digest"] = _digest(receipt)
        return receipt

    def _heartbeat_loop(self, job_id: str, stop: threading.Event, errors: list[str]) -> None:
        # A transient Router restart must not poison a long-running extraction.
        # Keep trying heartbeats; a later success proves the lease was renewed and
        # clears the outstanding transport error. Completion remains the final
        # authority on whether this worker still owns the lease.
        while not stop.wait(self.heartbeat_seconds):
            try:
                self._request(
                    "POST",
                    f"/v1/ingest/jobs/{quote(job_id, safe='')}/heartbeat",
                    {"worker_id": self.worker_id, "lease_seconds": self.lease_seconds},
                    None,
                )
            except Exception as exc:
                errors[:] = [f"{type(exc).__name__}: {exc}"[:1000]]
                continue
            errors.clear()

    def _confirm_completion(self, job_id: str, receipt: dict[str, Any]) -> dict[str, Any]:
        """Resolve an ambiguous /complete response without mutating Router state.

        A client timeout does not prove the Router failed to commit the receipt.  The
        confirmation GET is deliberately read-only; if it cannot prove the same
        receipt is already done, the worker leaves the lease alone so normal lease
        expiry/retry semantics can recover it instead of incorrectly calling /fail.
        """
        expected_digest = str(receipt.get("result_digest") or "")
        try:
            remote = self._request(
                "GET",
                f"/v1/ingest/jobs/{quote(job_id, safe='')}",
                None,
                None,
            )
        except Exception as exc:
            return {
                "confirmed": False,
                "status": "unknown",
                "confirmation_error": f"{type(exc).__name__}: {exc}"[:1000],
            }
        status = str(remote.get("status") or "")
        remote_receipt = remote.get("receipt") if isinstance(remote.get("receipt"), dict) else {}
        observed_digest = str(remote_receipt.get("result_digest") or "")
        if status == "done":
            if expected_digest and observed_digest == expected_digest:
                return {"confirmed": True, "status": "done", "result_digest": observed_digest}
            return {
                "confirmed": False,
                "status": "done",
                "receipt_conflict": True,
                "expected_result_digest": expected_digest,
                "observed_result_digest": observed_digest,
            }
        return {
            "confirmed": False,
            "status": status or "unknown",
            "lease_owner": str(remote.get("lease_owner") or ""),
        }

    def process_job(self, job: dict[str, Any]) -> dict[str, Any]:
        job_id = str(job.get("job_id") or "").strip()
        if not job_id:
            raise ValueError("leased job is missing job_id")
        stop = threading.Event()
        heartbeat_errors: list[str] = []
        heartbeat = threading.Thread(target=self._heartbeat_loop, args=(job_id, stop, heartbeat_errors), daemon=True)
        heartbeat.start()
        try:
            try:
                self._request(
                    "POST",
                    f"/v1/ingest/jobs/{quote(job_id, safe='')}/heartbeat",
                    {"worker_id": self.worker_id, "lease_seconds": self.lease_seconds},
                    None,
                )
                receipt = self._build_receipt(job)
                # Do not convert a transient heartbeat transport failure into a
                # worker failure. The subsequent /complete call atomically proves
                # lease ownership; ambiguous completion is handled read-only below.
            except Exception as exc:
                error = f"{type(exc).__name__}: {exc}"[:2000]
                try:
                    failed = self._request(
                        "POST",
                        f"/v1/ingest/jobs/{quote(job_id, safe='')}/fail",
                        {"worker_id": self.worker_id, "error": error, "retry": True},
                        None,
                    )
                except Exception as fail_exc:
                    failed = {"error": f"{type(fail_exc).__name__}: {fail_exc}"[:1000]}
                return {"job_id": job_id, "status": "failed", "error": error, "router_result": failed}

            try:
                result = self._request(
                    "POST",
                    f"/v1/ingest/jobs/{quote(job_id, safe='')}/complete",
                    {"worker_id": self.worker_id, "receipt": receipt},
                    None,
                )
            except Exception as exc:
                error = f"{type(exc).__name__}: {exc}"[:2000]
                confirmation = self._confirm_completion(job_id, receipt)
                if confirmation.get("confirmed") is True:
                    return {
                        "job_id": job_id,
                        "status": "done",
                        "receipt": receipt,
                        "completion_confirmed_after_error": True,
                        "completion_error": error,
                        "completion_confirmation": confirmation,
                    }
                return {
                    "job_id": job_id,
                    "status": "completion_ambiguous",
                    "receipt": receipt,
                    "error": error,
                    "completion_confirmation": confirmation,
                    "router_state_mutated_after_ambiguous_completion": False,
                }

            remote_receipt = result.get("receipt") if isinstance(result.get("receipt"), dict) else {}
            expected_digest = str(receipt.get("result_digest") or "")
            observed_digest = str(remote_receipt.get("result_digest") or "")
            if str(result.get("status") or "") == "done" and observed_digest and expected_digest != observed_digest:
                return {
                    "job_id": job_id,
                    "status": "completion_conflict",
                    "receipt": receipt,
                    "expected_result_digest": expected_digest,
                    "observed_result_digest": observed_digest,
                    "router_state_mutated_after_completion_conflict": False,
                }
            return {"job_id": job_id, "status": "done", "receipt": receipt, "router_result": result}
        finally:
            stop.set()
            heartbeat.join(timeout=max(0.2, min(self.heartbeat_seconds, 2.0)))

    def lease_once(self) -> dict[str, Any]:
        return self._request(
            "POST",
            "/v1/ingest/lease",
            {
                "worker_id": self.worker_id,
                "capabilities": list(self.capabilities),
                "limit": self.lease_limit,
                "lease_seconds": self.lease_seconds,
                "min_priority": self.min_priority,
                "max_priority": self.max_priority,
            },
            None,
        )

    def run_once(self) -> dict[str, Any]:
        leased = self.lease_once()
        jobs = leased.get("leased") if isinstance(leased.get("leased"), list) else []
        results = [self.process_job(job) for job in jobs if isinstance(job, dict)]
        return {
            "schema_version": SCHEMA_VERSION,
            "worker_id": self.worker_id,
            "router_url": self.router_url,
            "capabilities": list(self.capabilities),
            "source_roots": [str(root) for root in self.source_roots],
            "leased_count": len(jobs),
            "processed_count": len(results),
            "results": results,
            "memory_authority": False,
            "public_internet_required": False,
            "public_fallback_attempted": False,
        }

    def run_forever(self, *, poll_seconds: float = 2.0) -> None:
        delay = max(0.2, min(float(poll_seconds), 60.0))
        while True:
            try:
                result = self.run_once()
                if int(result.get("leased_count") or 0) == 0:
                    time.sleep(delay)
            except KeyboardInterrupt:
                return
            except Exception:
                time.sleep(delay)

    @classmethod
    def from_env(cls) -> "IngestWorker":
        worker_id = os.getenv("XAVI_MEMORY_INGEST_WORKER_ID", "").strip() or f"{socket.gethostname()}-xavi-memory-ingest"
        capabilities = [x.strip() for x in os.getenv("XAVI_MEMORY_INGEST_CAPABILITIES", ",".join(DEFAULT_CAPABILITIES)).split(",") if x.strip()]
        raw_roots = os.getenv("XAVI_MEMORY_INGEST_SOURCE_ROOTS", "/training,/mnt/store/xavi-storage/wg-rnn/training")
        roots = [x.strip() for x in raw_roots.split(",") if x.strip()]
        return cls(
            worker_id=worker_id,
            capabilities=capabilities,
            source_roots=roots,
            router_url=os.getenv("XAVI_MEMORY_ROUTER_URL", DEFAULT_ROUTER_URL),
            timeout_seconds=float(os.getenv("XAVI_MEMORY_INGEST_TIMEOUT_SECONDS", "10")),
            lease_seconds=int(os.getenv("XAVI_MEMORY_INGEST_LEASE_SECONDS", "300")),
            heartbeat_seconds=float(os.getenv("XAVI_MEMORY_INGEST_HEARTBEAT_SECONDS", "0") or 0) or None,
            lease_limit=int(os.getenv("XAVI_MEMORY_INGEST_LEASE_LIMIT", "1")),
            min_priority=int(os.getenv("XAVI_MEMORY_INGEST_MIN_PRIORITY", "0")),
            max_chars=int(os.getenv("XAVI_MEMORY_INGEST_MAX_CHARS", "24000")),
            max_units=int(os.getenv("XAVI_MEMORY_INGEST_MAX_UNITS", "128")),
            max_member_bytes=int(os.getenv("XAVI_MEMORY_INGEST_MAX_MEMBER_BYTES", str(64 * 1024 * 1024))),
        )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Xavi Memory private-LAN distributed corpus ingest worker")
    parser.add_argument("--once", action="store_true", help="Lease/process one batch and exit")
    parser.add_argument("--poll-seconds", type=float, default=float(os.getenv("XAVI_MEMORY_INGEST_POLL_SECONDS", "2")))
    args = parser.parse_args(argv)
    worker = IngestWorker.from_env()
    if args.once:
        print(json.dumps(worker.run_once(), sort_keys=True, ensure_ascii=False))
        return 0
    worker.run_forever(poll_seconds=args.poll_seconds)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
