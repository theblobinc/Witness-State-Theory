from __future__ import annotations

import copy
import pytest

from xavi_memory.duo_math import encode_mod_count
from xavi_memory.duo_law_segmentation_evidence import (
    DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA,
    DUO_LAW_SEGMENTATION_PROVENANCE_SCHEMA,
    DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA,
    build_duo_law_segmentation_evidence_receipt,
    verify_duo_law_segmentation_evidence_receipt,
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


def test_receipt_deterministically_binds_source_through_local_law_evidence() -> None:
    s = source([1, 1, 1, 2, 2, 2, 2], "constant-replacement")
    a = build_duo_law_segmentation_evidence_receipt(s)
    b = build_duo_law_segmentation_evidence_receipt(s)
    assert a == b
    assert a["schema"] == DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA
    assert a["segmentCount"] == 2 and a["changePointCount"] == 1 and a["unresolvedTailPresent"] is False
    assert a["provenanceSourceId"] == "constant-replacement" and a["authority"] is False
    assert verify_duo_law_segmentation_evidence_receipt(a, s)


def test_observation_provenance_and_receipt_tamper_fail() -> None:
    s = source([1, 1, 1, 2, 3, 4, 5], "linear-replacement")
    receipt = build_duo_law_segmentation_evidence_receipt(s)
    obs = copy.deepcopy(s); obs["observations"][3]["externalCount"] += 1
    provenance = copy.deepcopy(s); provenance["provenance"]["sourceId"] = "other"
    tampered = copy.deepcopy(receipt); tampered["segmentCount"] += 1
    assert not verify_duo_law_segmentation_evidence_receipt(receipt, obs)
    assert not verify_duo_law_segmentation_evidence_receipt(receipt, provenance)
    assert not verify_duo_law_segmentation_evidence_receipt(tampered, s)


def test_unresolved_replacement_tail_is_committed() -> None:
    s = source([1, 1, 1, 2, 4, 1, 6, 4], "unresolved-tail")
    receipt = build_duo_law_segmentation_evidence_receipt(s)
    assert receipt["segmentCount"] == 1 and receipt["changePointCount"] == 1 and receipt["unresolvedTailPresent"] is True
    assert receipt["evidenceBoundary"]["unresolvedTailBound"] is True
    assert verify_duo_law_segmentation_evidence_receipt(receipt, s)


def test_receipt_links_are_evidence_only() -> None:
    first = build_duo_law_segmentation_evidence_receipt(source([2, 2, 2, 2], "first"))
    s = source([3, 3, 3, 3], "second")
    unlinked = build_duo_law_segmentation_evidence_receipt(s)
    linked = build_duo_law_segmentation_evidence_receipt(s, previous_receipt_digest=first["receiptDigest"])
    assert linked["receiptDigest"] != unlinked["receiptDigest"]
    assert linked["previousReceiptDigest"] == first["receiptDigest"]
    assert linked["segmentCount"] == unlinked["segmentCount"] and linked["authority"] is False
    assert verify_duo_law_segmentation_evidence_receipt(linked, s)


def test_invalid_inputs_fail_closed() -> None:
    s = source([2, 2, 2], "invalid")
    auth = copy.deepcopy(s); auth["authority"] = True
    with pytest.raises(ValueError, match="non-authoritative"): build_duo_law_segmentation_evidence_receipt(auth)
    prov = copy.deepcopy(s); prov["provenance"]["authority"] = True
    with pytest.raises(ValueError, match="non-authoritative"): build_duo_law_segmentation_evidence_receipt(prov)
    opt = copy.deepcopy(s); opt["segmentationOptions"]["unknownKnob"] = 1
    with pytest.raises(ValueError, match="unsupported segmentation option"): build_duo_law_segmentation_evidence_receipt(opt)
    amb = copy.deepcopy(s); amb["observations"] = [{"token":"1A","externalCount":10},{"token":"1A","externalCount":10}]; amb["segmentationOptions"]={"maxModulus":20}
    with pytest.raises(ValueError, match="does not uniquely resolve"): build_duo_law_segmentation_evidence_receipt(amb)
