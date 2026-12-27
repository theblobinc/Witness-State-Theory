from __future__ import annotations

"""Durable idempotent storage for WG-RNN temporal heterogeneous hypergraph fragments."""

import json
import sqlite3
import time
from pathlib import Path
from typing import Any, Iterable

from .meta_objects import FRAGMENT_SCHEMA_VERSION, stable_digest

STORE_SCHEMA_VERSION = "wgrnn-temporal-hypergraph-store/v1"


def _canonical(value: Any) -> str:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str)


def _mapping(value: Any) -> dict[str, Any]:
    return dict(value) if isinstance(value, dict) else {}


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
    return str(provenance.get("source_ref") or ""), str(provenance.get("source_digest") or "")


_META_OBJECT_DYNAMIC_KEYS = frozenset({"children", "child_ids", "observations", "edges", "hyperedges", "object_digest"})


def _meta_object_stub(payload: dict[str, Any]) -> dict[str, Any]:
    """Project one meta-object to fields that define its immutable identity stub."""
    return {str(key): value for key, value in payload.items() if str(key) not in _META_OBJECT_DYNAMIC_KEYS}


def _object_storage_payload(obj: dict[str, Any]) -> dict[str, Any]:
    """Return immutable structural object payload; evidence lives in side tables."""
    payload = dict(obj)
    for key in ("children", "child_ids", "observations", "edges", "hyperedges"):
        payload[key] = []
    payload.pop("object_digest", None)
    payload["object_digest"] = stable_digest(payload)
    return payload


def _walk_objects(objects: Iterable[dict[str, Any]]) -> list[dict[str, Any]]:
    found: dict[str, dict[str, Any]] = {}

    def visit(obj: dict[str, Any]) -> None:
        identifier = str(obj.get("meta_object_id") or "")
        if identifier:
            found.setdefault(identifier, dict(obj))
        for child in obj.get("children") or []:
            if isinstance(child, dict):
                visit(child)

    for obj in objects:
        if isinstance(obj, dict):
            visit(obj)
    return [found[key] for key in sorted(found)]


class TemporalHypergraphStore:
    """SQLite store whose deterministic graph records are immutable by identifier.

    Re-inserting an identical deterministic record is a no-op. Reusing an existing
    deterministic identifier for different payload raises ValueError rather than
    silently rewriting historical evidence.
    """

    def __init__(self, db_path: str | Path):
        self.db_path = Path(db_path)
        self.db_path.parent.mkdir(parents=True, exist_ok=True)
        self._initialize()

    def _connect(self) -> sqlite3.Connection:
        conn = sqlite3.connect(str(self.db_path), timeout=30.0)
        conn.row_factory = sqlite3.Row
        conn.execute("PRAGMA journal_mode=WAL")
        conn.execute("PRAGMA synchronous=NORMAL")
        conn.execute("PRAGMA busy_timeout=30000")
        return conn

    def _initialize(self) -> None:
        with self._connect() as conn:
            conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS store_meta (
                    key TEXT PRIMARY KEY,
                    value TEXT NOT NULL
                );
                CREATE TABLE IF NOT EXISTS meta_objects (
                    meta_object_id TEXT PRIMARY KEY,
                    object_class TEXT NOT NULL,
                    modality TEXT NOT NULL,
                    start_ms INTEGER NOT NULL DEFAULT 0,
                    end_ms INTEGER NOT NULL DEFAULT 0,
                    source_ref TEXT NOT NULL DEFAULT '',
                    source_digest TEXT NOT NULL DEFAULT '',
                    object_digest TEXT NOT NULL DEFAULT '',
                    payload_json TEXT NOT NULL,
                    inserted_at_ms INTEGER NOT NULL
                );
                CREATE INDEX IF NOT EXISTS idx_meta_objects_time ON meta_objects(start_ms, end_ms);
                CREATE INDEX IF NOT EXISTS idx_meta_objects_source ON meta_objects(source_ref, source_digest);
                CREATE INDEX IF NOT EXISTS idx_meta_objects_type ON meta_objects(modality, object_class, start_ms);

                CREATE TABLE IF NOT EXISTS observations (
                    observation_id TEXT PRIMARY KEY,
                    meta_object_id TEXT NOT NULL,
                    observer_id TEXT NOT NULL DEFAULT '',
                    observed_at_ms INTEGER NOT NULL DEFAULT 0,
                    source_ref TEXT NOT NULL DEFAULT '',
                    source_digest TEXT NOT NULL DEFAULT '',
                    payload_json TEXT NOT NULL,
                    inserted_at_ms INTEGER NOT NULL
                );
                CREATE INDEX IF NOT EXISTS idx_observations_object ON observations(meta_object_id, observed_at_ms);
                CREATE INDEX IF NOT EXISTS idx_observations_source ON observations(source_ref, source_digest);
                CREATE INDEX IF NOT EXISTS idx_observations_time ON observations(observed_at_ms);

                CREATE TABLE IF NOT EXISTS edges (
                    edge_id TEXT PRIMARY KEY,
                    relation_type TEXT NOT NULL,
                    source_id TEXT NOT NULL,
                    target_id TEXT NOT NULL,
                    start_ms INTEGER NOT NULL DEFAULT 0,
                    source_ref TEXT NOT NULL DEFAULT '',
                    source_digest TEXT NOT NULL DEFAULT '',
                    payload_json TEXT NOT NULL,
                    inserted_at_ms INTEGER NOT NULL
                );
                CREATE INDEX IF NOT EXISTS idx_edges_nodes ON edges(source_id, target_id);
                CREATE INDEX IF NOT EXISTS idx_edges_type_time ON edges(relation_type, start_ms);
                CREATE INDEX IF NOT EXISTS idx_edges_source ON edges(source_ref, source_digest);

                CREATE TABLE IF NOT EXISTS hyperedges (
                    hyperedge_id TEXT PRIMARY KEY,
                    relation_type TEXT NOT NULL,
                    start_ms INTEGER NOT NULL DEFAULT 0,
                    source_ref TEXT NOT NULL DEFAULT '',
                    source_digest TEXT NOT NULL DEFAULT '',
                    payload_json TEXT NOT NULL,
                    inserted_at_ms INTEGER NOT NULL
                );
                CREATE INDEX IF NOT EXISTS idx_hyperedges_type_time ON hyperedges(relation_type, start_ms);
                CREATE INDEX IF NOT EXISTS idx_hyperedges_source ON hyperedges(source_ref, source_digest);

                CREATE TABLE IF NOT EXISTS hyperedge_members (
                    hyperedge_id TEXT NOT NULL,
                    member_id TEXT NOT NULL,
                    ordinal INTEGER NOT NULL,
                    PRIMARY KEY(hyperedge_id, member_id)
                );
                CREATE INDEX IF NOT EXISTS idx_hyperedge_members_member ON hyperedge_members(member_id, hyperedge_id);
                """
            )
            conn.execute(
                "INSERT INTO store_meta(key,value) VALUES('schema_version',?) ON CONFLICT(key) DO UPDATE SET value=excluded.value",
                (STORE_SCHEMA_VERSION,),
            )

    @staticmethod
    def _insert_immutable(conn: sqlite3.Connection, table: str, id_col: str, identifier: str, columns: dict[str, Any], payload: dict[str, Any]) -> bool:
        payload_json = _canonical(payload)
        existing = conn.execute(f"SELECT payload_json FROM {table} WHERE {id_col}=?", (identifier,)).fetchone()
        if existing is not None:
            if str(existing["payload_json"]) != payload_json:
                if table == "meta_objects":
                    existing_payload = json.loads(str(existing["payload_json"]))
                    if _canonical(_meta_object_stub(existing_payload)) == _canonical(_meta_object_stub(payload)):
                        return False
                raise ValueError(f"immutable {table} identifier reused with different payload: {identifier}")
            return False
        values = dict(columns)
        values[id_col] = identifier
        values["payload_json"] = payload_json
        values["inserted_at_ms"] = int(time.time() * 1000)
        names = list(values)
        placeholders = ",".join("?" for _ in names)
        conn.execute(f"INSERT INTO {table} ({','.join(names)}) VALUES ({placeholders})", tuple(values[name] for name in names))
        return True

    def upsert_fragment(self, fragment: dict[str, Any]) -> dict[str, int]:
        if not isinstance(fragment, dict):
            raise TypeError("fragment must be a mapping")
        if str(fragment.get("schema_version") or "") != FRAGMENT_SCHEMA_VERSION:
            raise ValueError("unsupported temporal hypergraph fragment schema")

        objects = _walk_objects(fragment.get("objects") or [])
        observations: dict[str, dict[str, Any]] = {}
        edges: dict[str, dict[str, Any]] = {}
        hyperedges: dict[str, dict[str, Any]] = {}

        for item in fragment.get("observations") or []:
            if isinstance(item, dict) and item.get("observation_id"):
                observations.setdefault(str(item["observation_id"]), dict(item))
        for item in fragment.get("edges") or []:
            if isinstance(item, dict) and item.get("edge_id"):
                edges.setdefault(str(item["edge_id"]), dict(item))
        for item in fragment.get("hyperedges") or []:
            if isinstance(item, dict) and item.get("hyperedge_id"):
                hyperedges.setdefault(str(item["hyperedge_id"]), dict(item))
        for obj in objects:
            for item in obj.get("observations") or []:
                if isinstance(item, dict) and item.get("observation_id"):
                    observations.setdefault(str(item["observation_id"]), dict(item))
            for item in obj.get("edges") or []:
                if isinstance(item, dict) and item.get("edge_id"):
                    edges.setdefault(str(item["edge_id"]), dict(item))
            for item in obj.get("hyperedges") or []:
                if isinstance(item, dict) and item.get("hyperedge_id"):
                    hyperedges.setdefault(str(item["hyperedge_id"]), dict(item))

        inserted = {"objects": 0, "observations": 0, "edges": 0, "hyperedges": 0, "hyperedge_members": 0}
        existing = {key: 0 for key in inserted}
        with self._connect() as conn:
            for obj in objects:
                identifier = str(obj.get("meta_object_id") or "")
                if not identifier:
                    continue
                source_ref, source_digest = _source(obj)
                stored_obj = _object_storage_payload(obj)
                was_inserted = self._insert_immutable(
                    conn,
                    "meta_objects",
                    "meta_object_id",
                    identifier,
                    {
                        "object_class": str(stored_obj.get("object_class") or "unknown"),
                        "modality": str(stored_obj.get("modality") or "unknown"),
                        "start_ms": _start_ms(stored_obj),
                        "end_ms": _end_ms(stored_obj),
                        "source_ref": source_ref,
                        "source_digest": source_digest,
                        "object_digest": str(stored_obj.get("object_digest") or ""),
                    },
                    stored_obj,
                )
                inserted["objects" if was_inserted else "objects"] += int(was_inserted)
                existing["objects"] += int(not was_inserted)

            for obs in observations.values():
                identifier = str(obs.get("observation_id") or "")
                source_ref, source_digest = _source(obs)
                was_inserted = self._insert_immutable(
                    conn,
                    "observations",
                    "observation_id",
                    identifier,
                    {
                        "meta_object_id": str(obs.get("meta_object_id") or ""),
                        "observer_id": str(obs.get("observer_id") or ""),
                        "observed_at_ms": int(obs.get("observed_at_ms") or _start_ms(obs)),
                        "source_ref": source_ref,
                        "source_digest": source_digest,
                    },
                    obs,
                )
                inserted["observations"] += int(was_inserted)
                existing["observations"] += int(not was_inserted)

            for edge in edges.values():
                identifier = str(edge.get("edge_id") or "")
                source_ref, source_digest = _source(edge)
                was_inserted = self._insert_immutable(
                    conn,
                    "edges",
                    "edge_id",
                    identifier,
                    {
                        "relation_type": str(edge.get("relation_type") or "unknown"),
                        "source_id": str(edge.get("source_id") or ""),
                        "target_id": str(edge.get("target_id") or ""),
                        "start_ms": _start_ms(edge),
                        "source_ref": source_ref,
                        "source_digest": source_digest,
                    },
                    edge,
                )
                inserted["edges"] += int(was_inserted)
                existing["edges"] += int(not was_inserted)

            for hyperedge in hyperedges.values():
                identifier = str(hyperedge.get("hyperedge_id") or "")
                source_ref, source_digest = _source(hyperedge)
                was_inserted = self._insert_immutable(
                    conn,
                    "hyperedges",
                    "hyperedge_id",
                    identifier,
                    {
                        "relation_type": str(hyperedge.get("relation_type") or "unknown"),
                        "start_ms": _start_ms(hyperedge),
                        "source_ref": source_ref,
                        "source_digest": source_digest,
                    },
                    hyperedge,
                )
                inserted["hyperedges"] += int(was_inserted)
                existing["hyperedges"] += int(not was_inserted)
                for ordinal, member_id in enumerate(hyperedge.get("member_ids") or []):
                    before = conn.total_changes
                    conn.execute(
                        "INSERT OR IGNORE INTO hyperedge_members(hyperedge_id,member_id,ordinal) VALUES(?,?,?)",
                        (identifier, str(member_id), ordinal),
                    )
                    changed = conn.total_changes > before
                    inserted["hyperedge_members"] += int(changed)
                    existing["hyperedge_members"] += int(not changed)

        return {**{f"inserted_{key}": value for key, value in inserted.items()}, **{f"existing_{key}": value for key, value in existing.items()}}

    def get_object(self, meta_object_id: str) -> dict[str, Any] | None:
        with self._connect() as conn:
            row = conn.execute("SELECT payload_json FROM meta_objects WHERE meta_object_id=?", (str(meta_object_id),)).fetchone()
        return json.loads(row["payload_json"]) if row else None

    def get_observations(self, meta_object_id: str) -> list[dict[str, Any]]:
        with self._connect() as conn:
            rows = conn.execute(
                "SELECT payload_json FROM observations WHERE meta_object_id=? ORDER BY observed_at_ms, observation_id",
                (str(meta_object_id),),
            ).fetchall()
        return [json.loads(row["payload_json"]) for row in rows]

    def get_hyperedge(self, hyperedge_id: str) -> dict[str, Any] | None:
        with self._connect() as conn:
            row = conn.execute("SELECT payload_json FROM hyperedges WHERE hyperedge_id=?", (str(hyperedge_id),)).fetchone()
            if not row:
                return None
            members = conn.execute(
                "SELECT member_id FROM hyperedge_members WHERE hyperedge_id=? ORDER BY ordinal, member_id",
                (str(hyperedge_id),),
            ).fetchall()
        payload = json.loads(row["payload_json"])
        payload["member_ids"] = [str(member["member_id"]) for member in members]
        return payload

    def query_objects(
        self,
        *,
        start_ms: int | None = None,
        end_ms: int | None = None,
        modality: str | None = None,
        object_class: str | None = None,
        source_ref: str | None = None,
        limit: int = 100,
    ) -> list[dict[str, Any]]:
        where: list[str] = []
        params: list[Any] = []
        if start_ms is not None:
            where.append("end_ms >= ?")
            params.append(int(start_ms))
        if end_ms is not None:
            where.append("start_ms <= ?")
            params.append(int(end_ms))
        if modality is not None:
            where.append("modality = ?")
            params.append(str(modality))
        if object_class is not None:
            where.append("object_class = ?")
            params.append(str(object_class))
        if source_ref is not None:
            where.append("source_ref = ?")
            params.append(str(source_ref))
        sql = "SELECT payload_json FROM meta_objects"
        if where:
            sql += " WHERE " + " AND ".join(where)
        sql += " ORDER BY start_ms ASC, meta_object_id ASC LIMIT ?"
        params.append(max(1, min(int(limit), 10000)))
        with self._connect() as conn:
            rows = conn.execute(sql, tuple(params)).fetchall()
        return [json.loads(row["payload_json"]) for row in rows]

    def source_records(self, source_ref: str, *, limit: int = 1000) -> dict[str, list[dict[str, Any]]]:
        limit = max(1, min(int(limit), 10000))
        result: dict[str, list[dict[str, Any]]] = {}
        with self._connect() as conn:
            for table in ("meta_objects", "observations", "edges", "hyperedges"):
                order = "start_ms" if table != "observations" else "observed_at_ms"
                rows = conn.execute(
                    f"SELECT payload_json FROM {table} WHERE source_ref=? ORDER BY {order}, rowid LIMIT ?",
                    (str(source_ref), limit),
                ).fetchall()
                result[table] = [json.loads(row["payload_json"]) for row in rows]
        return result

    @staticmethod
    def _subset_matches(actual: Any, expected: Any) -> bool:
        if isinstance(expected, dict):
            if not isinstance(actual, dict):
                return False
            return all(key in actual and TemporalHypergraphStore._subset_matches(actual[key], value) for key, value in expected.items())
        if isinstance(expected, (list, tuple, set)):
            if not isinstance(actual, (list, tuple, set)):
                return False
            actual_values = list(actual)
            return all(any(TemporalHypergraphStore._subset_matches(candidate, value) for candidate in actual_values) for value in expected)
        return actual == expected

    @classmethod
    def _selector_matches(
        cls,
        obj: dict[str, Any],
        observations: list[dict[str, Any]],
        selector: dict[str, Any],
    ) -> bool:
        selector = dict(selector or {})
        observation_selector = selector.pop("observation", None)
        min_confidence = selector.pop("min_observation_confidence", None)
        for key, expected in selector.items():
            if key in {"attributes", "metadata", "provenance", "temporal_extent", "spatial_extent"}:
                if not cls._subset_matches(obj.get(key) or {}, expected):
                    return False
            elif not cls._subset_matches(obj.get(key), expected):
                return False
        if observation_selector is None and min_confidence is None:
            return True
        for observation in observations:
            if min_confidence is not None and float(observation.get("confidence") or 0.0) < float(min_confidence):
                continue
            if observation_selector is None or cls._subset_matches(observation, observation_selector):
                return True
        return False

    def relation_trials(
        self,
        source_selector: dict[str, Any],
        target_selector: dict[str, Any],
        *,
        context_selectors: dict[str, dict[str, Any]] | None = None,
        max_units: int = 10000,
    ) -> dict[str, Any]:
        """Build artifact/source-level binary trials from stored graph evidence.

        The universe is every source_ref (falling back to source_digest) that has
        at least one meta-object. Selectors may match stable object fields and/or
        any append-only observation attached to that object. This keeps values
        such as colors, transcript snippets, sounds and biometric attributes in
        the observation layer rather than forcing them into object identity.
        """
        max_units = max(1, min(int(max_units), 100000))
        units: dict[str, dict[str, Any]] = {}
        with self._connect() as conn:
            rows = conn.execute(
                """
                SELECT meta_object_id,source_ref,source_digest,payload_json
                FROM meta_objects
                ORDER BY source_ref,source_digest,start_ms,meta_object_id
                """
            ).fetchall()
            observation_rows = conn.execute(
                """
                SELECT meta_object_id,payload_json
                FROM observations
                ORDER BY meta_object_id,observed_at_ms,observation_id
                """
            ).fetchall()
        observations_by_object: dict[str, list[dict[str, Any]]] = {}
        for row in observation_rows:
            observations_by_object.setdefault(str(row["meta_object_id"]), []).append(json.loads(row["payload_json"]))
        for row in rows:
            source_ref = str(row["source_ref"] or "")
            source_digest = str(row["source_digest"] or "")
            unit_id = source_ref or ("digest:" + source_digest if source_digest else "")
            if not unit_id:
                continue
            if unit_id not in units:
                if len(units) >= max_units:
                    continue
                units[unit_id] = {"unit_id": unit_id, "source_ref": source_ref, "source_digest": source_digest, "objects": []}
            obj = json.loads(row["payload_json"])
            units[unit_id]["objects"].append(
                {
                    "object": obj,
                    "observations": observations_by_object.get(str(row["meta_object_id"]), []),
                }
            )

        source_vector: list[bool] = []
        target_vector: list[bool] = []
        contexts: list[Any] = []
        unit_rows: list[dict[str, Any]] = []
        for unit_id in sorted(units):
            unit = units[unit_id]
            entries = unit["objects"]
            source_present = any(self._selector_matches(item["object"], item["observations"], source_selector) for item in entries)
            target_present = any(self._selector_matches(item["object"], item["observations"], target_selector) for item in entries)
            labels: list[str] = []
            if context_selectors:
                for label, selector in sorted(context_selectors.items()):
                    if any(self._selector_matches(item["object"], item["observations"], selector) for item in entries):
                        labels.append(str(label))
            context: Any = tuple(labels) if len(labels) > 1 else (labels[0] if labels else "__unclassified__")
            source_vector.append(source_present)
            target_vector.append(target_present)
            if context_selectors is not None:
                contexts.append(context)
            unit_rows.append(
                {
                    "unit_id": unit_id,
                    "source_ref": unit["source_ref"],
                    "source_digest": unit["source_digest"],
                    "source_present": source_present,
                    "target_present": target_present,
                    "context": context if context_selectors is not None else None,
                }
            )
        return {
            "schema_version": "wgrnn-relation-trials/v1",
            "source_selector": dict(source_selector),
            "target_selector": dict(target_selector),
            "context_selectors": dict(context_selectors or {}),
            "source": source_vector,
            "target": target_vector,
            "contexts": contexts if context_selectors is not None else None,
            "units": unit_rows,
            "unit_count": len(unit_rows),
            "non_collapse": {
                "trial_presence_is_not_relation_truth": True,
                "observation_values_remain_append_only": True,
            },
        }

    def score_selector_relation(
        self,
        source_selector: dict[str, Any],
        target_selector: dict[str, Any],
        *,
        context_selectors: dict[str, dict[str, Any]] | None = None,
        permutations: int = 1000,
        seed: int = 0,
        statistic: str = "risk_difference",
        max_units: int = 10000,
    ) -> dict[str, Any]:
        from .probabilistic_relations import score_relation

        trials = self.relation_trials(
            source_selector,
            target_selector,
            context_selectors=context_selectors,
            max_units=max_units,
        )
        score = score_relation(
            trials["source"],
            trials["target"],
            contexts=trials["contexts"],
            permutations=permutations,
            seed=seed,
            statistic=statistic,
        )
        return {
            "schema_version": "wgrnn-temporal-graph-relation-score/v1",
            "trials": trials,
            "score": score,
            "non_collapse": {
                "score_is_read_only": True,
                "score_does_not_insert_edge": True,
                "score_does_not_promote_truth": True,
            },
        }

    def score_selector_relations(
        self,
        candidates: list[dict[str, Any]],
        *,
        permutations: int = 1000,
        seed: int = 0,
        alpha: float = 0.05,
        max_units: int = 10000,
    ) -> dict[str, Any]:
        from .probabilistic_relations import apply_fdr_to_scores

        raw_scores: list[dict[str, Any]] = []
        rows: list[dict[str, Any]] = []
        for index, candidate in enumerate(candidates):
            scored = self.score_selector_relation(
                candidate["source_selector"],
                candidate["target_selector"],
                context_selectors=candidate.get("context_selectors"),
                permutations=permutations,
                seed=seed + index,
                statistic=str(candidate.get("statistic") or "risk_difference"),
                max_units=max_units,
            )
            raw_scores.append(scored["score"])
            rows.append({"candidate": dict(candidate), "trials": scored["trials"]})
        adjusted = apply_fdr_to_scores(raw_scores, alpha=alpha)
        for row, score in zip(rows, adjusted):
            row["score"] = score
        return {
            "schema_version": "wgrnn-temporal-graph-relation-family/v1",
            "alpha": float(alpha),
            "method": "benjamini-hochberg",
            "candidate_count": len(rows),
            "results": rows,
            "non_collapse": {
                "batch_scoring_is_read_only": True,
                "fdr_pass_is_not_truth": True,
                "fdr_pass_does_not_insert_edge": True,
            },
        }

    def score_selector_hyperrelation(
        self,
        member_selectors: list[dict[str, Any]],
        *,
        context_selectors: dict[str, dict[str, Any]] | None = None,
        permutations: int = 1000,
        seed: int = 0,
        max_units: int = 10000,
    ) -> dict[str, Any]:
        from .probabilistic_relations import multiway_cooccurrence_score

        if len(member_selectors) < 2:
            raise ValueError("hyperrelation requires at least two member selectors")
        first = self.relation_trials(
            member_selectors[0],
            member_selectors[1],
            context_selectors=context_selectors,
            max_units=max_units,
        )
        vectors: list[list[bool]] = [list(first["source"]), list(first["target"])]
        for selector in member_selectors[2:]:
            extra = self.relation_trials(
                member_selectors[0],
                selector,
                context_selectors=context_selectors,
                max_units=max_units,
            )
            if [row["unit_id"] for row in extra["units"]] != [row["unit_id"] for row in first["units"]]:
                raise RuntimeError("relation trial universe changed during scoring")
            vectors.append(list(extra["target"]))
        score = multiway_cooccurrence_score(
            vectors,
            contexts=first["contexts"],
            permutations=permutations,
            seed=seed,
        )
        return {
            "schema_version": "wgrnn-temporal-graph-hyperrelation-score/v1",
            "member_selectors": [dict(selector) for selector in member_selectors],
            "units": first["units"],
            "contexts": first["contexts"],
            "score": score,
            "non_collapse": {
                "score_is_read_only": True,
                "score_does_not_insert_hyperedge": True,
                "score_does_not_promote_truth": True,
            },
        }

    def stats(self) -> dict[str, Any]:
        with self._connect() as conn:
            counts = {table: int(conn.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]) for table in ("meta_objects", "observations", "edges", "hyperedges", "hyperedge_members")}
        return {"schema_version": STORE_SCHEMA_VERSION, "db_path": str(self.db_path), **counts}
