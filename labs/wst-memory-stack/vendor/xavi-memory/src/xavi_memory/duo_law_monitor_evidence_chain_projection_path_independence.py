from __future__ import annotations

"""Path-independence proof for sealed DUO evidence-chain checkpoint projections."""

from collections.abc import Mapping, Sequence
from typing import Any

from .crypto_primitives import contract_canonical_bytes, framed_shake256_duoid
from .duo_law_monitor_evidence_chain_projection import (
    project_duo_law_monitor_evidence_chain_checkpoint,
)

DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_SCHEMA = (
    "xavi-duo-law-monitor-evidence-chain-projection-path-independence/v1"
)
DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_DIGEST_DOMAIN = (
    "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-PROJECTION-PATH-INDEPENDENCE/v1"
)
_MAX_SAFE_INTEGER = 9_007_199_254_740_991


def _positive_safe_integer(value: object, label: str) -> int:
    if type(value) is not int or value < 1 or value > _MAX_SAFE_INTEGER:
        raise ValueError(f"{label} must be a positive safe integer")
    return value


def _checkpoint_list(value: object, *, max_checkpoints: int) -> list[dict[str, Any]]:
    if not isinstance(value, Sequence) or isinstance(value, (str, bytes, bytearray)):
        raise TypeError("checkpoints must be a sequence")
    if not value:
        raise ValueError("checkpoints must not be empty")
    if len(value) > max_checkpoints:
        raise ValueError("checkpoint count exceeds max checkpoints")

    result: list[dict[str, Any]] = []
    previous_count: int | None = None
    for index, checkpoint in enumerate(value):
        if not isinstance(checkpoint, Mapping):
            raise TypeError(f"checkpoint {index} must be an object")
        count = _positive_safe_integer(checkpoint.get("entryCount"), f"checkpoint {index} entry count")
        digest = checkpoint.get("chainDigest")
        if not isinstance(digest, str) or not digest:
            raise TypeError(f"checkpoint {index} chain digest must be text")
        if previous_count is not None and count > previous_count:
            raise ValueError("checkpoint entry counts must be non-increasing")
        result.append({"entryCount": count, "chainDigest": digest})
        previous_count = count
    return result


def prove_duo_law_monitor_evidence_chain_projection_path_independence(
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    checkpoints: Sequence[Mapping[str, Any]],
    max_entries: int = 65_536,
    max_checkpoints: int = 256,
) -> dict[str, Any]:
    """Prove repeated checkpoint projection is path-independent.

    ``checkpoints`` is ordered from the checkpoint nearest the descendant toward
    the oldest/final checkpoint.  Every checkpoint is preserved only as
    ``(entryCount, chainDigest)``.  Equal-count boundaries are allowed when the
    preserved digest is the same checkpoint.  Historical receipt/source pairs
    are not replayed or reverified by this theorem.
    """

    limit = _positive_safe_integer(max_entries, "max entries")
    checkpoint_limit = _positive_safe_integer(max_checkpoints, "max checkpoints")
    itinerary = _checkpoint_list(checkpoints, max_checkpoints=checkpoint_limit)

    hop_projections: list[dict[str, Any]] = []
    current_chain: Mapping[str, Any] = descendant_chain
    current_digest = expected_descendant_chain_digest
    current_count: int | None = None

    for index, checkpoint in enumerate(itinerary):
        target_count = int(checkpoint["entryCount"])
        if current_count is not None and target_count > current_count:
            raise ValueError("checkpoint entry counts must be non-increasing")
        projection = project_duo_law_monitor_evidence_chain_checkpoint(
            current_chain,
            expected_descendant_chain_digest=current_digest,
            projected_entry_count=target_count,
            expected_projected_chain_digest=str(checkpoint["chainDigest"]),
            max_entries=limit,
        )
        if index == 0:
            current_count = int(projection["descendantEntryCount"])
        hop_projections.append(projection)
        current_chain = projection["projectedChain"]
        current_digest = str(projection["projectedChainDigest"])
        current_count = target_count

    final_checkpoint = itinerary[-1]
    direct_projection = project_duo_law_monitor_evidence_chain_checkpoint(
        descendant_chain,
        expected_descendant_chain_digest=expected_descendant_chain_digest,
        projected_entry_count=int(final_checkpoint["entryCount"]),
        expected_projected_chain_digest=str(final_checkpoint["chainDigest"]),
        max_entries=limit,
    )

    path_projection = hop_projections[-1]
    direct_chain = direct_projection["projectedChain"]
    path_chain = path_projection["projectedChain"]
    if direct_chain != path_chain:
        raise ValueError("direct and itinerary projections recover different final checkpoints")
    if direct_projection["projectedChainDigest"] != path_projection["projectedChainDigest"]:
        raise ValueError("direct and itinerary projected checkpoint digests differ")

    descendant_count = int(hop_projections[0]["descendantEntryCount"])
    strict_hops = 0
    equal_hops = 0
    previous_count = descendant_count
    for checkpoint in itinerary:
        count = int(checkpoint["entryCount"])
        if count == previous_count:
            equal_hops += 1
        else:
            strict_hops += 1
        previous_count = count

    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_SCHEMA,
        "descendantChainDigest": descendant_chain["chainDigest"],
        "descendantEntryCount": descendant_count,
        "checkpointCount": len(itinerary),
        "checkpointEntryCounts": [int(item["entryCount"]) for item in itinerary],
        "checkpointChainDigests": [str(item["chainDigest"]) for item in itinerary],
        "hopProjectionDigests": [str(item["projectionDigest"]) for item in hop_projections],
        "directProjectionDigest": direct_projection["projectionDigest"],
        "finalCheckpointEntryCount": int(final_checkpoint["entryCount"]),
        "finalCheckpointChainDigest": str(final_checkpoint["chainDigest"]),
        "finalCheckpoint": direct_chain,
        "strictHopCount": strict_hops,
        "equalBoundaryHopCount": equal_hops,
        "pathMatchesDirect": True,
        "evidenceBoundary": {
            "descendantExpectedDigestRequired": True,
            "everyCheckpointCountAndDigestRequired": True,
            "everyHopReverifiedByProjectionTheorem": True,
            "directFinalProjectionReverified": True,
            "historicalReceiptSourcePairsReplayed": False,
            "historicalReceiptSourcePairsReverified": False,
            "pathProofDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-checkpoint-projection-path-independence-only",
        "authority": False,
    }
    unsigned["pathIndependenceDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return unsigned


def verify_duo_law_monitor_evidence_chain_projection_path_independence(
    proof: Mapping[str, Any],
    descendant_chain: Mapping[str, Any],
    *,
    expected_descendant_chain_digest: str,
    checkpoints: Sequence[Mapping[str, Any]],
    max_entries: int = 65_536,
    max_checkpoints: int = 256,
) -> bool:
    if not isinstance(proof, Mapping):
        return False
    if (
        proof.get("schema")
        != DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_SCHEMA
        or proof.get("authority") is not False
    ):
        return False
    try:
        expected = prove_duo_law_monitor_evidence_chain_projection_path_independence(
            descendant_chain,
            expected_descendant_chain_digest=expected_descendant_chain_digest,
            checkpoints=checkpoints,
            max_entries=max_entries,
            max_checkpoints=max_checkpoints,
        )
    except (TypeError, ValueError):
        return False
    return dict(proof) == expected
