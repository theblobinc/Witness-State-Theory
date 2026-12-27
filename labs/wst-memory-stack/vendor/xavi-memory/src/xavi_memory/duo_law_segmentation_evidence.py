from __future__ import annotations

"""Tamper-evident, non-authoritative receipts for external-count DUO law segmentation."""

from collections.abc import Mapping, Sequence
from typing import Any

from .crypto_primitives import DUOID_PREFIX, contract_canonical_bytes, framed_shake256_duoid
from .duo_external_count_law_segmentation import (
    DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SCHEMA,
    external_count_law_segmentation,
)

DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA = "xavi-duo-external-count-law-segmentation-source/v1"
DUO_LAW_SEGMENTATION_PROVENANCE_SCHEMA = "xavi-duo-evidence-provenance/v1"
DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA = "xavi-duo-law-segmentation-evidence-receipt/v1"
DUO_LAW_SEGMENTATION_SOURCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-SOURCE/v1"
DUO_LAW_SEGMENTATION_OBSERVATIONS_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-OBSERVATIONS/v1"
DUO_LAW_SEGMENTATION_PROVENANCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-PROVENANCE/v1"
DUO_LAW_SEGMENTATION_RESOLUTION_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-RESOLUTION/v1"
DUO_LAW_SEGMENTATION_HISTORY_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-HISTORY/v1"
DUO_LAW_SEGMENTATION_DESCRIPTOR_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-DESCRIPTOR/v1"
DUO_LAW_SEGMENTATION_SEGMENTS_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-SEGMENTS/v1"
DUO_LAW_SEGMENTATION_CHANGE_POINTS_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-CHANGE-POINTS/v1"
DUO_LAW_SEGMENTATION_UNRESOLVED_TAIL_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-UNRESOLVED-TAIL/v1"
DUO_LAW_SEGMENTATION_PERSISTENCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-PERSISTENCE/v1"
DUO_LAW_SEGMENTATION_EVIDENCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-EVIDENCE/v1"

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


def _digest(domain: str, value: Any) -> str:
    return framed_shake256_duoid(domain, contract_canonical_bytes(value))


def _nonempty_string(value: object, label: str) -> str:
    if not isinstance(value, str) or not value:
        raise ValueError(f"{label} must be a nonempty string")
    # contract_canonical_bytes enforces NFC below.
    return value


def _validate_provenance(provenance: object) -> Mapping[str, Any]:
    if not isinstance(provenance, Mapping):
        raise ValueError("provenance must be a mapping")
    if provenance.get("schema") != DUO_LAW_SEGMENTATION_PROVENANCE_SCHEMA:
        raise ValueError("unsupported segmentation provenance schema")
    if provenance.get("authority") is not False:
        raise ValueError("provenance must be explicitly non-authoritative")
    _nonempty_string(provenance.get("sourceType"), "provenance sourceType")
    _nonempty_string(provenance.get("sourceId"), "provenance sourceId")
    witness = provenance.get("witnessDigest")
    if witness is not None and (not isinstance(witness, str) or not witness.startswith(DUOID_PREFIX)):
        raise ValueError("provenance witnessDigest must be a DUOID or None")
    contract_canonical_bytes(provenance)
    return provenance


def _validate_source(source: Mapping[str, Any]) -> tuple[dict[str, Any], Mapping[str, Any]]:
    if not isinstance(source, Mapping):
        raise ValueError("segmentation source descriptor must be a mapping")
    if source.get("schema") != DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA:
        raise ValueError("unsupported segmentation source schema")
    if source.get("authority") is not False:
        raise ValueError("segmentation source must be explicitly non-authoritative")
    observations = source.get("observations")
    if not isinstance(observations, Sequence) or isinstance(observations, (str, bytes, bytearray)) or len(observations) < 2:
        raise ValueError("source observations must contain at least two rows")
    options = source.get("segmentationOptions")
    if not isinstance(options, Mapping):
        raise ValueError("segmentationOptions must be a mapping")
    unknown = set(options) - set(_OPTION_MAP)
    if unknown:
        raise ValueError(f"unsupported segmentation option: {sorted(unknown)[0]}")
    provenance = _validate_provenance(source.get("provenance"))
    contract_canonical_bytes(source)
    kwargs = {_OPTION_MAP[key]: value for key, value in options.items()}
    segmentation = external_count_law_segmentation(observations, **kwargs)
    if segmentation.get("schema") != DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SCHEMA or segmentation.get("authority") is not False:
        raise ValueError("nested segmentation must be explicitly non-authoritative")
    return segmentation, provenance


def build_duo_law_segmentation_evidence_receipt(
    source: Mapping[str, Any],
    *,
    previous_receipt_digest: str | None = None,
) -> dict[str, Any]:
    segmentation, provenance = _validate_source(source)
    if previous_receipt_digest is not None and (
        not isinstance(previous_receipt_digest, str) or not previous_receipt_digest.startswith(DUOID_PREFIX)
    ):
        raise ValueError("previous receipt digest must be a DUOID or None")
    unresolved_tail = segmentation.get("unresolvedTail")
    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA,
        "sourceSchema": source["schema"],
        "segmentationSchema": segmentation["schema"],
        "resolutionSchema": segmentation["externalCountResolutionSchema"],
        "lawSegmentationSchema": segmentation["lawSegmentationSchema"],
        "standard": segmentation.get("standard"),
        "profile": segmentation.get("profile"),
        "sourceEvidenceDigest": _digest(DUO_LAW_SEGMENTATION_SOURCE_DIGEST_DOMAIN, source),
        "observationEvidenceDigest": _digest(DUO_LAW_SEGMENTATION_OBSERVATIONS_DIGEST_DOMAIN, source["observations"]),
        "provenanceDigest": _digest(DUO_LAW_SEGMENTATION_PROVENANCE_DIGEST_DOMAIN, provenance),
        "resolutionEvidenceDigest": _digest(DUO_LAW_SEGMENTATION_RESOLUTION_DIGEST_DOMAIN, segmentation["resolutionDescriptor"]),
        "resolvedModulusHistoryDigest": _digest(DUO_LAW_SEGMENTATION_HISTORY_DIGEST_DOMAIN, segmentation["resolvedModulusHistory"]),
        "segmentationEvidenceDigest": _digest(DUO_LAW_SEGMENTATION_DESCRIPTOR_DIGEST_DOMAIN, segmentation),
        "segmentsDigest": _digest(DUO_LAW_SEGMENTATION_SEGMENTS_DIGEST_DOMAIN, segmentation["segments"]),
        "changePointsDigest": _digest(DUO_LAW_SEGMENTATION_CHANGE_POINTS_DIGEST_DOMAIN, segmentation["changePoints"]),
        "unresolvedTailDigest": _digest(DUO_LAW_SEGMENTATION_UNRESOLVED_TAIL_DIGEST_DOMAIN, unresolved_tail),
        "persistenceDepthsDigest": _digest(DUO_LAW_SEGMENTATION_PERSISTENCE_DIGEST_DOMAIN, segmentation["persistenceDepths"]),
        "previousReceiptDigest": previous_receipt_digest,
        "provenanceSourceType": provenance["sourceType"],
        "provenanceSourceId": provenance["sourceId"],
        "provenanceWitnessDigest": provenance.get("witnessDigest"),
        "observationCount": segmentation["observationCount"],
        "segmentCount": segmentation["segmentCount"],
        "changePointCount": segmentation["changePointCount"],
        "locallyStabilizedReplacementCount": segmentation["locallyStabilizedReplacementCount"],
        "unresolvedTailPresent": unresolved_tail is not None,
        "maximumPersistenceValidatedTransitionCount": segmentation["maximumPersistenceValidatedTransitionCount"],
        "evidenceBoundary": {
            "contentAddressed": True,
            "sourceDescriptorRequiredForVerification": True,
            "rawObservationsBound": True,
            "provenanceBound": True,
            "uniqueResolutionBound": True,
            "resolvedHistoryBound": True,
            "segmentationDescriptorBound": True,
            "unresolvedTailBound": True,
            "previousReceiptLinkIsEvidenceOnly": True,
            "receiptDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-tamper-evident-law-segmentation-evidence-only",
        "authority": False,
    }
    return {
        **unsigned,
        "receiptDigest": framed_shake256_duoid(
            DUO_LAW_SEGMENTATION_EVIDENCE_DIGEST_DOMAIN,
            contract_canonical_bytes(unsigned),
        ),
    }


def verify_duo_law_segmentation_evidence_receipt(receipt: Mapping[str, Any], source: Mapping[str, Any]) -> bool:
    if not isinstance(receipt, Mapping):
        return False
    if receipt.get("schema") != DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA or receipt.get("authority") is not False:
        return False
    try:
        expected = build_duo_law_segmentation_evidence_receipt(
            source,
            previous_receipt_digest=receipt.get("previousReceiptDigest"),
        )
        return contract_canonical_bytes(receipt) == contract_canonical_bytes(expected)
    except (KeyError, TypeError, ValueError):
        return False
