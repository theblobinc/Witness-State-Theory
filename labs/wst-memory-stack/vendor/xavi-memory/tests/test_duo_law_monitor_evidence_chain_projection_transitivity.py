from copy import deepcopy

import pytest

from xavi_memory.crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from xavi_memory.duo_law_monitor_evidence import DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA
from xavi_memory.duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
)
from xavi_memory.duo_law_monitor_evidence_chain_projection_transitivity import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_SCHEMA,
    prove_duo_law_monitor_evidence_chain_projection_transitivity,
    verify_duo_law_monitor_evidence_chain_projection_transitivity,
)


def _id(label: str) -> str:
    return framed_shake256_duoid("DUO-TEST/PROJECTION-TRANSITIVITY/v1", label.encode())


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
    return {
        **unsigned,
        "chainDigest": framed_shake256_duoid(
            DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
            contract_canonical_bytes(unsigned),
        ),
    }


def _prove(descendant: dict, intermediate: dict, ancestor: dict) -> dict:
    return prove_duo_law_monitor_evidence_chain_projection_transitivity(
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        intermediate_entry_count=intermediate["entryCount"],
        expected_intermediate_chain_digest=intermediate["chainDigest"],
        ancestor_entry_count=ancestor["entryCount"],
        expected_ancestor_chain_digest=ancestor["chainDigest"],
    )


def test_projection_is_transitive_across_strict_three_checkpoint_chain():
    ancestor, intermediate, descendant = _chain(2), _chain(4), _chain(7)
    proof = _prove(descendant, intermediate, ancestor)
    assert proof["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_SCHEMA
    assert proof["descendantEntryCount"] == 7
    assert proof["intermediateEntryCount"] == 4
    assert proof["ancestorEntryCount"] == 2
    assert proof["projectedAncestorChain"] == ancestor
    assert proof["directAndComposedAncestorEqual"] is True
    assert proof["authority"] is False
    assert verify_duo_law_monitor_evidence_chain_projection_transitivity(
        proof,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        intermediate_entry_count=4,
        expected_intermediate_chain_digest=intermediate["chainDigest"],
        ancestor_entry_count=2,
        expected_ancestor_chain_digest=ancestor["chainDigest"],
    )


def test_projection_transitivity_allows_equal_boundary_checkpoints():
    descendant = _chain(5)
    ancestor = _chain(3)
    first = _prove(descendant, descendant, ancestor)
    second = _prove(descendant, ancestor, ancestor)
    assert first["projectedAncestorChain"] == ancestor
    assert second["projectedAncestorChain"] == ancestor
    assert first["directAndComposedAncestorEqual"] is True
    assert second["directAndComposedAncestorEqual"] is True


def test_wrong_intermediate_checkpoint_and_invalid_order_fail_closed():
    descendant, intermediate, ancestor = _chain(6), _chain(4), _chain(2)
    with pytest.raises(ValueError, match="expected checkpoint"):
        prove_duo_law_monitor_evidence_chain_projection_transitivity(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            intermediate_entry_count=4,
            expected_intermediate_chain_digest=_id("wrong-intermediate"),
            ancestor_entry_count=2,
            expected_ancestor_chain_digest=ancestor["chainDigest"],
        )
    with pytest.raises(ValueError, match="exceeds intermediate"):
        prove_duo_law_monitor_evidence_chain_projection_transitivity(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            intermediate_entry_count=2,
            expected_intermediate_chain_digest=ancestor["chainDigest"],
            ancestor_entry_count=4,
            expected_ancestor_chain_digest=intermediate["chainDigest"],
        )


def test_tampered_descendant_and_tampered_proof_do_not_verify():
    descendant, intermediate, ancestor = _chain(6), _chain(4), _chain(2)
    proof = _prove(descendant, intermediate, ancestor)
    tampered_descendant = deepcopy(descendant)
    tampered_descendant["statusTimeline"][-1] = "tampered"
    with pytest.raises(ValueError, match="digest verification"):
        _prove(tampered_descendant, intermediate, ancestor)
    tampered_proof = deepcopy(proof)
    tampered_proof["directAndComposedAncestorEqual"] = False
    assert not verify_duo_law_monitor_evidence_chain_projection_transitivity(
        tampered_proof,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        intermediate_entry_count=4,
        expected_intermediate_chain_digest=intermediate["chainDigest"],
        ancestor_entry_count=2,
        expected_ancestor_chain_digest=ancestor["chainDigest"],
    )
