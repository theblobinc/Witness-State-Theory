from __future__ import annotations

"""Associative multi-checkpoint continuation for DUO law-monitor evidence chains."""

from collections.abc import Mapping, Sequence
from typing import Any

from .crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence_chain_extension import extend_duo_law_monitor_evidence_chain

DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_SCHEMA = "xavi-duo-law-monitor-evidence-chain-continuation/v1"
DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-CONTINUATION/v1"
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _positive_safe_integer(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def continue_duo_law_monitor_evidence_chain_checkpoints(
    base_chain: Mapping[str, Any],
    suffix_batches: Sequence[Sequence[Mapping[str, Any]]],
    *,
    expected_base_chain_digest: str,
    max_batches: int = 4096,
    max_suffix_entries_per_batch: int = 4096,
    max_total_suffix_entries: int = 16384,
) -> dict[str, Any]:
    """Apply several checkpoint extensions and prove grouping invariance against one direct extension.

    Historical base receipt/source entries are never supplied or replayed. Every suffix batch is
    independently reverified by the existing checkpoint-extension primitive, and each step is
    anchored to the prior step's resulting chain digest.
    """

    if isinstance(suffix_batches, (str, bytes)) or not isinstance(suffix_batches, Sequence) or not suffix_batches:
        raise ValueError("suffix batches must be a nonempty sequence")
    batch_limit = _positive_safe_integer(max_batches, "max batches")
    per_batch_limit = _positive_safe_integer(max_suffix_entries_per_batch, "max suffix entries per batch")
    total_limit = _positive_safe_integer(max_total_suffix_entries, "max total suffix entries")
    if len(suffix_batches) > batch_limit:
        raise ValueError("suffix batch count exceeds max batches")

    batches: list[list[Mapping[str, Any]]] = []
    total = 0
    for index, batch in enumerate(suffix_batches):
        if isinstance(batch, (str, bytes)) or not isinstance(batch, Sequence) or not batch:
            raise ValueError(f"suffix batch {index} must be a nonempty sequence")
        if len(batch) > per_batch_limit:
            raise ValueError(f"suffix batch {index} exceeds max suffix entries per batch")
        total += len(batch)
        if total > total_limit:
            raise ValueError("total suffix entry count exceeds max total suffix entries")
        batches.append(list(batch))

    current_chain: Mapping[str, Any] = base_chain
    current_digest = expected_base_chain_digest
    steps: list[dict[str, Any]] = []
    flattened: list[Mapping[str, Any]] = []
    for index, batch in enumerate(batches):
        extension = extend_duo_law_monitor_evidence_chain(
            current_chain,
            batch,
            expected_base_chain_digest=current_digest,
            max_suffix_entries=per_batch_limit,
        )
        step = {
            "index": index,
            "baseChainDigest": extension["baseChainDigest"],
            "baseEntryCount": extension["baseEntryCount"],
            "suffixEntryCount": extension["suffixEntryCount"],
            "extensionDigest": extension["extensionDigest"],
            "combinedChainDigest": extension["combinedChainDigest"],
            "combinedEntryCount": extension["combinedEntryCount"],
            "combinedLastReceiptDigest": extension["combinedLastReceiptDigest"],
        }
        steps.append(step)
        flattened.extend(batch)
        current_chain = extension["combinedChain"]
        current_digest = extension["combinedChainDigest"]

    direct = extend_duo_law_monitor_evidence_chain(
        base_chain,
        flattened,
        expected_base_chain_digest=expected_base_chain_digest,
        max_suffix_entries=total_limit,
    )
    if dict(current_chain) != direct["combinedChain"] or current_digest != direct["combinedChainDigest"]:
        raise ValueError("checkpoint continuation associativity invariant failed")

    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_SCHEMA,
        "baseChainDigest": expected_base_chain_digest,
        "baseEntryCount": base_chain.get("entryCount"),
        "batchCount": len(batches),
        "totalSuffixEntryCount": total,
        "batchSuffixEntryCounts": [len(batch) for batch in batches],
        "steps": steps,
        "directExtensionDigest": direct["extensionDigest"],
        "directCombinedChainDigest": direct["combinedChainDigest"],
        "finalChainDigest": current_digest,
        "finalEntryCount": current_chain.get("entryCount"),
        "finalLastReceiptDigest": current_chain.get("lastReceiptDigest"),
        "finalChain": dict(current_chain),
        "associativityVerified": True,
        "evidenceBoundary": {
            "expectedBaseChainDigestRequired": True,
            "baseCheckpointRequiresPriorIndependentVerification": True,
            "historicalBaseEntriesReplayed": False,
            "everyBatchAnchoredToPriorCombinedChainDigest": True,
            "everySuffixReceiptReverifiedWithSource": True,
            "sequentialContinuationEqualsDirectFlattenedExtension": True,
            "continuationDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-associative-checkpoint-chain-continuation-only",
        "authority": False,
    }
    result = dict(unsigned)
    result["continuationDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return result


def verify_duo_law_monitor_evidence_chain_continuation(
    continuation: Mapping[str, Any],
    base_chain: Mapping[str, Any],
    suffix_batches: Sequence[Sequence[Mapping[str, Any]]],
    *,
    expected_base_chain_digest: str,
    max_batches: int = 4096,
    max_suffix_entries_per_batch: int = 4096,
    max_total_suffix_entries: int = 16384,
) -> bool:
    if not isinstance(continuation, Mapping):
        return False
    if continuation.get("schema") != DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_SCHEMA or continuation.get("authority") is not False:
        return False
    try:
        expected = continue_duo_law_monitor_evidence_chain_checkpoints(
            base_chain,
            suffix_batches,
            expected_base_chain_digest=expected_base_chain_digest,
            max_batches=max_batches,
            max_suffix_entries_per_batch=max_suffix_entries_per_batch,
            max_total_suffix_entries=max_total_suffix_entries,
        )
    except (TypeError, ValueError):
        return False
    return dict(continuation) == expected
