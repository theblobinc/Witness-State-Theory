from __future__ import annotations

import json
from typing import Any, Iterable

GRAPH_DDL = """
CREATE TABLE IF NOT EXISTS xavi_memory_graph_objects (
    namespace TEXT NOT NULL,
    meta_object_id TEXT NOT NULL,
    object_class TEXT NOT NULL DEFAULT 'unknown',
    modality TEXT NOT NULL DEFAULT 'unknown',
    start_ms BIGINT NOT NULL DEFAULT 0,
    end_ms BIGINT NOT NULL DEFAULT 0,
    source_ref TEXT NOT NULL DEFAULT '',
    source_digest TEXT NOT NULL DEFAULT '',
    object_digest TEXT NOT NULL DEFAULT '',
    payload JSONB NOT NULL,
    inserted_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY(namespace, meta_object_id)
);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_objects_source_idx
    ON xavi_memory_graph_objects(namespace, source_ref, source_digest);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_objects_type_idx
    ON xavi_memory_graph_objects(namespace, modality, object_class, start_ms);

CREATE TABLE IF NOT EXISTS xavi_memory_graph_observations (
    namespace TEXT NOT NULL,
    observation_id TEXT NOT NULL,
    meta_object_id TEXT NOT NULL DEFAULT '',
    observer_id TEXT NOT NULL DEFAULT '',
    observed_at_ms BIGINT NOT NULL DEFAULT 0,
    source_ref TEXT NOT NULL DEFAULT '',
    source_digest TEXT NOT NULL DEFAULT '',
    payload JSONB NOT NULL,
    inserted_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY(namespace, observation_id)
);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_observations_object_idx
    ON xavi_memory_graph_observations(namespace, meta_object_id, observed_at_ms);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_observations_source_idx
    ON xavi_memory_graph_observations(namespace, source_ref, source_digest);

CREATE TABLE IF NOT EXISTS xavi_memory_graph_edges (
    namespace TEXT NOT NULL,
    edge_id TEXT NOT NULL,
    relation_type TEXT NOT NULL DEFAULT 'unknown',
    source_id TEXT NOT NULL DEFAULT '',
    target_id TEXT NOT NULL DEFAULT '',
    start_ms BIGINT NOT NULL DEFAULT 0,
    source_ref TEXT NOT NULL DEFAULT '',
    source_digest TEXT NOT NULL DEFAULT '',
    payload JSONB NOT NULL,
    inserted_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY(namespace, edge_id)
);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_edges_nodes_idx
    ON xavi_memory_graph_edges(namespace, source_id, target_id);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_edges_type_idx
    ON xavi_memory_graph_edges(namespace, relation_type, start_ms);

CREATE TABLE IF NOT EXISTS xavi_memory_graph_hyperedges (
    namespace TEXT NOT NULL,
    hyperedge_id TEXT NOT NULL,
    relation_type TEXT NOT NULL DEFAULT 'unknown',
    start_ms BIGINT NOT NULL DEFAULT 0,
    source_ref TEXT NOT NULL DEFAULT '',
    source_digest TEXT NOT NULL DEFAULT '',
    payload JSONB NOT NULL,
    inserted_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY(namespace, hyperedge_id)
);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_hyperedges_type_idx
    ON xavi_memory_graph_hyperedges(namespace, relation_type, start_ms);

CREATE TABLE IF NOT EXISTS xavi_memory_graph_hyperedge_members (
    namespace TEXT NOT NULL,
    hyperedge_id TEXT NOT NULL,
    member_id TEXT NOT NULL,
    ordinal INTEGER NOT NULL CHECK (ordinal >= 1),
    PRIMARY KEY(namespace, hyperedge_id, member_id)
);
CREATE INDEX IF NOT EXISTS xavi_memory_graph_member_idx
    ON xavi_memory_graph_hyperedge_members(namespace, member_id, hyperedge_id);
"""


def _canonical(value: Any) -> str:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str)


def _mapping(value: Any) -> dict[str, Any]:
    return dict(value) if isinstance(value, dict) else {}


_GRAPH_OBJECT_DYNAMIC_KEYS = frozenset({"children", "child_ids", "observations", "edges", "hyperedges", "object_digest"})


def _graph_object_stub(payload: dict[str, Any]) -> dict[str, Any]:
    """Return the immutable meta-object stub persisted in the graph object table.

    Relationship/evidence collections are append-only records in their own graph
    tables. They may grow across observations or reprocessing generations without
    changing the stable meta-object identity.
    """
    return {str(key): value for key, value in payload.items() if str(key) not in _GRAPH_OBJECT_DYNAMIC_KEYS}


def _graph_object_compatibility_stub(payload: dict[str, Any]) -> dict[str, Any]:
    """Stable semantic fields used to compare repeated graph-object identities.

    object_digest is an integrity artifact duplicated in the dedicated SQL column.
    Historical normalizer versions produced different digest values for otherwise
    identical stable stubs, so it must not act as a second identity authority.
    """
    stub = _graph_object_stub(payload)
    stub.pop("object_digest", None)
    return stub


def _start_ms(item: dict[str, Any]) -> int:
    temporal = _mapping(item.get("temporal_extent"))
    provenance = _mapping(item.get("provenance"))
    return int(temporal.get("start_ms") or temporal.get("timestamp_ms") or item.get("observed_at_ms") or provenance.get("created_at_ms") or 0)


def _end_ms(item: dict[str, Any]) -> int:
    temporal = _mapping(item.get("temporal_extent"))
    provenance = _mapping(item.get("provenance"))
    return int(temporal.get("end_ms") or temporal.get("start_ms") or temporal.get("timestamp_ms") or item.get("observed_at_ms") or provenance.get("created_at_ms") or 0)


def _source(item: dict[str, Any]) -> tuple[str, str]:
    provenance = _mapping(item.get("provenance"))
    return (
        str(provenance.get("source_ref") or item.get("source_ref") or ""),
        str(provenance.get("source_digest") or item.get("source_digest") or ""),
    )


def _walk_objects(rows: Iterable[Any]) -> list[dict[str, Any]]:
    out: list[dict[str, Any]] = []
    seen: set[str] = set()
    stack = [dict(row) for row in rows if isinstance(row, dict)]
    while stack:
        row = stack.pop(0)
        identifier = str(row.get("meta_object_id") or "")
        if identifier and identifier not in seen:
            seen.add(identifier)
            out.append(row)
        for child in row.get("children") or []:
            if isinstance(child, dict):
                stack.append(dict(child))
    return out


def _insert_immutable(
    cur: Any,
    *,
    table: str,
    id_col: str,
    namespace: str,
    identifier: str,
    columns: dict[str, Any],
    payload: dict[str, Any],
) -> bool:
    if not identifier:
        return False
    cur.execute(f"SELECT payload FROM {table} WHERE namespace=%s AND {id_col}=%s", (namespace, identifier))
    existing = cur.fetchone()
    payload_text = _canonical(payload)
    if existing is not None:
        if _canonical(existing["payload"]) != payload_text:
            if table == "xavi_memory_graph_objects" and _canonical(_graph_object_compatibility_stub(_mapping(existing["payload"]))) == _canonical(_graph_object_compatibility_stub(payload)):
                return False
            raise ValueError(f"immutable {table} identifier reused with different payload: {identifier}")
        return False
    values: dict[str, Any] = {"namespace": namespace, id_col: identifier, **columns}
    names = list(values)
    cur.execute(
        f"INSERT INTO {table} ({','.join(names)},payload) VALUES ({','.join(['%s'] * len(names))},%s::jsonb)",
        tuple(values[name] for name in names) + (payload_text,),
    )
    return True


def upsert_fragment_cursor(cur: Any, *, namespace: str, fragment: dict[str, Any]) -> dict[str, int]:
    if not fragment:
        return {"objects": 0, "observations": 0, "edges": 0, "hyperedges": 0, "hyperedge_members": 0}

    objects = _walk_objects(fragment.get("objects") or [])
    observations: dict[str, dict[str, Any]] = {}
    edges: dict[str, dict[str, Any]] = {}
    hyperedges: dict[str, dict[str, Any]] = {}
    for source in [fragment, *objects]:
        for item in source.get("observations") or []:
            if isinstance(item, dict) and item.get("observation_id"):
                observations.setdefault(str(item["observation_id"]), dict(item))
        for item in source.get("edges") or []:
            if isinstance(item, dict) and item.get("edge_id"):
                edges.setdefault(str(item["edge_id"]), dict(item))
        for item in source.get("hyperedges") or []:
            if isinstance(item, dict) and item.get("hyperedge_id"):
                hyperedges.setdefault(str(item["hyperedge_id"]), dict(item))

    inserted = {"objects": 0, "observations": 0, "edges": 0, "hyperedges": 0, "hyperedge_members": 0}
    for obj in objects:
        source_ref, source_digest = _source(obj)
        inserted["objects"] += int(_insert_immutable(
            cur, table="xavi_memory_graph_objects", id_col="meta_object_id", namespace=namespace,
            identifier=str(obj.get("meta_object_id") or ""),
            columns={
                "object_class": str(obj.get("object_class") or "unknown"),
                "modality": str(obj.get("modality") or "unknown"),
                "start_ms": _start_ms(obj), "end_ms": _end_ms(obj),
                "source_ref": source_ref, "source_digest": source_digest,
                "object_digest": str(obj.get("object_digest") or ""),
            }, payload=_graph_object_stub(obj),
        ))
    for obs in observations.values():
        source_ref, source_digest = _source(obs)
        inserted["observations"] += int(_insert_immutable(
            cur, table="xavi_memory_graph_observations", id_col="observation_id", namespace=namespace,
            identifier=str(obs.get("observation_id") or ""),
            columns={
                "meta_object_id": str(obs.get("meta_object_id") or ""),
                "observer_id": str(obs.get("observer_id") or ""),
                "observed_at_ms": int(obs.get("observed_at_ms") or _start_ms(obs)),
                "source_ref": source_ref, "source_digest": source_digest,
            }, payload=obs,
        ))
    for edge in edges.values():
        source_ref, source_digest = _source(edge)
        inserted["edges"] += int(_insert_immutable(
            cur, table="xavi_memory_graph_edges", id_col="edge_id", namespace=namespace,
            identifier=str(edge.get("edge_id") or ""),
            columns={
                "relation_type": str(edge.get("relation_type") or "unknown"),
                "source_id": str(edge.get("source_id") or ""),
                "target_id": str(edge.get("target_id") or ""),
                "start_ms": _start_ms(edge), "source_ref": source_ref, "source_digest": source_digest,
            }, payload=edge,
        ))
    for hyperedge in hyperedges.values():
        source_ref, source_digest = _source(hyperedge)
        hyperedge_id = str(hyperedge.get("hyperedge_id") or "")
        inserted["hyperedges"] += int(_insert_immutable(
            cur, table="xavi_memory_graph_hyperedges", id_col="hyperedge_id", namespace=namespace,
            identifier=hyperedge_id,
            columns={
                "relation_type": str(hyperedge.get("relation_type") or "unknown"),
                "start_ms": _start_ms(hyperedge), "source_ref": source_ref, "source_digest": source_digest,
            }, payload=hyperedge,
        ))
        for ordinal, member_id in enumerate(hyperedge.get("member_ids") or [], start=1):
            cur.execute(
                "INSERT INTO xavi_memory_graph_hyperedge_members(namespace,hyperedge_id,member_id,ordinal) VALUES(%s,%s,%s,%s) ON CONFLICT DO NOTHING",
                (namespace, hyperedge_id, str(member_id), int(ordinal)),
            )
            inserted["hyperedge_members"] += int(cur.rowcount == 1)
    return inserted


def graph_stats_cursor(cur: Any, *, namespace: str) -> dict[str, int]:
    tables = {
        "objects": "xavi_memory_graph_objects",
        "observations": "xavi_memory_graph_observations",
        "edges": "xavi_memory_graph_edges",
        "hyperedges": "xavi_memory_graph_hyperedges",
        "hyperedge_members": "xavi_memory_graph_hyperedge_members",
    }
    out: dict[str, int] = {}
    for key, table in tables.items():
        cur.execute(f"SELECT count(*) AS n FROM {table} WHERE namespace=%s", (namespace,))
        out[key] = int(cur.fetchone()["n"])
    return out
