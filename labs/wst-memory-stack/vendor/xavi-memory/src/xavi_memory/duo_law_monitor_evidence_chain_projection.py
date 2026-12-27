from __future__ import annotations

"""Prefix checkpoint projection for independently verified DUO law-monitor evidence chains."""

from collections.abc import Mapping
from typing import Any

from .crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence_chain import DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN
from .duo_law_monitor_evidence_chain_lineage import prove_duo_law_monitor_evidence_chain_lineage

DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_SCHEMA = "xavi-duo-law-monitor-evidence-chain-projection/v1"
DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-PROJECTION/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _positive_safe_integer(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def project_duo_law_monitor_evidence_chain_checkpoint(
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    projected_entry_count: int,
    expected_projected_chain_digest: str,
    max_entries: int = 65_536,
) -> dict[str, Any]:
    """Recover an older prefix checkpoint from one verified descendant descriptor.

    The expected projected DUOID and its entry count are independent preserved checkpoint state.
    Historical receipt/source pairs are not replayed or reverified here.
    """

    limit = _positive_safe_integer(max_entries, "max entries")
    target = _positive_safe_integer(projected_entry_count, "projected entry count")

    # Reuse the sealed 0.140 public theorem as a checkpoint validator without changing it.
    self_lineage = prove_duo_law_monitor_evidence_chain_lineage(
        descendant_chain,
        descendant_chain,
        expected_ancestor_chain_digest=expected_descendant_chain_digest,
        expected_descendant_chain_digest=expected_descendant_chain_digest,
        allow_equal=True,
        max_entries=limit,
    )
    descendant_count = int(self_lineage["descendantEntryCount"])
    if target > descendant_count:
        raise ValueError("projected entry count exceeds descendant entry count")

    projected_unsigned: dict[str, Any] = {
        "schema": descendant_chain["schema"],
        "receiptSchema": descendant_chain["receiptSchema"],
        "entryCount": target,
        "rootPreviousReceiptDigest": descendant_chain.get("rootPreviousReceiptDigest"),
        "firstReceiptDigest": descendant_chain["receiptDigests"][0],
        "lastReceiptDigest": descendant_chain["receiptDigests"][target - 1],
        "receiptDigests": list(descendant_chain["receiptDigests"][:target]),
        "sourceEvidenceDigests": list(descendant_chain["sourceEvidenceDigests"][:target]),
        "sourceSchemas": list(descendant_chain["sourceSchemas"][:target]),
        "statusTimeline": list(descendant_chain["statusTimeline"][:target]),
        "evidenceBoundary": dict(descendant_chain["evidenceBoundary"]),
        "securityInterpretation": descendant_chain["securityInterpretation"],
        "authority": False,
    }
    projected_digest = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
        contract_canonical_bytes(projected_unsigned),
    )
    if projected_digest != expected_projected_chain_digest:
        raise ValueError("projected prefix digest does not match expected checkpoint")
    projected_chain = {**projected_unsigned, "chainDigest": projected_digest}

    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_SCHEMA,
        "descendantChainDigest": descendant_chain["chainDigest"],
        "descendantEntryCount": descendant_count,
        "projectedChainDigest": projected_digest,
        "projectedEntryCount": target,
        "truncatedSuffixEntryCount": descendant_count - target,
        "relation": "same-checkpoint" if target == descendant_count else "projected-ancestor-prefix",
        "projectedFirstReceiptDigest": projected_chain["firstReceiptDigest"],
        "projectedLastReceiptDigest": projected_chain["lastReceiptDigest"],
        "descendantLastReceiptDigest": descendant_chain["lastReceiptDigest"],
        "descendantSelfLineageDigest": self_lineage["lineageDigest"],
        "projectedChain": projected_chain,
        "matchesExpectedCheckpoint": True,
        "evidenceBoundary": {
            "descendantExpectedDigestRequired": True,
            "projectedExpectedDigestRequired": True,
            "projectedEntryCountRequired": True,
            "descendantCheckpointReverifiedByLineageTheorem": True,
            "projectedCheckpointDigestRecomputed": True,
            "projectedPrefixDerivedFromDescendantCommitments": True,
            "historicalReceiptSourcePairsReplayed": False,
            "historicalReceiptSourcePairsReverified": False,
            "projectionDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-checkpoint-prefix-projection-only",
        "authority": False,
    }
    unsigned["projectionDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return unsigned


def verify_duo_law_monitor_evidence_chain_projection(
    projection: Mapping[str, Any],
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    projected_entry_count: int,
    expected_projected_chain_digest: str,
    max_entries: int = 65_536,
) -> bool:
    if not isinstance(projection, Mapping):
        return False
    if projection.get("schema") != DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_SCHEMA or projection.get("authority") is not False:
        return False
    try:
        expected = project_duo_law_monitor_evidence_chain_checkpoint(
            descendant_chain,
            expected_descendant_chain_digest=expected_descendant_chain_digest,
            projected_entry_count=projected_entry_count,
            expected_projected_chain_digest=expected_projected_chain_digest,
            max_entries=max_entries,
        )
    except (TypeError, ValueError):
        return False
    return dict(projection) == expected
