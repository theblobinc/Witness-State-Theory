from __future__ import annotations

"""Lossless-ish normalization of existing perception records into WG-RNN meta objects.

This module is deliberately an adapter, not a perception engine.  It never invokes a
vision/audio/text model.  Existing model/extractor output is converted into the
Phase-1 recursive meta-object and universal-observation representation while keeping
source provenance and independent expert observations separate.
"""

from typing import Any, Iterable

from .meta_objects import (
    EDGE_SCHEMA_VERSION,
    FRAGMENT_SCHEMA_VERSION,
    HYPEREDGE_SCHEMA_VERSION,
    META_OBJECT_SCHEMA_VERSION,
    OBSERVATION_SCHEMA_VERSION,
    make_edge,
    make_hyperedge,
    make_meta_object,
    make_observation,
    stable_digest,
)

_NESTED_RECORD_KEYS = (
    "derived_records",
    "training_records",
    "objects",
    "detections",
    "segments",
    "frames",
    "items",
    "children",
    "members",
)
_VALUE_KEYS = ("value", "label", "statement", "text", "transcript", "caption", "summary", "result", "content", "payload")
_SOURCE_REF_KEYS = ("source_ref", "artifact_id", "artifact_ref", "source_path", "source", "path", "url", "pattern_id", "history_event_id")
_SOURCE_DIGEST_KEYS = ("source_digest", "artifact_digest", "sha256", "digest", "content_digest", "event_digest")
_IDENTITY_KEYS = ("meta_object_id", "object_id", "motion_state_id", "temporal_witness_id", "signature_id", "candidate_match_id", "assertion_id", "track_id", "entity_id", "detection_id", "segment_id", "frame_id", "record_id", "pattern_id")
_OBSERVER_KEYS = ("observer_id", "model", "model_name", "provider", "expert", "extractor")
_VERSION_KEYS = ("model_version", "version", "revision", "checkpoint")


def _mapping(value: Any) -> dict[str, Any]:
    return dict(value) if isinstance(value, dict) else {}


def _first(record: dict[str, Any], keys: Iterable[str], default: Any = None) -> Any:
    for key in keys:
        value = record.get(key)
        if value not in (None, "", [], {}):
            return value
    return default


def _number(value: Any, default: float = 0.0) -> float:
    try:
        return float(value)
    except (TypeError, ValueError):
        return float(default)


def _ms(value: Any) -> int:
    try:
        raw = float(value)
    except (TypeError, ValueError):
        return 0
    if raw <= 0:
        return 0
    # Existing producers contain both epoch seconds and epoch milliseconds.
    if raw < 100_000_000_000:
        raw *= 1000.0
    return int(raw)


def _temporal_extent(record: dict[str, Any]) -> dict[str, Any]:
    explicit = _mapping(record.get("temporal_extent"))
    if explicit:
        return explicit
    out: dict[str, Any] = {}
    # Media-relative source time is already milliseconds.  It must never pass
    # through _ms(), which intentionally disambiguates epoch seconds/millis.
    source_start = _first(record, ("source_start_ms", "source_time_ms"))
    source_end = _first(record, ("source_end_ms",))
    if source_start is not None:
        try:
            out["start_ms"] = int(round(float(source_start)))
            out["end_ms"] = int(round(float(source_end if source_end is not None else source_start)))
        except (TypeError, ValueError):
            pass
        for key in ("frame_index", "pts", "dts", "duration_ms", "time_base", "temporal_witness_id", "clock", "uncertainty_ms"):
            if record.get(key) is not None:
                out[key] = record[key]
        if out:
            return out
    # Processing/observation time is provenance, not source-media position.
    # Keeping it out of temporal_extent prevents expert execution time from
    # changing semantic object identity.
    start = _first(record, ("start_ms", "timestamp_ms", "timestamp", "time"))
    end = _first(record, ("end_ms", "finish_ms", "stopped_at_ms"))
    if start is not None:
        value = _ms(start)
        if value:
            out["start_ms"] = value
    if end is not None:
        value = _ms(end)
        if value:
            out["end_ms"] = value
    if "start_ms" in out and "end_ms" not in out:
        out["end_ms"] = out["start_ms"]
    for source, target in (
        ("frame", "frame_index"),
        ("frame_index", "frame_index"),
        ("frame_start", "frame_start"),
        ("frame_end", "frame_end"),
        ("sample_start", "sample_start"),
        ("sample_end", "sample_end"),
    ):
        if record.get(source) is not None:
            out[target] = record[source]
    return out


def _spatial_extent(record: dict[str, Any]) -> dict[str, Any]:
    explicit = _mapping(record.get("spatial_extent"))
    if explicit:
        return explicit
    for key in ("bbox", "box", "mask", "polygon", "coordinates", "region"):
        value = record.get(key)
        if value not in (None, "", [], {}):
            return {key: value}
    coords = {key: record[key] for key in ("x", "y", "w", "h", "width", "height", "z") if record.get(key) is not None}
    return coords


def _provenance(record: dict[str, Any], *, source_kind: str | None = None) -> dict[str, Any]:
    out = _mapping(record.get("provenance"))
    source_ref = _first(record, _SOURCE_REF_KEYS)
    source_digest = _first(record, _SOURCE_DIGEST_KEYS)
    if source_ref not in (None, ""):
        out.setdefault("source_ref", str(source_ref))
    if source_digest not in (None, ""):
        out.setdefault("source_digest", str(source_digest))
    if record.get("history_event_id") not in (None, ""):
        out.setdefault("history_event_id", str(record["history_event_id"]))
    created = _first(record, ("created_at_ms", "observed_at_ms", "timestamp_ms", "timestamp"))
    if created is not None:
        value = _ms(created)
        if value:
            out.setdefault("created_at_ms", value)
    if source_kind:
        out.setdefault("source_kind", str(source_kind))
    coordinates = _mapping(out.get("coordinates"))
    temporal = _temporal_extent(record)
    spatial = _spatial_extent(record)
    if temporal:
        coordinates.setdefault("temporal", temporal)
    if spatial:
        coordinates.setdefault("spatial", spatial)
    if coordinates:
        out["coordinates"] = coordinates
    return out


def _modality(record: dict[str, Any], default: str = "unknown") -> str:
    explicit = str(record.get("modality") or "").strip().lower()
    if explicit:
        return explicit
    hint = " ".join(str(record.get(key) or "") for key in ("kind", "record_type", "type", "object_class", "observation_kind", "pattern_kind", "source_kind")).lower()
    tests = (
        ("audio", ("audio", "speech", "music", "sound", "asr", "clap")),
        ("text", ("text", "ocr", "caption", "transcript", "document", "news")),
        ("video", ("video", "frame", "motion", "camera")),
        ("image", ("image", "vision", "visual", "detection", "segment", "face", "dino", "clip")),
        ("social", ("social", "chat", "comment", "post", "message")),
        ("cad", ("cad", "brep", "step", "ifc", "jscad")),
    )
    for modality, needles in tests:
        if any(needle in hint for needle in needles):
            return modality
    return str(default or "unknown")


def _object_class(record: dict[str, Any], *, root: bool = False) -> str:
    value = _first(record, ("object_class", "entity_type", "observation_kind", "pattern_kind", "record_type", "kind", "type"))
    if value not in (None, ""):
        return str(value)
    return "source_artifact" if root else "observation_object"


def _confidence(record: dict[str, Any]) -> float:
    value = _first(record, ("confidence", "probability", "score"), 0.5)
    return max(0.0, min(_number(value, 0.5), 1.0))


def _observer(record: dict[str, Any], *, source_kind: str | None, default_observer_id: str | None) -> tuple[str, str, str]:
    observer = _first(record, _OBSERVER_KEYS, default_observer_id)
    observer_id = str(observer or source_kind or "unknown-observer")
    model = str(_first(record, ("model", "model_name", "expert", "extractor"), observer_id) or "")
    version = str(_first(record, _VERSION_KEYS, "") or "")
    return observer_id, model, version


def _identity_key(record: dict[str, Any], *, provenance: dict[str, Any], temporal: dict[str, Any], spatial: dict[str, Any], root: bool) -> Any:
    explicit = _first(record, _IDENTITY_KEYS)
    if explicit not in (None, "") and not str(explicit).startswith("shake256-512:"):
        return {
            "source_ref": provenance.get("source_ref"),
            "source_digest": provenance.get("source_digest"),
            "record_id": explicit,
        }
    if root and (provenance.get("source_digest") or provenance.get("source_ref")):
        return {"source_ref": provenance.get("source_ref"), "source_digest": provenance.get("source_digest")}
    label = _first(record, ("label", "name", "class", "category", "observation_kind", "pattern_kind", "text"))
    if label not in (None, ""):
        return {
            "source_ref": provenance.get("source_ref"),
            "source_digest": provenance.get("source_digest"),
            "label": label,
            "temporal_extent": temporal,
            "spatial_extent": spatial,
        }
    return None


def _observation_value(record: dict[str, Any]) -> Any:
    for key in _VALUE_KEYS:
        if key in record and record[key] not in (None, ""):
            return record[key]
    # Preserve producer-specific scalar/structured evidence but avoid recursively
    # copying child record arrays into every observation.
    return {key: value for key, value in record.items() if key not in _NESTED_RECORD_KEYS and key not in ("edges", "hyperedges", "observations")}


def _canonical_observation(item: Any) -> dict[str, Any] | None:
    if isinstance(item, dict) and item.get("schema_version") == OBSERVATION_SCHEMA_VERSION and item.get("observation_id"):
        return dict(item)
    return None


def _canonical_edge(item: Any) -> dict[str, Any] | None:
    if isinstance(item, dict) and item.get("schema_version") == EDGE_SCHEMA_VERSION and item.get("edge_id"):
        return dict(item)
    return None


def _canonical_hyperedge(item: Any) -> dict[str, Any] | None:
    if isinstance(item, dict) and item.get("schema_version") == HYPEREDGE_SCHEMA_VERSION and item.get("hyperedge_id"):
        return dict(item)
    return None


def normalise_record(
    record: dict[str, Any],
    *,
    default_modality: str = "unknown",
    source_kind: str | None = None,
    observer_id: str | None = None,
) -> dict[str, Any]:
    """Normalize one existing extractor/model record into one graph fragment.

    The source record is treated as evidence supplied by an observer.  No observer
    claim is promoted to truth or identity authority by this adapter.
    """
    if not isinstance(record, dict):
        raise TypeError("record must be a mapping")

    objects: list[dict[str, Any]] = []
    observations: list[dict[str, Any]] = []
    edges: list[dict[str, Any]] = []
    hyperedges: list[dict[str, Any]] = []

    def walk(
        current: dict[str, Any],
        *,
        parent_id: str | None = None,
        root: bool = False,
        inherited_provenance: dict[str, Any] | None = None,
    ) -> dict[str, Any]:
        local_source_kind = str(current.get("source_kind") or source_kind or "") or None
        provenance = _provenance(current, source_kind=local_source_kind)
        inherited = _mapping(inherited_provenance)
        # A child detector/ASR/OCR record frequently contains only local coordinates
        # and a model-specific object id.  Its containing artifact remains the source
        # evidence anchor, so inherit only missing source provenance fields.
        for key in ("source_ref", "source_digest", "history_event_id", "source_kind", "created_at_ms"):
            if provenance.get(key) in (None, "", 0) and inherited.get(key) not in (None, "", 0):
                provenance[key] = inherited[key]
        temporal = _temporal_extent(current)
        spatial = _spatial_extent(current)
        modality = _modality(current, default_modality)
        object_class = _object_class(current, root=root)
        identity_key = _identity_key(current, provenance=provenance, temporal=temporal, spatial=spatial, root=root)
        explicit_identity = _first(current, _IDENTITY_KEYS) not in (None, "")
        source_root_identity = bool(root and (provenance.get("source_ref") or provenance.get("source_digest")))
        stable_stub_identity = bool(explicit_identity or source_root_identity)

        # A meta-object is the stable entity/reference stub.  Model-specific label,
        # confidence, processing time and geometry are evidence and therefore live
        # in Observation records below.  This is what lets independent experts
        # disagree about one object without rewriting the object itself.
        object_provenance = {
            key: provenance[key]
            for key in ("source_ref", "source_digest", "history_event_id")
            if provenance.get(key) not in (None, "")
        }
        if not stable_stub_identity and provenance.get("coordinates"):
            object_provenance["coordinates"] = provenance["coordinates"]
        object_attributes = {
            "producer_kind": _first(current, ("kind", "record_type", "type", "observation_kind", "pattern_kind")),
        }
        if not stable_stub_identity:
            object_attributes["label"] = _first(current, ("label", "name", "class", "category", "observation_kind", "pattern_kind", "text"))
        object_temporal = {} if stable_stub_identity else temporal
        object_spatial = {} if stable_stub_identity else spatial
        identity_basis = "explicit-id" if explicit_identity else ("source-root" if source_root_identity else "derived-features")

        # Build the object first so its stable identity is available to observations.
        obj = make_meta_object(
            object_class=object_class,
            modality=modality,
            identity_key=identity_key,
            attributes=object_attributes,
            temporal_extent=object_temporal,
            spatial_extent=object_spatial,
            provenance=object_provenance,
            confidence=0.5,
            epistemic_state="possible",
            metadata={"normalizer": "wgrnn-meta-ingest/v1", "identity_basis": identity_basis},
        )

        local_observer_id, model, model_version = _observer(current, source_kind=local_source_kind, default_observer_id=observer_id)
        obs = make_observation(
            meta_object_id=obj["meta_object_id"],
            value=_observation_value(current),
            observer_id=local_observer_id,
            observer_kind=str(current.get("observer_kind") or "model"),
            model=model,
            model_version=model_version,
            confidence=_confidence(current),
            temporal_extent=temporal,
            spatial_extent=spatial,
            provenance=provenance,
            epistemic_class=str(current.get("epistemic_class") or "machine_derived"),
            independence_group=str(
                current.get("independence_group")
                or current.get("group_id")
                or provenance.get("independence_group")
                or provenance.get("group_id")
                or local_observer_id
            ),
            observed_at_ms=_ms(_first(current, ("observed_at_ms", "created_at_ms", "timestamp_ms", "timestamp"))) or None,
            metadata={"normalizer": "wgrnn-meta-ingest/v1"},
        )
        observations.append(obs)

        for item in current.get("observations") or []:
            canonical = _canonical_observation(item)
            if canonical:
                observations.append(canonical)

        child_objects: list[dict[str, Any]] = []
        member_child_ids: list[str] = []
        for key in _NESTED_RECORD_KEYS:
            raw = current.get(key)
            if not isinstance(raw, (list, tuple)):
                continue
            for child_record in raw:
                if not isinstance(child_record, dict):
                    continue
                # Canonical objects can be preserved directly; ordinary producer
                # records are recursively normalized.
                if child_record.get("schema_version") == META_OBJECT_SCHEMA_VERSION and child_record.get("meta_object_id"):
                    child = dict(child_record)
                    objects.append(child)
                else:
                    child = walk(
                        child_record,
                        parent_id=obj["meta_object_id"],
                        root=False,
                        inherited_provenance=provenance,
                    )
                child_objects.append(child)
                if key == "members":
                    member_child_ids.append(str(child["meta_object_id"]))
                edges.append(
                    make_edge(
                        relation_type="contains",
                        source_id=obj["meta_object_id"],
                        target_id=child["meta_object_id"],
                        confidence=min(_confidence(current), float(child.get("confidence", 0.5))),
                        provenance=provenance,
                        epistemic_state="observed",
                        temporal_extent=child.get("temporal_extent") or temporal,
                        metadata={"container_key": key},
                    )
                )

        for item in current.get("edges") or []:
            canonical = _canonical_edge(item)
            if canonical:
                edges.append(canonical)

        for item in current.get("hyperedges") or []:
            canonical = _canonical_hyperedge(item)
            if canonical:
                hyperedges.append(canonical)
                continue
            if isinstance(item, dict):
                members = item.get("member_ids") or item.get("members") or []
                member_ids = [str(member.get("meta_object_id")) if isinstance(member, dict) else str(member) for member in members]
                member_ids = [value for value in member_ids if value and value != "None"]
                if len(set(member_ids)) >= 2:
                    hyperedges.append(
                        make_hyperedge(
                            relation_type=str(item.get("relation_type") or item.get("type") or "associated"),
                            member_ids=member_ids,
                            confidence=_number(item.get("confidence"), _confidence(current)),
                            provenance=_mapping(item.get("provenance")) or provenance,
                            epistemic_state=str(item.get("epistemic_state") or "hypothesis"),
                            temporal_extent=_mapping(item.get("temporal_extent")) or temporal,
                            direction=_mapping(item.get("direction")),
                            metadata=_mapping(item.get("metadata")),
                        )
                    )

        if current.get("member_ids") or current.get("members") or member_child_ids:
            members = current.get("member_ids") or member_child_ids or current.get("members") or []
            member_ids = [str(member.get("meta_object_id")) if isinstance(member, dict) else str(member) for member in members]
            member_ids = [value for value in member_ids if value and value != "None"]
            if len(set(member_ids)) >= 2:
                hyperedges.append(
                    make_hyperedge(
                        relation_type=str(current.get("relation_type") or current.get("pattern_kind") or "associated"),
                        member_ids=member_ids,
                        confidence=_confidence(current),
                        provenance=provenance,
                        epistemic_state=str(current.get("epistemic_state") or "hypothesis"),
                        temporal_extent=temporal,
                        direction=_mapping(current.get("direction")),
                    )
                )

        # Keep recursive containment in the object payload as well as a traversable edge.
        obj = make_meta_object(
            object_class=object_class,
            modality=modality,
            identity_key=identity_key,
            attributes=object_attributes,
            temporal_extent=object_temporal,
            spatial_extent=object_spatial,
            provenance=object_provenance,
            confidence=0.5,
            epistemic_state="possible",
            children=[] if stable_stub_identity else child_objects,
            observations=[] if stable_stub_identity else [obs],
            metadata={"normalizer": "wgrnn-meta-ingest/v1", "identity_basis": identity_basis},
        )
        objects.append(obj)
        return obj

    root_object = walk(record, root=True)

    def dedupe(items: Iterable[dict[str, Any]], key: str) -> list[dict[str, Any]]:
        found: dict[str, dict[str, Any]] = {}
        for item in items:
            identifier = str(item.get(key) or "")
            if identifier:
                found.setdefault(identifier, item)
        return [found[key] for key in sorted(found)]

    fragment = {
        "schema_version": FRAGMENT_SCHEMA_VERSION,
        "root_id": root_object["meta_object_id"],
        "objects": dedupe(objects, "meta_object_id"),
        "observations": dedupe(observations, "observation_id"),
        "edges": dedupe(edges, "edge_id"),
        "hyperedges": dedupe(hyperedges, "hyperedge_id"),
        "provenance": _provenance(record, source_kind=source_kind),
        "non_collapse": {
            "observations_are_evidence_not_truth": True,
            "normalization_does_not_rerun_perception": True,
            "normalization_cannot_mutate_self_kernel": True,
        },
    }
    fragment["fragment_digest"] = stable_digest({key: value for key, value in fragment.items() if key != "fragment_digest"})
    return fragment


def normalise_records(
    records: Iterable[dict[str, Any]],
    *,
    default_modality: str = "unknown",
    source_kind: str | None = None,
    observer_id: str | None = None,
) -> dict[str, Any]:
    """Normalize multiple producer records into one deterministic union fragment."""
    fragments = [
        normalise_record(record, default_modality=default_modality, source_kind=source_kind, observer_id=observer_id)
        for record in records
    ]
    by_kind = {"objects": "meta_object_id", "observations": "observation_id", "edges": "edge_id", "hyperedges": "hyperedge_id"}
    merged: dict[str, Any] = {
        "schema_version": FRAGMENT_SCHEMA_VERSION,
        "root_ids": sorted({str(fragment.get("root_id") or "") for fragment in fragments if fragment.get("root_id")}),
        "provenance": {"source_kind": source_kind or "", "fragment_count": len(fragments)},
        "non_collapse": {
            "observations_are_evidence_not_truth": True,
            "normalization_does_not_rerun_perception": True,
            "normalization_cannot_mutate_self_kernel": True,
        },
    }
    for kind, identity_key in by_kind.items():
        found: dict[str, dict[str, Any]] = {}
        for fragment in fragments:
            for item in fragment.get(kind) or []:
                identifier = str(item.get(identity_key) or "")
                if identifier:
                    found.setdefault(identifier, dict(item))
        merged[kind] = [found[key] for key in sorted(found)]
    merged["fragment_digest"] = stable_digest({key: value for key, value in merged.items() if key != "fragment_digest"})
    return merged


# American spelling alias for APIs/producers that use "normalize".
normalize_record = normalise_record
normalize_records = normalise_records



def normalise_temporal_witness(witness: dict[str, Any]) -> dict[str, Any]:
    """Project a temporal witness into the universal meta-object graph."""
    record = dict(witness)
    record.update({
        "object_id": "temporal-witness:" + str(witness.get("temporal_witness_id") or stable_digest(witness)),
        "object_class": "temporal_witness",
        "modality": "temporal",
        "kind": "temporal_witness",
        "source_ref": str(witness.get("source_ref") or ""),
        "observer_id": str(witness.get("observer_id") or "temporal-witness"),
        "confidence": max(0.0, 1.0 - min(float(witness.get("uncertainty_ms") or 0.0) / 1000.0, 1.0)),
        "value": {
            "frame_index": witness.get("frame_index"),
            "source_time_ms": witness.get("source_time_ms"),
            "pts": witness.get("pts"),
            "dts": witness.get("dts"),
            "duration_ms": witness.get("duration_ms"),
            "time_base": witness.get("time_base"),
            "clock": witness.get("clock"),
            "uncertainty_ms": witness.get("uncertainty_ms"),
            "previous_witness_id": witness.get("previous_witness_id"),
            "next_witness_id": witness.get("next_witness_id"),
        },
    })
    return normalise_record(record, default_modality="temporal", source_kind="temporal_witness", observer_id=record["observer_id"])


def normalise_motion_state_track(track: dict[str, Any]) -> dict[str, Any]:
    """Project a witnessed rigid/articulated/deforming motion track into the graph."""
    source_ref = str(track.get("source_ref") or "")
    members: list[dict[str, Any]] = []
    for sample in track.get("samples") or []:
        if not isinstance(sample, dict):
            continue
        witness = dict(sample.get("temporal_witness") or {})
        witness_id = str(witness.get("temporal_witness_id") or stable_digest(witness))
        sample_id = stable_digest({"motion_state_id": track.get("motion_state_id"), "temporal_witness_id": witness_id})
        temporal = {
            "start_ms": int(round(float(witness.get("source_time_ms") or 0.0))),
            "end_ms": int(round(float(witness.get("source_time_ms") or 0.0))),
            "frame_index": witness.get("frame_index"),
            "pts": witness.get("pts"),
            "dts": witness.get("dts"),
            "time_base": witness.get("time_base"),
            "temporal_witness_id": witness_id,
            "uncertainty_ms": witness.get("uncertainty_ms"),
        }
        state = dict(sample.get("state") or {})
        position = state.get("position")
        spatial = {}
        if isinstance(position, (list, tuple)) and len(position) >= 2:
            spatial = {"x": position[0], "y": position[1], "z": position[2] if len(position) > 2 else 0.0}
        witness_record = dict(witness)
        witness_record.update({"object_id": "temporal-witness:" + witness_id, "object_class": "temporal_witness", "modality": "temporal", "kind": "temporal_witness", "source_ref": source_ref, "value": witness})
        members.append({
            "object_id": "motion-sample:" + sample_id,
            "object_class": "motion_state_sample",
            "modality": "video",
            "kind": str(track.get("motion_kind") or "motion_state"),
            "source_ref": source_ref,
            "track_id": str(track.get("track_id") or ""),
            "temporal_extent": temporal,
            "spatial_extent": spatial,
            "confidence": float(state.get("confidence") or 0.5),
            "value": {"state": state, "velocity": sample.get("velocity"), "speed": sample.get("speed"), "acceleration": sample.get("acceleration"), "heading_rad": sample.get("heading_rad"), "landmark_velocities": sample.get("landmark_velocities"), "landmark_speeds": sample.get("landmark_speeds")},
            "derived_records": [witness_record],
        })
    root = {
        "object_id": "motion-track:" + str(track.get("motion_state_id") or stable_digest(track)),
        "object_class": "motion_state_track",
        "modality": "video",
        "kind": str(track.get("motion_kind") or "motion_state"),
        "source_ref": source_ref,
        "track_id": str(track.get("track_id") or ""),
        "value": dict(track.get("summary") or {}),
        "members": members,
        "relation_type": "witnessed_motion_track",
        "epistemic_state": "observed",
        "confidence": 1.0,
    }
    return normalise_record(root, default_modality="video", source_kind="witnessed_motion_track")


def normalise_reid_record(record: dict[str, Any]) -> dict[str, Any]:
    """Project one candidate re-identification/signature/assertion record."""
    schema = str(record.get("schema_version") or "")
    current = dict(record)
    if schema == "wgrnn-entity-signature/v1":
        current.update({"object_id": "entity-signature:" + str(record.get("signature_id") or stable_digest(record)), "object_class": "entity_signature", "kind": "entity_signature", "modality": str(record.get("modality") or "multimodal"), "confidence": float(record.get("quality") or 0.5), "value": {"embedding": record.get("embedding"), "score": record.get("score"), "entity_class": record.get("entity_class")}})
    elif schema == "wgrnn-entity-reid/v1":
        current.update({"object_id": "entity-match:" + str(record.get("candidate_match_id") or stable_digest(record)), "object_class": "candidate_entity_match", "kind": "entity_reidentification", "modality": "multimodal", "confidence": float(record.get("candidate_similarity") or 0.0), "value": {"track_a": record.get("track_a"), "track_b": record.get("track_b"), "candidate_similarity": record.get("candidate_similarity"), "modality_summary": record.get("modality_summary"), "disagreement_range": record.get("disagreement_range")}, "epistemic_state": "candidate"})
    elif schema == "wgrnn-known-identity-assertion/v1":
        current.update({"object_id": "identity-assertion:" + str(record.get("assertion_id") or stable_digest(record)), "object_class": "identity_assertion", "kind": "identity_assertion", "modality": "identity", "confidence": float(record.get("confidence") or 0.0), "value": record.get("label"), "source_ref": str(record.get("witness_ref") or record.get("source_ref") or ""), "epistemic_state": "asserted"})
    else:
        raise ValueError(f"unsupported re-id schema: {schema}")
    return normalise_record(current, default_modality=str(current.get("modality") or "multimodal"), source_kind="entity_reid")
