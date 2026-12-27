from __future__ import annotations

import pytest

from xavi_memory.postgres_graph import _graph_object_stub, _insert_immutable


class FakeCursor:
    def __init__(self, payload):
        self.payload = payload
        self.calls = []

    def execute(self, sql, params):
        self.calls.append((sql, params))

    def fetchone(self):
        return {"payload": self.payload}


def _root(*, child: str, producer_kind: str = "training_corpus_object"):
    return {
        "schema_version": "wgrnn-meta-object/v1",
        "meta_object_id": "shake256-512:stable-root",
        "object_class": "training_corpus_object",
        "modality": "audio",
        "attributes": {"producer_kind": producer_kind},
        "temporal_extent": {},
        "spatial_extent": {},
        "provenance": {"source_ref": "xavi-training://book.mp3", "source_digest": "shake256-512:source"},
        "confidence": 0.5,
        "epistemic_state": "possible",
        "children": [{"meta_object_id": child}],
        "child_ids": [child],
        "derived_from": [],
        "observations": [{"observation_id": "obs:" + child}],
        "edges": [{"edge_id": "edge:" + child}],
        "hyperedges": [],
        "metadata": {"normalizer": "wgrnn-meta-ingest/v1", "identity_basis": "source-root"},
        "non_collapse": {"observation_is_not_truth": True},
        "object_digest": "shake256-512:stable-object-digest",
    }


def test_graph_object_stub_excludes_append_only_relationship_collections():
    stub = _graph_object_stub(_root(child="child-old"))
    for key in ("children", "child_ids", "observations", "edges", "hyperedges", "object_digest"):
        assert key not in stub


def test_existing_graph_object_accepts_new_derived_children_when_stub_is_identical():
    existing = _root(child="child-old")
    existing["object_digest"] = "shake256-512:legacy-object-digest"
    cur = FakeCursor(existing)
    inserted = _insert_immutable(
        cur,
        table="xavi_memory_graph_objects",
        id_col="meta_object_id",
        namespace="system/test",
        identifier="shake256-512:stable-root",
        columns={},
        payload={**_root(child="child-new"), "object_digest": "shake256-512:new-run-digest"},
    )
    assert inserted is False
    assert len(cur.calls) == 1


def test_existing_graph_object_still_rejects_stable_stub_change():
    cur = FakeCursor(_root(child="child-old"))
    with pytest.raises(ValueError, match="immutable xavi_memory_graph_objects identifier reused"):
        _insert_immutable(
            cur,
            table="xavi_memory_graph_objects",
            id_col="meta_object_id",
            namespace="system/test",
            identifier="shake256-512:stable-root",
            columns={},
            payload={**_root(child="child-new", producer_kind="different-kind"), "object_digest": "shake256-512:new-run-digest"},
        )
