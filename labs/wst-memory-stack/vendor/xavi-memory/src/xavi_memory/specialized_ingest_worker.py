from __future__ import annotations

import argparse
import json
import os
import socket
import time
from pathlib import Path
from typing import Any, Callable, Iterable
from urllib.parse import quote

import httpx

from .ingest_worker import IngestWorker, SPECIALIZED_CAPABILITIES, _digest
from .internal_network import validate_internal_url


SCHEMA_VERSION = "xavi-memory-specialized-ingest-worker/v1"
DEFAULT_MEDIA_URL = "http://10.77.0.1:18120"
DEFAULT_SPECIALIZED_CAPABILITIES = ("image-describe", "audio-analyze", "video-analyze")
_PATH_KEYS = {"path", "source_path", "result_path", "local_path", "canonical_ref", "storage_ref"}


def _strip_local_paths(value: Any) -> Any:
    if isinstance(value, dict):
        return {str(key): _strip_local_paths(item) for key, item in value.items() if str(key).lower() not in _PATH_KEYS}
    if isinstance(value, list):
        return [_strip_local_paths(item) for item in value]
    if isinstance(value, tuple):
        return tuple(_strip_local_paths(item) for item in value)
    return value


class SpecializedIngestWorker(IngestWorker):
    """Evidence-only adapter from Router specialized jobs to Xavi Media Ingest.

    The worker preserves the Router lease/heartbeat/retry/complete protocol from
    IngestWorker. It verifies the immutable corpus source locally, submits only a
    contained relative path to the private media coordinator, and returns the
    coordinator's normalized training records as derived evidence. It has no
    memory, truth, graph, or learning authority.
    """

    def __init__(
        self,
        *,
        worker_id: str,
        capabilities: Iterable[str],
        source_roots: Iterable[str | Path],
        router_url: str,
        media_url: str = DEFAULT_MEDIA_URL,
        memory_url: str = "http://10.77.0.2:17650/v1/xavi-memory/cell",
        analysis_revision: str = "",
        request_fn: Callable[[str, str, dict[str, Any] | None, dict[str, Any] | None], dict[str, Any]] | None = None,
        media_request_fn: Callable[[str, str, dict[str, Any] | None], dict[str, Any]] | None = None,
        memory_request_fn: Callable[[str, dict[str, Any]], dict[str, Any]] | None = None,
        timeout_seconds: float = 10.0,
        lease_seconds: int = 3600,
        heartbeat_seconds: float | None = None,
        lease_limit: int = 1,
        min_priority: int = 0,
        max_priority: int = 100,
        router_placement_enabled: bool = True,
        vision_model: str = "qwen2.5vl:3b",
        vision_required_vram_mib: float = 3000.0,
        vision_timeout_seconds: float = 120.0,
        media_request_timeout_seconds: float = 15.0,
        media_job_timeout_seconds: float = 7200.0,
        media_poll_seconds: float = 2.0,
        reconcile_attempts: int = 8,
        reconcile_retry_seconds: float = 1.0,
    ) -> None:
        super().__init__(
            worker_id=worker_id,
            capabilities=capabilities,
            source_roots=source_roots,
            router_url=router_url,
            request_fn=request_fn,
            timeout_seconds=timeout_seconds,
            lease_seconds=lease_seconds,
            heartbeat_seconds=heartbeat_seconds,
            lease_limit=lease_limit,
            min_priority=min_priority,
            max_priority=max_priority,
            allow_specialized_capabilities=True,
        )
        non_specialized = set(self.capabilities) - SPECIALIZED_CAPABILITIES
        if non_specialized:
            raise ValueError(
                "specialized ingest worker may advertise only dedicated observer capabilities: "
                + ",".join(sorted(non_specialized))
            )
        self.media_url = validate_internal_url(media_url, name="xavi-memory specialized media URL")
        self.memory_url = validate_internal_url(memory_url, name="xavi-memory specialized Memory URL")
        self.analysis_revision = str(analysis_revision or "").strip()[:128]
        self._media_request_fn = media_request_fn
        self._memory_request_fn = memory_request_fn
        self.media_request_timeout_seconds = max(2.0, min(float(media_request_timeout_seconds), 120.0))
        self.media_job_timeout_seconds = max(30.0, min(float(media_job_timeout_seconds), 24 * 3600.0))
        self.media_poll_seconds = max(0.25, min(float(media_poll_seconds), 30.0))
        self.reconcile_attempts = max(1, min(int(reconcile_attempts), 64))
        self.reconcile_retry_seconds = max(0.1, min(float(reconcile_retry_seconds), 30.0))
        self.router_placement_enabled = bool(router_placement_enabled)
        self.vision_model = str(vision_model or "qwen2.5vl:3b").strip()[:128]
        self.vision_required_vram_mib = max(0.0, min(float(vision_required_vram_mib), 65536.0))
        self.vision_timeout_seconds = max(5.0, min(float(vision_timeout_seconds), 300.0))

    def _media_request(self, method: str, path: str, payload: dict[str, Any] | None = None) -> dict[str, Any]:
        if self._media_request_fn is not None:
            result = self._media_request_fn(method, path, payload)
            if not isinstance(result, dict):
                raise RuntimeError("specialized media transport returned non-object response")
            return result
        url = self.media_url.rstrip("/") + path
        with httpx.Client(timeout=self.media_request_timeout_seconds) as client:
            if method == "GET":
                response = client.get(url)
            elif method == "POST":
                response = client.post(url, json=payload or {})
            else:
                raise ValueError(f"unsupported media request method: {method}")
            response.raise_for_status()
            data = response.json()
        if not isinstance(data, dict):
            raise RuntimeError("specialized media API returned non-object response")
        return data

    def _reconcile_memory(self, job_id: str) -> dict[str, Any]:
        payload = {"job_id": str(job_id or "").strip()}
        if not payload["job_id"]:
            raise ValueError("router job_id is required for Memory reconciliation")
        last_error = ""
        for attempt in range(1, self.reconcile_attempts + 1):
            try:
                if self._memory_request_fn is not None:
                    result = self._memory_request_fn("/corpus/distributed/reconcile-job", payload)
                else:
                    url = self.memory_url.rstrip("/") + "/corpus/distributed/reconcile-job"
                    with httpx.Client(timeout=self.media_request_timeout_seconds) as client:
                        response = client.post(url, json=payload)
                        response.raise_for_status()
                        result = response.json()
                if not isinstance(result, dict):
                    raise RuntimeError("specialized Memory reconcile returned non-object response")
                if result.get("admitted") is True or str(result.get("status") or "") == "admitted":
                    return result
                last_error = "Memory reconcile did not admit completed Router job: " + json.dumps(result, sort_keys=True, default=str)[:1200]
            except Exception as exc:
                last_error = f"{type(exc).__name__}: {exc}"[:1500]
            if attempt < self.reconcile_attempts:
                time.sleep(self.reconcile_retry_seconds)
        return {
            "job_id": payload["job_id"],
            "status": "reconcile-pending",
            "admitted": False,
            "error": last_error,
            "attempts": self.reconcile_attempts,
            "memory_authority": False,
        }

    def process_job(self, job: dict[str, Any]) -> dict[str, Any]:
        result = super().process_job(job)
        if str(result.get("status") or "") != "done":
            return result
        job_id = str(result.get("job_id") or job.get("job_id") or "").strip()
        result["memory_reconcile"] = self._reconcile_memory(job_id)
        return result

    @staticmethod
    def _media_options(capability: str) -> dict[str, Any]:
        # Semantic image/video interpretation stays enabled; audio analysis is
        # primarily transcription and deterministic media metadata. Video frame
        # budgets are explicit so long-form media cannot silently expand into an
        # unbounded sequence of expensive VLM calls.
        options: dict[str, Any] = {"semantic": capability in {"image-describe", "video-analyze"}}
        if capability == "video-analyze":
            max_frames = max(1, min(int(os.getenv("XAVI_MEMORY_VIDEO_MAX_FRAMES", "120")), 120))
            semantic_frames = max(0, min(int(os.getenv("XAVI_MEMORY_VIDEO_SEMANTIC_FRAMES", "24")), 48))
            options.update({"max_frames": max_frames, "semantic_frames": semantic_frames})
        return options

    def _media_options_for_job(self, capability: str) -> dict[str, Any]:
        options = self._media_options(capability)
        if capability not in {"image-describe", "video-analyze"} or not self.router_placement_enabled:
            return options
        payload = {
            "capability": capability,
            "task_class": "vision",
            "prefer_gpu": True,
            "required_vram_mib": self.vision_required_vram_mib,
            "minimum_memory_gib": 4.0,
            "require_live": True,
            "observe_pressure": True,
            "limit": 4,
        }
        try:
            plan = self._request("POST", "/v1/placement/plan", payload, None)
            selected = plan.get("selected") if isinstance(plan.get("selected"), list) else []
            row = selected[0] if selected and isinstance(selected[0], dict) else None
            if not row:
                return options
            endpoint = str(row.get("service_endpoint") or row.get("service_host_endpoint") or "").strip()
            if not endpoint:
                return options
            endpoint = validate_internal_url(endpoint, name="xavi-memory Router-selected vision endpoint")
            options["vision_routes"] = [{
                "base_url": endpoint,
                "model": self.vision_model,
                "timeout_s": self.vision_timeout_seconds,
            }]
            options["router_placement"] = {
                "schema": str(plan.get("schema_version") or "xavi-router-placement-plan-v1"),
                "node_id": str(row.get("node_id") or ""),
                "service": str(row.get("service") or plan.get("service") or ""),
                "service_endpoint": endpoint,
                "router_score": row.get("router_score"),
                "pressure": row.get("router_pressure", row.get("pressure")),
                "service_inferred": bool(plan.get("service_inferred")),
                "service_inference_reason": str(plan.get("service_inference_reason") or ""),
                "model": self.vision_model,
                "authority": "routing-only",
            }
        except Exception:
            # Placement is an optimization. The media coordinator retains its
            # private static CPU route as a bounded fallback.
            return options
        return options

    def _analyze_media(
        self, capability: str, relative_path: str, *, idempotency_key: str
    ) -> tuple[str, dict[str, Any]]:
        rel = Path(relative_path)
        if rel.is_absolute() or ".." in rel.parts or not relative_path.strip():
            raise ValueError("specialized media job requires a contained relative_path")
        media_path = "training/" + rel.as_posix().lstrip("/")
        submitted = self._media_request(
            "POST",
            "/v1/jobs/path",
            {
                "path": media_path,
                "options": self._media_options_for_job(capability),
                "idempotency_key": str(idempotency_key or "").strip(),
            },
        )
        media_job_id = str(submitted.get("job_id") or "").strip()
        if not media_job_id:
            raise RuntimeError("specialized media API did not return job_id")
        deadline = time.monotonic() + self.media_job_timeout_seconds
        while True:
            state = self._media_request("GET", "/v1/jobs/" + quote(media_job_id, safe=""), None)
            status = str(state.get("status") or "").lower()
            if status == "done":
                result = self._media_request("GET", "/v1/jobs/" + quote(media_job_id, safe="") + "/result", None)
                return media_job_id, result
            if status == "failed":
                raise RuntimeError("specialized media analysis failed: " + str(state.get("error") or "unknown error")[:1500])
            if time.monotonic() >= deadline:
                raise TimeoutError(f"specialized media analysis timed out after {self.media_job_timeout_seconds:.0f}s")
            time.sleep(self.media_poll_seconds)

    def _media_idempotency_key(
        self, *, job_id: str, source_ref: str, source_digest: str, capability: str, router_attempt: int = 0
    ) -> str:
        basis: dict[str, Any] = {
            "schema_version": SCHEMA_VERSION,
            "router_job_id": str(job_id or ""),
            "router_attempt": max(0, int(router_attempt or 0)),
            "source_ref": str(source_ref or ""),
            "source_digest": str(source_digest or ""),
            "capability": str(capability or ""),
        }
        if self.analysis_revision:
            basis["analysis_revision"] = self.analysis_revision
        return _digest(basis)

    @staticmethod
    def _observed_hex(content_digest: str) -> str:
        value = str(content_digest or "")
        return value.split(":", 1)[1] if value.startswith("shake256-512:") else value

    @staticmethod
    def _record_confidence(records: list[dict[str, Any]]) -> float:
        values: list[float] = []
        for record in records:
            try:
                value = float(record.get("confidence"))
            except (TypeError, ValueError):
                continue
            if 0.0 <= value <= 1.0:
                values.append(value)
        return sum(values) / len(values) if values else 0.7

    def _build_receipt(self, job: dict[str, Any]) -> dict[str, Any]:
        payload, work = self._validate_job_shape(job)
        capability = str(job.get("capability") or "").strip().lower()
        if capability not in self.capabilities:
            raise ValueError(f"leased capability {capability!r} is not advertised by this worker")
        if capability not in SPECIALIZED_CAPABILITIES:
            raise ValueError(f"capability {capability!r} is not a specialized observer capability")
        source_ref = str(job.get("source_ref") or "").strip()
        source_digest = str(job.get("source_digest") or "").strip()
        if not source_ref or not source_digest:
            raise ValueError("leased specialized job requires immutable source_ref and source_digest")

        path = self._resolve_source_path(work)
        source_facts = self._verify_source(path, job, work)
        relative_path = str(work.get("relative_path") or "").strip()
        media_idempotency_key = self._media_idempotency_key(
            job_id=str(job.get("job_id") or ""),
            source_ref=source_ref,
            source_digest=source_digest,
            capability=capability,
            router_attempt=int(job.get("attempts") or 0),
        )
        media_job_id, media = self._analyze_media(
            capability, relative_path, idempotency_key=media_idempotency_key
        )
        if str(media.get("schema") or "") != "xavi.media-analysis.v1":
            raise RuntimeError("specialized media API returned unsupported analysis schema")

        artifact = media.get("artifact") if isinstance(media.get("artifact"), dict) else {}
        digests = artifact.get("digests") if isinstance(artifact.get("digests"), dict) else {}
        analyzer_content_digest = str(digests.get("shake256_512") or "").strip()
        observed_hex = self._observed_hex(source_facts["observed_content_digest"])
        if analyzer_content_digest and analyzer_content_digest != observed_hex:
            raise ValueError("specialized media analyzer observed a different source content digest")
        analyzer_bytes = int(digests.get("bytes") or 0)
        if analyzer_bytes and analyzer_bytes != int(source_facts["size_bytes"]):
            raise ValueError("specialized media analyzer observed a different source size")

        training_records = [item for item in (media.get("training_records") or []) if isinstance(item, dict)]
        if capability == "audio-analyze":
            incomplete_transcripts = []
            for item in training_records:
                if str(item.get("kind") or "") not in {"speech_transcript", "speech_transcript_chunk"}:
                    continue
                metadata = item.get("metadata") if isinstance(item.get("metadata"), dict) else {}
                if metadata.get("transcription_complete") is False:
                    incomplete_transcripts.append(item)
            if incomplete_transcripts:
                raise RuntimeError(
                    f"specialized media API returned incomplete audio transcription "
                    f"({len(incomplete_transcripts)} transcript record(s) explicitly incomplete)"
                )

        derived_records: list[dict[str, Any]] = []
        for item in training_records:
            if not isinstance(item, dict):
                continue
            record = dict(_strip_local_paths(item))
            previous_digest = str(record.get("source_digest") or "").strip()
            metadata = dict(_strip_local_paths(record.get("metadata") or {}))
            if previous_digest and previous_digest != source_digest:
                metadata.setdefault("analyzer_source_digest", previous_digest)
            metadata.setdefault("media_analysis_schema", str(media.get("schema") or ""))
            metadata.setdefault("media_job_id", media_job_id)
            record["metadata"] = metadata
            record["source_ref"] = source_ref
            record["source_digest"] = source_digest
            record["observer_id"] = self.worker_id
            record["authority"] = False
            record["memory_authority"] = False
            record["truth_authority"] = False
            record["learning_authority"] = False
            provenance = dict(_strip_local_paths(record.get("provenance") or {}))
            provenance.setdefault("media_job_id", media_job_id)
            provenance.setdefault("analyzer_content_digest", analyzer_content_digest or observed_hex)
            provenance.setdefault("worker_result_is_evidence_not_truth", True)
            provenance.setdefault("worker_result_is_evidence_not_memory_authority", True)
            record["provenance"] = provenance
            derived_records.append(record)

        media_kind = str(media.get("media_kind") or job.get("modality") or payload.get("modality") or "unknown")
        warnings_count = len([x for x in (media.get("warnings") or []) if str(x).strip()])
        provenance = _strip_local_paths(media.get("provenance") if isinstance(media.get("provenance"), dict) else {})
        summary = f"Specialized {capability} produced {len(derived_records)} evidence record(s) for {source_ref}."
        receipt: dict[str, Any] = {
            "schema_version": SCHEMA_VERSION,
            "worker_id": self.worker_id,
            "observer_id": self.worker_id,
            "observer_kind": "specialized_media_adapter",
            "capability": capability,
            "modality": media_kind,
            "source_ref": source_ref,
            "source_digest": source_digest,
            "source_content_digest": source_facts["observed_content_digest"],
            "source_size_bytes": source_facts["size_bytes"],
            "source_mtime_ns": source_facts["mtime_ns"],
            "model": "xavi-media-ingest",
            "model_version": str(media.get("schema") or "xavi.media-analysis.v1"),
            "media_job_id": media_job_id,
            "analysis_revision": self.analysis_revision,
            "derived_records": derived_records,
            "summary": summary,
            "subjects": [],
            "categories": [],
            "topics": [],
            "entities": [],
            "observer_outputs": [{
                "kind": "specialized_media_analysis",
                "schema": str(media.get("schema") or ""),
                "media_kind": media_kind,
                "training_record_count": len(derived_records),
                "analyzer_content_digest": analyzer_content_digest or observed_hex,
                "provenance": provenance,
                "warnings_count": warnings_count,
                "authority": False,
            }],
            "confidence": self._record_confidence(derived_records),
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

    @classmethod
    def from_env(cls) -> "SpecializedIngestWorker":
        worker_id = os.getenv("XAVI_MEMORY_SPECIALIZED_WORKER_ID", "").strip() or f"{socket.gethostname()}-xavi-memory-specialized"
        capabilities = [
            x.strip()
            for x in os.getenv("XAVI_MEMORY_SPECIALIZED_CAPABILITIES", ",".join(DEFAULT_SPECIALIZED_CAPABILITIES)).split(",")
            if x.strip()
        ]
        raw_roots = os.getenv(
            "XAVI_MEMORY_SPECIALIZED_SOURCE_ROOTS",
            os.getenv("XAVI_MEMORY_INGEST_SOURCE_ROOTS", "/training,/mnt/store/xavi-storage/wg-rnn/training"),
        )
        roots = [x.strip() for x in raw_roots.split(",") if x.strip()]
        return cls(
            worker_id=worker_id,
            capabilities=capabilities,
            source_roots=roots,
            router_url=os.getenv("XAVI_MEMORY_ROUTER_URL", "http://xavi-router.xavi.local:8780"),
            media_url=os.getenv("XAVI_MEMORY_MEDIA_URL", DEFAULT_MEDIA_URL),
            analysis_revision=os.getenv("XAVI_MEMORY_SPECIALIZED_ANALYSIS_REVISION", ""),
            memory_url=os.getenv("XAVI_MEMORY_SPECIALIZED_MEMORY_URL", "http://10.77.0.2:17650/v1/xavi-memory/cell"),
            timeout_seconds=float(os.getenv("XAVI_MEMORY_INGEST_TIMEOUT_SECONDS", "10")),
            lease_seconds=int(os.getenv("XAVI_MEMORY_SPECIALIZED_LEASE_SECONDS", "3600")),
            heartbeat_seconds=float(
                os.getenv("XAVI_MEMORY_SPECIALIZED_HEARTBEAT_SECONDS", os.getenv("XAVI_MEMORY_INGEST_HEARTBEAT_SECONDS", "0")) or 0
            ) or None,
            lease_limit=int(os.getenv("XAVI_MEMORY_SPECIALIZED_LEASE_LIMIT", "1")),
            min_priority=int(os.getenv("XAVI_MEMORY_SPECIALIZED_MIN_PRIORITY", "0")),
            max_priority=int(os.getenv("XAVI_MEMORY_SPECIALIZED_MAX_PRIORITY", "100")),
            router_placement_enabled=os.getenv("XAVI_MEMORY_ROUTER_PLACEMENT_ENABLED", "1").strip().lower() not in {"0", "false", "no", "off"},
            vision_model=os.getenv("XAVI_MEMORY_VISION_MODEL", "qwen2.5vl:3b"),
            vision_required_vram_mib=float(os.getenv("XAVI_MEMORY_VISION_REQUIRED_VRAM_MIB", "3000")),
            vision_timeout_seconds=float(os.getenv("XAVI_MEMORY_VISION_TIMEOUT_SECONDS", "120")),
            media_request_timeout_seconds=float(os.getenv("XAVI_MEMORY_MEDIA_REQUEST_TIMEOUT_SECONDS", "15")),
            media_job_timeout_seconds=float(os.getenv("XAVI_MEMORY_SPECIALIZED_MEDIA_TIMEOUT_SECONDS", os.getenv("XAVI_MEMORY_MEDIA_JOB_TIMEOUT_SECONDS", "7200"))),
            media_poll_seconds=float(os.getenv("XAVI_MEMORY_SPECIALIZED_MEDIA_POLL_SECONDS", os.getenv("XAVI_MEMORY_MEDIA_POLL_SECONDS", "2"))),
            reconcile_attempts=int(os.getenv("XAVI_MEMORY_SPECIALIZED_RECONCILE_ATTEMPTS", "8")),
            reconcile_retry_seconds=float(os.getenv("XAVI_MEMORY_SPECIALIZED_RECONCILE_RETRY_SECONDS", "1")),
        )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Xavi Memory private-LAN specialized media ingest worker")
    parser.add_argument("--once", action="store_true", help="Lease/process one specialized job and exit")
    parser.add_argument("--poll-seconds", type=float, default=float(os.getenv("XAVI_MEMORY_INGEST_POLL_SECONDS", "2")))
    args = parser.parse_args(argv)
    worker = SpecializedIngestWorker.from_env()
    if args.once:
        print(json.dumps(worker.run_once(), sort_keys=True, default=str))
        return 0
    worker.run_forever(poll_seconds=args.poll_seconds)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
