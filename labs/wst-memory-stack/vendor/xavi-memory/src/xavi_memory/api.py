"""HTTP contract for the canonical Xavi Memory authority.

This API exposes variable memory records and witnessed recurrent state.  It has no
fixed-slot compatibility surface and does not instantiate a second memory authority.
The caller must inject the already authority-wired :class:`XaviMemoryAuthority`.
"""
from __future__ import annotations

import os
from pathlib import Path
from typing import Any

from fastapi import APIRouter, FastAPI, HTTPException

from .learned_status import learned_shadow_status
from .memory_core import XaviMemoryAuthority
from .duo_law_segmentation_memory_admission import duo_law_segmentation_memory_observation_kwargs


def _ns(payload: dict[str, Any]) -> dict[str, Any]:
    return {
        "user_id": payload.get("user_id"),
        "agent_id": payload.get("agent_id"),
        "thread_id": payload.get("thread_id"),
    }


def build_xavi_memory_router(authority: XaviMemoryAuthority) -> APIRouter:
    router = APIRouter(prefix="/v1/xavi-memory", tags=["xavi-memory"])

    @router.get("/health")
    def health() -> dict[str, Any]:
        snap = authority.snapshot(include_records=False)
        return {
            "ok": True,
            "service": "xavi-memory",
            "authority_model": "single-ordered-witness-gated-memory-authority",
            "schema_version": snap.get("schema_version"),
            "state_dim": snap.get("state_dim"),
            "state_digest": snap.get("state_digest"),
            "step_count": snap.get("step_count"),
        }

    @router.post("/status")
    def status(payload: dict[str, Any] | None = None) -> dict[str, Any]:
        payload = payload or {}
        return authority.snapshot(
            include_records=bool(payload.get("include_records", False)),
            **_ns(payload),
        )

    @router.post("/records")
    def records(payload: dict[str, Any] | None = None) -> dict[str, Any]:
        payload = payload or {}
        rows = authority.inspect_records(
            trust_status=payload.get("trust_status"),
            limit=max(1, min(int(payload.get("limit", 128)), 1000)),
            **_ns(payload),
        )
        return {"records": rows, "count": len(rows)}

    @router.post("/coordination/admission/lookup")
    def coordination_admission_lookup(payload: dict[str, Any]) -> dict[str, Any]:
        if set(payload) != {"admission_id"}:
            raise HTTPException(status_code=422, detail="exact admission identity required")
        try:
            return authority.lookup_coordination_admission(admission_id=payload["admission_id"])
        except ValueError as exc:
            raise HTTPException(status_code=422, detail="invalid coordination admission identity") from exc
        except Exception as exc:
            raise HTTPException(status_code=503, detail="coordination admission lookup unavailable") from exc

    @router.post("/retrieve")
    def retrieve(payload: dict[str, Any]) -> dict[str, Any]:
        query = str(payload.get("query") or "").strip()
        if not query:
            raise HTTPException(status_code=422, detail="query is required")
        return authority.retrieve(
            query=query,
            limit=max(1, min(int(payload.get("limit", payload.get("top_k", 8))), 64)),
            **_ns(payload),
        )

    @router.post("/step")
    def step(payload: dict[str, Any]) -> dict[str, Any]:
        prompt = str(payload.get("prompt") or "").strip()
        if not prompt:
            raise HTTPException(status_code=422, detail="prompt is required")
        metadata = dict(payload.get("metadata") or {})
        for key in (
            "epistemic_status",
            "evidence",
            "freshness",
            "dependencies",
            "learning",
            "provenance",
            "source",
            "memory_tier",
            "addressable",
        ):
            if key in payload and key not in metadata:
                metadata[key] = payload[key]
        return authority.step(
            prompt=prompt,
            response_text=str(payload.get("response_text") or ""),
            requested_action=str(payload.get("requested_action") or "observe"),
            evidence_quality=float(payload.get("evidence_quality", 0.72)),
            input_vector=payload.get("input_vector"),
            modality=str(payload.get("modality") or "text"),
            metadata=metadata,
            **_ns(payload),
        )

    @router.post("/duo/law-segmentation/admit")
    def admit_duo_law_segmentation(payload: dict[str, Any]) -> dict[str, Any]:
        source = payload.get("source")
        receipt = payload.get("receipt")
        try:
            kwargs = duo_law_segmentation_memory_observation_kwargs(
                source,
                receipt,
                user_id=payload.get("user_id"),
                agent_id=payload.get("agent_id"),
                thread_id=payload.get("thread_id"),
                evidence_quality=float(payload.get("evidence_quality", 0.82)),
            )
        except (KeyError, TypeError, ValueError) as exc:
            raise HTTPException(status_code=422, detail=str(exc)) from exc
        result = authority.step(**kwargs)
        return {
            "schema": "xavi-duo-law-segmentation-memory-admission-response/v1",
            "receipt_digest": str(receipt.get("receiptDigest") if isinstance(receipt, dict) else ""),
            "admission": result,
            "authority": False,
        }

    @router.post("/promote/{memory_id}")
    def promote(memory_id: int, payload: dict[str, Any] | None = None) -> dict[str, Any]:
        payload = payload or {}
        return authority.promote(memory_id=memory_id, reason=str(payload.get("reason") or "xavi_memory_api"))

    @router.post("/reject/{memory_id}")
    def reject(memory_id: int, payload: dict[str, Any] | None = None) -> dict[str, Any]:
        payload = payload or {}
        return authority.reject(memory_id=memory_id, reason=str(payload.get("reason") or "xavi_memory_api"))

    @router.post("/quarantine/{memory_id}")
    def quarantine(memory_id: int, payload: dict[str, Any] | None = None) -> dict[str, Any]:
        payload = payload or {}
        return authority.quarantine(memory_id=memory_id, reason=str(payload.get("reason") or "xavi_memory_api"))

    @router.post("/ledger")
    def ledger(payload: dict[str, Any] | None = None) -> dict[str, Any]:
        payload = payload or {}
        rows = authority.ledger_tail(
            limit=max(1, min(int(payload.get("limit", 50)), 500)),
            **_ns(payload),
        )
        return {"commits": rows, "count": len(rows)}

    @router.post("/replay-verify")
    def replay_verify(payload: dict[str, Any] | None = None) -> dict[str, Any]:
        return authority.verify_replay(**_ns(payload or {}))

    @router.get("/training/status")
    def training_status() -> dict[str, Any]:
        data_root = Path(os.environ.get("XAVI_MEMORY_DATA_DIR", "/memory/data")) / "learned_core"
        return learned_shadow_status(data_root)

    return router


def register_xavi_memory_api(app: FastAPI, authority: XaviMemoryAuthority) -> None:
    app.include_router(build_xavi_memory_router(authority))
