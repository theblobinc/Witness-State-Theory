from __future__ import annotations

import hashlib
import time
from pathlib import Path

import pytest

from xavi_memory.ingest_worker import IngestWorker


def _file_digest(path: Path) -> str:
    return "shake256-512:" + hashlib.shake_256(path.read_bytes()).hexdigest(64)


class FakeRouter:
    def __init__(self, job: dict | None = None) -> None:
        self.job = job
        self.calls: list[tuple[str, str, dict | None, dict | None]] = []
        self.completed: dict | None = None
        self.failed: dict | None = None

    def request(self, method: str, path: str, payload: dict | None, query: dict | None) -> dict:
        self.calls.append((method, path, payload, query))
        if path == "/v1/ingest/lease":
            jobs = [self.job] if self.job is not None else []
            return {"leased": jobs, "count": len(jobs)}
        if path.endswith("/heartbeat"):
            return {"status": "leased", "lease_owner": payload["worker_id"]}
        if path.endswith("/complete"):
            self.completed = payload
            return {"status": "done", "receipt": payload["receipt"]}
        if path.endswith("/fail"):
            self.failed = payload
            return {"status": "queued", "last_error": payload["error"]}
        raise AssertionError(f"unexpected router path: {path}")


def _job(path: Path, *, capability: str = "document-extract", source_digest: str = "") -> dict:
    stat = path.stat()
    content_digest = _file_digest(path)
    source_digest = source_digest or content_digest
    payload = {
        "source_ref": "xavi-training://books/example.txt",
        "source_digest": source_digest,
        "unit_ref": "",
        "capability": capability,
        "modality": "document",
        "stage": "library-index",
        "pipeline_version": "library-index/v1",
        "work": {
            "relative_path": "books/example.txt",
            "canonical_ref": str(path),
            "storage_ref": "/training/books/example.txt",
            "mime_type": "text/plain",
            "size_bytes": stat.st_size,
            "mtime_ns": stat.st_mtime_ns,
            "content_digest": content_digest,
            "digest_kind": "shake256-512",
            "discovery_fingerprint": "",
            "raw_source_is_read_only_evidence": True,
            "return_summary_topics_entities_and_source_units": True,
            "memory_authority": False,
        },
    }
    return {
        "job_id": "ingest_test_1",
        "source_ref": payload["source_ref"],
        "source_digest": payload["source_digest"],
        "unit_ref": "",
        "capability": capability,
        "modality": "document",
        "status": "leased",
        "lease_owner": "worker-test",
        "payload": payload,
        "worker_result_is_evidence_not_memory_authority": True,
    }


def _worker(root: Path, router: FakeRouter, *, capabilities=("document-extract",)) -> IngestWorker:
    return IngestWorker(
        worker_id="worker-test",
        capabilities=capabilities,
        source_roots=[root],
        router_url="http://10.77.0.1:18780",
        request_fn=router.request,
        lease_seconds=30,
        heartbeat_seconds=2,
        lease_limit=1,
    )


def test_worker_extracts_source_units_and_completes_evidence_only(tmp_path: Path) -> None:
    source = tmp_path / "books" / "example.txt"
    source.parent.mkdir(parents=True)
    source.write_text("Witness gated memory keeps evidence provenance.\nSecond sentence.", encoding="utf-8")
    router = FakeRouter(_job(source))
    worker = _worker(tmp_path, router)

    result = worker.run_once()

    assert result["processed_count"] == 1
    assert result["results"][0]["status"] == "done"
    assert router.completed is not None
    receipt = router.completed["receipt"]
    assert receipt["memory_authority"] is False
    assert receipt["truth_authority"] is False
    assert receipt["learning_authority"] is False
    assert receipt["graph_authority"] is False
    assert receipt["worker_result_is_evidence_not_truth"] is True
    assert receipt["source_content_digest"] == _file_digest(source)
    assert receipt["result_digest"].startswith("shake256-512:")
    assert receipt["source_units"]
    assert receipt["derived_records"]
    record = receipt["derived_records"][0]
    assert record["source_ref"].startswith("xavi-training://books/example.txt#unit=")
    assert record["provenance"]["parent_source_ref"] == "xavi-training://books/example.txt"
    assert receipt["local_source_path_disclosed"] is False
    assert any(path.endswith("/heartbeat") for _, path, _, _ in router.calls)


def test_worker_rejects_relative_path_escape_and_reports_failure(tmp_path: Path) -> None:
    outside = tmp_path.parent / "outside-worker-test.txt"
    outside.write_text("outside", encoding="utf-8")
    job = _job(outside)
    job["payload"]["work"]["canonical_ref"] = ""
    job["payload"]["work"]["storage_ref"] = ""
    job["payload"]["work"]["relative_path"] = "../outside-worker-test.txt"
    router = FakeRouter(job)
    worker = _worker(tmp_path, router)

    result = worker.run_once()

    assert result["results"][0]["status"] == "failed"
    assert "contained relative path" in result["results"][0]["error"]
    assert router.failed is not None
    assert router.completed is None


def test_worker_detects_changed_content_before_extraction(tmp_path: Path) -> None:
    source = tmp_path / "books" / "example.txt"
    source.parent.mkdir(parents=True)
    source.write_text("first", encoding="utf-8")
    job = _job(source)
    source.write_text("second and changed", encoding="utf-8")
    job["payload"]["work"]["size_bytes"] = source.stat().st_size
    job["payload"]["work"]["mtime_ns"] = source.stat().st_mtime_ns
    router = FakeRouter(job)
    worker = _worker(tmp_path, router)

    result = worker.run_once()

    assert result["results"][0]["status"] == "failed"
    assert "content digest changed" in result["results"][0]["error"]
    assert router.failed is not None
    assert router.completed is None


def test_worker_requires_explicit_evidence_only_job_flags(tmp_path: Path) -> None:
    source = tmp_path / "books" / "example.txt"
    source.parent.mkdir(parents=True)
    source.write_text("evidence", encoding="utf-8")
    job = _job(source)
    job["payload"]["work"]["memory_authority"] = True
    router = FakeRouter(job)
    worker = _worker(tmp_path, router)

    result = worker.run_once()

    assert result["results"][0]["status"] == "failed"
    assert "deny memory authority" in result["results"][0]["error"]
    assert router.failed is not None


def test_deterministic_worker_refuses_specialized_semantic_capabilities(tmp_path: Path) -> None:
    router = FakeRouter()
    with pytest.raises(ValueError, match="specialized observer capabilities"):
        _worker(tmp_path, router, capabilities=("image-describe",))


class _CommittedCompleteTimeoutRouter(FakeRouter):
    def request(self, method: str, path: str, payload: dict | None, query: dict | None) -> dict:
        if path.endswith("/complete"):
            self.calls.append((method, path, payload, query))
            self.completed = payload
            assert self.job is not None
            self.job = {
                **self.job,
                "status": "done",
                "lease_owner": "",
                "receipt": payload["receipt"],
            }
            raise TimeoutError("response timed out after Router commit")
        if method == "GET" and path == "/v1/ingest/jobs/ingest_test_1":
            self.calls.append((method, path, payload, query))
            assert self.job is not None
            return dict(self.job)
        return super().request(method, path, payload, query)


class _UnconfirmedCompleteTimeoutRouter(FakeRouter):
    def request(self, method: str, path: str, payload: dict | None, query: dict | None) -> dict:
        if path.endswith("/complete"):
            self.calls.append((method, path, payload, query))
            self.completed = payload
            raise TimeoutError("Router completion response timed out")
        if method == "GET" and path == "/v1/ingest/jobs/ingest_test_1":
            self.calls.append((method, path, payload, query))
            raise TimeoutError("Router confirmation timed out")
        return super().request(method, path, payload, query)


def test_completion_timeout_is_confirmed_read_only_without_false_failure(tmp_path: Path) -> None:
    source = tmp_path / "books" / "example.txt"
    source.parent.mkdir(parents=True)
    source.write_text("Completion receipt remains evidence only.", encoding="utf-8")
    router = _CommittedCompleteTimeoutRouter(_job(source))
    worker = _worker(tmp_path, router)

    result = worker.run_once()

    item = result["results"][0]
    assert item["status"] == "done"
    assert item["completion_confirmed_after_error"] is True
    assert item["completion_confirmation"]["confirmed"] is True
    assert item["completion_confirmation"]["result_digest"] == item["receipt"]["result_digest"]
    assert router.failed is None
    assert any(method == "GET" and path == "/v1/ingest/jobs/ingest_test_1" for method, path, _, _ in router.calls)


def test_unconfirmed_completion_timeout_never_calls_fail(tmp_path: Path) -> None:
    source = tmp_path / "books" / "example.txt"
    source.parent.mkdir(parents=True)
    source.write_text("Ambiguous completion must not become a false failure.", encoding="utf-8")
    router = _UnconfirmedCompleteTimeoutRouter(_job(source))
    worker = _worker(tmp_path, router)

    result = worker.run_once()

    item = result["results"][0]
    assert item["status"] == "completion_ambiguous"
    assert item["router_state_mutated_after_ambiguous_completion"] is False
    assert item["completion_confirmation"]["confirmed"] is False
    assert "TimeoutError" in item["completion_confirmation"]["confirmation_error"]
    assert router.failed is None
    assert router.completed is not None


class _TransientHeartbeatRouter(FakeRouter):
    def __init__(self, job: dict | None = None) -> None:
        super().__init__(job)
        self.heartbeat_calls = 0

    def request(self, method: str, path: str, payload: dict | None, query: dict | None) -> dict:
        if path.endswith("/heartbeat"):
            self.heartbeat_calls += 1
            if self.heartbeat_calls == 2:
                self.calls.append((method, path, payload, query))
                raise TimeoutError("transient Router restart")
        return super().request(method, path, payload, query)


class _SlowReceiptWorker(IngestWorker):
    def _build_receipt(self, job: dict) -> dict:
        time.sleep(0.08)
        return super()._build_receipt(job)


def test_transient_background_heartbeat_failure_does_not_poison_completion(tmp_path: Path) -> None:
    source = tmp_path / "books" / "example.txt"
    source.parent.mkdir(parents=True)
    source.write_text("Heartbeat recovery preserves long-running evidence work.", encoding="utf-8")
    router = _TransientHeartbeatRouter(_job(source))
    worker = _SlowReceiptWorker(
        worker_id="worker-test",
        capabilities=["document-extract"],
        source_roots=[tmp_path],
        router_url="http://10.77.0.1:18780",
        request_fn=router.request,
        lease_seconds=30,
        heartbeat_seconds=2,
        lease_limit=1,
    )
    worker.heartbeat_seconds = 0.01

    result = worker.run_once()

    item = result["results"][0]
    assert item["status"] == "done"
    assert router.completed is not None
    assert router.failed is None
    assert router.heartbeat_calls >= 3


def test_discovery_fingerprint_mirrored_into_content_digest_is_not_treated_as_file_hash(tmp_path: Path) -> None:
    source = tmp_path / "books" / "legacy-repair.txt"
    source.parent.mkdir(parents=True)
    source.write_text("legacy repair payload remains immutable by metadata fingerprint", encoding="utf-8")
    fingerprint = "shake256-512:" + ("ab" * 64)
    job = _job(source, source_digest=fingerprint)
    work = job["payload"]["work"]
    work["content_digest"] = fingerprint
    work["digest_kind"] = "discovery-fingerprint"
    work["discovery_fingerprint"] = fingerprint
    router = FakeRouter(job)
    worker = _worker(tmp_path, router)

    result = worker.run_once()

    assert result["processed_count"] == 1
    assert result["results"][0]["status"] == "done"
    assert router.failed is None
    assert router.completed is not None
    assert router.completed["receipt"]["source_content_digest"] == _file_digest(source)


def test_worker_lease_payload_includes_optional_min_priority(tmp_path: Path) -> None:
    calls=[]
    def request(method, path, payload, query):
        calls.append((method,path,payload,query))
        if path == "/v1/ingest/lease":
            return {"leased": [], "count": 0}
        raise AssertionError((method,path))
    worker=IngestWorker(
        worker_id="repair-floor-worker",
        capabilities=["document-extract"],
        source_roots=[tmp_path],
        request_fn=request,
        min_priority=90,
    )
    result=worker.lease_once()
    assert result["count"] == 0
    assert calls[-1][2]["min_priority"] == 90


def test_worker_min_priority_validation(tmp_path: Path) -> None:
    for value in (-1, 101):
        with pytest.raises(ValueError):
            IngestWorker(
                worker_id="invalid-floor-worker",
                capabilities=["document-extract"],
                source_roots=[tmp_path],
                request_fn=lambda *args: {},
                min_priority=value,
            )
