from __future__ import annotations

import hashlib

import pytest

from xavi_memory.ingest_worker import IngestWorker
from xavi_memory.specialized_ingest_worker import SpecializedIngestWorker


def _router_request(*args, **kwargs):
    return {}


def test_deterministic_worker_still_rejects_specialized(tmp_path):
    with pytest.raises(ValueError, match="dedicated adapters"):
        IngestWorker(
            worker_id="deterministic-test",
            capabilities=["image-describe"],
            source_roots=[tmp_path],
            router_url="http://10.77.0.2:8780",
            request_fn=_router_request,
        )



def test_video_media_options_are_bounded_and_do_not_change_image_or_audio(monkeypatch):
    monkeypatch.setenv("XAVI_MEMORY_VIDEO_MAX_FRAMES", "72")
    monkeypatch.setenv("XAVI_MEMORY_VIDEO_SEMANTIC_FRAMES", "12")
    assert SpecializedIngestWorker._media_options("video-analyze") == {
        "semantic": True,
        "max_frames": 72,
        "semantic_frames": 12,
    }
    assert SpecializedIngestWorker._media_options("image-describe") == {"semantic": True}
    assert SpecializedIngestWorker._media_options("audio-analyze") == {"semantic": False}

    monkeypatch.setenv("XAVI_MEMORY_VIDEO_MAX_FRAMES", "999")
    monkeypatch.setenv("XAVI_MEMORY_VIDEO_SEMANTIC_FRAMES", "999")
    opts = SpecializedIngestWorker._media_options("video-analyze")
    assert opts["max_frames"] == 120
    assert opts["semantic_frames"] == 48

    monkeypatch.setenv("XAVI_MEMORY_VIDEO_MAX_FRAMES", "0")
    monkeypatch.setenv("XAVI_MEMORY_VIDEO_SEMANTIC_FRAMES", "-5")
    opts = SpecializedIngestWorker._media_options("video-analyze")
    assert opts["max_frames"] == 1
    assert opts["semantic_frames"] == 0

def test_media_idempotency_is_stable_within_attempt_and_changes_across_router_retries(tmp_path):
    worker = SpecializedIngestWorker(
        worker_id="specialized-idempotency-test",
        capabilities=["audio-analyze"],
        source_roots=[tmp_path],
        router_url="http://10.77.0.2:8780",
        media_url="http://10.77.0.2:18124",
        request_fn=_router_request,
    )
    base = dict(job_id="router-job-1", source_ref="xavi-training://sample.mp3", source_digest="digest-1", capability="audio-analyze")
    attempt1_a = worker._media_idempotency_key(**base, router_attempt=1)
    attempt1_b = worker._media_idempotency_key(**base, router_attempt=1)
    attempt2 = worker._media_idempotency_key(**base, router_attempt=2)
    assert attempt1_a == attempt1_b
    assert attempt1_a != attempt2


def test_specialized_receipt_canonicalizes_identity_and_preserves_evidence(tmp_path):
    source = tmp_path / "sample.jpg"
    source.write_bytes(b"specialized-media-regression")
    shake = hashlib.shake_256(source.read_bytes()).hexdigest(64)
    canonical_source_digest = "discovery-fingerprint:canonical-source-version"
    calls = []

    def media_request(method, path, payload):
        calls.append((method, path, payload))
        if method == "POST" and path == "/v1/jobs/path":
            assert payload["path"] == "training/sample.jpg"
            assert payload["options"]["semantic"] is True
            return {"job_id": "media-job-1", "status": "queued"}
        if method == "GET" and path == "/v1/jobs/media-job-1":
            return {"id": "media-job-1", "status": "done"}
        if method == "GET" and path == "/v1/jobs/media-job-1/result":
            return {
                "schema": "xavi.media-analysis.v1",
                "media_kind": "image",
                "artifact": {"digests": {"bytes": source.stat().st_size, "shake256_512": shake}},
                "provenance": {"vision_routes": [{"base_url": "http://10.77.0.2:11434", "model": "qwen2.5vl:7b"}]},
                "warnings": [],
                "training_records": [
                    {
                        "kind": "visual_summary",
                        "statement": "test summary",
                        "source_digest": shake,
                        "confidence": 0.72,
                        "metadata": {"engine": "vlm", "model": "qwen2.5vl:7b"},
                        "authority": False,
                        "training_eligible": True,
                    }
                ],
            }
        raise AssertionError((method, path, payload))

    worker = SpecializedIngestWorker(
        worker_id="specialized-test",
        capabilities=["image-describe"],
        source_roots=[tmp_path],
        router_url="http://10.77.0.2:8780",
        media_url="http://10.77.0.1:18120",
        request_fn=_router_request,
        media_request_fn=media_request,
        media_poll_seconds=0.01,
    )
    job = {
        "job_id": "router-job-1",
        "source_ref": "xavi-training://sample.jpg",
        "source_digest": canonical_source_digest,
        "capability": "image-describe",
        "modality": "image",
        "worker_result_is_evidence_not_memory_authority": True,
        "payload": {
            "source_ref": "xavi-training://sample.jpg",
            "source_digest": canonical_source_digest,
            "capability": "image-describe",
            "modality": "image",
            "work": {
                "relative_path": "sample.jpg",
                "canonical_ref": str(source),
                "storage_ref": str(source),
                "size_bytes": source.stat().st_size,
                "mtime_ns": source.stat().st_mtime_ns,
                "raw_source_is_read_only_evidence": True,
                "memory_authority": False,
            },
        },
    }
    receipt = worker._build_receipt(job)
    assert receipt["schema_version"] == "xavi-memory-specialized-ingest-worker/v1"
    assert receipt["source_ref"] == "xavi-training://sample.jpg"
    assert receipt["source_digest"] == canonical_source_digest
    assert receipt["memory_authority"] is False
    assert receipt["truth_authority"] is False
    assert receipt["learning_authority"] is False
    assert receipt["graph_authority"] is False
    assert receipt["local_source_path_disclosed"] is False
    assert receipt["worker_result_is_evidence_not_memory_authority"] is True
    assert receipt["result_digest"].startswith("shake256-512:")
    assert len(receipt["derived_records"]) == 1
    record = receipt["derived_records"][0]
    assert record["source_ref"] == "xavi-training://sample.jpg"
    assert record["source_digest"] == canonical_source_digest
    assert record["metadata"]["analyzer_source_digest"] == shake
    assert record["provenance"]["analyzer_content_digest"] == shake
    assert record["authority"] is False
    assert record["memory_authority"] is False
    assert calls[0][0:2] == ("POST", "/v1/jobs/path")


def test_audio_worker_rejects_explicitly_incomplete_transcript_artifact(tmp_path):
    source = tmp_path / "sample.mp3"
    source.write_bytes(b"incomplete-transcript-regression")
    shake = hashlib.shake_256(source.read_bytes()).hexdigest(64)
    source_digest = "shake256-512:" + ("cd" * 64)

    def media_request(method, path, payload):
        if method == "POST" and path == "/v1/jobs/path":
            return {"job_id": "media-incomplete-1", "status": "queued"}
        if method == "GET" and path == "/v1/jobs/media-incomplete-1":
            return {"id": "media-incomplete-1", "status": "done"}
        if method == "GET" and path == "/v1/jobs/media-incomplete-1/result":
            return {
                "schema": "xavi.media-analysis.v1",
                "media_kind": "audio",
                "artifact": {"digests": {"bytes": source.stat().st_size, "shake256_512": shake}},
                "provenance": {"transcription": "http://10.77.0.3:8790"},
                "warnings": [],
                "training_records": [{
                    "kind": "speech_transcript_chunk",
                    "statement": "partial transcript must not be admitted",
                    "source_digest": shake,
                    "confidence": 0.8,
                    "metadata": {
                        "engine": "whisper.cpp",
                        "model": "small",
                        "chunk_count": 38,
                        "chunked": True,
                        "transcription_complete": False,
                    },
                }],
            }
        raise AssertionError((method, path, payload))

    worker = SpecializedIngestWorker(
        worker_id="specialized-audio-test",
        capabilities=["audio-analyze"],
        source_roots=[tmp_path],
        router_url="http://10.77.0.2:8780",
        media_url="http://10.77.0.1:18120",
        request_fn=_router_request,
        media_request_fn=media_request,
        media_poll_seconds=0.01,
    )
    job = {
        "job_id": "router-audio-incomplete-1",
        "source_ref": "xavi-training://sample.mp3",
        "source_digest": source_digest,
        "capability": "audio-analyze",
        "modality": "audio",
        "worker_result_is_evidence_not_memory_authority": True,
        "payload": {
            "source_ref": "xavi-training://sample.mp3",
            "source_digest": source_digest,
            "capability": "audio-analyze",
            "modality": "audio",
            "work": {
                "relative_path": "sample.mp3",
                "canonical_ref": str(source),
                "storage_ref": str(source),
                "size_bytes": source.stat().st_size,
                "mtime_ns": source.stat().st_mtime_ns,
                "content_digest": source_digest,
                "digest_kind": "discovery-fingerprint",
                "discovery_fingerprint": source_digest,
                "raw_source_is_read_only_evidence": True,
                "memory_authority": False,
            },
        },
    }

    with pytest.raises(RuntimeError, match="incomplete audio transcription"):
        worker._build_receipt(job)


def test_router_placement_adds_private_vision_route(tmp_path):
    calls = []
    def router(method, path, payload, query):
        calls.append((method, path, payload, query))
        if path == "/v1/placement/plan":
            return {
                "schema_version": "xavi-router-placement-plan-v1",
                "service": "vision",
                "service_inferred": True,
                "service_inference_reason": "task-class:vision",
                "selected": [{
                    "node_id": "tbi-production-3",
                    "service": "vision",
                    "service_endpoint": "http://10.77.0.2:11434",
                    "router_score": 151.2,
                    "router_pressure": 0.2,
                }],
            }
        return {}
    worker = SpecializedIngestWorker(
        worker_id="placement-test", capabilities=["video-analyze"], source_roots=[tmp_path],
        router_url="http://10.77.0.2:8780", request_fn=router,
        vision_model="qwen2.5vl:3b", vision_required_vram_mib=3000, vision_timeout_seconds=150,
    )
    opts = worker._media_options_for_job("video-analyze")
    assert opts["vision_routes"] == [{"base_url":"http://10.77.0.2:11434","model":"qwen2.5vl:3b","timeout_s":150.0}]
    assert opts["router_placement"]["node_id"] == "tbi-production-3"
    assert calls[-1][1] == "/v1/placement/plan"
    assert calls[-1][2]["prefer_gpu"] is True
    assert calls[-1][2]["required_vram_mib"] == 3000


def test_router_placement_empty_or_failure_keeps_static_media_fallback(tmp_path):
    def empty_router(method, path, payload, query):
        return {"selected": []}
    worker = SpecializedIngestWorker(
        worker_id="placement-empty", capabilities=["image-describe"], source_roots=[tmp_path],
        router_url="http://10.77.0.2:8780", request_fn=empty_router,
    )
    assert worker._media_options_for_job("image-describe") == {"semantic": True}
    assert worker._media_options_for_job("audio-analyze") == {"semantic": False}


def test_specialized_worker_forwards_max_priority(tmp_path):
    calls=[]
    def router(method, path, payload, query):
        calls.append((method,path,payload,query)); return {"leased": []}
    worker=SpecializedIngestWorker(
        worker_id="priority-test", capabilities=["audio-analyze"], source_roots=[tmp_path],
        router_url="http://10.77.0.2:8780", request_fn=router, min_priority=0, max_priority=89,
    )
    worker.lease_once()
    assert calls[-1][2]["max_priority"] == 89
