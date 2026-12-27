from copy import deepcopy

import pytest

from xavi_memory.crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from xavi_memory.duo_law_monitor_evidence import DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA
from xavi_memory.duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
)
from xavi_memory.duo_law_monitor_evidence_chain_projection_path_refinement_invariance import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_SCHEMA,
    prove_duo_law_monitor_evidence_chain_projection_path_refinement_invariance,
    verify_duo_law_monitor_evidence_chain_projection_path_refinement_invariance,
)


def _id(label: str) -> str:
    return framed_shake256_duoid("DUO-TEST/PROJECTION-PATH-REFINEMENT/v1", label.encode())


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


def _prove(descendant: dict, coarse: list[dict], refined: list[dict]) -> dict:
    return prove_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        coarse_checkpoints=[_checkpoint(chain) for chain in coarse],
        refined_checkpoints=[_checkpoint(chain) for chain in refined],
    )


def test_strict_refinement_insertion_preserves_endpoint():
    descendant = _chain(8)
    c7, c6, c5, c3, c1 = (_chain(n) for n in (7, 6, 5, 3, 1))
    result = _prove(descendant, [c7, c3, c1], [c7, c6, c5, c3, c1])
    assert result["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_SCHEMA
    assert result["coarseMatchPositionsInRefined"] == [0, 3, 4]
    assert result["insertedCheckpointCount"] == 2
    assert result["finalCheckpoint"] == c1
    assert result["refinementPreservesEndpoint"] is True
    assert result["authority"] is False
    assert verify_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
        result,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        coarse_checkpoints=[_checkpoint(c7), _checkpoint(c3), _checkpoint(c1)],
        refined_checkpoints=[_checkpoint(c7), _checkpoint(c6), _checkpoint(c5), _checkpoint(c3), _checkpoint(c1)],
    )


def test_equal_boundary_refinement_is_supported():
    descendant = _chain(6)
    c6, c4, c2 = _chain(6), _chain(4), _chain(2)
    result = _prove(descendant, [c6, c4, c2], [c6, c6, c4, c4, c2, c2])
    assert result["coarseMatchPositionsInRefined"] == [0, 2, 4]
    assert result["insertedCheckpointCount"] == 3
    assert result["finalCheckpoint"] == c2


def test_identical_paths_are_zero_insertion_refinement():
    descendant = _chain(5)
    path = [_chain(4), _chain(2)]
    result = _prove(descendant, path, path)
    assert result["insertedCheckpointCount"] == 0
    assert result["coarseMatchPositionsInRefined"] == [0, 1]


def test_refined_path_must_contain_coarse_path_in_order():
    descendant = _chain(7)
    c6, c5, c4, c2 = (_chain(n) for n in (6, 5, 4, 2))
    with pytest.raises(ValueError, match="ordered subsequence"):
        _prove(descendant, [c6, c4, c2], [c6, c5, c2])


def test_paths_must_share_final_checkpoint():
    descendant = _chain(7)
    c6, c4, c3, c2 = (_chain(n) for n in (6, 4, 3, 2))
    with pytest.raises(ValueError, match="end at the same checkpoint"):
        _prove(descendant, [c6, c2], [c6, c4, c3])


def test_tampered_descendant_fails_closed():
    descendant = _chain(6)
    c5, c3 = _chain(5), _chain(3)
    tampered = deepcopy(descendant)
    tampered["statusTimeline"][0] = "broken"
    with pytest.raises(ValueError):
        prove_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
            tampered,
            expected_descendant_chain_digest=descendant["chainDigest"],
            coarse_checkpoints=[_checkpoint(c3)],
            refined_checkpoints=[_checkpoint(c5), _checkpoint(c3)],
        )


def test_verifier_rejects_tampering_and_checkpoint_bound_violation():
    descendant = _chain(6)
    c5, c3 = _chain(5), _chain(3)
    coarse = [_checkpoint(c3)]
    refined = [_checkpoint(c5), _checkpoint(c3)]
    result = prove_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        coarse_checkpoints=coarse,
        refined_checkpoints=refined,
    )
    tampered = deepcopy(result)
    tampered["insertedCheckpointCount"] = 99
    assert not verify_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
        tampered,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        coarse_checkpoints=coarse,
        refined_checkpoints=refined,
    )
    assert not verify_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
        result,
        descendant,
        expected_descendant_chain_digest=descendant["chainDigest"],
        coarse_checkpoints=coarse,
        refined_checkpoints=refined,
        max_checkpoints=1,
    )
