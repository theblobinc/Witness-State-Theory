from __future__ import annotations

"""Refinement-invariance proof for sealed DUO checkpoint-projection paths."""

from collections.abc import Mapping, Sequence
from typing import Any

from .crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence_chain_projection_path_independence import (
    prove_duo_law_monitor_evidence_chain_projection_path_independence,
)

DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_SCHEMA = (
    "xavi-duo-law-monitor-evidence-chain-projection-path-refinement-invariance/v1"
)
DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_DIGEST_DOMAIN = (
    "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-PROJECTION-PATH-REFINEMENT-INVARIANCE/v1"
)


def _pairs(proof: Mapping[str, Any]) -> list[tuple[int, str]]:
    counts = proof["checkpointEntryCounts"]
    digests = proof["checkpointChainDigests"]
    return [(int(count), str(digest)) for count, digest in zip(counts, digests, strict=True)]


def _subsequence_positions(
    coarse: Sequence[tuple[int, str]], refined: Sequence[tuple[int, str]]
) -> list[int]:
    positions: list[int] = []
    cursor = 0
    for index, item in enumerate(refined):
        if cursor < len(coarse) and item == coarse[cursor]:
            positions.append(index)
            cursor += 1
    if cursor != len(coarse):
        raise ValueError("coarse checkpoint itinerary must be an ordered subsequence of refined itinerary")
    return positions


def prove_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    coarse_checkpoints: Sequence[Mapping[str, Any]],
    refined_checkpoints: Sequence[Mapping[str, Any]],
    max_entries: int = 65_536,
    max_checkpoints: int = 256,
) -> dict[str, Any]:
    """Prove authenticated checkpoint insertion/removal preserves the endpoint.

    Both itineraries are independently proved by the sealed path-independence
    theorem.  The refined itinerary must contain the coarse itinerary as an
    ordered subsequence and must end at the same authenticated checkpoint.
    Historical receipt/source pairs are not replayed or reverified here.
    """

    coarse_proof = prove_duo_law_monitor_evidence_chain_projection_path_independence(
        descendant_chain,
        expected_descendant_chain_digest=expected_descendant_chain_digest,
        checkpoints=coarse_checkpoints,
        max_entries=max_entries,
        max_checkpoints=max_checkpoints,
    )
    refined_proof = prove_duo_law_monitor_evidence_chain_projection_path_independence(
        descendant_chain,
        expected_descendant_chain_digest=expected_descendant_chain_digest,
        checkpoints=refined_checkpoints,
        max_entries=max_entries,
        max_checkpoints=max_checkpoints,
    )

    coarse_pairs = _pairs(coarse_proof)
    refined_pairs = _pairs(refined_proof)
    if coarse_pairs[-1] != refined_pairs[-1]:
        raise ValueError("coarse and refined checkpoint itineraries must end at the same checkpoint")
    positions = _subsequence_positions(coarse_pairs, refined_pairs)

    coarse_final = coarse_proof["finalCheckpoint"]
    refined_final = refined_proof["finalCheckpoint"]
    if coarse_final != refined_final:
        raise ValueError("coarse and refined paths recover different final checkpoint objects")
    if coarse_proof["finalCheckpointChainDigest"] != refined_proof["finalCheckpointChainDigest"]:
        raise ValueError("coarse and refined paths recover different final checkpoint digests")

    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_SCHEMA,
        "descendantChainDigest": coarse_proof["descendantChainDigest"],
        "descendantEntryCount": coarse_proof["descendantEntryCount"],
        "coarseCheckpointCount": len(coarse_pairs),
        "refinedCheckpointCount": len(refined_pairs),
        "insertedCheckpointCount": len(refined_pairs) - len(coarse_pairs),
        "coarseCheckpointEntryCounts": [item[0] for item in coarse_pairs],
        "coarseCheckpointChainDigests": [item[1] for item in coarse_pairs],
        "refinedCheckpointEntryCounts": [item[0] for item in refined_pairs],
        "refinedCheckpointChainDigests": [item[1] for item in refined_pairs],
        "coarseMatchPositionsInRefined": positions,
        "coarsePathIndependenceDigest": coarse_proof["pathIndependenceDigest"],
        "refinedPathIndependenceDigest": refined_proof["pathIndependenceDigest"],
        "finalCheckpointEntryCount": coarse_proof["finalCheckpointEntryCount"],
        "finalCheckpointChainDigest": coarse_proof["finalCheckpointChainDigest"],
        "finalCheckpoint": coarse_final,
        "coarseIsSubsequenceOfRefined": True,
        "refinementPreservesEndpoint": True,
        "evidenceBoundary": {
            "descendantExpectedDigestRequired": True,
            "bothPathsReverifiedByPathIndependenceTheorem": True,
            "coarsePathMustBeOrderedSubsequenceOfRefined": True,
            "sharedFinalCheckpointCountAndDigestRequired": True,
            "historicalReceiptSourcePairsReplayed": False,
            "historicalReceiptSourcePairsReverified": False,
            "refinementProofDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-checkpoint-projection-path-refinement-invariance-only",
        "authority": False,
    }
    unsigned["refinementInvarianceDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return unsigned


def verify_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
    proof: Mapping[str, Any],
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    coarse_checkpoints: Sequence[Mapping[str, Any]],
    refined_checkpoints: Sequence[Mapping[str, Any]],
    max_entries: int = 65_536,
    max_checkpoints: int = 256,
) -> bool:
    if not isinstance(proof, Mapping):
        return False
    if (
        proof.get("schema")
        != DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_SCHEMA
        or proof.get("authority") is not False
    ):
        return False
    try:
        expected = prove_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
            descendant_chain,
            expected_descendant_chain_digest=expected_descendant_chain_digest,
            coarse_checkpoints=coarse_checkpoints,
            refined_checkpoints=refined_checkpoints,
            max_entries=max_entries,
            max_checkpoints=max_checkpoints,
        )
    except (TypeError, ValueError):
        return False
    return dict(proof) == expected
