from __future__ import annotations

import asyncio
import os
import time
from contextlib import asynccontextmanager
from pathlib import Path
from typing import Any

from fastapi import APIRouter, FastAPI, HTTPException

from .api import register_xavi_memory_api
from .container_authority import ContainerWitnessAuthority
from .corpus import TrainingCorpus
from .distributed_corpus import DistributedCorpusCoordinator
from .faculty import ObserverFaculty
from .memory_cell import FullMemoryCell
from .memory_core import XaviMemoryAuthority
from .paths import resolve_training_root
from .witness_chain_bridge import ingest_temporal_fragment_patterns
from .witness_chain_patterns import assess_pattern_hypothesis


DATA_DIR = os.environ.get("XAVI_MEMORY_DATA_DIR", "/memory/data")
STATE_DIM = int(os.environ.get("XAVI_MEMORY_STATE_DIM", "256"))



TRAINING_ROOT = resolve_training_root()
TRAINING_CANONICAL_ROOT = os.environ.get(
    "XAVI_MEMORY_TRAINING_CANONICAL_ROOT",
    "/mnt/store/xavi-storage/wg-rnn/training",
)
CORPUS_ENABLED = os.environ.get("XAVI_MEMORY_CORPUS_ENABLED", "1").strip().lower() not in {"0", "false", "no", "off"}
CORPUS_AUTO_PROCESS = os.environ.get("XAVI_MEMORY_CORPUS_AUTO_PROCESS", "1").strip().lower() not in {"0", "false", "no", "off"}
CORPUS_RUN_OBSERVERS = os.environ.get("XAVI_MEMORY_CORPUS_RUN_OBSERVERS", "1").strip().lower() not in {"0", "false", "no", "off"}
CORPUS_SCAN_BATCH = max(1, min(int(os.environ.get("XAVI_MEMORY_CORPUS_SCAN_BATCH", "2500")), 100_000))
CORPUS_PROCESS_BATCH = max(1, min(int(os.environ.get("XAVI_MEMORY_CORPUS_PROCESS_BATCH", "1")), 100))
CORPUS_INTERVAL_SECONDS = max(2.0, float(os.environ.get("XAVI_MEMORY_CORPUS_INTERVAL_SECONDS", "30")))
FACULTY_REFRESH_SECONDS = max(5.0, float(os.environ.get("XAVI_MEMORY_FACULTY_REFRESH_SECONDS", "15")))
LEARNING_SELF_MANAGE_ENABLED = os.environ.get("XAVI_MEMORY_LEARNING_SELF_MANAGE_ENABLED", "1").strip().lower() not in {"0", "false", "no", "off"}
LEARNING_INTERVAL_SECONDS = max(10.0, float(os.environ.get("XAVI_MEMORY_LEARNING_INTERVAL_SECONDS", "30")))
LEARNING_BACKFILL_BATCH = max(1, min(int(os.environ.get("XAVI_MEMORY_LEARNING_BACKFILL_BATCH", "16")), 512))
LEARNING_MIN_UNCONSUMED_TRAIN = max(1, int(os.environ.get("XAVI_MEMORY_LEARNING_MIN_UNCONSUMED_TRAIN", "32")))
LEARNING_BATCH_LIMIT = max(1, min(int(os.environ.get("XAVI_MEMORY_LEARNING_BATCH_LIMIT", "64")), 4096))
LEARNING_HOLDOUT_LIMIT = max(8, min(int(os.environ.get("XAVI_MEMORY_LEARNING_HOLDOUT_LIMIT", "256")), 4096))
LEARNING_CANARY_MIN_HOLDOUT = max(1, int(os.environ.get("XAVI_MEMORY_LEARNING_CANARY_MIN_HOLDOUT", "8")))
LEARNING_CANARY_MAX_REGRESSION = max(0.0, float(os.environ.get("XAVI_MEMORY_LEARNING_CANARY_MAX_REGRESSION", "0.02")))
CORPUS_MAX_HASH_BYTES = max(0, int(os.environ.get("XAVI_MEMORY_CORPUS_MAX_HASH_BYTES", str(4 * 1024 * 1024 * 1024))))
CORPUS_OBSERVER_LIMIT = max(1, min(int(os.environ.get("XAVI_MEMORY_CORPUS_OBSERVER_LIMIT", "2")), 16))
CORPUS_DISTRIBUTED = os.environ.get("XAVI_MEMORY_CORPUS_DISTRIBUTED", "1").strip().lower() not in {"0", "false", "no", "off"}
CORPUS_ROUTER_URL = os.environ.get("XAVI_MEMORY_CORPUS_ROUTER_URL", "http://10.77.0.1:18780")
CORPUS_EXTERNAL_ROOTS = tuple(
    value.strip()
    for value in os.environ.get("XAVI_MEMORY_CORPUS_EXTERNAL_ROOTS", "/memory/datalake").split(":")
    if value.strip()
)


def _build_authority() -> XaviMemoryAuthority:
    attempts = max(1, int(os.environ.get("XAVI_MEMORY_STARTUP_ATTEMPTS", "60")))
    delay = max(0.1, float(os.environ.get("XAVI_MEMORY_STARTUP_DELAY", "1.0")))
    last: Exception | None = None
    for _ in range(attempts):
        try:
            authority = XaviMemoryAuthority(data_dir=DATA_DIR, state_dim=STATE_DIM)
            witness = ContainerWitnessAuthority(DATA_DIR)
            authority.set_authority_context_provider(witness.context)
            authority.set_authority_commit_callback(witness.commit)
            return authority
        except Exception as exc:
            last = exc
            time.sleep(delay)
    raise RuntimeError(f"xavi-memory storage did not become ready: {last}")


authority = _build_authority()
faculty = ObserverFaculty.from_env()
cell = FullMemoryCell(authority=authority, data_dir=DATA_DIR, faculty=faculty)
_faculty_loop_state: dict[str, Any] = {
    "running": False, "refreshes": 0, "changes": 0, "last_refresh_ms": 0,
    "last_error": "", "generation": faculty.status().get("generation"),
}

def _refresh_faculty_once() -> dict[str, Any]:
    global faculty
    candidate = ObserverFaculty.from_env()
    before = faculty.digest()
    after = candidate.digest()
    changed = before != after
    if changed:
        # Atomic one-reference promotion: existing calls retain their already-selected
        # observer profiles; subsequent calls see the complete new faculty generation.
        cell.faculty = candidate
        faculty = candidate
    status = faculty.status()
    _faculty_loop_state.update({
        "refreshes": int(_faculty_loop_state.get("refreshes") or 0) + 1,
        "changes": int(_faculty_loop_state.get("changes") or 0) + (1 if changed else 0),
        "last_refresh_ms": int(time.time() * 1000), "last_error": "",
        "generation": status.get("generation"),
    })
    return {"ok": True, "changed": changed, **status}

async def _faculty_loop() -> None:
    _faculty_loop_state["running"] = True
    try:
        while True:
            try:
                await asyncio.to_thread(_refresh_faculty_once)
            except asyncio.CancelledError:
                raise
            except Exception as exc:
                _faculty_loop_state["last_error"] = f"{type(exc).__name__}: {exc}"[:2000]
                _faculty_loop_state["last_refresh_ms"] = int(time.time() * 1000)
            await asyncio.sleep(FACULTY_REFRESH_SECONDS)
    finally:
        _faculty_loop_state["running"] = False

corpus = TrainingCorpus(
    root=TRAINING_ROOT,
    state_path=Path(DATA_DIR) / "training-corpus.sqlite3",
    cell=cell,
    canonical_root=TRAINING_CANONICAL_ROOT,
    allowed_external_roots=CORPUS_EXTERNAL_ROOTS,
    max_hash_bytes=CORPUS_MAX_HASH_BYTES,
    run_observers=CORPUS_RUN_OBSERVERS,
    observer_limit=CORPUS_OBSERVER_LIMIT,
)
distributed_corpus = DistributedCorpusCoordinator(
    corpus=corpus,
    cell=cell,
    state_path=Path(DATA_DIR) / "distributed-corpus.sqlite3",
    router_url=CORPUS_ROUTER_URL,
)
witness_chain_patterns = cell.witness_patterns
_corpus_loop_state: dict[str, Any] = {
    "running": False,
    "cycles": 0,
    "last_cycle_ms": 0,
    "last_scan": {},
    "last_process": {},
    "last_distributed": {},
    "last_error": "",
}


_learning_loop_state: dict[str, Any] = {
    "running": False,
    "cycles": 0,
    "last_cycle_ms": 0,
    "last_result": {},
    "last_error": "",
}


async def _learning_loop() -> None:
    _learning_loop_state["running"] = True
    try:
        while True:
            try:
                result = await asyncio.to_thread(
                    cell.self_manage_learning_once,
                    backfill_limit=LEARNING_BACKFILL_BATCH,
                    min_unconsumed_train=LEARNING_MIN_UNCONSUMED_TRAIN,
                    batch_limit=LEARNING_BATCH_LIMIT,
                    holdout_limit=LEARNING_HOLDOUT_LIMIT,
                    canary_min_holdout=LEARNING_CANARY_MIN_HOLDOUT,
                    canary_max_regression=LEARNING_CANARY_MAX_REGRESSION,
                )
                _learning_loop_state["last_result"] = result
                _learning_loop_state["cycles"] = int(_learning_loop_state.get("cycles") or 0) + 1
                _learning_loop_state["last_cycle_ms"] = int(time.time() * 1000)
                _learning_loop_state["last_error"] = ""
            except asyncio.CancelledError:
                raise
            except Exception as exc:
                _learning_loop_state["last_error"] = f"{type(exc).__name__}: {exc}"[:2000]
                _learning_loop_state["last_cycle_ms"] = int(time.time() * 1000)
            await asyncio.sleep(LEARNING_INTERVAL_SECONDS)
    finally:
        _learning_loop_state["running"] = False


async def _corpus_loop() -> None:
    _corpus_loop_state["running"] = True
    try:
        while True:
            try:
                scan_result = await asyncio.to_thread(corpus.scan, max_files=CORPUS_SCAN_BATCH)
                _corpus_loop_state["last_scan"] = scan_result
                if CORPUS_AUTO_PROCESS and scan_result.get("ok"):
                    if CORPUS_DISTRIBUTED:
                        distributed_result = await asyncio.to_thread(
                            distributed_corpus.cycle,
                            dispatch_limit=CORPUS_PROCESS_BATCH,
                            reconcile_limit=max(CORPUS_PROCESS_BATCH, 16),
                        )
                        _corpus_loop_state["last_distributed"] = distributed_result
                    else:
                        process_result = await asyncio.to_thread(corpus.process, limit=CORPUS_PROCESS_BATCH)
                        _corpus_loop_state["last_process"] = process_result
                _corpus_loop_state["cycles"] = int(_corpus_loop_state.get("cycles") or 0) + 1
                _corpus_loop_state["last_cycle_ms"] = int(time.time() * 1000)
                _corpus_loop_state["last_error"] = ""
            except asyncio.CancelledError:
                raise
            except Exception as exc:
                _corpus_loop_state["last_error"] = f"{type(exc).__name__}: {exc}"[:2000]
                _corpus_loop_state["last_cycle_ms"] = int(time.time() * 1000)
            await asyncio.sleep(CORPUS_INTERVAL_SECONDS)
    finally:
        _corpus_loop_state["running"] = False


@asynccontextmanager
async def lifespan(_: FastAPI):
    tasks: list[asyncio.Task[None]] = [
        asyncio.create_task(_faculty_loop(), name="xavi-memory-faculty-refresh")
    ]
    if LEARNING_SELF_MANAGE_ENABLED:
        tasks.append(asyncio.create_task(_learning_loop(), name="xavi-memory-learning-self-management"))
    if CORPUS_ENABLED:
        tasks.append(asyncio.create_task(_corpus_loop(), name="xavi-memory-training-corpus"))
    try:
        yield
    finally:
        for task in tasks:
            task.cancel()
        for task in tasks:
            try:
                await task
            except asyncio.CancelledError:
                pass


app = FastAPI(
    title="Xavi Memory",
    version="1.1.0",
    description="Multimodal model-agnostic witness-gated recurrent memory authority",
    lifespan=lifespan,
)
register_xavi_memory_api(app, authority)
router = APIRouter(prefix="/v1/xavi-memory/cell", tags=["xavi-memory-cell"])


def _ns(payload: dict[str, Any]) -> dict[str, Any]:
    return {
        "user_id": payload.get("user_id"),
        "agent_id": payload.get("agent_id"),
        "thread_id": payload.get("thread_id"),
    }


@app.get("/")
def root() -> dict[str, Any]:
    return {
        "service": "xavi-memory",
        "schema_version": "xavi-memory-service/v2",
        "runtime": "container-owned",
        "host_runtime_dependency": False,
        "multimodal": True,
        "model_agnostic": True,
        "witness_gated": True,
        "autonomous_training_corpus": True,
        "training_root": TRAINING_CANONICAL_ROOT,
        "raw_corpus_is_evidence_not_truth": True,
        "model_observers_are_evidence_not_truth": True,
    }


@router.get("/status")
def cell_status() -> dict[str, Any]:
    result = cell.status()
    result["authority"] = authority.snapshot(include_records=False)
    result["corpus"] = corpus.status()
    result["corpus_worker"] = dict(_corpus_loop_state)
    result["learning_worker"] = dict(_learning_loop_state)
    result["witness_chain_patterns"] = witness_chain_patterns.stats()
    return result


@router.get("/faculty")
def faculty_status() -> dict[str, Any]:
    return {
        **faculty.status(),
        "hot_reload": dict(_faculty_loop_state),
        "atomic_generation_swap": True,
        "refresh_interval_seconds": FACULTY_REFRESH_SECONDS,
    }

@router.post("/faculty/refresh")
def faculty_refresh() -> dict[str, Any]:
    return _refresh_faculty_once()


@router.post("/ingest")
def ingest(payload: dict[str, Any]) -> dict[str, Any]:
    try:
        return cell.ingest(payload, **_ns(payload))
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.get("/corpus/status")
def corpus_status() -> dict[str, Any]:
    result = corpus.status()
    result["worker"] = dict(_corpus_loop_state)
    result["enabled"] = CORPUS_ENABLED
    result["auto_process"] = CORPUS_AUTO_PROCESS
    result["scan_batch"] = CORPUS_SCAN_BATCH
    result["process_batch"] = CORPUS_PROCESS_BATCH
    result["interval_seconds"] = CORPUS_INTERVAL_SECONDS
    result["distributed"] = CORPUS_DISTRIBUTED
    result["router_url"] = distributed_corpus.router_url
    result["distributed_status"] = distributed_corpus.status()
    return result


@router.get("/corpus/sources")
def corpus_sources(status: str | None = None, limit: int = 100) -> dict[str, Any]:
    rows = corpus.sources(status=status, limit=limit)
    return {"sources": rows, "count": len(rows)}


@router.post("/corpus/scan")
def corpus_scan(payload: dict[str, Any] | None = None) -> dict[str, Any]:
    payload = payload or {}
    return corpus.scan(max_files=max(1, min(int(payload.get("max_files", CORPUS_SCAN_BATCH)), 100_000)))


@router.post("/corpus/process")
def corpus_process(payload: dict[str, Any] | None = None) -> dict[str, Any]:
    payload = payload or {}
    run_observers = payload.get("run_observers")
    return corpus.process(
        limit=max(1, min(int(payload.get("limit", CORPUS_PROCESS_BATCH)), 100)),
        run_observers=None if run_observers is None else bool(run_observers),
    )


@router.get("/corpus/distributed/status")
def corpus_distributed_status() -> dict[str, Any]:
    result = distributed_corpus.status()
    result["enabled"] = CORPUS_DISTRIBUTED
    result["public_fallback_allowed"] = False
    return result


@router.post("/corpus/distributed/import-media-analysis")
def corpus_distributed_import_media_analysis(payload: dict[str, Any]) -> dict[str, Any]:
    try:
        return distributed_corpus.import_media_analysis(
            source_ref=str(payload.get("source_ref") or ""),
            storage_ref=str(payload.get("storage_ref") or ""),
            result_ref=str(payload.get("result_ref") or ""),
            pipeline_version=str(payload.get("pipeline_version") or "media-analysis-import/v1"),
            media_job_id=str(payload.get("media_job_id") or ""),
        )
    except (ValueError, FileNotFoundError, PermissionError) as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.post("/corpus/distributed/reconcile-job")
def corpus_distributed_reconcile_job(payload: dict[str, Any]) -> dict[str, Any]:
    job_id = str(payload.get("job_id") or "").strip()
    if not job_id:
        raise HTTPException(status_code=422, detail="job_id is required")
    try:
        return distributed_corpus.reconcile_job(job_id)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.post("/corpus/distributed/resume-deferred-specialized")
def corpus_distributed_resume_deferred_specialized(payload: dict[str, Any]) -> dict[str, Any]:
    try:
        return distributed_corpus.resume_deferred_specialized(
            capability=str(payload.get("capability") or ""),
            limit=max(1, min(int(payload.get("limit", 16)), 1000)),
            priority=int(payload.get("priority", 60)),
            reason=str(payload.get("reason") or "resume orphaned specialized Router job"),
        )
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.post("/corpus/distributed/reprocess")
def corpus_distributed_reprocess(payload: dict[str, Any]) -> dict[str, Any]:
    try:
        return distributed_corpus.reprocess_source(
            source_ref=str(payload.get("source_ref") or ""),
            pipeline_version=str(payload.get("pipeline_version") or ""),
            reason=str(payload.get("reason") or ""),
            priority=int(payload.get("priority", 90)),
        )
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.post("/corpus/distributed/reconcile")
def corpus_distributed_reconcile(payload: dict[str, Any] | None = None) -> dict[str, Any]:
    payload = payload or {}
    return distributed_corpus.reconcile(
        limit=max(1, min(int(payload.get("limit", max(CORPUS_PROCESS_BATCH, 16))), 1000)),
    )


@router.post("/corpus/distributed/cycle")
def corpus_distributed_cycle(payload: dict[str, Any] | None = None) -> dict[str, Any]:
    payload = payload or {}
    return distributed_corpus.cycle(
        dispatch_limit=max(1, min(int(payload.get("dispatch_limit", CORPUS_PROCESS_BATCH)), 1000)),
        reconcile_limit=max(1, min(int(payload.get("reconcile_limit", max(CORPUS_PROCESS_BATCH, 16))), 1000)),
    )


@router.post("/corpus/register-external")
def corpus_register_external(payload: dict[str, Any]) -> dict[str, Any]:
    try:
        row = corpus.register_external(
            source_ref=str(payload.get("source_ref") or ""),
            storage_ref=str(payload.get("storage_ref") or ""),
            modality=payload.get("modality"),
            mime_type=payload.get("mime_type"),
            source_digest=payload.get("source_digest"),
            metadata=dict(payload.get("metadata") or {}),
        )
        result: dict[str, Any] = {"source": row}
        if bool(payload.get("process", False)):
            result["process"] = corpus.process(
                limit=1,
                run_observers=payload.get("run_observers"),
            )
        return result
    except (ValueError, FileNotFoundError, PermissionError) as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.post("/research-plan")
def research_plan(payload: dict[str, Any]) -> dict[str, Any]:
    base_object = cell.archive.preserve(dict(payload.get("base_object") or payload))
    assessment = dict(payload.get("evidence_assessment") or {
        "epistemic_status": "uncertain",
        "independent_group_count": 0,
        "disagreement": 1.0,
    })
    return cell.research_plan(
        modality=base_object["modality"],
        assessment=assessment,
        base_object=base_object,
    )


@router.post("/temporal/predict")
def temporal_predict(payload: dict[str, Any]) -> dict[str, Any]:
    signature = str(payload.get("source_signature") or "").strip()
    if not signature:
        raise HTTPException(status_code=422, detail="source_signature is required")
    horizon = payload.get("horizon_ms")
    return cell.predict_temporal(
        source_signature=signature,
        horizon_ms=None if horizon is None else int(horizon),
        limit=max(1, min(int(payload.get("limit", 12)), 100)),
    )


@router.get("/investigations")
def investigations(status: str | None = None, limit: int = 100) -> dict[str, Any]:
    rows = cell.investigations.list(status=status, limit=limit)
    return {"investigations": rows, "count": len(rows)}


@router.post("/investigations/claim")
def investigation_claim(payload: dict[str, Any]) -> dict[str, Any]:
    executor_id = str(payload.get("executor_id") or "").strip()
    if not executor_id:
        raise HTTPException(status_code=422, detail="executor_id is required")
    item = cell.investigations.claim(
        executor_id=executor_id,
        lease_ms=max(5_000, min(int(payload.get("lease_ms", 120_000)), 3_600_000)),
    )
    return {"investigation": item}


@router.post("/investigations/{investigation_id}/complete")
def investigation_complete(investigation_id: str, payload: dict[str, Any]) -> dict[str, Any]:
    executor_id = str(payload.get("executor_id") or "").strip()
    if not executor_id:
        raise HTTPException(status_code=422, detail="executor_id is required")
    try:
        return cell.investigations.complete(
            investigation_id,
            executor_id=executor_id,
            result=dict(payload.get("result") or {}),
        )
    except KeyError as exc:
        raise HTTPException(status_code=404, detail="investigation not found") from exc


@router.post("/investigations/{investigation_id}/fail")
def investigation_fail(investigation_id: str, payload: dict[str, Any]) -> dict[str, Any]:
    executor_id = str(payload.get("executor_id") or "").strip()
    if not executor_id:
        raise HTTPException(status_code=422, detail="executor_id is required")
    try:
        return cell.investigations.fail(
            investigation_id,
            executor_id=executor_id,
            reason=str(payload.get("reason") or "executor-failure"),
        )
    except KeyError as exc:
        raise HTTPException(status_code=404, detail="investigation not found") from exc


@router.get("/witness-chains/status")
def witness_chain_status() -> dict[str, Any]:
    return witness_chain_patterns.stats()


@router.post("/witness-chains/ingest")
def witness_chain_ingest(payload: dict[str, Any]) -> dict[str, Any]:
    chain = payload.get("chain") if isinstance(payload.get("chain"), dict) else payload
    try:
        result = witness_chain_patterns.ingest_chain(chain)
    except (TypeError, ValueError) as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    return {
        **result,
        "pattern_index_is_evidence_not_truth": True,
        "truth_authority": False,
        "memory_authority": False,
        "promotion_authority": False,
    }


@router.post("/witness-chains/similar")
def witness_chain_similar(payload: dict[str, Any]) -> dict[str, Any]:
    chain = payload.get("chain") if isinstance(payload.get("chain"), dict) else payload
    try:
        matches = witness_chain_patterns.find_similar(
            chain,
            limit=max(1, min(int(payload.get("limit", 12)), 100)),
            exclude_same_source=bool(payload.get("exclude_same_source", True)),
        )
    except (TypeError, ValueError) as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    return {
        "matches": matches,
        "count": len(matches),
        "pattern_matches_are_evidence_not_truth": True,
        "truth_authority": False,
        "memory_authority": False,
    }


@router.post("/witness-chains/predict-next")
def witness_chain_predict_next(payload: dict[str, Any]) -> dict[str, Any]:
    chain = payload.get("chain") if isinstance(payload.get("chain"), dict) else payload
    try:
        hypotheses = witness_chain_patterns.predict_next(
            chain,
            limit=max(1, min(int(payload.get("limit", 8)), 100)),
            exclude_same_source=bool(payload.get("exclude_same_source", True)),
        )
    except (TypeError, ValueError) as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    return {
        "hypotheses": hypotheses,
        "count": len(hypotheses),
        "requires_future_witness": True,
        "pattern_prediction_is_evidence_not_truth": True,
        "truth_authority": False,
        "memory_authority": False,
        "learning_authority": False,
        "promotion_authority": False,
    }


@router.post("/witness-chains/ingest-fragment")
def witness_chain_ingest_fragment(payload: dict[str, Any]) -> dict[str, Any]:
    fragment = payload.get("fragment") if isinstance(payload.get("fragment"), dict) else payload
    try:
        return ingest_temporal_fragment_patterns(
            witness_chain_patterns,
            fragment,
            min_steps=max(1, min(int(payload.get("min_steps", 1)), 4096)),
        )
    except (TypeError, ValueError) as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.post("/witness-chains/assess-hypothesis")
def witness_chain_assess_hypothesis(payload: dict[str, Any]) -> dict[str, Any]:
    hypothesis = payload.get("hypothesis")
    observed_step = payload.get("observed_step") or payload.get("witness")
    if not isinstance(hypothesis, dict) or not isinstance(observed_step, dict):
        raise HTTPException(status_code=422, detail="hypothesis and observed_step mappings are required")
    try:
        return assess_pattern_hypothesis(hypothesis, observed_step)
    except (TypeError, ValueError) as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc


@router.post("/training/backfill")
def training_backfill(payload: dict[str, Any] | None = None) -> dict[str, Any]:
    payload = payload or {}
    return cell.backfill_semantic_training(
        limit=max(1, min(int(payload.get("limit", LEARNING_BACKFILL_BATCH)), 512))
    )


@router.post("/training/self-manage")
def training_self_manage(payload: dict[str, Any] | None = None) -> dict[str, Any]:
    payload = payload or {}
    return cell.self_manage_learning_once(
        backfill_limit=max(1, min(int(payload.get("backfill_limit", LEARNING_BACKFILL_BATCH)), 512)),
        min_unconsumed_train=max(1, int(payload.get("min_unconsumed_train", LEARNING_MIN_UNCONSUMED_TRAIN))),
        batch_limit=max(1, min(int(payload.get("batch_limit", LEARNING_BATCH_LIMIT)), 4096)),
        holdout_limit=max(8, min(int(payload.get("holdout_limit", LEARNING_HOLDOUT_LIMIT)), 4096)),
        epochs=max(1, min(int(payload.get("epochs", 1)), 50)),
        learning_rate=max(1e-6, min(float(payload.get("learning_rate", 0.001)), 1.0)),
        canary_min_holdout=max(1, int(payload.get("canary_min_holdout", LEARNING_CANARY_MIN_HOLDOUT))),
        canary_max_regression=max(0.0, float(payload.get("canary_max_regression", LEARNING_CANARY_MAX_REGRESSION))),
    )


@router.post("/training/candidate")
def train_candidate(payload: dict[str, Any] | None = None) -> dict[str, Any]:
    payload = payload or {}
    return cell.train_candidate(
        auto_promote=bool(payload.get("auto_promote", False)),
        batch_limit=max(1, min(int(payload.get("batch_limit", 256)), 4096)),
        holdout_limit=max(1, min(int(payload.get("holdout_limit", 256)), 4096)),
        epochs=max(1, min(int(payload.get("epochs", 1)), 50)),
        learning_rate=max(1e-6, min(float(payload.get("learning_rate", 0.01)), 1.0)),
        specialty=payload.get("specialty"),
    )


app.include_router(router)
