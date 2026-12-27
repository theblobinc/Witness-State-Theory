from copy import deepcopy

import pytest

from xavi_memory.crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from xavi_memory.duo_law_monitor_evidence import DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA
from xavi_memory.duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
)
from xavi_memory.duo_law_monitor_evidence_chain_projection_path_independence import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_SCHEMA,
    prove_duo_law_monitor_evidence_chain_projection_path_independence,
    verify_duo_law_monitor_evidence_chain_projection_path_independence,
)


def _id(label: str) -> str:
    return framed_shake256_duoid("DUO-TEST/PROJECTION-PATH/v1", label.encode())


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


def _checkpoint(chain: dict) -> dict:
    return {"entryCount": chain["entryCount"], "chainDigest": chain["chainDigest"]}


def _prove(descendant: dict, chains: list[dict]) -> dict:
    return prove_duo_law_monitor_evidence_chain_projection_path_independence(
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        checkpoints=[_checkpoint(chain) for chain in chains],
    )


def test_strict_multihop_projection_path_equals_direct_projection():
    descendant = _chain(8)
    path = [_chain(7), _chain(5), _chain(3), _chain(1)]
    result = _prove(descendant, path)
    assert result["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_SCHEMA
    assert result["checkpointEntryCounts"] == [7, 5, 3, 1]
    assert result["checkpointCount"] == 4
    assert result["strictHopCount"] == 4
    assert result["equalBoundaryHopCount"] == 0
    assert result["finalCheckpoint"] == path[-1]
    assert result["pathMatchesDirect"] is True
    assert result["authority"] is False
    assert verify_duo_law_monitor_evidence_chain_projection_path_independence(
        result,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        checkpoints=[_checkpoint(chain) for chain in path],
    )


def test_equal_boundaries_and_repeated_checkpoints_are_path_independent():
    descendant = _chain(6)
    c6, c4, c2 = _chain(6), _chain(4), _chain(2)
    result = _prove(descendant, [c6, c4, c4, c2, c2])
    assert result["checkpointEntryCounts"] == [6, 4, 4, 2, 2]
    assert result["strictHopCount"] == 2
    assert result["equalBoundaryHopCount"] == 3
    assert result["finalCheckpoint"] == c2


def test_single_checkpoint_reduces_to_direct_projection():
    descendant, ancestor = _chain(5), _chain(2)
    result = _prove(descendant, [ancestor])
    assert result["checkpointCount"] == 1
    assert len(result["hopProjectionDigests"]) == 1
    assert result["finalCheckpoint"] == ancestor


def test_empty_itinerary_and_increasing_counts_fail_closed():
    descendant = _chain(6)
    with pytest.raises(ValueError, match="must not be empty"):
        prove_duo_law_monitor_evidence_chain_projection_path_independence(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            checkpoints=[],
        )
    with pytest.raises(ValueError, match="non-increasing"):
        _prove(descendant, [_chain(3), _chain(4)])


def test_wrong_preserved_checkpoint_digest_fails_closed():
    descendant = _chain(6)
    checkpoints = [_checkpoint(_chain(4)), _checkpoint(_chain(2))]
    checkpoints[0]["chainDigest"] = _id("wrong-checkpoint")
    with pytest.raises(ValueError, match="expected checkpoint"):
        prove_duo_law_monitor_evidence_chain_projection_path_independence(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            checkpoints=checkpoints,
        )


def test_tampered_descendant_cannot_prove_path_independence():
    descendant = _chain(6)
    tampered = deepcopy(descendant)
    tampered["statusTimeline"][-1] = "tampered"
    with pytest.raises(ValueError, match="digest verification"):
        prove_duo_law_monitor_evidence_chain_projection_path_independence(
            tampered,
            expected_descendant_chain_digest=descendant["chainDigest"],
            checkpoints=[_checkpoint(_chain(3)), _checkpoint(_chain(1))],
        )


def test_verifier_rejects_tampered_proof_and_checkpoint_limit_is_bounded():
    descendant = _chain(5)
    path = [_chain(4), _chain(2)]
    result = _prove(descendant, path)
    tampered = deepcopy(result)
    tampered["strictHopCount"] += 1
    assert not verify_duo_law_monitor_evidence_chain_projection_path_independence(
        tampered,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        checkpoints=[_checkpoint(chain) for chain in path],
    )
    with pytest.raises(ValueError, match="exceeds max checkpoints"):
        prove_duo_law_monitor_evidence_chain_projection_path_independence(
            descendant,
            expected_descendant_chain_digest=descendant["chainDigest"],
            checkpoints=[_checkpoint(_chain(4)), _checkpoint(_chain(3))],
            max_checkpoints=1,
        )
