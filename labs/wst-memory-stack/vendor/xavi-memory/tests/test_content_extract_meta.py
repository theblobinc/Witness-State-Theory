from __future__ import annotations

from xavi_memory.content_extract import SourceUnit


def test_source_unit_reuses_canonical_meta_ingest_graph_path():
    parent_ref = "xavi-training://books/example.pdf"
    parent_digest = "shake256-512:" + ("2" * 128)
    unit_digest = "shake256-512:" + ("1" * 128)
    unit = SourceUnit(
        unit_ref=parent_ref + "#unit=page7",
        unit_kind="pdf-page",
        modality="text",
        sequence_index=3,
        locator={"page": 7, "char_start": 0, "char_end": 12},
        text="Example text.",
        metadata={"format": "pdf", "page": 7},
        content_digest=unit_digest,
    )

    record = unit.as_meta_record(
        parent_source_ref=parent_ref,
        parent_source_digest=parent_digest,
    )
    assert record["record_id"] == unit.unit_ref
    assert record["source_ref"] == unit.unit_ref
    assert record["source_digest"] == unit_digest
    assert record["provenance"]["parent_source_ref"] == parent_ref
    assert record["provenance"]["parent_source_digest"] == parent_digest
    assert record["provenance"]["coordinates"]["source_unit"]["page"] == 7
    assert record["observer_kind"] == "deterministic_extractor"

    fragment = unit.as_graph_fragment(
        parent_source_ref=parent_ref,
        parent_source_digest=parent_digest,
    )
    assert fragment["objects"]
    assert fragment["observations"]
    root = fragment["objects"][0]
    observation = fragment["observations"][0]
    assert root["meta_object_id"] == observation["meta_object_id"]
    assert observation["provenance"]["source_ref"] == unit.unit_ref
    assert observation["provenance"]["source_digest"] == unit_digest
    assert observation["provenance"]["parent_source_ref"] == parent_ref
    assert observation["provenance"]["parent_source_digest"] == parent_digest
    assert observation["metadata"]["normalizer"] == "wgrnn-meta-ingest/v1"


def test_source_unit_graph_is_deterministic_for_same_provenance():
    kwargs = dict(
        unit_ref="xavi-training://meta-media/archive/facebook.zip#unit=member1",
        unit_kind="archive-text-member",
        modality="text",
        sequence_index=1,
        locator={"archive_member": "posts/your_posts_1.json", "char_start": 0, "char_end": 100},
        text="A witnessed social archive source unit.",
        metadata={"format": "zip", "archive_member": "posts/your_posts_1.json"},
        content_digest="shake256-512:" + ("3" * 128),
    )
    a = SourceUnit(**kwargs).as_graph_fragment(
        parent_source_ref="xavi-training://meta-media/archive/facebook.zip",
        parent_source_digest="shake256-512:" + ("4" * 128),
    )
    b = SourceUnit(**kwargs).as_graph_fragment(
        parent_source_ref="xavi-training://meta-media/archive/facebook.zip",
        parent_source_digest="shake256-512:" + ("4" * 128),
    )
    assert a["fragment_digest"] == b["fragment_digest"]
