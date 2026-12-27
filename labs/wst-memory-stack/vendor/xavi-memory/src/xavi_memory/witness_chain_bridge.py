from __future__ import annotations

from collections import defaultdict
from typing import Any, Iterable

from .meta_objects import FRAGMENT_SCHEMA_VERSION
from .witness_chain_patterns import WitnessChainPatternIndex

BRIDGE_SCHEMA_VERSION = "xavi-memory-temporal-fragment-witness-chain-bridge/v1"


def _mapping(value: Any) -> dict[str, Any]:
    return dict(value) if isinstance(value, dict) else {}


def _walk_objects(objects: Iterable[dict[str, Any]]) -> list[dict[str, Any]]:
    found: dict[str, dict[str, Any]] = {}

    def visit(obj: dict[str, Any]) -> None:
        object_id = str(obj.get("meta_object_id") or "").strip()
        if object_id:
            found.setdefault(object_id, dict(obj))
        for child in obj.get("children") or []:
            if isinstance(child, dict):
                visit(child)

    for obj in objects:
        if isinstance(obj, dict):
            visit(obj)
    return [found[key] for key in sorted(found)]


def _collect_edges(fragment: dict[str, Any], objects: list[dict[str, Any]]) -> list[dict[str, Any]]:
    found: dict[str, dict[str, Any]] = {}
    for item in fragment.get("edges") or []:
        if isinstance(item, dict) and item.get("edge_id"):
            found.setdefault(str(item["edge_id"]), dict(item))
    for obj in objects:
        for item in obj.get("edges") or []:
            if isinstance(item, dict) and item.get("edge_id"):
                found.setdefault(str(item["edge_id"]), dict(item))
    return [found[key] for key in sorted(found)]


def _source(item: dict[str, Any], fragment: dict[str, Any]) -> tuple[str, str]:
    provenance = _mapping(item.get("provenance"))
    root = _mapping(fragment.get("provenance"))
    return (
        str(provenance.get("source_ref") or root.get("source_ref") or fragment.get("source_ref") or ""),
        str(provenance.get("source_digest") or root.get("source_digest") or fragment.get("source_digest") or ""),
    )


def _role(obj: dict[str, Any] | None) -> str:
    if not obj:
        return "unobserved"
    attributes = _mapping(obj.get("attributes"))
    metadata = _mapping(obj.get("metadata"))
    return str(
        metadata.get("semantic_role")
        or attributes.get("semantic_role")
        or attributes.get("role_class")
        or obj.get("object_class")
        or "unobserved"
    )


def _time_bounds(item: dict[str, Any]) -> tuple[int | None, int | None]:
    temporal = _mapping(item.get("temporal_extent"))
    start = temporal.get("start_ms", temporal.get("timestamp_ms", item.get("observed_at_ms")))
    end = temporal.get("end_ms", start)

    def as_int(value: Any) -> int | None:
        if value in (None, ""):
            return None
        try:
            return int(value)
        except Exception:
            return None

    return as_int(start), as_int(end)


def _sequence_key(item: dict[str, Any], source_ref: str, source_digest: str) -> str:
    metadata = _mapping(item.get("metadata"))
    provenance = _mapping(item.get("provenance"))
    return str(
        metadata.get("witness_chain_id")
        or metadata.get("sequence_id")
        or provenance.get("witness_chain_id")
        or provenance.get("sequence_id")
        or source_digest
        or source_ref
        or "fragment-local"
    )


def _step(edge: dict[str, Any], objects: dict[str, dict[str, Any]], fragment: dict[str, Any]) -> dict[str, Any]:
    source_id = str(edge.get("source_id") or "")
    target_id = str(edge.get("target_id") or "")
    source_obj = objects.get(source_id)
    target_obj = objects.get(target_id)
    provenance = _mapping(edge.get("provenance"))
    metadata = _mapping(edge.get("metadata"))
    source_ref, source_digest = _source(edge, fragment)
    start_ms, end_ms = _time_bounds(edge)
    source_modality = str((source_obj or {}).get("modality") or "")
    target_modality = str((target_obj or {}).get("modality") or "")
    modality = source_modality or target_modality or "cross-modal"
    if source_modality and target_modality and source_modality != target_modality:
        modality = "cross-modal"
    group_id = str(
        metadata.get("group_id")
        or provenance.get("group_id")
        or metadata.get("observer_group")
        or provenance.get("observer_group")
        or source_digest
        or ""
    )
    return {
        "semantic_role": _role(source_obj),
        "relation_type": str(edge.get("relation_type") or "unobserved"),
        "target_role": _role(target_obj),
        "state_before": metadata.get("state_before"),
        "state_after": metadata.get("state_after"),
        "modality": modality,
        "stance": str(edge.get("epistemic_state") or "observed"),
        "start_ms": start_ms,
        "end_ms": end_ms,
        "observer_id": str(metadata.get("observer_id") or provenance.get("observer_id") or ""),
        "group_id": group_id,
        "source_ref": source_ref,
        "source_digest": source_digest,
        "meta_object_id": source_id,
        "target_id": target_id,
        "witness_digest": str(edge.get("edge_id") or ""),
        "confidence": edge.get("confidence"),
    }


def chains_from_temporal_fragment(fragment: dict[str, Any], *, min_steps: int = 1) -> list[dict[str, Any]]:
    """Convert admitted temporal meta-object relations into cheap structural witness chains.

    Instance IDs remain provenance only. No unobserved transition is invented, and the result
    carries no truth, memory, learning, or promotion authority.
    """
    if not isinstance(fragment, dict):
        raise TypeError("temporal fragment must be a mapping")
    if str(fragment.get("schema_version") or "") != FRAGMENT_SCHEMA_VERSION:
        raise ValueError("unsupported temporal hypergraph fragment schema")

    object_rows = _walk_objects(fragment.get("objects") or [])
    objects = {str(obj.get("meta_object_id")): obj for obj in object_rows if obj.get("meta_object_id")}
    edges = _collect_edges(fragment, object_rows)
    grouped: dict[str, list[tuple[int, int, dict[str, Any]]]] = defaultdict(list)
    metadata: dict[str, dict[str, str]] = {}

    for insertion, edge in enumerate(edges, start=1):
        source_ref, source_digest = _source(edge, fragment)
        key = _sequence_key(edge, source_ref, source_digest)
        step = _step(edge, objects, fragment)
        start_ms = step.get("start_ms")
        grouped[key].append((int(start_ms) if start_ms is not None else 2**63 - 1, insertion, step))
        metadata.setdefault(
            key,
            {
                "source_ref": source_ref,
                "source_digest": source_digest,
                "group_id": str(step.get("group_id") or ""),
            },
        )

    threshold = max(1, int(min_steps))
    chains: list[dict[str, Any]] = []
    for key in sorted(grouped):
        steps = [entry[2] for entry in sorted(grouped[key], key=lambda entry: (entry[0], entry[1]))]
        if len(steps) < threshold:
            continue
        meta = metadata[key]
        modalities = sorted({str(step.get("modality") or "cross-modal") for step in steps})
        chains.append(
            {
                "bridge_schema_version": BRIDGE_SCHEMA_VERSION,
                "source_sequence_key": key,
                "source_ref": meta["source_ref"],
                "source_digest": meta["source_digest"],
                "group_id": meta["group_id"],
                "modality": modalities[0] if len(modalities) == 1 else "cross-modal",
                "steps": steps,
                "truth_authority": False,
                "memory_authority": False,
                "learning_authority": False,
                "promotion_authority": False,
            }
        )
    return chains


def ingest_temporal_fragment_patterns(
    index: WitnessChainPatternIndex,
    fragment: dict[str, Any],
    *,
    min_steps: int = 1,
) -> dict[str, Any]:
    chains = chains_from_temporal_fragment(fragment, min_steps=min_steps)
    results = [index.ingest_chain(chain) for chain in chains]
    return {
        "schema_version": BRIDGE_SCHEMA_VERSION,
        "chains_considered": len(chains),
        "chains_inserted": sum(1 for result in results if result.get("inserted")),
        "results": results,
        "pattern_index_is_evidence_not_truth": True,
        "truth_authority": False,
        "memory_authority": False,
        "learning_authority": False,
        "promotion_authority": False,
    }
