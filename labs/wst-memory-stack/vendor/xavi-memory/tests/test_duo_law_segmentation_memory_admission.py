from __future__ import annotations

import copy

import pytest

from xavi_memory.duo_math import encode_mod_count
from xavi_memory.duo_law_segmentation_evidence import (
    DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA,
    DUO_LAW_SEGMENTATION_PROVENANCE_SCHEMA,
    build_duo_law_segmentation_evidence_receipt,
)
from xavi_memory.duo_law_segmentation_memory_admission import (
    DUO_LAW_SEGMENTATION_MEMORY_ADMISSION_SCHEMA,
    DUO_LAW_SEGMENTATION_SRNN_REFERENCE_SCHEMA,
    duo_law_segmentation_memory_observation_kwargs,
    duo_law_segmentation_srnn_reference,
)


def observation_for_modulus(modulus: int, index: int = 0) -> dict[str, object]:
    width = modulus - 1
    r = 1 + (index % width) if width > 0 else 1
    count = 3 + index if modulus == 1 else 3 * width + r
    return {"token": encode_mod_count(count, modulus), "externalCount": count}


def source(history: list[int], source_id: str = "case") -> dict[str, object]:
    return {
        "schema": DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA,
        "observations": [observation_for_modulus(m, i) for i, m in enumerate(history)],
        "segmentationOptions": {"maxModulus": max(6, *history)},
        "provenance": {
            "schema": DUO_LAW_SEGMENTATION_PROVENANCE_SCHEMA,
            "sourceType": "test-witness",
            "sourceId": source_id,
            "witnessDigest": None,
            "authority": False,
        },
        "authority": False,
    }


def test_memory_observation_is_verified_idempotent_and_observe_only() -> None:
    s = source([1, 1, 1, 2, 2, 2, 2], "constant-replacement")
    receipt = build_duo_law_segmentation_evidence_receipt(s)
    payload = duo_law_segmentation_memory_observation_kwargs(s, receipt, user_id="u", agent_id="wg-rnn", thread_id="t")
    meta = payload["metadata"]
    assert payload["requested_action"] == "observe"
    assert payload["modality"] == "structured-evidence"
    assert meta["admission_id"] == receipt["receiptDigest"]
    assert meta["epistemic_status"] == "inferred"
    assert meta["evidence"]["duo_law_segmentation"]["schema"] == DUO_LAW_SEGMENTATION_MEMORY_ADMISSION_SCHEMA
    assert meta["evidence"]["duo_law_segmentation"]["receipt"] == receipt
    assert meta["truth_authority"] is False
    assert meta["promotion_authority"] is False
    assert meta["learning_authority"] is False
    assert meta["learning"]["validation_passed"] is False
    assert payload["agent_id"] == "wg-rnn"


def test_srnn_reference_preserves_break_persistence_and_local_replacement() -> None:
    s = source([1, 1, 1, 2, 3, 4, 5], "linear-replacement")
    receipt = build_duo_law_segmentation_evidence_receipt(s)
    ref = duo_law_segmentation_srnn_reference(s, receipt)
    assert ref["schema"] == DUO_LAW_SEGMENTATION_SRNN_REFERENCE_SCHEMA
    assert ref["receiptDigest"] == receipt["receiptDigest"]
    assert ref["segmentCount"] == 2
    assert ref["changePointCount"] == 1
    assert ref["locallyStabilizedReplacementCount"] == 1
    assert ref["changePoints"][0]["replacementStatus"] == "locally-stabilized"
    assert ref["maximumPersistenceValidatedTransitionCount"] >= 1
    assert ref["reconsiderationSignal"] is True
    assert ref["authority"] is False


def test_unresolved_tail_remains_explicit_for_reconsideration() -> None:
    s = source([1, 1, 1, 2, 4, 1, 6, 4], "unresolved-tail")
    receipt = build_duo_law_segmentation_evidence_receipt(s)
    payload = duo_law_segmentation_memory_observation_kwargs(s, receipt)
    ref = payload["metadata"]["evidence"]["duo_law_segmentation"]["srnnReference"]
    assert ref["segmentCount"] == 1
    assert ref["unresolvedTail"] is not None
    assert ref["unresolvedTail"]["modulusHistory"] == [2, 4, 1, 6, 4]
    assert ref["changePoints"][0]["replacementStatus"] == "unresolved"
    assert "replacement_state=unresolved" in payload["response_text"]


def test_previous_receipt_link_becomes_unresolved_memory_dependency_not_authority() -> None:
    first_source = source([2, 2, 2, 2], "first")
    first = build_duo_law_segmentation_evidence_receipt(first_source)
    s = source([3, 3, 3, 3], "second")
    receipt = build_duo_law_segmentation_evidence_receipt(s, previous_receipt_digest=first["receiptDigest"])
    payload = duo_law_segmentation_memory_observation_kwargs(s, receipt)
    dep = payload["metadata"]["dependencies"][0]
    assert dep["digest"] == first["receiptDigest"]
    assert dep["resolved"] is False
    assert payload["metadata"]["promotion_authority"] is False


def test_tampered_receipt_or_source_fails_before_memory_payload_exists() -> None:
    s = source([1, 1, 1, 2, 2, 2, 2], "tamper")
    receipt = build_duo_law_segmentation_evidence_receipt(s)
    bad_receipt = copy.deepcopy(receipt)
    bad_receipt["segmentCount"] += 1
    with pytest.raises(ValueError, match="verification failed"):
        duo_law_segmentation_memory_observation_kwargs(s, bad_receipt)
    bad_source = copy.deepcopy(s)
    bad_source["provenance"]["sourceId"] = "other"
    with pytest.raises(ValueError, match="verification failed"):
        duo_law_segmentation_memory_observation_kwargs(bad_source, receipt)
