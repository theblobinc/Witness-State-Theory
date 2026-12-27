from __future__ import annotations

"""Transitivity proof for sealed DUO evidence-chain checkpoint projections."""

from collections.abc import Mapping
from typing import Any

from .crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence_chain_projection import (
    project_duo_law_monitor_evidence_chain_checkpoint,
)

DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_SCHEMA = (
    "xavi-duo-law-monitor-evidence-chain-projection-transitivity/v1"
)
DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_DIGEST_DOMAIN = (
    "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-PROJECTION-TRANSITIVITY/v1"
)
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _positive_safe_integer(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def prove_duo_law_monitor_evidence_chain_projection_transitivity(
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    intermediate_entry_count: int,
    expected_intermediate_chain_digest: str,
    ancestor_entry_count: int,
    expected_ancestor_chain_digest: str,
    max_entries: int = 65_536,
) -> dict[str, Any]:
    """Prove that direct and composed checkpoint projection recover one exact ancestor.

    This composes the sealed 0.141 projector and does not replay historical
    receipt/source pairs.  The preserved intermediate and ancestor checkpoint
    state is only ``(entryCount, chainDigest)`` for each checkpoint.
    """

    limit = _positive_safe_integer(max_entries, "max entries")
    intermediate_count = _positive_safe_integer(
        intermediate_entry_count, "intermediate entry count"
    )
    ancestor_count = _positive_safe_integer(ancestor_entry_count, "ancestor entry count")
    if ancestor_count > intermediate_count:
        raise ValueError("ancestor entry count exceeds intermediate entry count")

    intermediate_projection = project_duo_law_monitor_evidence_chain_checkpoint(
        descendant_chain,
        expected_descendant_chain_digest=expected_descendant_chain_digest,
        projected_entry_count=intermediate_count,
        expected_projected_chain_digest=expected_intermediate_chain_digest,
        max_entries=limit,
    )
    direct_ancestor_projection = project_duo_law_monitor_evidence_chain_checkpoint(
        descendant_chain,
        expected_descendant_chain_digest=expected_descendant_chain_digest,
        projected_entry_count=ancestor_count,
        expected_projected_chain_digest=expected_ancestor_chain_digest,
        max_entries=limit,
    )
    via_intermediate_projection = project_duo_law_monitor_evidence_chain_checkpoint(
        intermediate_projection["projectedChain"],
        expected_descendant_chain_digest=expected_intermediate_chain_digest,
        projected_entry_count=ancestor_count,
        expected_projected_chain_digest=expected_ancestor_chain_digest,
        max_entries=limit,
    )

    direct_chain = direct_ancestor_projection["projectedChain"]
    composed_chain = via_intermediate_projection["projectedChain"]
    if direct_chain != composed_chain:
        raise ValueError("direct and composed projections recover different ancestor checkpoints")
    if direct_ancestor_projection["projectedChainDigest"] != via_intermediate_projection["projectedChainDigest"]:
        raise ValueError("direct and composed projected checkpoint digests differ")

    descendant_count = int(intermediate_projection["descendantEntryCount"])
    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_SCHEMA,
        "descendantChainDigest": descendant_chain["chainDigest"],
        "descendantEntryCount": descendant_count,
        "intermediateChainDigest": expected_intermediate_chain_digest,
        "intermediateEntryCount": intermediate_count,
        "ancestorChainDigest": expected_ancestor_chain_digest,
        "ancestorEntryCount": ancestor_count,
        "descendantToIntermediateProjectionDigest": intermediate_projection["projectionDigest"],
        "descendantToAncestorProjectionDigest": direct_ancestor_projection["projectionDigest"],
        "intermediateToAncestorProjectionDigest": via_intermediate_projection["projectionDigest"],
        "projectedAncestorChain": direct_chain,
        "directAndComposedAncestorEqual": True,
        "relation": "projection-transitive",
        "evidenceBoundary": {
            "sealedProjectionTheoremReused": True,
            "descendantExpectedDigestRequired": True,
            "intermediateExpectedDigestRequired": True,
            "ancestorExpectedDigestRequired": True,
            "intermediateEntryCountRequired": True,
            "ancestorEntryCountRequired": True,
            "directProjectionReverified": True,
            "composedProjectionReverified": True,
            "historicalReceiptSourcePairsReplayed": False,
            "historicalReceiptSourcePairsReverified": False,
            "transitivityDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-checkpoint-projection-transitivity-only",
        "authority": False,
    }
    unsigned["transitivityDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return unsigned


def verify_duo_law_monitor_evidence_chain_projection_transitivity(
    proof: Mapping[str, Any],
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    intermediate_entry_count: int,
    expected_intermediate_chain_digest: str,
    ancestor_entry_count: int,
    expected_ancestor_chain_digest: str,
    max_entries: int = 65_536,
) -> bool:
    if not isinstance(proof, Mapping):
        return False
    if (
        proof.get("schema")
        != DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_SCHEMA
        or proof.get("authority") is not False
    ):
        return False
    try:
        expected = prove_duo_law_monitor_evidence_chain_projection_transitivity(
            descendant_chain,
            expected_descendant_chain_digest=expected_descendant_chain_digest,
            intermediate_entry_count=intermediate_entry_count,
            expected_intermediate_chain_digest=expected_intermediate_chain_digest,
            ancestor_entry_count=ancestor_entry_count,
            expected_ancestor_chain_digest=expected_ancestor_chain_digest,
            max_entries=max_entries,
        )
    except (TypeError, ValueError, KeyError, IndexError):
        return False
    return dict(proof) == expected
