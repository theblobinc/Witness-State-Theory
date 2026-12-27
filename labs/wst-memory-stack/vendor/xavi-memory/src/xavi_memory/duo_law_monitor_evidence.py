from __future__ import annotations

"""Tamper-evident, non-authoritative receipts for DUO law-monitor evidence."""

from collections.abc import Mapping
from typing import Any

from .crypto_primitives import DUOID_PREFIX, contract_canonical_bytes, framed_shake256_duoid
from .duo_external_count_law_monitor import DUO_EXTERNAL_COUNT_LAW_MONITOR_SCHEMA
from .duo_modulus_history_law_monitor import DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA

DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA = "xavi-duo-law-monitor-evidence-receipt/v1"
DUO_LAW_MONITOR_SOURCE_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-SOURCE/v1"
DUO_LAW_MONITOR_HISTORY_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-HISTORY/v1"
DUO_LAW_MONITOR_EVENTS_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVENTS/v1"
DUO_LAW_MONITOR_EVIDENCE_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE/v1"

_SUPPORTED_SOURCE_SCHEMAS = {
    DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA,
    DUO_EXTERNAL_COUNT_LAW_MONITOR_SCHEMA,
}


def _monitor_from_descriptor(descriptor: Mapping[str, Any]) -> Mapping[str, Any]:
    schema = descriptor.get("schema")
    if schema == DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA:
        return descriptor
    if schema == DUO_EXTERNAL_COUNT_LAW_MONITOR_SCHEMA:
        monitor = descriptor.get("lawMonitor")
        if not isinstance(monitor, Mapping) or monitor.get("schema") != DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA:
            raise ValueError("external-count law-monitor descriptor has invalid nested lawMonitor")
        return monitor
    raise ValueError(f"unsupported DUO law-monitor evidence schema: {schema!r}")


def _validate_source_descriptor(descriptor: Mapping[str, Any]) -> Mapping[str, Any]:
    if not isinstance(descriptor, Mapping):
        raise ValueError("source descriptor must be a mapping")
    schema = descriptor.get("schema")
    if schema not in _SUPPORTED_SOURCE_SCHEMAS:
        raise ValueError(f"unsupported DUO law-monitor evidence schema: {schema!r}")
    if descriptor.get("authority") is not False:
        raise ValueError("source descriptor must be explicitly non-authoritative")
    monitor = _monitor_from_descriptor(descriptor)
    if monitor.get("authority") is not False:
        raise ValueError("nested law monitor must be explicitly non-authoritative")
    history = monitor.get("modulusHistory")
    events = monitor.get("events")
    if not isinstance(history, list) or len(history) < 2:
        raise ValueError("law monitor must contain a modulusHistory with at least two positions")
    if not isinstance(events, list):
        raise ValueError("law monitor events must be a list")
    return monitor


def _digest(domain: str, value: Any) -> str:
    return framed_shake256_duoid(domain, contract_canonical_bytes(value))


def build_duo_law_monitor_evidence_receipt(
    descriptor: Mapping[str, Any],
    *,
    previous_receipt_digest: str | None = None,
) -> dict[str, Any]:
    monitor = _validate_source_descriptor(descriptor)
    if previous_receipt_digest is not None:
        if not isinstance(previous_receipt_digest, str) or not previous_receipt_digest.startswith(DUOID_PREFIX):
            raise ValueError("previous receipt digest must be a DUOID or None")

    history = monitor["modulusHistory"]
    events = monitor["events"]
    unsigned: dict[str, Any] = {
        "schema": DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA,
        "sourceSchema": descriptor["schema"],
        "monitorSchema": monitor["schema"],
        "standard": monitor.get("standard"),
        "profile": monitor.get("profile"),
        "sourceEvidenceDigest": _digest(DUO_LAW_MONITOR_SOURCE_DIGEST_DOMAIN, descriptor),
        "modulusHistoryDigest": _digest(DUO_LAW_MONITOR_HISTORY_DIGEST_DOMAIN, history),
        "eventTimelineDigest": _digest(DUO_LAW_MONITOR_EVENTS_DIGEST_DOMAIN, events),
        "previousReceiptDigest": previous_receipt_digest,
        "observationCount": monitor.get("observationCount"),
        "currentStatus": monitor.get("currentStatus"),
        "currentStable": monitor.get("currentStable"),
        "currentStableLawSignature": monitor.get("currentStableLawSignature"),
        "breakCount": monitor.get("breakCount"),
        "restabilizationCount": monitor.get("restabilizationCount"),
        "eventCount": len(events),
        "evidenceBoundary": {
            "contentAddressed": True,
            "sourceDescriptorRequiredForVerification": True,
            "previousReceiptLinkIsEvidenceOnly": True,
            "receiptDoesNotAuthorizeMutation": True,
        },
        "securityInterpretation": "none-tamper-evident-law-monitor-evidence-only",
        "authority": False,
    }
    receipt = dict(unsigned)
    receipt["receiptDigest"] = framed_shake256_duoid(
        DUO_LAW_MONITOR_EVIDENCE_DIGEST_DOMAIN,
        contract_canonical_bytes(unsigned),
    )
    return receipt


def verify_duo_law_monitor_evidence_receipt(
    receipt: Mapping[str, Any],
    descriptor: Mapping[str, Any],
) -> bool:
    if not isinstance(receipt, Mapping):
        return False
    if receipt.get("schema") != DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA:
        return False
    if receipt.get("authority") is not False:
        return False
    try:
        expected = build_duo_law_monitor_evidence_receipt(
            descriptor,
            previous_receipt_digest=receipt.get("previousReceiptDigest"),  # type: ignore[arg-type]
        )
    except (TypeError, ValueError):
        return False
    return dict(receipt) == expected
