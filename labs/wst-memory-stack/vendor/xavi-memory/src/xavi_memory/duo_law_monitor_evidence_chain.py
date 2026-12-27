from __future__ import annotations

"""End-to-end verification for linked DUO law-monitor evidence receipts."""

from collections.abc import Mapping, Sequence
from typing import Any

from .crypto_primitives import DUOID_PREFIX, contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence import (
    DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA,
    verify_duo_law_monitor_evidence_receipt,
)

DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA = "xavi-duo-law-monitor-evidence-chain/v1"
DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _positive_safe_integer(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _optional_duoid(value: object, label: str) -> str | None:
    if value is None:
        return None
    if not isinstance(value, str) or not value.startswith(DUOID_PREFIX):
        raise ValueError(f"{label} must be a DUOID or None")
    return value


def verify_duo_law_monitor_evidence_chain_entries(
    entries: Sequence[Mapping[str, Any]],
    *,
    expected_root_previous_receipt_digest: str | None = None,
    max_entries: int = 4096,
) -> dict[str, Any]:
    if isinstance(entries, (str, bytes)) or not isinstance(entries, Sequence) or len(entries) < 1:
        raise ValueError("receipt chain entries must be a nonempty sequence")
    entry_limit = _positive_safe_integer(max_entries, "max entries")
    if len(entries) > entry_limit:
        raise ValueError(f"receipt chain exceeds maxEntries={entry_limit}")
    root = _optional_duoid(expected_root_previous_receipt_digest, "expected root previous receipt digest")

    receipt_digests: list[str] = []
    source_evidence_digests: list[str] = []
    source_schemas: list[str] = []
    statuses: list[object] = []
    expected_previous = root

    for index, entry in enumerate(entries):
        if not isinstance(entry, Mapping):
            raise ValueError(f"chain entry {index} must be a mapping")
        receipt = entry.get("receipt")
        descriptor = entry.get("descriptor")
        if not isinstance(receipt, Mapping) or not isinstance(descriptor, Mapping):
            raise ValueError(f"chain entry {index} must contain receipt and descriptor mappings")
        if receipt.get("schema") != DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA:
            raise ValueError(f"chain entry {index} has unsupported receipt schema")
        if not verify_duo_law_monitor_evidence_receipt(receipt, descriptor):
            raise ValueError(f"chain entry {index} receipt verification failed")
        if receipt.get("previousReceiptDigest") != expected_previous:
            raise ValueError(f"chain entry {index} previous receipt link mismatch")
        digest = receipt.get("receiptDigest")
        source_digest = receipt.get("sourceEvidenceDigest")
        if not isinstance(digest, str) or not digest.startswith(DUOID_PREFIX):
            raise ValueError(f"chain entry {index} has invalid receipt digest")
        if not isinstance(source_digest, str) or not source_digest.startswith(DUOID_PREFIX):
            raise ValueError(f"chain entry {index} has invalid source evidence digest")
        receipt_digests.append(digest)
        source_evidence_digests.append(source_digest)
        source_schemas.append(str(receipt.get("sourceSchema")))
        statuses.append(receipt.get("currentStatus"))
        expected_previous = digest

    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
        "receiptSchema": DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA,
        "entryCount": len(entries),
        "rootPreviousReceiptDigest": root,
        "firstReceiptDigest": receipt_digests[0],
        "lastReceiptDigest": receipt_digests[-1],
        "receiptDigests": receipt_digests,
        "sourceEvidenceDigests": source_evidence_digests,
        "sourceSchemas": source_schemas,
        "statusTimeline": statuses,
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
    result = dict(unsigned)
    result["chainDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return result


def verify_duo_law_monitor_evidence_chain(
    chain: Mapping[str, Any],
    entries: Sequence[Mapping[str, Any]],
    *,
    expected_root_previous_receipt_digest: str | None = None,
    max_entries: int = 4096,
) -> bool:
    if not isinstance(chain, Mapping):
        return False
    if chain.get("schema") != DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA or chain.get("authority") is not False:
        return False
    try:
        expected = verify_duo_law_monitor_evidence_chain_entries(
            entries,
            expected_root_previous_receipt_digest=expected_root_previous_receipt_digest,
            max_entries=max_entries,
        )
    except (TypeError, ValueError):
        return False
    return dict(chain) == expected
