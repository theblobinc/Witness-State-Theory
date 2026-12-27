from __future__ import annotations

import json
import math
import statistics
from collections import defaultdict
from typing import Any, Iterable

from .meta_objects import make_edge, make_hyperedge, stable_digest
from .temporal_hypergraph import TemporalHypergraphStore

TEMPORAL_WITNESS_SCHEMA = "xavi-memory-temporal-witness/v1"
TEMPORAL_PREDICTION_SCHEMA = "xavi-memory-temporal-prediction/v1"


def _mapping(value: Any) -> dict[str, Any]:
    return dict(value) if isinstance(value, dict) else {}


def _walk(objects: Iterable[dict[str, Any]]) -> list[dict[str, Any]]:
    out: dict[str, dict[str, Any]] = {}

    def visit(item: dict[str, Any]) -> None:
        ident = str(item.get("meta_object_id") or "")
        if ident:
            out.setdefault(ident, item)
        for child in item.get("children") or []:
            if isinstance(child, dict):
                visit(child)

    for item in objects:
        if isinstance(item, dict):
            visit(item)
    return list(out.values())


def _times(item: dict[str, Any]) -> tuple[int, int]:
    temporal = _mapping(item.get("temporal_extent"))
    provenance = _mapping(item.get("provenance"))
    start = int(
        temporal.get("start_ms")
        or temporal.get("timestamp_ms")
        or provenance.get("created_at_ms")
        or 0
    )
    end = int(
        temporal.get("end_ms")
        or temporal.get("start_ms")
        or temporal.get("timestamp_ms")
        or provenance.get("created_at_ms")
        or start
    )
    if end and start and end < start:
        start, end = end, start
    return start, end


def _source_unit(item: dict[str, Any]) -> str:
    provenance = _mapping(item.get("provenance"))
    source_ref = str(provenance.get("source_ref") or "")
    source_digest = str(provenance.get("source_digest") or "")
    return source_ref or (f"digest:{source_digest}" if source_digest else "")


def event_signature(item: dict[str, Any]) -> str:
    """Stable semantic event signature, separate from occurrence identity."""
    attrs = _mapping(item.get("attributes"))
    metadata = _mapping(item.get("metadata"))
    label = (
        attrs.get("event_type")
        or attrs.get("type")
        or attrs.get("label")
        or attrs.get("name")
        or metadata.get("event_type")
        or metadata.get("label")
        or ""
    )
    seed = {
        "object_class": str(item.get("object_class") or "unknown"),
        "modality": str(item.get("modality") or "unknown"),
        "label": str(label),
    }
    return stable_digest(seed)


class TemporalWitnessEngine:
    """Derive and quantify temporal witness chains without granting truth authority.

    Temporal order is evidence. Repeated order can support a prediction, but the
    prediction remains a candidate claim whose confidence is bounded by independent
    source support, contradiction and timing dispersion.
    """

    def __init__(
        self,
        store: TemporalHypergraphStore,
        *,
        max_successors_per_event: int = 8,
        max_prediction_horizon_ms: int = 86_400_000 * 365,
    ) -> None:
        self.store = store
        self.max_successors_per_event = max(1, int(max_successors_per_event))
        self.max_prediction_horizon_ms = max(1, int(max_prediction_horizon_ms))

    def derive(self, fragment: dict[str, Any]) -> tuple[dict[str, Any], dict[str, Any]]:
        result = dict(fragment)
        objects = _walk(result.get("objects") or [])
        groups: dict[str, list[dict[str, Any]]] = defaultdict(list)
        untimed = 0
        for obj in objects:
            start, _ = _times(obj)
            unit = _source_unit(obj)
            if not start or not unit:
                untimed += 1
                continue
            groups[unit].append(obj)

        existing_edges = {
            str(edge.get("edge_id")): dict(edge)
            for edge in (result.get("edges") or [])
            if isinstance(edge, dict) and edge.get("edge_id")
        }
        existing_hyperedges = {
            str(edge.get("hyperedge_id")): dict(edge)
            for edge in (result.get("hyperedges") or [])
            if isinstance(edge, dict) and edge.get("hyperedge_id")
        }

        precedence_count = 0
        overlap_count = 0
        sequence_count = 0
        lags: list[int] = []

        for unit, unit_objects in sorted(groups.items()):
            ordered = sorted(
                unit_objects,
                key=lambda item: (_times(item)[0], _times(item)[1], str(item.get("meta_object_id") or "")),
            )
            ids = [str(item.get("meta_object_id") or "") for item in ordered if item.get("meta_object_id")]
            if len(ids) >= 2:
                provenance = _mapping(ordered[0].get("provenance"))
                hyper = make_hyperedge(
                    relation_type="temporal_sequence",
                    member_ids=ids,
                    confidence=min(float(item.get("confidence") or 0.5) for item in ordered),
                    provenance=provenance,
                    epistemic_state="observed-order",
                    temporal_extent={"start_ms": _times(ordered[0])[0], "end_ms": _times(ordered[-1])[1]},
                    direction={"ordered_member_ids": ids},
                    metadata={
                        "witness_kind": "temporal-sequence",
                        "source_unit": unit,
                        "sequence_length": len(ids),
                    },
                )
                existing_hyperedges.setdefault(hyper["hyperedge_id"], hyper)
                sequence_count += 1

            for idx, source in enumerate(ordered):
                source_start, source_end = _times(source)
                source_id = str(source.get("meta_object_id") or "")
                if not source_id:
                    continue
                for target in ordered[idx + 1 : idx + 1 + self.max_successors_per_event]:
                    target_start, target_end = _times(target)
                    target_id = str(target.get("meta_object_id") or "")
                    if not target_id:
                        continue
                    provenance = _mapping(source.get("provenance"))
                    if target_start >= source_end:
                        lag_ms = max(0, target_start - source_end)
                        if lag_ms > self.max_prediction_horizon_ms:
                            continue
                        confidence = min(
                            float(source.get("confidence") or 0.5),
                            float(target.get("confidence") or 0.5),
                        )
                        edge = make_edge(
                            relation_type="temporally_precedes",
                            source_id=source_id,
                            target_id=target_id,
                            confidence=confidence,
                            provenance=provenance,
                            epistemic_state="observed-order",
                            temporal_extent={"start_ms": source_end, "end_ms": target_start},
                            metadata={
                                "witness_kind": "temporal-order",
                                "source_unit": unit,
                                "lag_ms": lag_ms,
                                "source_signature": event_signature(source),
                                "target_signature": event_signature(target),
                                "source_class": str(source.get("object_class") or "unknown"),
                                "target_class": str(target.get("object_class") or "unknown"),
                            },
                        )
                        existing_edges.setdefault(edge["edge_id"], edge)
                        precedence_count += 1
                        lags.append(lag_ms)
                    elif target_start <= source_end and target_end >= source_start:
                        overlap_start = max(source_start, target_start)
                        overlap_end = min(source_end, target_end)
                        edge = make_edge(
                            relation_type="temporally_overlaps",
                            source_id=source_id,
                            target_id=target_id,
                            confidence=min(
                                float(source.get("confidence") or 0.5),
                                float(target.get("confidence") or 0.5),
                            ),
                            provenance=provenance,
                            epistemic_state="observed-order",
                            temporal_extent={"start_ms": overlap_start, "end_ms": overlap_end},
                            metadata={
                                "witness_kind": "temporal-overlap",
                                "source_unit": unit,
                                "overlap_ms": max(0, overlap_end - overlap_start),
                                "source_signature": event_signature(source),
                                "target_signature": event_signature(target),
                            },
                        )
                        existing_edges.setdefault(edge["edge_id"], edge)
                        overlap_count += 1

        result["edges"] = list(existing_edges.values())
        result["hyperedges"] = list(existing_hyperedges.values())
        result["fragment_digest"] = stable_digest(
            {key: value for key, value in result.items() if key != "fragment_digest"}
        )
        receipt = {
            "schema_version": TEMPORAL_WITNESS_SCHEMA,
            "source_unit_count": len(groups),
            "timed_object_count": sum(len(v) for v in groups.values()),
            "untimed_object_count": untimed,
            "precedence_witness_count": precedence_count,
            "overlap_witness_count": overlap_count,
            "sequence_witness_count": sequence_count,
            "lag_ms": {
                "count": len(lags),
                "median": float(statistics.median(lags)) if lags else 0.0,
                "mean": float(statistics.fmean(lags)) if lags else 0.0,
                "max": max(lags) if lags else 0,
            },
            "prediction_is_not_truth": True,
        }
        receipt["receipt_digest"] = stable_digest(receipt)
        return result, receipt

    def commit_fragment(self, fragment: dict[str, Any]) -> dict[str, int]:
        """Update the rebuildable temporal index after the authority commit succeeds."""
        return self.store.upsert_fragment(fragment)

    def prediction_features(self, receipt: dict[str, Any]) -> list[float]:
        lag = _mapping(receipt.get("lag_ms"))
        timed = max(0, int(receipt.get("timed_object_count") or 0))
        precedes = max(0, int(receipt.get("precedence_witness_count") or 0))
        overlaps = max(0, int(receipt.get("overlap_witness_count") or 0))
        units = max(0, int(receipt.get("source_unit_count") or 0))
        median_lag = max(0.0, float(lag.get("median") or 0.0))
        mean_lag = max(0.0, float(lag.get("mean") or 0.0))
        return [
            math.log1p(timed),
            math.log1p(precedes),
            math.log1p(overlaps),
            math.log1p(units),
            math.log1p(median_lag) / 32.0,
            math.log1p(mean_lag) / 32.0,
            precedes / max(1.0, float(timed)),
            overlaps / max(1.0, float(timed)),
        ]

    def predict(
        self,
        *,
        source_signature: str,
        horizon_ms: int | None = None,
        limit: int = 12,
    ) -> dict[str, Any]:
        horizon = self.max_prediction_horizon_ms if horizon_ms is None else max(1, int(horizon_ms))
        limit = max(1, min(int(limit), 100))
        with self.store._connect() as conn:
            rows = conn.execute(
                "SELECT payload_json FROM edges WHERE relation_type='temporally_precedes' ORDER BY start_ms,edge_id"
            ).fetchall()

        transitions: dict[str, list[tuple[str, int, float]]] = defaultdict(list)
        all_occurrences: list[tuple[str, str, int, float]] = []
        for row in rows:
            edge = json.loads(row["payload_json"])
            metadata = _mapping(edge.get("metadata"))
            if str(metadata.get("source_signature") or "") != str(source_signature):
                continue
            lag = int(metadata.get("lag_ms") or 0)
            if lag < 0 or lag > horizon:
                continue
            target = str(metadata.get("target_signature") or "")
            if not target:
                continue
            unit = str(metadata.get("source_unit") or _source_unit(edge) or "")
            confidence = max(0.0, min(float(edge.get("confidence") or 0.0), 1.0))
            transitions[target].append((unit, lag, confidence))
            all_occurrences.append((target, unit, lag, confidence))

        total_occurrences = len(all_occurrences)
        all_units = {unit for _, unit, _, _ in all_occurrences if unit}
        candidates: list[dict[str, Any]] = []
        for target, items in transitions.items():
            lags = [lag for _, lag, _ in items]
            target_units = {unit for unit, _, _ in items if unit}
            occurrence_probability = len(items) / max(1.0, float(total_occurrences))
            independent_probability = len(target_units) / max(1.0, float(len(all_units)))
            mean_confidence = statistics.fmean(conf for _, _, conf in items) if items else 0.0
            independence_factor = 1.0 - math.exp(-len(target_units) / 3.0)
            prediction_confidence = max(
                0.0,
                min(1.0, mean_confidence * independence_factor * (0.5 * occurrence_probability + 0.5 * independent_probability)),
            )
            candidates.append(
                {
                    "target_signature": target,
                    "occurrence_count": len(items),
                    "independent_source_count": len(target_units),
                    "occurrence_probability": occurrence_probability,
                    "independent_probability": independent_probability,
                    "prediction_confidence": prediction_confidence,
                    "median_lag_ms": float(statistics.median(lags)) if lags else 0.0,
                    "mean_lag_ms": float(statistics.fmean(lags)) if lags else 0.0,
                    "min_lag_ms": min(lags) if lags else 0,
                    "max_lag_ms": max(lags) if lags else 0,
                }
            )
        candidates.sort(
            key=lambda item: (
                -float(item["prediction_confidence"]),
                -int(item["independent_source_count"]),
                -int(item["occurrence_count"]),
                str(item["target_signature"]),
            )
        )
        result = {
            "schema_version": TEMPORAL_PREDICTION_SCHEMA,
            "source_signature": str(source_signature),
            "horizon_ms": horizon,
            "transition_occurrence_count": total_occurrences,
            "independent_source_count": len(all_units),
            "predictions": candidates[:limit],
            "authority": "candidate-temporal-prediction-only",
            "prediction_is_not_truth": True,
            "independent_sources_bound_confidence": True,
        }
        result["prediction_digest"] = stable_digest(result)
        return result
