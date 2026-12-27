from __future__ import annotations

"""Observe-only admission of verified DUO law-segmentation receipts into Xavi Memory."""

from collections.abc import Mapping, Sequence
from typing import Any

from .duo_external_count_law_segmentation import external_count_law_segmentation
from .duo_law_segmentation_evidence import (
    DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA,
    DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA,
    verify_duo_law_segmentation_evidence_receipt,
)

DUO_LAW_SEGMENTATION_MEMORY_ADMISSION_SCHEMA = "xavi-duo-law-segmentation-memory-admission/v1"
DUO_LAW_SEGMENTATION_SRNN_REFERENCE_SCHEMA = "xavi-duo-law-segmentation-srnn-reference/v1"

_OPTION_MAP = {
    "minModulus": "min_modulus",
    "maxModulus": "max_modulus",
    "minValidatedTransitions": "min_validated_transitions",
    "maxPositions": "max_positions",
    "maxDifferenceOperations": "max_difference_operations",
    "maxStabilityAggregateDifferenceOperations": "max_stability_aggregate_difference_operations",
    "maxMonitorDifferenceOperations": "max_monitor_difference_operations",
    "maxSegmentationDifferenceOperations": "max_segmentation_difference_operations",
}


def _verified_segmentation(source: Mapping[str, Any], receipt: Mapping[str, Any]) -> dict[str, Any]:
    if not isinstance(source, Mapping) or source.get("schema") != DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA:
        raise ValueError("unsupported DUO law-segmentation source")
    if not isinstance(receipt, Mapping) or receipt.get("schema") != DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA:
        raise ValueError("unsupported DUO law-segmentation receipt")
    if source.get("authority") is not False or receipt.get("authority") is not False:
        raise ValueError("DUO law-segmentation evidence must be explicitly non-authoritative")
    if not verify_duo_law_segmentation_evidence_receipt(receipt, source):
        raise ValueError("DUO law-segmentation receipt verification failed")

    observations = source.get("observations")
    if not isinstance(observations, Sequence) or isinstance(observations, (str, bytes, bytearray)):
        raise ValueError("segmentation observations must be a sequence")
    options = source.get("segmentationOptions") or {}
    if not isinstance(options, Mapping):
        raise ValueError("segmentationOptions must be a mapping")
    unknown = set(options) - set(_OPTION_MAP)
    if unknown:
        raise ValueError(f"unsupported segmentation option: {sorted(unknown)[0]}")
    kwargs = {_OPTION_MAP[key]: value for key, value in options.items()}
    segmentation = external_count_law_segmentation(observations, **kwargs)
    if segmentation.get("authority") is not False:
        raise ValueError("nested segmentation must be explicitly non-authoritative")
    return segmentation


def _compact_segments(segmentation: Mapping[str, Any]) -> list[dict[str, Any]]:
    compact: list[dict[str, Any]] = []
    for row in segmentation.get("segments") or []:
        if not isinstance(row, Mapping):
            continue
        compact.append({
            "anchorObservationIndex": row.get("anchorObservationIndex"),
            "endObservationIndex": row.get("endObservationIndex"),
            "observationCount": row.get("observationCount"),
            "stableLawSignature": row.get("stableLawSignature"),
            "persistenceValidatedTransitionCount": row.get("persistenceValidatedTransitionCount"),
        })
    return compact


def _compact_change_points(segmentation: Mapping[str, Any]) -> list[dict[str, Any]]:
    compact: list[dict[str, Any]] = []
    for row in segmentation.get("changePoints") or []:
        if not isinstance(row, Mapping):
            continue
        compact.append({
            "breakObservationIndex": row.get("breakObservationIndex"),
            "previousSegmentIndex": row.get("previousSegmentIndex"),
            "replacementStatus": row.get("replacementStatus"),
            "replacementAnchorObservationIndex": row.get("replacementAnchorObservationIndex"),
        })
    return compact


def duo_law_segmentation_srnn_reference(
    source: Mapping[str, Any],
    receipt: Mapping[str, Any],
) -> dict[str, Any]:
    """Return a bounded authority-neutral SRNN evidence reference for one verified receipt."""
    segmentation = _verified_segmentation(source, receipt)
    unresolved = segmentation.get("unresolvedTail")
    return {
        "schema": DUO_LAW_SEGMENTATION_SRNN_REFERENCE_SCHEMA,
        "receiptDigest": receipt["receiptDigest"],
        "sourceEvidenceDigest": receipt["sourceEvidenceDigest"],
        "segmentationEvidenceDigest": receipt["segmentationEvidenceDigest"],
        "segmentCount": int(segmentation.get("segmentCount") or 0),
        "changePointCount": int(segmentation.get("changePointCount") or 0),
        "locallyStabilizedReplacementCount": int(segmentation.get("locallyStabilizedReplacementCount") or 0),
        "maximumPersistenceValidatedTransitionCount": int(
            segmentation.get("maximumPersistenceValidatedTransitionCount") or 0
        ),
        "segments": _compact_segments(segmentation),
        "changePoints": _compact_change_points(segmentation),
        "unresolvedTail": None
        if unresolved is None
        else {
            "anchorObservationIndex": unresolved.get("anchorObservationIndex") if isinstance(unresolved, Mapping) else None,
            "observationCount": unresolved.get("observationCount") if isinstance(unresolved, Mapping) else None,
            "modulusHistory": list(unresolved.get("modulusHistory") or []) if isinstance(unresolved, Mapping) else [],
        },
        "reconsiderationSignal": bool(segmentation.get("changePointCount") or unresolved is not None),
        "futureContinuationProved": False,
        "truthAuthority": False,
        "promotionAuthority": False,
        "learningAuthority": False,
        "selfModelWriteAuthority": False,
        "authority": False,
    }


def duo_law_segmentation_memory_observation_kwargs(
    source: Mapping[str, Any],
    receipt: Mapping[str, Any],
    *,
    user_id: str | None = None,
    agent_id: str | None = None,
    thread_id: str | None = None,
    evidence_quality: float = 0.82,
) -> dict[str, Any]:
    """Translate verified DUO segmentation evidence into the witnessed memory.step contract.

    The adapter is observe-only.  It never calls trust/promotion APIs and supplies no
    learning witness/credit/validation claims, so the normal learning gate remains closed.
    """
    segmentation = _verified_segmentation(source, receipt)
    reference = duo_law_segmentation_srnn_reference(source, receipt)
    quality = max(0.0, min(float(evidence_quality), 1.0))
    receipt_digest = str(receipt["receiptDigest"])
    provenance = source.get("provenance") if isinstance(source.get("provenance"), Mapping) else {}
    witness_digest = provenance.get("witnessDigest")

    dependencies: list[dict[str, Any]] = []
    previous = receipt.get("previousReceiptDigest")
    if previous:
        dependencies.append({
            "kind": "duo-law-segmentation-previous-receipt",
            "digest": previous,
            "resolved": False,
            "reason": "previous receipt linkage is evidence continuity only and was not supplied to this admission",
        })

    evidence = {
        "support": [receipt_digest],
        "source_witnesses": [witness_digest] if witness_digest else [receipt["sourceEvidenceDigest"]],
        "observed_directly": False,
        "receipt_verified_before_admission": True,
        "duo_law_segmentation": {
            "schema": DUO_LAW_SEGMENTATION_MEMORY_ADMISSION_SCHEMA,
            "receipt": dict(receipt),
            "source": dict(source),
            "srnnReference": reference,
            "authority": False,
        },
    }
    metadata = {
        "source": "duo-law-segmentation-evidence",
        "source_kind": "content-addressed-duo-evidence-receipt",
        "admission_id": receipt_digest,
        "epistemic_status": "inferred",
        "evidence": evidence,
        "provenance": {
            "source": "duo-law-segmentation-evidence",
            "source_kind": str(provenance.get("sourceType") or "duo-external-count-evidence"),
            "source_id": str(provenance.get("sourceId") or receipt["sourceEvidenceDigest"]),
            "witness_id": str(witness_digest or receipt_digest),
            "receipt_digest": receipt_digest,
            "source_evidence_digest": receipt["sourceEvidenceDigest"],
            "segmentation_evidence_digest": receipt["segmentationEvidenceDigest"],
            "authority": False,
        },
        "freshness": {"policy": "external-source-validity; receipt identity is immutable"},
        "dependencies": dependencies,
        "learning": {
            "outcome_witnessed": False,
            "temporal_credit_available": False,
            "dependency_credit_available": False,
            "validation_passed": False,
        },
        "addressable": True,
        "truth_authority": False,
        "proof_authority": False,
        "promotion_authority": False,
        "learning_authority": False,
        "self_model_write_authority": False,
        "self_kernel_write_authority": False,
    }

    replacement_state = "unresolved" if segmentation.get("unresolvedTail") is not None else (
        "locally-stabilized" if int(segmentation.get("locallyStabilizedReplacementCount") or 0) > 0 else "none-observed"
    )
    semantic_text = (
        f"DUO law-segmentation evidence {receipt_digest}. "
        f"segments={segmentation.get('segmentCount')}; change_points={segmentation.get('changePointCount')}; "
        f"maximum_persistence={segmentation.get('maximumPersistenceValidatedTransitionCount')}; "
        f"replacement_state={replacement_state}. Evidence-only; authority=false."
    )
    return {
        "prompt": f"DUO law segmentation evidence {receipt_digest}",
        "response_text": semantic_text[:16384],
        "requested_action": "observe",
        "evidence_quality": quality,
        "modality": "structured-evidence",
        "metadata": metadata,
        "user_id": user_id,
        "agent_id": agent_id,
        "thread_id": thread_id,
    }
