from __future__ import annotations

"""Append-only lineage proofs for independently verified DUO evidence-chain checkpoints."""

from collections.abc import Mapping, Sequence
from typing import Any

from .crypto_primitives import DUOID_PREFIX, contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence import DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA
from .duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
)

DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_SCHEMA = "xavi-duo-law-monitor-evidence-chain-lineage/v1"
DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-LINEAGE/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991
_CHAIN_BOUNDARY = {
    "everyReceiptReverifiedWithSource": True,
    "previousReceiptLinksContinuous": True,
    "chainDigestCommitsVerifiedSequence": True,
    "externalRootAnchorIsEvidenceOnly": True,
    "chainDoesNotAuthorizeMutation": True,
}
_CHAIN_SECURITY = "none-tamper-evident-law-monitor-evidence-chain-only"
_COMMITTED_ARRAYS = (
    "receiptDigests",
    "sourceEvidenceDigests",
    "sourceSchemas",
    "statusTimeline",
)


def _duoid(value: object, label: str) -> str:
    if not isinstance(value, str) or not value.startswith(DUOID_PREFIX):
        raise ValueError(f"{label} must be a DUOID")
    return value


def _positive_safe_integer(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _validate_checkpoint(
    chain: Mapping[str, Any],
    expected_digest: str,
    *,
    label: str,
    max_entries: int,
) -> dict[str, Any]:
    if not isinstance(chain, Mapping):
        raise ValueError(f"{label} chain must be a mapping")
    if chain.get("schema") != DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA or chain.get("authority") is not False:
        raise ValueError(f"{label} chain schema/authority mismatch")

    expected = _duoid(expected_digest, f"expected {label} chain digest")
    actual = _duoid(chain.get("chainDigest"), f"{label} chain digest")
    if actual != expected:
        raise ValueError(f"{label} chain digest does not match expected checkpoint")

    entry_count = _positive_safe_integer(chain.get("entryCount"), f"{label} chain entry count")
    if entry_count > max_entries:
        raise ValueError(f"{label} chain entry count exceeds max entries")

    root = chain.get("rootPreviousReceiptDigest")
    if root is not None:
        _duoid(root, f"{label} chain root previous receipt digest")
    first = _duoid(chain.get("firstReceiptDigest"), f"{label} chain first receipt digest")
    last = _duoid(chain.get("lastReceiptDigest"), f"{label} chain last receipt digest")

    arrays: dict[str, Sequence[Any]] = {}
    for field in _COMMITTED_ARRAYS:
        rows = chain.get(field)
        if isinstance(rows, (str, bytes)) or not isinstance(rows, Sequence) or len(rows) != entry_count:
            raise ValueError(f"{label} chain {field} length mismatch")
        arrays[field] = rows

    for digest in arrays["receiptDigests"]:
        _duoid(digest, f"{label} chain receipt digest")
    for digest in arrays["sourceEvidenceDigests"]:
        _duoid(digest, f"{label} chain source evidence digest")
    if arrays["receiptDigests"][0] != first or arrays["receiptDigests"][-1] != last:
        raise ValueError(f"{label} chain first/last receipt digest mismatch")

    if chain.get("receiptSchema") != DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA:
        raise ValueError(f"{label} chain receipt schema mismatch")
    if chain.get("evidenceBoundary") != _CHAIN_BOUNDARY:
        raise ValueError(f"{label} chain evidence boundary mismatch")
    if chain.get("securityInterpretation") != _CHAIN_SECURITY:
        raise ValueError(f"{label} chain security interpretation mismatch")

    unsigned = dict(chain)
    unsigned.pop("chainDigest", None)
    recomputed = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    if recomputed != actual:
        raise ValueError(f"{label} chain checkpoint digest verification failed")
    return dict(chain)


def prove_duo_law_monitor_evidence_chain_lineage(
    ancestor_chain: Mapping[str, Any],
    descendant_chain: Mapping[str, Any],
    *,
    expected_ancestor_chain_digest: str,
    expected_descendant_chain_digest: str,
    allow_equal: bool = True,
    max_entries: int = 65_536,
) -> dict[str, Any]:
    """Prove exact append-only ancestry between two independently verified chain checkpoints.

    This proof compares only the content-addressed checkpoint descriptors. Historical receipt/source
    pairs are deliberately not replayed or reverified here; both expected checkpoint digests must
    come from independently preserved verification state.
    """

    limit = _positive_safe_integer(max_entries, "max entries")
    ancestor = _validate_checkpoint(
        ancestor_chain,
        expected_ancestor_chain_digest,
        label="ancestor",
        max_entries=limit,
    )
    descendant = _validate_checkpoint(
        descendant_chain,
        expected_descendant_chain_digest,
        label="descendant",
        max_entries=limit,
    )

    ancestor_count = int(ancestor["entryCount"])
    descendant_count = int(descendant["entryCount"])
    if descendant_count < ancestor_count:
        raise ValueError("descendant checkpoint truncates ancestor")
    if descendant_count == ancestor_count and not allow_equal:
        raise ValueError("equal checkpoints are not allowed")
    if descendant.get("rootPreviousReceiptDigest") != ancestor.get("rootPreviousReceiptDigest"):
        raise ValueError("checkpoint root anchor mismatch")

    prefix_checks: dict[str, bool] = {}
    for field in _COMMITTED_ARRAYS:
        expected_prefix = list(ancestor[field])
        actual_prefix = list(descendant[field][:ancestor_count])
        match = actual_prefix == expected_prefix
        prefix_checks[field] = match
        if not match:
            raise ValueError(f"descendant {field} does not preserve ancestor prefix")

    if descendant.get("firstReceiptDigest") != ancestor.get("firstReceiptDigest"):
        raise ValueError("descendant first receipt digest does not preserve ancestor")

    suffix_count = descendant_count - ancestor_count
    relation = "same-checkpoint" if suffix_count == 0 else "append-only-descendant"
    suffix = {
        field: list(descendant[field][ancestor_count:])
        for field in _COMMITTED_ARRAYS
    }

    result: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_SCHEMA,
        "ancestorChainDigest": ancestor["chainDigest"],
        "descendantChainDigest": descendant["chainDigest"],
        "rootPreviousReceiptDigest": ancestor.get("rootPreviousReceiptDigest"),
        "ancestorEntryCount": ancestor_count,
        "descendantEntryCount": descendant_count,
        "suffixEntryCount": suffix_count,
        "relation": relation,
        "ancestorFirstReceiptDigest": ancestor["firstReceiptDigest"],
        "ancestorLastReceiptDigest": ancestor["lastReceiptDigest"],
        "descendantLastReceiptDigest": descendant["lastReceiptDigest"],
        "suffixFirstReceiptDigest": suffix["receiptDigests"][0] if suffix_count else None,
        "suffixLastReceiptDigest": suffix["receiptDigests"][-1] if suffix_count else None,
        "suffixReceiptDigests": suffix["receiptDigests"],
        "suffixSourceEvidenceDigests": suffix["sourceEvidenceDigests"],
        "suffixSourceSchemas": suffix["sourceSchemas"],
        "suffixStatusTimeline": suffix["statusTimeline"],
        "prefixChecks": prefix_checks,
        "appendOnlyVerified": True,
        "evidenceBoundary": {
            "ancestorExpectedDigestRequired": True,
            "descendantExpectedDigestRequired": True,
            "checkpointDigestsRecomputed": True,
            "sameExternalRootRequired": True,
            "exactCommittedArrayPrefixRequired": True,
            "historicalReceiptSourcePairsReplayed": False,
            "historicalReceiptSourcePairsReverified": False,
            "lineageDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-checkpoint-append-only-lineage-proof-only",
        "authority": False,
    }
    result["lineageDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_DIGEST_DOMAIN,
        contract_canonical_bytes(result),
    )
    return result


def verify_duo_law_monitor_evidence_chain_lineage(
    lineage: Mapping[str, Any],
    ancestor_chain: Mapping[str, Any],
    descendant_chain: Mapping[str, Any],
    *,
    expected_ancestor_chain_digest: str,
    expected_descendant_chain_digest: str,
    allow_equal: bool = True,
    max_entries: int = 65_536,
) -> bool:
    if not isinstance(lineage, Mapping):
        return False
    if lineage.get("schema") != DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_SCHEMA or lineage.get("authority") is not False:
        return False
    try:
        expected = prove_duo_law_monitor_evidence_chain_lineage(
            ancestor_chain,
            descendant_chain,
            expected_ancestor_chain_digest=expected_ancestor_chain_digest,
            expected_descendant_chain_digest=expected_descendant_chain_digest,
            allow_equal=allow_equal,
            max_entries=max_entries,
        )
    except (TypeError, ValueError):
        return False
    return dict(lineage) == expected
