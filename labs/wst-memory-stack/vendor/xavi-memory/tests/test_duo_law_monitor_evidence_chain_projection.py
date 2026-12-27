from copy import deepcopy

import pytest

from xavi_memory.crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from xavi_memory.duo_law_monitor_evidence import DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA
from xavi_memory.duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
)
from xavi_memory.duo_law_monitor_evidence_chain_projection import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_SCHEMA,
    project_duo_law_monitor_evidence_chain_checkpoint,
    verify_duo_law_monitor_evidence_chain_projection,
)


def _id(label: str) -> str:
    return framed_shake256_duoid("DUO-TEST/PROJECTION/v1", label.encode())


def _chain(count: int) -> dict:
    receipts = [_id(f"receipt-{i}") for i in range(count)]
    unsigned = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
        "receiptSchema": DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA,
        "entryCount": count,
        "rootPreviousReceiptDigest": None,
        "firstReceiptDigest": receipts[0],
        "lastReceiptDigest": receipts[-1],
        "receiptDigests": receipts,
        "sourceEvidenceDigests": [_id(f"source-{i}") for i in range(count)],
        "sourceSchemas": ["xavi-test-source/v1" for _ in range(count)],
        "statusTimeline": ["stable" if i % 2 == 0 else "broken" for i in range(count)],
        "evidenceBoundary": {
            "everyReceiptReverifiedWithSource": True,
            "previousReceiptLinksContinuous": True,
            "chainDigestCommitsVerifiedSequence": True,
            "externalRootAnchorIsEvidenceOnly": True,
            "chainDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-tamper-evident-law-monitor-evidence-chain-only",
        "authority": False,
    }
    return {**unsigned, "chainDigest": framed_shake256_duoid(DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN, contract_canonical_bytes(unsigned))}


def _project(descendant: dict, ancestor: dict) -> dict:
    return project_duo_law_monitor_evidence_chain_checkpoint(
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        projected_entry_count=ancestor["entryCount"],
        expected_projected_chain_digest=ancestor["chainDigest"],
    )


def test_projection_recovers_exact_older_checkpoint_from_descendant_only():
    ancestor, descendant = _chain(2), _chain(5)
    result = _project(descendant, ancestor)
    assert result["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_SCHEMA
    assert result["relation"] == "projected-ancestor-prefix"
    assert result["truncatedSuffixEntryCount"] == 3
    assert result["projectedChain"] == ancestor
    assert result["matchesExpectedCheckpoint"] is True
    assert result["evidenceBoundary"]["historicalReceiptSourcePairsReverified"] is False
    assert result["authority"] is False
    assert verify_duo_law_monitor_evidence_chain_projection(
        result,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        projected_entry_count=2,
        expected_projected_chain_digest=ancestor["chainDigest"],
    )


def test_full_length_projection_is_same_checkpoint():
    chain = _chain(4)
    result = _project(chain, chain)
    assert result["relation"] == "same-checkpoint"
    assert result["truncatedSuffixEntryCount"] == 0
    assert result["projectedChain"] == chain


def test_wrong_preserved_prefix_digest_and_invalid_count_fail_closed():
    descendant = _chain(5)
    with pytest.raises(ValueError, match="expected checkpoint"):
        project_duo_law_monitor_evidence_chain_checkpoint(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            projected_entry_count=2,
            expected_projected_chain_digest=_id("wrong-prefix"),
        )
    with pytest.raises(ValueError, match="exceeds descendant"):
        project_duo_law_monitor_evidence_chain_checkpoint(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            projected_entry_count=6,
            expected_projected_chain_digest=_id("anything"),
        )
    with pytest.raises(ValueError, match="positive safe integer"):
        project_duo_law_monitor_evidence_chain_checkpoint(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            projected_entry_count=0,
            expected_projected_chain_digest=_id("anything"),
        )


def test_tampered_descendant_cannot_project_a_checkpoint():
    descendant, ancestor = _chain(5), _chain(2)
    tampered = deepcopy(descendant)
    tampered["statusTimeline"][-1] = "tampered"
    with pytest.raises(ValueError, match="digest verification"):
        _project(tampered, ancestor)
