from __future__ import annotations

import base64
import fcntl
import hashlib
import json
import math
import os
import threading
import time
from contextlib import contextmanager
from pathlib import Path
from typing import Any, Iterable

import numpy as np

from .continual_distill import ContinualDistillationRuntime
from .faculty import ObserverFaculty
from .investigation_queue import InvestigationQueue
from .learning_authority import LearningPromotionAuthority
from .memory_core import XaviMemoryAuthority
from .semantic_backfill import WitnessSemanticBackfill
from .meta_ingest import normalise_record
from .meta_objects import make_observation, stable_digest
from .temporal_hypergraph import TemporalHypergraphStore
from .temporal_reasoning import TemporalWitnessEngine
from .witness_chain_bridge import ingest_temporal_fragment_patterns
from .witness_chain_patterns import WitnessChainPatternIndex


CELL_SCHEMA_VERSION = "xavi-memory-full-cell/v1"
BASE_OBJECT_SCHEMA_VERSION = "xavi-memory-base-object/v1"
EVIDENCE_SCHEMA_VERSION = "xavi-memory-evidence-assessment/v1"


def _canonical(value: Any) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str).encode("utf-8")


def _shake_bytes(data: bytes) -> str:
    return "shake256-512:" + hashlib.shake_256(data).hexdigest(64)


def _finite_vector(value: Any) -> list[float] | None:
    if not isinstance(value, (list, tuple)) or not value:
        return None
    try:
        arr = np.asarray(value, dtype=np.float64).reshape(-1)
    except Exception:
        return None
    if arr.size == 0 or not bool(np.isfinite(arr).all()):
        return None
    return [float(x) for x in arr]


class BaseObjectArchive:
    """Preserve original information objects or durable references to them."""

    def __init__(self, root: str | Path) -> None:
        self.root = Path(root)
        self.manifests = self.root / "manifests"
        self.blobs = self.root / "blobs"
        self.manifests.mkdir(parents=True, exist_ok=True)
        self.blobs.mkdir(parents=True, exist_ok=True)

    def preserve(self, item: dict[str, Any]) -> dict[str, Any]:
        modality = str(item.get("modality") or "unknown").lower()
        source_ref = str(item.get("source_ref") or item.get("storage_ref") or "")
        raw: bytes | None = None
        if item.get("content_b64"):
            raw = base64.b64decode(str(item["content_b64"]), validate=True)
        elif isinstance(item.get("text"), str):
            raw = str(item["text"]).encode("utf-8")
        elif "data" in item:
            raw = _canonical(item["data"])

        source_digest = str(item.get("source_digest") or "")
        blob_path = ""
        if raw is not None:
            computed = _shake_bytes(raw)
            if source_digest and source_digest != computed:
                raise ValueError("base-object source_digest does not match supplied content")
            source_digest = computed
            digest_key = source_digest.split(":", 1)[-1]
            target = self.blobs / digest_key
            if not target.exists():
                target.write_bytes(raw)
            blob_path = str(target)
        if not source_digest:
            if not source_ref:
                raise ValueError("base object requires content, source_digest, or source_ref")
            source_digest = stable_digest({"source_ref": source_ref, "modality": modality})

        body = {
            "schema_version": BASE_OBJECT_SCHEMA_VERSION,
            "base_object_id": stable_digest(
                {
                    "schema_version": BASE_OBJECT_SCHEMA_VERSION,
                    "source_digest": source_digest,
                    "source_ref": source_ref,
                    "modality": modality,
                }
            ),
            "modality": modality,
            "mime_type": str(item.get("mime_type") or ""),
            "source_ref": source_ref,
            "source_digest": source_digest,
            "storage_ref": str(item.get("storage_ref") or blob_path or source_ref),
            "blob_path": blob_path,
            "created_at_ms": int(item.get("created_at_ms") or item.get("source_created_at_ms") or 0),
            "metadata": dict(item.get("metadata") or {}),
            "content_preserved": raw is not None,
        }
        manifest = self.manifests / (body["base_object_id"].split(":", 1)[-1] + ".json")
        encoded = _canonical(body)
        if manifest.exists():
            existing = manifest.read_bytes()
            if existing != encoded:
                raise ValueError("immutable base-object identifier reused with different manifest")
        else:
            manifest.write_bytes(encoded)
        body["manifest_path"] = str(manifest)
        return body


def assess_evidence(outputs: Iterable[dict[str, Any]]) -> dict[str, Any]:
    """Quantify evidence without treating model count as independent truth."""

    groups: dict[str, dict[str, Any]] = {}
    all_outputs = [dict(x) for x in outputs if isinstance(x, dict)]
    for item in all_outputs:
        provenance = item.get("provenance") if isinstance(item.get("provenance"), dict) else {}
        group = str(
            item.get("group_id")
            or provenance.get("group_id")
            or provenance.get("source_digest")
            or item.get("source_digest")
            or item.get("source_family")
            or f"observer:{item.get('observer_id') or 'unknown'}"
        )
        confidence = max(0.0, min(float(item.get("confidence", 0.5)), 1.0))
        reliability = max(0.0, min(float(item.get("reliability", 0.5)), 1.0))
        stance = str(item.get("stance") or item.get("assessment") or "uncertain").lower()
        if stance in {"true", "support", "supported", "confirm", "confirmed"}:
            stance = "support"
        elif stance in {"false", "refute", "refuted", "contradict", "contradicted"}:
            stance = "refute"
        else:
            stance = "uncertain"
        score = confidence * (0.25 + 0.75 * reliability)
        current = groups.get(group)
        if current is None or score > float(current["score"]):
            groups[group] = {
                "group": group,
                "score": score,
                "confidence": confidence,
                "reliability": reliability,
                "stance": stance,
                "observer_id": str(item.get("observer_id") or ""),
                "source_family": str(item.get("source_family") or ""),
            }

    support = sum(v["score"] for v in groups.values() if v["stance"] == "support")
    refute = sum(v["score"] for v in groups.values() if v["stance"] == "refute")
    uncertain = sum(v["score"] for v in groups.values() if v["stance"] == "uncertain")
    total = support + refute + uncertain
    if total:
        support_n, refute_n, uncertain_n = support / total, refute / total, uncertain / total
    else:
        support_n = refute_n = 0.0
        uncertain_n = 1.0

    if support_n >= 0.62 and refute_n < 0.25 and len(groups) >= 1:
        epistemic = "supported"
    elif refute_n >= 0.62 and support_n < 0.25 and len(groups) >= 1:
        epistemic = "refuted"
    elif support_n >= 0.28 and refute_n >= 0.28:
        epistemic = "contested"
    else:
        epistemic = "uncertain"

    disagreement = min(1.0, 2.0 * min(support_n, refute_n) + uncertain_n)
    evidence_quality = min(1.0, total / max(1.0, float(len(groups))))
    assessment = {
        "schema_version": EVIDENCE_SCHEMA_VERSION,
        "epistemic_status": epistemic,
        "observer_count": len(all_outputs),
        "group_count": len(groups),
        "support": support_n,
        "refute": refute_n,
        "uncertain": uncertain_n,
        "disagreement": disagreement,
        "evidence_quality": evidence_quality,
        "groups": sorted(groups.values(), key=lambda x: x["group"]),
        "model_agreement_is_not_truth": True,
        "correlated_observers_collapsed": True,
    }
    assessment["assessment_digest"] = stable_digest(assessment)
    return assessment


class FullMemoryCell:
    """Complete multimodal, model-agnostic witnessed memory cell.

    Base objects remain preserved. Meta objects and observations describe perception.
    Grouped evidence is quantified before recurrent state, retention, or learning
    authority is considered.
    """

    def __init__(
        self,
        *,
        authority: XaviMemoryAuthority,
        data_dir: str | Path,
        faculty: ObserverFaculty | None = None,
    ) -> None:
        self.authority = authority
        self.data_dir = Path(data_dir)
        self.data_dir.mkdir(parents=True, exist_ok=True)
        self.archive = BaseObjectArchive(self.data_dir / "base-objects")
        self.faculty = faculty or ObserverFaculty.from_env()
        self.distillation = ContinualDistillationRuntime(
            data_dir=self.data_dir / "learned_core",
            state_dim=self.authority.state_dim,
        )
        self.temporal_store = TemporalHypergraphStore(self.data_dir / "temporal-hypergraph.sqlite3")
        self.temporal = TemporalWitnessEngine(self.temporal_store)
        self.witness_patterns = WitnessChainPatternIndex(self.data_dir / "witness-chain-patterns.sqlite3")
        self.semantic_backfill = WitnessSemanticBackfill(
            witness_db=self.witness_patterns.path,
            ledger_path=self.data_dir / "learned_core" / "semantic-witness-backfill.sqlite3",
            reservoir=self.distillation.reservoir,
            pair_embeddings=self._paired_text_embeddings,
        )
        self.investigations = InvestigationQueue(self.data_dir / "investigations.sqlite3")
        self.learning_authority = LearningPromotionAuthority.from_env(
            data_dir=self.data_dir / "learned_core",
            incumbent_base=self.distillation.incumbent_base,
            state_dim=self.authority.state_dim,
        )
        self._last_learning_admission: dict[str, Any] = {"status": "idle"}
        # Serialize all checkpoint-affecting learning operations. The RLock
        # orders threads inside this process; the ext4 flock orders other API
        # workers or maintenance processes sharing the same learned-core data.
        # Thread-local recursion ensures nested self-management acquires flock
        # only at depth zero.
        self._learning_lock = threading.RLock()
        self._learning_lock_state = threading.local()
        self._learning_lock_path = self.data_dir / "learned_core" / ".learning-operation.lock"

    @staticmethod
    def _observer_to_observation(root_id: str, output: dict[str, Any], base_object: dict[str, Any]) -> dict[str, Any]:
        provenance = dict(output.get("provenance") or {})
        provenance.setdefault("source_ref", base_object.get("source_ref") or base_object.get("storage_ref"))
        provenance.setdefault("source_digest", base_object.get("source_digest"))
        return make_observation(
            meta_object_id=root_id,
            value=output.get("value", output.get("text", output.get("assessment"))),
            observer_id=str(output.get("observer_id") or "unknown-observer"),
            observer_kind=str(output.get("observer_kind") or "model"),
            model=str(output.get("model") or ""),
            model_version=str(output.get("model_version") or ""),
            confidence=float(output.get("confidence", 0.5)),
            provenance=provenance,
            epistemic_class=str(output.get("epistemic_class") or "machine_derived"),
            independence_group=str(output.get("independence_group") or output.get("group_id") or ""),
            metadata={
                "stance": str(output.get("stance") or output.get("assessment") or "uncertain"),
                "reliability": float(output.get("reliability", 0.5)),
                "source_family": str(output.get("source_family") or ""),
            },
        )

    @staticmethod
    def _aggregate_vector(outputs: Iterable[dict[str, Any]]) -> list[float] | None:
        vectors = [_finite_vector(item.get("vector")) for item in outputs]
        vectors = [v for v in vectors if v]
        if not vectors:
            return None
        width = min(len(v) for v in vectors)
        if width <= 0:
            return None
        arr = np.asarray([v[:width] for v in vectors], dtype=np.float64)
        mean = np.mean(arr, axis=0)
        if not bool(np.isfinite(mean).all()):
            return None
        return [float(x) for x in mean]

    def research_plan(
        self,
        *,
        modality: str,
        assessment: dict[str, Any],
        base_object: dict[str, Any],
        temporal_receipt: dict[str, Any] | None = None,
        prediction_receipt: dict[str, Any] | None = None,
    ) -> dict[str, Any]:
        temporal_receipt = dict(temporal_receipt or {})
        prediction_receipt = dict(prediction_receipt or {})
        evidence_gap = (
            assessment.get("epistemic_status") in {"uncertain", "contested"}
            or int(assessment.get("group_count") or 0) < 2
            or float(assessment.get("disagreement") or 0.0) > 0.45
        )
        temporal_gap = (
            int(temporal_receipt.get("timed_object_count") or 0) >= 2
            and int(temporal_receipt.get("source_unit_count") or 0) < 2
        )
        prediction_gap = bool(prediction_receipt.get("evidence_gap_signal"))
        needs_more = bool(evidence_gap or temporal_gap or prediction_gap)
        observers = self.faculty.select(modality=modality, task="observe", limit=8, prefer_recurrent=True)
        tasks: list[dict[str, Any]] = []
        if needs_more:
            tasks.extend([
                {
                    "task": "internet_search",
                    "purpose": "seek independent source evidence and contradiction",
                    "required_independence": True,
                    "preserve_source_coordinates": True,
                },
                {
                    "task": "datalake_search",
                    "purpose": "find related base/meta objects and historical witnesses",
                    "required_independence": True,
                    "preserve_source_coordinates": True,
                },
                {
                    "task": "model_observation",
                    "purpose": "obtain multimodal expert observations without granting truth authority",
                    "observer_ids": [p.observer_id for p in observers],
                    "collapse_correlated_observers": True,
                },
            ])
        if temporal_gap:
            tasks.extend([
                {
                    "task": "temporal_corroboration",
                    "purpose": "seek independent repetitions of the observed event ordering",
                    "preserve_event_time": True,
                },
                {
                    "task": "future_outcome_followup",
                    "purpose": "observe whether predicted successor events occur",
                    "prediction_is_not_truth": True,
                },
            ])
        if prediction_gap:
            tasks.append(
                {
                    "task": "prediction_novelty_followup",
                    "purpose": "seek independent observations explaining high recurrent prediction error",
                    "required_independence": True,
                    "prediction_is_not_truth": True,
                    "novelty": float(prediction_receipt.get("novelty") or 0.0),
                    "resolved_count": int(prediction_receipt.get("resolved_count") or 0),
                }
            )
        plan = {
            "schema_version": "xavi-memory-research-plan/v2",
            "needs_further_observation": needs_more,
            "base_object_id": base_object["base_object_id"],
            "modality": modality,
            "epistemic_status": str(assessment.get("epistemic_status") or "uncertain"),
            "recommended_observers": [p.observer_id for p in observers],
            "tasks": tasks,
            "runtime_execution_required": needs_more,
            "internet_search_allowed": bool(evidence_gap or prediction_gap),
            "datalake_search_allowed": needs_more,
            "temporal_followup_required": bool(temporal_gap),
            "prediction_followup_required": bool(prediction_gap),
            "prediction_receipt": prediction_receipt,
            "prediction_is_not_truth": True,
            "authority": "plan-only-no-truth-promotion",
        }
        plan["plan_digest"] = stable_digest(plan)
        return plan

    @staticmethod
    def _embedding_preferences(env_name: str, default: str) -> list[str]:
        raw = str(os.environ.get(env_name) or default)
        return [value.strip() for value in raw.split(",") if value.strip()]

    def _embedding_profile(
        self,
        *,
        preferences: list[str],
        exclude: set[str] | None = None,
    ) -> Any | None:
        excluded = {str(value) for value in (exclude or set()) if str(value)}
        profiles = getattr(self.faculty, "profiles", {})
        if not isinstance(profiles, dict):
            return None

        def eligible(profile: Any) -> bool:
            if profile is None:
                return False
            if str(getattr(profile, "observer_id", "")) in excluded:
                return False
            if not bool(getattr(profile, "enabled", False)) or not str(getattr(profile, "endpoint", "")):
                return False
            tasks = {str(value).lower() for value in (getattr(profile, "tasks", ()) or ())}
            return "embed" in tasks or "*" in tasks

        for observer_id in preferences:
            profile = profiles.get(observer_id)
            if eligible(profile):
                return profile
        fallback = [profile for profile in profiles.values() if eligible(profile)]
        fallback.sort(key=lambda profile: str(getattr(profile, "observer_id", "")))
        return fallback[0] if fallback else None

    def _paired_text_embeddings(
        self,
        *,
        base_object: dict[str, Any],
        text: str,
    ) -> dict[str, Any] | None:
        max_chars = max(128, min(int(os.environ.get("XAVI_MEMORY_LEARN_EMBED_MAX_CHARS", "4096")), 65536))
        bounded_text = str(text or "").strip()[:max_chars]
        if not bounded_text:
            return None
        input_profile = self._embedding_profile(
            preferences=self._embedding_preferences(
                "XAVI_MEMORY_LEARN_INPUT_EMBEDDERS",
                "bge-micro-v2,bge-large-en",
            )
        )
        if input_profile is None:
            return None
        input_id = str(getattr(input_profile, "observer_id", ""))
        teacher_profile = self._embedding_profile(
            preferences=self._embedding_preferences(
                "XAVI_MEMORY_LEARN_TEACHER_EMBEDDERS",
                "bge-large-en,stella-400m",
            ),
            exclude={input_id},
        )
        if teacher_profile is None:
            return None
        embedding_object = {**base_object, "modality": "text", "text": bounded_text}
        input_output = self.faculty.observe(input_profile, base_object=embedding_object, task="embed")
        teacher_output = self.faculty.observe(teacher_profile, base_object=embedding_object, task="embed")
        input_vector = _finite_vector(input_output.get("vector"))
        teacher_vector = _finite_vector(teacher_output.get("vector"))
        if not input_vector or not teacher_vector:
            return None
        return {
            "input_vector": input_vector,
            "teacher_vector": teacher_vector,
            "input_observer_id": input_id,
            "teacher_observer_id": str(getattr(teacher_profile, "observer_id", "")),
            "input_model": str(getattr(input_profile, "model", "")),
            "teacher_model": str(getattr(teacher_profile, "model", "")),
            "input_dim": len(input_vector),
            "teacher_dim": len(teacher_vector),
        }

    def _admit_learning_samples(
        self,
        *,
        base_object: dict[str, Any],
        outputs: list[dict[str, Any]],
        assessment: dict[str, Any],
        learning_receipt: dict[str, Any] | None = None,
        learning_text: str = "",
    ) -> list[dict[str, Any]]:
        admitted: list[dict[str, Any]] = []
        learning_receipt = dict(learning_receipt or {})
        if not bool(learning_receipt.get("candidate_training_eligible")):
            return admitted
        lineage_gate = learning_receipt.get("synthetic_lineage_gate")
        lineage_gate = dict(lineage_gate) if isinstance(lineage_gate, dict) else {}
        synthetic_group = str(lineage_gate.get("lineage_digest") or "") if lineage_gate.get("synthetic") else ""
        synthetic_source_kind = "witnessed_synthetic_observer" if lineage_gate.get("synthetic") else "witnessed_observer"
        epistemic_status = str(assessment["epistemic_status"])
        # A refuted assessment trains as a correction, never as support:
        # its samples carry the floor outcome (0.0, the minimum effective
        # training weight in the reservoir) and an explicit correction
        # marker, instead of the refuted item's own positive outcome.
        refuted = epistemic_status == "refuted"
        if epistemic_status not in {"supported", "refuted"}:
            return admitted
        for item in outputs:
            vector = _finite_vector(item.get("vector"))
            teacher = _finite_vector(item.get("teacher_vector") or item.get("target_vector"))
            if not vector or not teacher:
                continue
            record = self.distillation.reservoir.admit(
                modality=base_object["modality"],
                input_vector=vector,
                teacher_vector=teacher,
                teacher_id=str(item.get("observer_id") or item.get("model") or "unknown"),
                specialty=str(item.get("specialty") or "general"),
                provenance_digest=str(base_object["source_digest"]),
                group_id=str(item.get("group_id") or synthetic_group or ""),
                evidence_weight=float(assessment.get("evidence_quality") or 0.0),
                outcome_score=0.0 if refuted else item.get("outcome_score"),
                source_kind=(
                    f"{synthetic_source_kind}:refuted-correction"
                    if refuted
                    else synthetic_source_kind
                ),
            )
            admitted.append(
                {
                    **record.__dict__,
                    "training_role": "correction" if refuted else "support",
                    "epistemic_status": epistemic_status,
                }
            )
        if admitted:
            return admitted

        evidence_text = str(learning_text or "").strip()
        if not evidence_text:
            evidence_text = "\n".join(
                str(value).strip()
                for item in outputs
                for value in (item.get("text"), item.get("value"))
                if isinstance(value, str) and str(value).strip()
            )
        if not evidence_text:
            return admitted
        try:
            pair = self._paired_text_embeddings(base_object=base_object, text=evidence_text)
        except Exception as exc:
            self._last_learning_admission = {
                "status": "embedding-pair-failed",
                "error_type": type(exc).__name__,
                "error": str(exc)[:512],
                "candidate_training_eligible": True,
                "created_at_ms": int(time.time() * 1000),
            }
            return admitted
        if not pair:
            self._last_learning_admission = {
                "status": "embedding-pair-unavailable",
                "candidate_training_eligible": True,
                "created_at_ms": int(time.time() * 1000),
            }
            return admitted

        provenance_digest = stable_digest(
            {
                "source_digest": str(base_object["source_digest"]),
                "assessment_digest": str(assessment.get("assessment_digest") or ""),
                "learning_receipt_digest": str(learning_receipt.get("receipt_digest") or ""),
                "input_observer_id": pair["input_observer_id"],
                "teacher_observer_id": pair["teacher_observer_id"],
            }
        )
        record = self.distillation.reservoir.admit(
            modality=base_object["modality"],
            input_vector=pair["input_vector"],
            teacher_vector=pair["teacher_vector"],
            teacher_id=f"semantic:{pair['teacher_observer_id']}",
            specialty="semantic-replay",
            provenance_digest=provenance_digest,
            group_id=str(synthetic_group or base_object["source_digest"]),
            evidence_weight=float(assessment.get("evidence_quality") or 0.0),
            outcome_score=0.0 if refuted else None,
            source_kind=(
                f"{synthetic_source_kind}:paired-embeddings:"
                f"{pair['input_observer_id']}->{pair['teacher_observer_id']}"
                + (":refuted-correction" if refuted else "")
            ),
        )
        admitted_record = {
            **record.__dict__,
            "input_observer_id": pair["input_observer_id"],
            "teacher_observer_id": pair["teacher_observer_id"],
            "input_model": pair["input_model"],
            "teacher_model": pair["teacher_model"],
            "input_dim": pair["input_dim"],
            "teacher_dim": pair["teacher_dim"],
            "embedding_pair_is_evidence_not_truth": True,
            "training_role": "correction" if refuted else "support",
            "epistemic_status": epistemic_status,
        }
        admitted.append(admitted_record)
        self._last_learning_admission = {
            "status": "admitted-paired-embedding",
            **admitted_record,
            "created_at_ms": int(time.time() * 1000),
        }
        return admitted

    def ingest(
        self,
        payload: dict[str, Any],
        *,
        user_id: str | None = None,
        agent_id: str | None = None,
        thread_id: str | None = None,
    ) -> dict[str, Any]:
        source = dict(payload.get("base_object") or payload)
        base_object = self.archive.preserve(source)
        modality = base_object["modality"]
        ingested_at_ms = int(time.time() * 1000)

        record = {
            "kind": str(source.get("kind") or "base_object"),
            "modality": modality,
            "text": str(source.get("text") or payload.get("text") or ""),
            "data": source.get("data"),
            "derived_records": [dict(item) for item in payload.get("derived_records") or [] if isinstance(item, dict)],
            "source_ref": base_object["source_ref"] or base_object["storage_ref"],
            "source_digest": base_object["source_digest"],
            "created_at_ms": base_object["created_at_ms"],
            "confidence": float(payload.get("confidence", 0.5)),
            "metadata": {
                **dict(source.get("metadata") or {}),
                "base_object": base_object,
                "ingested_at_ms": ingested_at_ms,
            },
        }
        graph_fragment = normalise_record(
            record,
            default_modality=modality,
            source_kind="xavi-memory-base-object",
            observer_id="xavi-memory-ingest",
        )

        outputs = [dict(x) for x in payload.get("observer_outputs") or [] if isinstance(x, dict)]
        faculty_result = {"selected": [], "outputs": [], "errors": []}
        if bool(payload.get("run_observers", True)):
            faculty_result = self.faculty.observe_many(
                base_object=base_object,
                modality=modality,
                task=str(payload.get("observer_task") or "observe"),
                question=str(payload.get("question") or ""),
                context=dict(payload.get("observer_context") or {}),
                limit=max(1, min(int(payload.get("observer_limit", 4)), 16)),
                prefer_recurrent=True,
            )
            outputs.extend(faculty_result["outputs"])

        assessment = assess_evidence(outputs)
        objects = graph_fragment.get("objects") or graph_fragment.get("meta_objects") or []
        root_id = ""
        if isinstance(objects, list) and objects:
            root_id = str(objects[0].get("meta_object_id") or "")
        elif isinstance(graph_fragment.get("root"), dict):
            root_id = str(graph_fragment["root"].get("meta_object_id") or "")
        if root_id:
            observations = list(graph_fragment.get("observations") or [])
            observations.extend(self._observer_to_observation(root_id, item, base_object) for item in outputs)
            graph_fragment["observations"] = observations
        graph_fragment.setdefault("metadata", {})
        graph_fragment["metadata"]["base_object"] = base_object
        graph_fragment["metadata"]["evidence_assessment"] = assessment
        graph_fragment, temporal_receipt = self.temporal.derive(graph_fragment)
        graph_fragment["metadata"]["temporal_witness_receipt"] = temporal_receipt
        graph_fragment["fragment_digest"] = stable_digest(
            {k: v for k, v in graph_fragment.items() if k != "fragment_digest"}
        )

        observer_vector = self._aggregate_vector(outputs)
        temporal_vector = self.temporal.prediction_features(temporal_receipt)
        vector = (list(observer_vector) + temporal_vector) if observer_vector else temporal_vector
        research = self.research_plan(
            modality=modality,
            assessment=assessment,
            base_object=base_object,
            temporal_receipt=temporal_receipt,
        )
        investigation = None
        if research["needs_further_observation"]:
            investigation = self.investigations.enqueue(
                base_object_id=base_object["base_object_id"],
                plan=research,
                assessment_digest=str(assessment.get("assessment_digest") or ""),
                temporal_digest=str(temporal_receipt.get("receipt_digest") or ""),
                priority=80 if assessment.get("epistemic_status") == "contested" else 60,
                reason="evidence-or-temporal-gap",
            )
        outcome_witnessed = bool(payload.get("outcome_witnessed", False))
        validation_passed = assessment["epistemic_status"] in {"supported", "refuted"} and not research["needs_further_observation"]
        learning = {
            "outcome_witnessed": outcome_witnessed,
            "temporal_credit_available": bool(payload.get("temporal_credit_available", outcome_witnessed)),
            "dependency_credit_available": bool(payload.get("dependency_credit_available", True)),
            "validation_passed": bool(payload.get("validation_passed", validation_passed)),
        }
        metadata = {
            "graph_fragment": graph_fragment,
            "base_object": base_object,
            "evidence": {
                "support": assessment["support"],
                "contradictions": assessment["refute"],
                "source_witnesses": assessment["groups"],
                "assessment_digest": assessment["assessment_digest"],
            },
            "provenance": {
                "source": base_object["source_ref"] or base_object["storage_ref"],
                "source_kind": "base_object",
                "source_digest": base_object["source_digest"],
                "observer_id": "xavi-memory-full-cell",
            },
            "freshness": dict(payload.get("freshness") or {"observed_at": ingested_at_ms, "source_created_at_ms": base_object["created_at_ms"]}),
            "dependencies": list(payload.get("dependencies") or []),
            "epistemic_status": assessment["epistemic_status"],
            "memory_tier": str(payload.get("memory_tier") or "recent"),
            "learning": learning,
            "addressable": True,
            "evidence_quality": assessment["evidence_quality"],
            "research_plan": research,
            "temporal_witness_receipt": temporal_receipt,
            "investigation": investigation or {},
        }
        summary = str(payload.get("summary") or source.get("text") or f"{modality} base object {base_object['base_object_id']}")
        result = self.authority.step(
            prompt=summary,
            response_text=json.dumps(
                {
                    "epistemic_status": assessment["epistemic_status"],
                    "support": assessment["support"],
                    "refute": assessment["refute"],
                    "uncertain": assessment["uncertain"],
                },
                separators=(",", ":"),
                sort_keys=True,
            ),
            requested_action="observe",
            evidence_quality=float(assessment["evidence_quality"]),
            input_vector=vector,
            modality=modality,
            metadata=metadata,
            user_id=user_id,
            agent_id=agent_id,
            thread_id=thread_id,
        )
        gates = result.get("gates") if isinstance(result.get("gates"), dict) else {}
        prediction_gate = gates.get("prediction") if isinstance(gates.get("prediction"), dict) else {}
        learning_gate = gates.get("learning") if isinstance(gates.get("learning"), dict) else {}
        prediction_investigation = None
        if bool(prediction_gate.get("evidence_gap_signal")):
            research = self.research_plan(
                modality=modality,
                assessment=assessment,
                base_object=base_object,
                temporal_receipt=temporal_receipt,
                prediction_receipt=prediction_gate,
            )
            prediction_investigation = self.investigations.enqueue(
                base_object_id=base_object["base_object_id"],
                plan=research,
                assessment_digest=str(assessment.get("assessment_digest") or ""),
                temporal_digest=str(temporal_receipt.get("receipt_digest") or ""),
                priority=90 if assessment.get("epistemic_status") == "contested" else 75,
                reason="prediction-novelty-gap",
            )
            if investigation is None:
                investigation = prediction_investigation

        temporal_index = self.temporal.commit_fragment(graph_fragment)
        pattern_index = {
            "status": "not-indexed",
            "pattern_index_is_evidence_not_truth": True,
            "truth_authority": False,
            "memory_authority": False,
            "learning_authority": False,
            "promotion_authority": False,
        }
        try:
            pattern_index = {
                "status": "indexed",
                **ingest_temporal_fragment_patterns(self.witness_patterns, graph_fragment),
            }
        except Exception as exc:
            pattern_index = {
                **pattern_index,
                "status": "degraded",
                "error_type": type(exc).__name__,
                "error": str(exc)[:512],
            }
        learning_samples = self._admit_learning_samples(
            base_object=base_object,
            outputs=outputs,
            assessment=assessment,
            learning_receipt=learning_gate,
            learning_text=str(record.get("text") or ""),
        )
        return {
            "schema_version": CELL_SCHEMA_VERSION,
            "base_object": base_object,
            "observer_batch": faculty_result,
            "evidence_assessment": assessment,
            "temporal_witness": temporal_receipt,
            "temporal_index": temporal_index,
            "witness_chain_patterns": pattern_index,
            "research_plan": research,
            "investigation": investigation,
            "prediction_investigation": prediction_investigation,
            "learning_gate_receipt": learning_gate,
            "learning_samples_admitted": learning_samples,
            "memory": result,
        }

    def predict_temporal(self, *, source_signature: str, horizon_ms: int | None = None, limit: int = 12) -> dict[str, Any]:
        return self.temporal.predict(source_signature=source_signature, horizon_ms=horizon_ms, limit=limit)

    def _learning_operation_lock(self) -> threading.RLock:
        lock = getattr(self, "_learning_lock", None)
        if lock is None:
            lock = threading.RLock()
            self._learning_lock = lock
        return lock

    @contextmanager
    def _learning_operation_guard(self):
        with self._learning_operation_lock():
            state = getattr(self, "_learning_lock_state", None)
            if state is None:
                state = threading.local()
                self._learning_lock_state = state
            depth = int(getattr(state, "depth", 0))
            lock_path = getattr(self, "_learning_lock_path", None)
            fd: int | None = None
            if depth == 0 and lock_path is not None:
                lock_path = Path(lock_path)
                lock_path.parent.mkdir(parents=True, exist_ok=True)
                fd = os.open(lock_path, os.O_RDWR | os.O_CREAT, 0o600)
                try:
                    fcntl.flock(fd, fcntl.LOCK_EX)
                except Exception:
                    os.close(fd)
                    raise
                state.fd = fd
            state.depth = depth + 1
            try:
                yield
            finally:
                state.depth = max(0, int(getattr(state, "depth", 1)) - 1)
                if state.depth == 0:
                    held_fd = getattr(state, "fd", None)
                    if held_fd is not None:
                        try:
                            fcntl.flock(held_fd, fcntl.LOCK_UN)
                        finally:
                            os.close(held_fd)
                            delattr(state, "fd")

    def backfill_semantic_training(self, *, limit: int = 16) -> dict[str, Any]:
        with self._learning_operation_guard():
            return self.semantic_backfill.process(limit=limit)

    def self_manage_learning_once(
        self,
        *,
        backfill_limit: int = 16,
        min_unconsumed_train: int = 32,
        batch_limit: int = 64,
        holdout_limit: int = 256,
        epochs: int = 1,
        learning_rate: float = 0.001,
        canary_min_holdout: int = 8,
        canary_max_regression: float = 0.02,
    ) -> dict[str, Any]:
        with self._learning_operation_guard():
            return self._self_manage_learning_once(
                backfill_limit=backfill_limit,
                min_unconsumed_train=min_unconsumed_train,
                batch_limit=batch_limit,
                holdout_limit=holdout_limit,
                epochs=epochs,
                learning_rate=learning_rate,
                canary_min_holdout=canary_min_holdout,
                canary_max_regression=canary_max_regression,
            )

    def _self_manage_learning_once(
        self,
        *,
        backfill_limit: int = 16,
        min_unconsumed_train: int = 32,
        batch_limit: int = 64,
        holdout_limit: int = 256,
        epochs: int = 1,
        learning_rate: float = 0.001,
        canary_min_holdout: int = 8,
        canary_max_regression: float = 0.02,
    ) -> dict[str, Any]:
        backfill = self.backfill_semantic_training(limit=backfill_limit)
        canary: dict[str, Any] = {"status": "inactive"}
        promotion_integrity: dict[str, Any] = {"status": "inactive"}

        try:
            active_promotion = self.learning_authority.latest_active_promotion()
        except Exception as exc:
            return {
                "schema_version": "xavi-memory-learning-self-management/v1",
                "action": "safety-blocked",
                "reason": "promotion-ledger-integrity-error",
                "error_type": type(exc).__name__,
                "error": str(exc)[:512],
                "backfill": backfill,
                "canary": canary,
                "promotion_integrity": {"status": "error"},
                "automatic_training": True,
                "automatic_promotion": True,
                "automatic_demotion": True,
                "candidate_self_promotion": False,
                "candidate_self_demotion": False,
                "promotion_authority": "xavi-memory-non-neural-policy",
            }

        if active_promotion:
            try:
                promotion_integrity = self.learning_authority.validate_promotion_state(active_promotion)
            except Exception as exc:
                return {
                    "schema_version": "xavi-memory-learning-self-management/v1",
                    "action": "safety-blocked",
                    "reason": "active-promotion-safety-evidence-invalid",
                    "error_type": type(exc).__name__,
                    "error": str(exc)[:512],
                    "backfill": backfill,
                    "canary": {"status": "blocked"},
                    "promotion_integrity": {
                        "status": "error",
                        "promotion_digest": str(active_promotion.get("promotion_digest") or ""),
                    },
                    "automatic_training": True,
                    "automatic_promotion": True,
                    "automatic_demotion": True,
                    "candidate_self_promotion": False,
                    "candidate_self_demotion": False,
                    "promotion_authority": "xavi-memory-non-neural-policy",
                }

            rollback_npz = Path(str(active_promotion.get("rollback_checkpoint") or ""))
            minimum_groups = max(1, int(getattr(self.learning_authority, "min_holdout_groups", 2)))
            try:
                canary = self.distillation.evaluate_checkpoint_pair(
                    candidate_base=self.distillation.incumbent_base,
                    baseline_base=rollback_npz.with_suffix(""),
                    holdout_limit=max(int(canary_min_holdout), int(holdout_limit), minimum_groups),
                    admitted_after_ms=int(active_promotion.get("promoted_at_ms") or 0),
                )
            except Exception as exc:
                return {
                    "schema_version": "xavi-memory-learning-self-management/v1",
                    "action": "safety-blocked",
                    "reason": "canary-evaluation-error",
                    "error_type": type(exc).__name__,
                    "error": str(exc)[:512],
                    "backfill": backfill,
                    "canary": {"status": "error"},
                    "promotion_integrity": promotion_integrity,
                    "automatic_training": True,
                    "automatic_promotion": True,
                    "automatic_demotion": True,
                    "candidate_self_promotion": False,
                    "candidate_self_demotion": False,
                    "promotion_authority": "xavi-memory-non-neural-policy",
                }

            relative_regression = canary.get("relative_regression")
            canary_ready = (
                int(canary.get("sample_count") or 0) >= int(canary_min_holdout)
                and int(canary.get("group_count") or 0) >= minimum_groups
                and int(canary.get("provenance_count") or 0) >= minimum_groups
            )
            canary.update(
                {
                    "status": "evaluated" if canary_ready else "collecting",
                    "minimum_holdout": int(canary_min_holdout),
                    "minimum_groups": minimum_groups,
                    "minimum_provenance": minimum_groups,
                    "maximum_relative_regression": float(canary_max_regression),
                    "independence_satisfied": canary_ready,
                }
            )
            if (
                canary_ready
                and relative_regression is not None
                and float(relative_regression) > float(canary_max_regression)
            ):
                reversion = self.learning_authority.revert(
                    active_promotion,
                    reason="fresh-holdout-canary-regression",
                    evidence=canary,
                )
                return {
                    "schema_version": "xavi-memory-learning-self-management/v1",
                    "action": "demoted",
                    "backfill": backfill,
                    "canary": canary,
                    "promotion_integrity": promotion_integrity,
                    "reversion": reversion,
                    "automatic_training": True,
                    "automatic_promotion": True,
                    "automatic_demotion": True,
                    "candidate_self_promotion": False,
                    "candidate_self_demotion": False,
                    "promotion_authority": "xavi-memory-non-neural-policy",
                }
            if canary.get("status") == "collecting":
                # Do not replace an incumbent before its post-promotion canary has
                # accumulated enough fresh independent holdout evidence. Otherwise
                # repeated promotions can continually reset the canary window.
                return {
                    "schema_version": "xavi-memory-learning-self-management/v1",
                    "action": "canary-collecting",
                    "backfill": backfill,
                    "canary": canary,
                    "promotion_integrity": promotion_integrity,
                    "automatic_training": True,
                    "automatic_promotion": True,
                    "automatic_demotion": True,
                    "candidate_self_promotion": False,
                    "candidate_self_demotion": False,
                    "promotion_authority": "xavi-memory-non-neural-policy",
                }

        reservoir = self.distillation.reservoir.status()
        unconsumed = int(reservoir.get("unconsumed_train_count") or 0)
        holdout = int(reservoir.get("holdout_count") or 0)
        requirements = {
            "minimum_unconsumed_train": unconsumed >= max(1, int(min_unconsumed_train)),
            "minimum_holdout": holdout >= int(self.learning_authority.min_holdout_samples),
        }
        if not all(requirements.values()):
            return {
                "schema_version": "xavi-memory-learning-self-management/v1",
                "action": "idle",
                "requirements": requirements,
                "reservoir": reservoir,
                "backfill": backfill,
                "canary": canary,
                "promotion_integrity": promotion_integrity,
                "automatic_training": True,
                "automatic_promotion": True,
                "automatic_demotion": True,
                "candidate_self_promotion": False,
                "candidate_self_demotion": False,
                "promotion_authority": "xavi-memory-non-neural-policy",
            }

        result = self.train_candidate(
            auto_promote=True,
            batch_limit=max(1, int(batch_limit)),
            holdout_limit=max(int(self.learning_authority.min_holdout_samples), int(holdout_limit)),
            epochs=max(1, int(epochs)),
            learning_rate=float(learning_rate),
        )
        if bool(result.get("safety_blocked")):
            return {
                "schema_version": "xavi-memory-learning-self-management/v1",
                "action": "safety-blocked",
                "requirements": requirements,
                "reservoir": self.distillation.reservoir.status(),
                "backfill": backfill,
                "canary": canary,
                "promotion_integrity": result.get("incumbent_integrity") or promotion_integrity,
                **result,
                "automatic_training": True,
                "automatic_promotion": True,
                "automatic_demotion": True,
                "candidate_self_promotion": False,
                "candidate_self_demotion": False,
            }
        return {
            "schema_version": "xavi-memory-learning-self-management/v1",
            "action": "trained",
            "requirements": requirements,
            "reservoir": self.distillation.reservoir.status(),
            "backfill": backfill,
            "canary": canary,
            "promotion_integrity": promotion_integrity,
            **result,
            "automatic_training": True,
            "automatic_promotion": True,
            "automatic_demotion": True,
            "candidate_self_promotion": False,
            "candidate_self_demotion": False,
        }

    def _active_incumbent_integrity(self) -> dict[str, Any]:
        latest = getattr(self.learning_authority, "latest_active_promotion", None)
        if not callable(latest):
            return {
                "status": "inactive",
                "authority": False,
                "legacy_authority_without_promotion_ledger": True,
            }
        try:
            active = latest()
        except Exception as exc:
            return {
                "status": "error",
                "reason": "promotion-ledger-integrity-error",
                "error_type": type(exc).__name__,
                "error": str(exc)[:512],
                "authority": False,
            }
        if not active:
            return {"status": "inactive", "authority": False}
        try:
            validation = dict(self.learning_authority.validate_promotion_state(active) or {})
        except Exception as exc:
            return {
                "status": "error",
                "reason": "active-incumbent-integrity-error",
                "error_type": type(exc).__name__,
                "error": str(exc)[:512],
                "promotion_digest": str(active.get("promotion_digest") or ""),
                "authority": False,
            }
        if str(validation.get("status") or "").lower() != "ok":
            return {
                **validation,
                "status": "error",
                "reason": "active-incumbent-integrity-error",
                "authority": False,
            }
        return {**validation, "status": "ok", "authority": False}

    def train_candidate(self, *, auto_promote: bool = True, **kwargs: Any) -> dict[str, Any]:
        with self._learning_operation_guard():
            incumbent_integrity = self._active_incumbent_integrity()
            if incumbent_integrity.get("status") == "error":
                reason = str(incumbent_integrity.get("reason") or "active-incumbent-integrity-error")
                return {
                    "candidate": None,
                    "promotion_gate": {
                        "authorized": False,
                        "reasons": [reason],
                        "promotion_authority": "xavi-memory-non-neural-policy",
                    },
                    "promotion": None,
                    "incumbent_integrity": incumbent_integrity,
                    "safety_blocked": True,
                    "reason": reason,
                    "automatic_policy_promotion_enabled": bool(auto_promote),
                    "candidate_self_promotion": False,
                }
            candidate = self.distillation.train_candidate(**kwargs)
            promotion_gate = self.learning_authority.evaluate(candidate)
            promotion = None
            if auto_promote and bool(promotion_gate.get("authorized")):
                promotion = self.learning_authority.promote(candidate, promotion_gate)
            return {
                "candidate": candidate,
                "promotion_gate": promotion_gate,
                "promotion": promotion,
                "incumbent_integrity": incumbent_integrity,
                "safety_blocked": False,
                "automatic_policy_promotion_enabled": bool(auto_promote),
                "candidate_self_promotion": False,
            }

    def status(self) -> dict[str, Any]:
        self_management_enabled = os.environ.get(
            "XAVI_MEMORY_LEARNING_SELF_MANAGE_ENABLED", "1"
        ).strip().lower() not in {"0", "false", "no", "off"}
        return {
            "schema_version": CELL_SCHEMA_VERSION,
            "state_dim": self.authority.state_dim,
            "faculty": self.faculty.list(),
            "distillation": self.distillation.status(),
            "semantic_backfill": self.semantic_backfill.status(),
            "last_learning_admission": dict(self._last_learning_admission),
            "learning_serialization": {
                "enabled": True,
                "scope": "shared-data-learning-operations",
                "lock": "threading.RLock+fcntl.flock",
                "cross_process": getattr(self, "_learning_lock_path", None) is not None,
                "lock_path": str(getattr(self, "_learning_lock_path", "") or ""),
                "candidate_self_authority": False,
            },
            "temporal_graph": self.temporal_store.stats(),
            "witness_chain_patterns": self.witness_patterns.stats(),
            "investigations": self.investigations.status(),
            "base_object_archive": str(self.archive.root),
            "model_agnostic": True,
            "multimodal": True,
            "temporal_witness_reasoning": True,
            "autonomous_research_planning": True,
            "witness_gated": True,
            "automatic_training": self_management_enabled,
            "automatic_policy_checkpoint_promotion": self_management_enabled,
            "automatic_demotion": self_management_enabled,
            "candidate_self_promotion": False,
            "promotion_authority": "xavi-memory-non-neural-policy",
        }
