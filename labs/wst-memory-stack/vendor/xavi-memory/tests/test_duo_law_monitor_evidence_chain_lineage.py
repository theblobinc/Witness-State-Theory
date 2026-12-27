from copy import deepcopy

import pytest

from xavi_memory.crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from xavi_memory.duo_law_monitor_evidence import DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA
from xavi_memory.duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
)
from xavi_memory.duo_law_monitor_evidence_chain_lineage import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_SCHEMA,
    prove_duo_law_monitor_evidence_chain_lineage,
    verify_duo_law_monitor_evidence_chain_lineage,
)


def _id(label: str) -> str:
    return framed_shake256_duoid("DUO-TEST/LINEAGE/v1", label.encode())


def _chain(count: int, *, root: str | None = None, mutate: dict | None = None) -> dict:
    receipts = [_id(f"receipt-{i}") for i in range(count)]
    sources = [_id(f"source-{i}") for i in range(count)]
    chain = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
        "receiptSchema": DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA,
        "entryCount": count,
        "rootPreviousReceiptDigest": root,
        "firstReceiptDigest": receipts[0],
        "lastReceiptDigest": receipts[-1],
        "receiptDigests": receipts,
        "sourceEvidenceDigests": sources,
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
    if mutate:
        chain.update(mutate)
    chain["chainDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
        contract_canonical_bytes(chain),
    )
    return chain


def test_append_only_lineage_exposes_exact_suffix_without_replaying_history():
    ancestor = _chain(2)
    descendant = _chain(5)
    proof = prove_duo_law_monitor_evidence_chain_lineage(
        ancestor,
        descendant,
        expected_ancestor_chain_digest=ancestor["chainDigest"],
        expected_descendant_chain_digest=descendant["chainDigest"],
    )
    assert proof["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_SCHEMA
    assert proof["relation"] == "append-only-descendant"
    assert proof["suffixEntryCount"] == 3
    assert proof["suffixReceiptDigests"] == descendant["receiptDigests"][2:]
    assert proof["prefixChecks"] == {
        "receiptDigests": True,
        "sourceEvidenceDigests": True,
        "sourceSchemas": True,
        "statusTimeline": True,
    }
    assert proof["evidenceBoundary"]["historicalReceiptSourcePairsReverified"] is False
    assert proof["authority"] is False
    assert verify_duo_law_monitor_evidence_chain_lineage(
        proof,
        ancestor,
        descendant,
        expected_ancestor_chain_digest=ancestor["chainDigest"],
        expected_descendant_chain_digest=descendant["chainDigest"],
    )


def test_equal_checkpoint_is_explicit_and_can_be_forbidden():
    chain = _chain(3)
    proof = prove_duo_law_monitor_evidence_chain_lineage(
        chain,
        chain,
        expected_ancestor_chain_digest=chain["chainDigest"],
        expected_descendant_chain_digest=chain["chainDigest"],
    )
    assert proof["relation"] == "same-checkpoint"
    assert proof["suffixEntryCount"] == 0
    assert proof["suffixFirstReceiptDigest"] is None
    with pytest.raises(ValueError, match="equal checkpoints"):
        prove_duo_law_monitor_evidence_chain_lineage(
            chain,
            chain,
            expected_ancestor_chain_digest=chain["chainDigest"],
            expected_descendant_chain_digest=chain["chainDigest"],
            allow_equal=False,
        )


def test_truncation_root_change_and_fork_fail_closed():
    ancestor = _chain(3)
    with pytest.raises(ValueError, match="truncates"):
        prove_duo_law_monitor_evidence_chain_lineage(
            ancestor,
            _chain(2),
            expected_ancestor_chain_digest=ancestor["chainDigest"],
            expected_descendant_chain_digest=_chain(2)["chainDigest"],
        )

    changed_root = _chain(5, root=_id("different-root"))
    with pytest.raises(ValueError, match="root anchor"):
        prove_duo_law_monitor_evidence_chain_lineage(
            ancestor,
            changed_root,
            expected_ancestor_chain_digest=ancestor["chainDigest"],
            expected_descendant_chain_digest=changed_root["chainDigest"],
        )

    fork = _chain(5)
    fork["sourceEvidenceDigests"][1] = _id("forked-source")
    fork_unsigned = dict(fork)
    fork_unsigned.pop("chainDigest")
    fork["chainDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
        contract_canonical_bytes(fork_unsigned),
    )
    with pytest.raises(ValueError, match="sourceEvidenceDigests"):
        prove_duo_law_monitor_evidence_chain_lineage(
            ancestor,
            fork,
            expected_ancestor_chain_digest=ancestor["chainDigest"],
            expected_descendant_chain_digest=fork["chainDigest"],
        )


def test_expected_digest_and_descriptor_tamper_are_rejected():
    ancestor = _chain(2)
    descendant = _chain(4)
    with pytest.raises(ValueError, match="expected checkpoint"):
        prove_duo_law_monitor_evidence_chain_lineage(
            ancestor,
            descendant,
            expected_ancestor_chain_digest=_id("wrong"),
            expected_descendant_chain_digest=descendant["chainDigest"],
        )

    tampered = deepcopy(descendant)
    tampered["statusTimeline"][-1] = "tampered"
    with pytest.raises(ValueError, match="digest verification"):
        prove_duo_law_monitor_evidence_chain_lineage(
            ancestor,
            tampered,
            expected_ancestor_chain_digest=ancestor["chainDigest"],
            expected_descendant_chain_digest=descendant["chainDigest"],
        )
