from __future__ import annotations

import hashlib
import json
from typing import Any, Iterable

META_OBJECT_SCHEMA_VERSION = "wgrnn-meta-object/v1"
OBSERVATION_SCHEMA_VERSION = "wgrnn-universal-observation/v1"
EDGE_SCHEMA_VERSION = "wgrnn-meta-edge/v1"
HYPEREDGE_SCHEMA_VERSION = "wgrnn-meta-hyperedge/v1"
FRAGMENT_SCHEMA_VERSION = "wgrnn-temporal-hypergraph-fragment/v1"

CORE_RELATION_TYPES = frozenset(
    {
        "child_of",
        "contains",
        "derived_from",
        "same_as",
        "transformation_of",
        "references",
        "co_occurs_with",
        "temporally_precedes",
        "temporally_overlaps",
        "temporal_sequence",
        "supports",
        "contradicts",
        "predicts",
        "contrasts_with",
        "responds_to",
        "possibly_encodes",
    }
)


def _canonical(value: Any) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str).encode("utf-8")


def stable_digest(value: Any) -> str:
    return "shake256-512:" + hashlib.shake_256(_canonical(value)).hexdigest(64)


def _mapping(value: Any) -> dict[str, Any]:
    return dict(value) if isinstance(value, dict) else {}


def _items(value: Any) -> list[Any]:
    if value is None:
        return []
    if isinstance(value, (list, tuple)):
        return list(value)
    return [value]


def _clean_refs(values: Iterable[Any]) -> list[str]:
    refs: set[str] = set()
    for value in values:
        if isinstance(value, dict):
            ref = str(value.get("meta_object_id") or value.get("edge_id") or value.get("hyperedge_id") or "").strip()
        else:
            ref = str(value or "").strip()
        if ref:
            refs.add(ref)
    return sorted(refs)


def _object_identity_seed(
    *,
    object_class: str,
    modality: str,
    identity_key: Any,
    provenance: dict[str, Any],
    temporal_extent: dict[str, Any],
    spatial_extent: dict[str, Any],
) -> dict[str, Any]:
    if identity_key not in (None, "", {}, []):
        identity = identity_key
    else:
        identity = {
            "source_ref": provenance.get("source_ref"),
            "source_digest": provenance.get("source_digest"),
            "history_event_id": provenance.get("history_event_id"),
            "coordinates": provenance.get("coordinates"),
            "temporal_extent": temporal_extent,
            "spatial_extent": spatial_extent,
        }
    return {
        "schema_version": META_OBJECT_SCHEMA_VERSION,
        "object_class": str(object_class),
        "modality": str(modality),
        "identity": identity,
    }


def make_observation(
    *,
    meta_object_id: str,
    value: Any,
    observer_id: str,
    observer_kind: str = "model",
    model: str | None = None,
    model_version: str | None = None,
    confidence: float = 0.5,
    temporal_extent: dict[str, Any] | None = None,
    spatial_extent: dict[str, Any] | None = None,
    provenance: dict[str, Any] | None = None,
    epistemic_class: str = "machine_derived",
    independence_group: str | None = None,
    group_id: str | None = None,
    observed_at_ms: int | None = None,
    metadata: dict[str, Any] | None = None,
) -> dict[str, Any]:
    """Create one append-only universal expert observation.

    Observation identity includes the observer, source coordinates, time and value,
    so disagreeing experts coexist instead of overwriting one another.
    """
    meta_object_id = str(meta_object_id or "").strip()
    observer_id = str(observer_id or "").strip()
    if not meta_object_id or not observer_id:
        raise ValueError("meta_object_id and observer_id are required")
    provenance = _mapping(provenance)
    temporal_extent = _mapping(temporal_extent)
    spatial_extent = _mapping(spatial_extent)
    if observed_at_ms is None:
        observed_at_ms = int(
            provenance.get("created_at_ms")
            or temporal_extent.get("start_ms")
            or temporal_extent.get("timestamp_ms")
            or 0
        )
    resolved_independence_group = str(independence_group or group_id or "")
    body = {
        "schema_version": OBSERVATION_SCHEMA_VERSION,
        "meta_object_id": meta_object_id,
        "value": value,
        "observer_id": observer_id,
        "observer_kind": str(observer_kind or "unknown"),
        "model": str(model or ""),
        "model_version": str(model_version or ""),
        "confidence": max(0.0, min(float(confidence), 1.0)),
        "observed_at_ms": int(observed_at_ms),
        "temporal_extent": temporal_extent,
        "spatial_extent": spatial_extent,
        "provenance": provenance,
        "epistemic_class": str(epistemic_class or "unknown"),
        "independence_group": resolved_independence_group,
        # Legacy alias retained while older Memory/observer consumers migrate.
        "group_id": resolved_independence_group,
        "metadata": _mapping(metadata),
    }
    body["observation_id"] = stable_digest(body)
    return body


def make_edge(
    *,
    relation_type: str,
    source_id: str,
    target_id: str,
    confidence: float = 0.5,
    provenance: dict[str, Any] | None = None,
    epistemic_state: str = "hypothesis",
    temporal_extent: dict[str, Any] | None = None,
    metadata: dict[str, Any] | None = None,
) -> dict[str, Any]:
    relation_type = str(relation_type or "").strip()
    source_id = str(source_id or "").strip()
    target_id = str(target_id or "").strip()
    if not relation_type or not source_id or not target_id:
        raise ValueError("relation_type, source_id and target_id are required")
    body = {
        "schema_version": EDGE_SCHEMA_VERSION,
        "relation_type": relation_type,
        "source_id": source_id,
        "target_id": target_id,
        "confidence": max(0.0, min(float(confidence), 1.0)),
        "epistemic_state": str(epistemic_state or "unknown"),
        "temporal_extent": _mapping(temporal_extent),
        "provenance": _mapping(provenance),
        "metadata": _mapping(metadata),
        "core_relation": relation_type in CORE_RELATION_TYPES,
    }
    body["edge_id"] = stable_digest(body)
    return body


def make_hyperedge(
    *,
    relation_type: str,
    member_ids: Iterable[str],
    confidence: float = 0.5,
    provenance: dict[str, Any] | None = None,
    epistemic_state: str = "hypothesis",
    temporal_extent: dict[str, Any] | None = None,
    direction: dict[str, Any] | None = None,
    metadata: dict[str, Any] | None = None,
) -> dict[str, Any]:
    relation_type = str(relation_type or "").strip()
    members = sorted({str(value or "").strip() for value in member_ids if str(value or "").strip()})
    if not relation_type or len(members) < 2:
        raise ValueError("hyperedges require relation_type and at least two distinct members")
    body = {
        "schema_version": HYPEREDGE_SCHEMA_VERSION,
        "relation_type": relation_type,
        "member_ids": members,
        "direction": _mapping(direction),
        "confidence": max(0.0, min(float(confidence), 1.0)),
        "epistemic_state": str(epistemic_state or "unknown"),
        "temporal_extent": _mapping(temporal_extent),
        "provenance": _mapping(provenance),
        "metadata": _mapping(metadata),
    }
    body["hyperedge_id"] = stable_digest(body)
    return body


def make_meta_object(
    *,
    object_class: str,
    modality: str = "unknown",
    identity_key: Any = None,
    attributes: dict[str, Any] | None = None,
    temporal_extent: dict[str, Any] | None = None,
    spatial_extent: dict[str, Any] | None = None,
    provenance: dict[str, Any] | None = None,
    confidence: float = 0.5,
    epistemic_state: str = "observed",
    children: Iterable[dict[str, Any]] | None = None,
    derived_from: Iterable[Any] | None = None,
    observations: Iterable[dict[str, Any]] | None = None,
    edges: Iterable[dict[str, Any]] | None = None,
    hyperedges: Iterable[dict[str, Any]] | None = None,
    metadata: dict[str, Any] | None = None,
) -> dict[str, Any]:
    """Create a recursively nestable meta-object with stable identity.

    No schema depth limit is imposed. Practical traversal budgets belong to callers,
    not the representation, so a relationship or transformation can itself become
    another meta-object later.
    """
    object_class = str(object_class or "").strip()
    modality = str(modality or "unknown").strip() or "unknown"
    if not object_class:
        raise ValueError("object_class is required")
    provenance = _mapping(provenance)
    temporal_extent = _mapping(temporal_extent)
    spatial_extent = _mapping(spatial_extent)
    seed = _object_identity_seed(
        object_class=object_class,
        modality=modality,
        identity_key=identity_key,
        provenance=provenance,
        temporal_extent=temporal_extent,
        spatial_extent=spatial_extent,
    )
    meta_object_id = stable_digest(seed)
    child_objects = [dict(child) for child in _items(children) if isinstance(child, dict)]
    body = {
        "schema_version": META_OBJECT_SCHEMA_VERSION,
        "meta_object_id": meta_object_id,
        "object_class": object_class,
        "modality": modality,
        "attributes": _mapping(attributes),
        "temporal_extent": temporal_extent,
        "spatial_extent": spatial_extent,
        "provenance": provenance,
        "confidence": max(0.0, min(float(confidence), 1.0)),
        "epistemic_state": str(epistemic_state or "unknown"),
        "children": child_objects,
        "child_ids": _clean_refs(child_objects),
        "derived_from": _clean_refs(_items(derived_from)),
        "observations": [dict(item) for item in _items(observations) if isinstance(item, dict)],
        "edges": [dict(item) for item in _items(edges) if isinstance(item, dict)],
        "hyperedges": [dict(item) for item in _items(hyperedges) if isinstance(item, dict)],
        "metadata": _mapping(metadata),
        "non_collapse": {
            "observation_is_not_truth": True,
            "derived_object_is_not_source_evidence": True,
            "meta_object_is_not_identity_authority": True,
        },
    }
    body["object_digest"] = stable_digest({key: value for key, value in body.items() if key != "object_digest"})
    return body


def _with_observation(meta_object: dict[str, Any], observation: dict[str, Any]) -> dict[str, Any]:
    result = dict(meta_object)
    result["observations"] = list(result.get("observations") or []) + [dict(observation)]
    result["object_digest"] = stable_digest({key: value for key, value in result.items() if key != "object_digest"})
    return result


def build_autobiographical_meta_fragment(memory: dict[str, Any]) -> dict[str, Any]:
    """Project one autobiographical memory into a minimal temporal graph fragment.

    The history event remains the source-evidence anchor. The derived autobiographical
    meta-object points back to it; neither node gains SELF_KERNEL or truth authority.
    """
    provenance = _mapping(memory.get("provenance"))
    memory_id = str(memory.get("memory_id") or "").strip()
    if not memory_id:
        raise ValueError("autobiographical memory requires memory_id")
    occurred_at_ms = int(memory.get("occurred_at_ms") or provenance.get("created_at_ms") or 0)
    temporal_extent = {"start_ms": occurred_at_ms, "end_ms": occurred_at_ms}
    source_identity = provenance.get("history_event_id") or provenance.get("event_digest") or provenance.get("history_row_id")
    source = make_meta_object(
        object_class="source_history_event",
        modality="event",
        identity_key={"history_event": source_identity},
        attributes={
            "event_type": memory.get("event_type"),
            "actor": memory.get("actor"),
            "stream": provenance.get("stream"),
            "source": provenance.get("source"),
        },
        temporal_extent=temporal_extent,
        provenance=provenance,
        confidence=1.0 if provenance.get("witness_id") else 0.72,
        epistemic_state="source_evidence",
        metadata={"authority": "source-evidence-anchor"},
    )
    root = make_meta_object(
        object_class="autobiographical_event",
        modality="memory",
        identity_key={"memory_id": memory_id},
        attributes={
            "memory_tier": memory.get("memory_tier"),
            "event_type": memory.get("event_type"),
            "actor": memory.get("actor"),
            "tags": list(memory.get("tags") or []),
            "derived_excerpt": memory.get("derived_excerpt"),
        },
        temporal_extent=temporal_extent,
        provenance=provenance,
        confidence=float(memory.get("confidence") or 0.0),
        epistemic_state="witnessed_derived_memory" if provenance.get("witness_id") else "derived_candidate",
        derived_from=[source["meta_object_id"]],
        metadata={
            "memory_id": memory_id,
            "memory_schema_version": memory.get("schema_version"),
            "authority": "candidate-observation-only",
        },
    )
    observation = make_observation(
        meta_object_id=root["meta_object_id"],
        value={
            "event_type": memory.get("event_type"),
            "memory_tier": memory.get("memory_tier"),
            "derived_excerpt": memory.get("derived_excerpt"),
        },
        observer_id="wgrnn-autobiographical-projector",
        observer_kind="derived_observer",
        model="wgrnn-autobiographical-projector",
        model_version=str(memory.get("schema_version") or ""),
        confidence=float(memory.get("confidence") or 0.0),
        temporal_extent=temporal_extent,
        provenance=provenance,
        epistemic_class="derived_memory",
        group_id="wgrnn-autobiographical-projector",
        observed_at_ms=occurred_at_ms,
    )
    root = _with_observation(root, observation)
    edge = make_edge(
        relation_type="derived_from",
        source_id=root["meta_object_id"],
        target_id=source["meta_object_id"],
        confidence=float(memory.get("confidence") or 0.0),
        provenance=provenance,
        epistemic_state="witnessed" if provenance.get("witness_id") else "candidate",
        temporal_extent=temporal_extent,
    )
    fragment = {
        "schema_version": FRAGMENT_SCHEMA_VERSION,
        "root_meta_object_id": root["meta_object_id"],
        "nodes": sorted([source, root], key=lambda item: str(item.get("meta_object_id") or "")),
        "observations": [observation],
        "edges": [edge],
        "hyperedges": [],
        "provenance": provenance,
        "non_collapse": {
            "source_evidence_remains_authoritative": True,
            "derived_graph_is_not_self_kernel": True,
            "expert_observation_is_not_truth_promotion": True,
        },
    }
    fragment["fragment_digest"] = stable_digest({key: value for key, value in fragment.items() if key != "fragment_digest"})
    return fragment
