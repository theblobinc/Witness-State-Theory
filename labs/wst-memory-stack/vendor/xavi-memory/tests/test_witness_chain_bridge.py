from __future__ import annotations

from xavi_memory.meta_objects import FRAGMENT_SCHEMA_VERSION
from xavi_memory.witness_chain_bridge import chains_from_temporal_fragment, ingest_temporal_fragment_patterns
from xavi_memory.witness_chain_patterns import WitnessChainPatternIndex, normalise_witness_chain


def _fragment(*, source: str, digest: str, object_name: str, full: bool = True, sequence_id: str = "throw"):
    agent = f"agent:{object_name}"
    obj = f"object:{object_name}"
    env = f"environment:{object_name}"
    provenance = {"source_ref": source, "source_digest": digest, "group_id": digest}
    objects = [
        {"meta_object_id": agent, "object_class": "person", "modality": "video", "attributes": {"semantic_role": "agent"}},
        {"meta_object_id": obj, "object_class": object_name, "modality": "video", "attributes": {"semantic_role": "movable-object"}},
        {"meta_object_id": env, "object_class": "scene", "modality": "video", "attributes": {"semantic_role": "environment"}},
    ]
    edges = [
        {
            "edge_id": f"{digest}:{sequence_id}:1",
            "relation_type": "contacts",
            "source_id": agent,
            "target_id": obj,
            "epistemic_state": "observed",
            "temporal_extent": {"start_ms": 100, "end_ms": 120},
            "provenance": provenance,
            "metadata": {"sequence_id": sequence_id, "state_before": "separate", "state_after": "contact"},
        },
        {
            "edge_id": f"{digest}:{sequence_id}:2",
            "relation_type": "separates-from-agent",
            "source_id": obj,
            "target_id": agent,
            "epistemic_state": "observed",
            "temporal_extent": {"start_ms": 200, "end_ms": 210},
            "provenance": provenance,
            "metadata": {"sequence_id": sequence_id, "state_before": "contact", "state_after": "separate"},
        },
    ]
    if full:
        edges.append(
            {
                "edge_id": f"{digest}:{sequence_id}:3",
                "relation_type": "independent-trajectory",
                "source_id": obj,
                "target_id": env,
                "epistemic_state": "observed",
                "temporal_extent": {"start_ms": 300, "end_ms": 380},
                "provenance": provenance,
                "metadata": {"sequence_id": sequence_id, "state_before": "separate", "state_after": "ballistic-motion"},
            }
        )
    return {
        "schema_version": FRAGMENT_SCHEMA_VERSION,
        "provenance": provenance,
        "objects": objects,
        "observations": [],
        "edges": edges,
        "hyperedges": [],
    }


def test_temporal_fragment_becomes_ordered_structural_chain():
    chains = chains_from_temporal_fragment(_fragment(source="video://ball", digest="digest-ball", object_name="ball"))
    assert len(chains) == 1
    chain = chains[0]
    assert [step["relation_type"] for step in chain["steps"]] == [
        "contacts",
        "separates-from-agent",
        "independent-trajectory",
    ]
    assert chain["steps"][0]["semantic_role"] == "agent"
    assert chain["steps"][0]["target_role"] == "movable-object"
    assert chain["steps"][2]["semantic_role"] == "movable-object"
    assert chain["steps"][2]["target_role"] == "environment"
    assert chain["truth_authority"] is False
    assert chain["promotion_authority"] is False


def test_instance_ids_do_not_change_structural_pattern():
    ball = normalise_witness_chain(chains_from_temporal_fragment(_fragment(source="video://ball", digest="digest-ball", object_name="ball"))[0])
    rock = normalise_witness_chain(chains_from_temporal_fragment(_fragment(source="video://rock", digest="digest-rock", object_name="rock"))[0])
    assert ball["pattern_tokens"] == rock["pattern_tokens"]
    assert ball["steps"][0]["meta_object_id"] != rock["steps"][0]["meta_object_id"]


def test_fragment_ingest_supports_cheap_next_transition_prediction(tmp_path):
    index = WitnessChainPatternIndex(tmp_path / "patterns.sqlite3")
    one = ingest_temporal_fragment_patterns(index, _fragment(source="video://one", digest="digest-one", object_name="ball"))
    two = ingest_temporal_fragment_patterns(index, _fragment(source="video://two", digest="digest-two", object_name="rock"))
    assert one["chains_inserted"] == 1
    assert two["chains_inserted"] == 1

    partial = chains_from_temporal_fragment(
        _fragment(source="video://live", digest="digest-live", object_name="package", full=False)
    )[0]
    hypotheses = index.predict_next(partial)
    assert hypotheses
    top = hypotheses[0]
    assert "independent-trajectory" in top["predicted_semantic_token"]
    assert top["support_chain_count"] == 2
    assert top["independent_support_count"] == 2
    assert top["requires_future_witness"] is True
    assert top["truth_authority"] is False
    assert top["memory_authority"] is False
    assert top["learning_authority"] is False


def test_explicit_sequence_ids_split_one_source_into_distinct_chains():
    fragment = _fragment(source="video://multi", digest="digest-multi", object_name="ball", sequence_id="sequence-a")
    extra = _fragment(source="video://multi", digest="digest-multi", object_name="rock", sequence_id="sequence-b")
    fragment["objects"].extend(extra["objects"])
    fragment["edges"].extend(extra["edges"])
    chains = chains_from_temporal_fragment(fragment)
    assert {chain["source_sequence_key"] for chain in chains} == {"sequence-a", "sequence-b"}
    assert all(len(chain["steps"]) == 3 for chain in chains)
