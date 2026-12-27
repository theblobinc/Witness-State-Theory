from __future__ import annotations

"""Checkpoint-anchored incremental extension for DUO law-monitor evidence chains."""

from collections.abc import Mapping, Sequence
from typing import Any

from .crypto_primitives import DUOID_PREFIX, contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence import DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA
from .duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
    verify_duo_law_monitor_evidence_chain_entries,
)

DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_SCHEMA = "xavi-duo-law-monitor-evidence-chain-extension/v1"
DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-EXTENSION/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _duoid(value: object, label: str) -> str:
    if not isinstance(value, str) or not value.startswith(DUOID_PREFIX):
        raise ValueError(f"{label} must be a DUOID")
    return value


def _positive_safe_integer(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _validate_base_chain_checkpoint(chain: Mapping[str, Any], expected_digest: str) -> dict[str, Any]:
    if not isinstance(chain, Mapping):
        raise ValueError("base chain must be a mapping")
    if chain.get("schema") != DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA or chain.get("authority") is not False:
        raise ValueError("base chain schema/authority mismatch")
    expected = _duoid(expected_digest, "expected base chain digest")
    actual = _duoid(chain.get("chainDigest"), "base chain digest")
    if actual != expected:
        raise ValueError("base chain digest does not match expected checkpoint")

    entry_count = _positive_safe_integer(chain.get("entryCount"), "base chain entry count")
    root = chain.get("rootPreviousReceiptDigest")
    if root is not None:
        _duoid(root, "base chain root previous receipt digest")
    first = _duoid(chain.get("firstReceiptDigest"), "base chain first receipt digest")
    last = _duoid(chain.get("lastReceiptDigest"), "base chain last receipt digest")

    arrays = {
        "receiptDigests": chain.get("receiptDigests"),
        "sourceEvidenceDigests": chain.get("sourceEvidenceDigests"),
        "sourceSchemas": chain.get("sourceSchemas"),
        "statusTimeline": chain.get("statusTimeline"),
    }
    for label, rows in arrays.items():
        if isinstance(rows, (str, bytes)) or not isinstance(rows, Sequence) or len(rows) != entry_count:
            raise ValueError(f"base chain {label} length mismatch")
    for digest in arrays["receiptDigests"]:
        _duoid(digest, "base chain receipt digest")
    for digest in arrays["sourceEvidenceDigests"]:
        _duoid(digest, "base chain source evidence digest")
    if arrays["receiptDigests"][0] != first or arrays["receiptDigests"][-1] != last:
        raise ValueError("base chain first/last receipt digest mismatch")

    if chain.get("receiptSchema") != DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA:
        raise ValueError("base chain receipt schema mismatch")
    expected_boundary = {
        "everyReceiptReverifiedWithSource": True,
        "previousReceiptLinksContinuous": True,
        "chainDigestCommitsVerifiedSequence": True,
        "externalRootAnchorIsEvidenceOnly": True,
        "chainDoesNotAuthorizeMutation": True,
    }
    if chain.get("evidenceBoundary") != expected_boundary:
        raise ValueError("base chain evidence boundary mismatch")
    if chain.get("securityInterpretation") != "none-tamper-evident-law-monitor-evidence-chain-only":
        raise ValueError("base chain security interpretation mismatch")

    unsigned = dict(chain)
    unsigned.pop("chainDigest", None)
    recomputed = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    if recomputed != actual:
        raise ValueError("base chain checkpoint digest verification failed")
    return dict(chain)


def extend_duo_law_monitor_evidence_chain(
    base_chain: Mapping[str, Any],
    suffix_entries: Sequence[Mapping[str, Any]],
    *,
    expected_base_chain_digest: str,
    max_suffix_entries: int = 4096,
) -> dict[str, Any]:
    """Extend a previously checkpointed chain while re-verifying only the new suffix receipts.

    The expected base-chain DUOID is mandatory. It must come from an independently preserved
    prior checkpoint if callers want continuity with previously verified history.
    """

    base = _validate_base_chain_checkpoint(base_chain, expected_base_chain_digest)
    suffix = verify_duo_law_monitor_evidence_chain_entries(
        suffix_entries,
        expected_root_previous_receipt_digest=base["lastReceiptDigest"],
        max_entries=max_suffix_entries,
    )

    combined_unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
        "receiptSchema": DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA,
        "entryCount": base["entryCount"] + suffix["entryCount"],
        "rootPreviousReceiptDigest": base["rootPreviousReceiptDigest"],
        "firstReceiptDigest": base["firstReceiptDigest"],
        "lastReceiptDigest": suffix["lastReceiptDigest"],
        "receiptDigests": list(base["receiptDigests"]) + list(suffix["receiptDigests"]),
        "sourceEvidenceDigests": list(base["sourceEvidenceDigests"]) + list(suffix["sourceEvidenceDigests"]),
        "sourceSchemas": list(base["sourceSchemas"]) + list(suffix["sourceSchemas"]),
        "statusTimeline": list(base["statusTimeline"]) + list(suffix["statusTimeline"]),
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
    combined_chain = dict(combined_unsigned)
    combined_chain["chainDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
        contract_canonical_bytes(combined_unsigned),
    )

    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_SCHEMA,
        "baseChainSchema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
        "baseChainDigest": base["chainDigest"],
        "baseEntryCount": base["entryCount"],
        "baseLastReceiptDigest": base["lastReceiptDigest"],
        "suffixChainDigest": suffix["chainDigest"],
        "suffixEntryCount": suffix["entryCount"],
        "suffixFirstReceiptDigest": suffix["firstReceiptDigest"],
        "suffixLastReceiptDigest": suffix["lastReceiptDigest"],
        "combinedEntryCount": combined_chain["entryCount"],
        "combinedChainDigest": combined_chain["chainDigest"],
        "combinedFirstReceiptDigest": combined_chain["firstReceiptDigest"],
        "combinedLastReceiptDigest": combined_chain["lastReceiptDigest"],
        "combinedChain": combined_chain,
        "evidenceBoundary": {
            "expectedBaseChainDigestRequired": True,
            "baseCheckpointDigestRecomputed": True,
            "baseEntriesNotReplayed": True,
            "baseCheckpointRequiresPriorIndependentVerification": True,
            "suffixReceiptsReverifiedWithSource": True,
            "suffixRootMatchesBaseLastReceiptDigest": True,
            "combinedChainDigestDeterministicallyRecomputed": True,
            "extensionDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-checkpoint-anchored-law-monitor-chain-extension-only",
        "authority": False,
    }
    result = dict(unsigned)
    result["extensionDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return result


def verify_duo_law_monitor_evidence_chain_extension(
    extension: Mapping[str, Any],
    base_chain: Mapping[str, Any],
    suffix_entries: Sequence[Mapping[str, Any]],
    *,
    expected_base_chain_digest: str,
    max_suffix_entries: int = 4096,
) -> bool:
    if not isinstance(extension, Mapping):
        return False
    if extension.get("schema") != DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_SCHEMA or extension.get("authority") is not False:
        return False
    try:
        expected = extend_duo_law_monitor_evidence_chain(
            base_chain,
            suffix_entries,
            expected_base_chain_digest=expected_base_chain_digest,
            max_suffix_entries=max_suffix_entries,
        )
    except (TypeError, ValueError):
        return False
    return dict(extension) == expected
