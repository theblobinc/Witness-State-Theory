from __future__ import annotations

import json

import pytest

from xavi_memory.meta_objects import FRAGMENT_SCHEMA_VERSION, make_meta_object
from xavi_memory.temporal_hypergraph import TemporalHypergraphStore


def _root(*, producer_kind: str = "training_corpus_object") -> dict:
    return make_meta_object(
        object_class="training_corpus_object",
        modality="audio",
        identity_key={"source_ref": "xavi-training://book.mp3", "source_digest": "shake256-512:source"},
        attributes={"producer_kind": producer_kind},
        provenance={"source_ref": "xavi-training://book.mp3", "source_digest": "shake256-512:source"},
        confidence=0.5,
        epistemic_state="possible",
        metadata={"normalizer": "wgrnn-meta-ingest/v1", "identity_basis": "source-root"},
    )


def _child(label: str) -> dict:
    return make_meta_object(
        object_class="speech_transcript",
        modality="audio",
        identity_key={"label": label},
        attributes={"label": label},
        provenance={"source_ref": "xavi-training://book.mp3", "source_digest": "shake256-512:source"},
        confidence=0.8,
    )


def _fragment(root: dict) -> dict:
    return {
        "schema_version": FRAGMENT_SCHEMA_VERSION,
        "objects": [root],
        "observations": [],
        "edges": [],
        "hyperedges": [],
        "metadata": {},
    }


def test_legacy_expanded_root_accepts_new_derived_children(tmp_path):
    store = TemporalHypergraphStore(tmp_path / "temporal.sqlite3")
    root = _root()
    old_child = _child("old")
    old = dict(root)
    old["children"] = [old_child]
    old["child_ids"] = [old_child["meta_object_id"]]
    old["observations"] = [{"observation_id": "obs-old"}]
    old["object_digest"] = "shake256-512:legacy-digest"

    # Simulate the historical schema that stored the expanded root payload.
    first = store.upsert_fragment(_fragment(root))
    assert first["inserted_objects"] >= 1
    with store._connect() as conn:
        conn.execute(
            "UPDATE meta_objects SET payload_json=?, object_digest=? WHERE meta_object_id=?",
            (json.dumps(old, sort_keys=True, separators=(",", ":"), ensure_ascii=False), old["object_digest"], root["meta_object_id"]),
        )

    new_child = _child("new")
    current = dict(root)
    current["children"] = [new_child]
    current["child_ids"] = [new_child["meta_object_id"]]
    result = store.upsert_fragment(_fragment(current))
    assert result["existing_objects"] >= 1


def test_same_meta_object_id_still_rejects_stable_field_change(tmp_path):
    store = TemporalHypergraphStore(tmp_path / "temporal.sqlite3")
    root = _root()
    store.upsert_fragment(_fragment(root))

    changed = dict(root)
    changed["attributes"] = {"producer_kind": "different-kind"}
    with pytest.raises(ValueError, match="immutable meta_objects identifier reused"):
        store.upsert_fragment(_fragment(changed))
