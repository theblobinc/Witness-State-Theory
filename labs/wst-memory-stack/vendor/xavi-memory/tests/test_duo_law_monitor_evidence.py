from copy import deepcopy

import pytest

from xavi_memory.duo_math import encode_mod_count
from xavi_memory.duo_external_count_law_monitor import external_count_law_monitor
from xavi_memory.duo_law_monitor_evidence import (
    build_duo_law_monitor_evidence_receipt,
    verify_duo_law_monitor_evidence_receipt,
)
from xavi_memory.duo_modulus_history_law_monitor import modulus_history_law_monitor


def _obs(modulus: int, index: int = 0) -> dict[str, object]:
    width = modulus - 1
    remainder = 1 + (index % width) if width > 0 else 1
    count = 3 + index if modulus == 1 else 3 * width + remainder
    return {"token": encode_mod_count(count, modulus), "externalCount": count}


def _observations(history: list[int]) -> list[dict[str, object]]:
    return [_obs(modulus, index) for index, modulus in enumerate(history)]


def test_direct_monitor_receipt_is_deterministic_and_verifiable():
    descriptor = modulus_history_law_monitor([1, 1, 1, 2, 4, 1, 6, 4], max_modulus=6)
    a = build_duo_law_monitor_evidence_receipt(descriptor)
    b = build_duo_law_monitor_evidence_receipt(descriptor)
    assert a == b
    assert a["authority"] is False
    assert a["currentStatus"] == "restabilized"
    assert a["eventCount"] == 3
    assert a["receiptDigest"].startswith("duoid:shake256-512:")
    assert verify_duo_law_monitor_evidence_receipt(a, descriptor) is True


def test_external_count_receipt_binds_resolution_and_nested_monitor():
    descriptor = external_count_law_monitor(_observations([1, 1, 1, 2, 4, 1, 6, 4]), max_modulus=6)
    receipt = build_duo_law_monitor_evidence_receipt(descriptor)
    assert receipt["sourceSchema"] == "xavi-duo-external-count-law-monitor/v1"
    assert receipt["monitorSchema"] == "xavi-duo-modulus-history-law-monitor/v1"
    assert verify_duo_law_monitor_evidence_receipt(receipt, descriptor) is True


def test_source_or_receipt_tamper_fails_verification():
    descriptor = modulus_history_law_monitor([3, 5, 7, 9, 11], max_modulus=12)
    receipt = build_duo_law_monitor_evidence_receipt(descriptor)
    tampered_source = deepcopy(descriptor)
    tampered_source["modulusHistory"][-1] = 10
    assert verify_duo_law_monitor_evidence_receipt(receipt, tampered_source) is False
    tampered_receipt = deepcopy(receipt)
    tampered_receipt["currentStatus"] = "broken"
    assert verify_duo_law_monitor_evidence_receipt(tampered_receipt, descriptor) is False
    escalated = deepcopy(receipt)
    escalated["authority"] = True
    assert verify_duo_law_monitor_evidence_receipt(escalated, descriptor) is False


def test_previous_receipt_link_changes_digest_and_is_verified():
    first_descriptor = modulus_history_law_monitor([1, 1, 1], max_modulus=6)
    first = build_duo_law_monitor_evidence_receipt(first_descriptor)
    next_descriptor = modulus_history_law_monitor([1, 1, 1, 2], max_modulus=6)
    linked = build_duo_law_monitor_evidence_receipt(next_descriptor, previous_receipt_digest=first["receiptDigest"])
    unlinked = build_duo_law_monitor_evidence_receipt(next_descriptor)
    assert linked["previousReceiptDigest"] == first["receiptDigest"]
    assert linked["receiptDigest"] != unlinked["receiptDigest"]
    assert verify_duo_law_monitor_evidence_receipt(linked, next_descriptor) is True


def test_invalid_previous_digest_and_authoritative_source_fail_closed():
    descriptor = modulus_history_law_monitor([1, 1], max_modulus=6)
    with pytest.raises(ValueError, match="DUOID"):
        build_duo_law_monitor_evidence_receipt(descriptor, previous_receipt_digest="sha256:not-a-duoid")
    bad = deepcopy(descriptor)
    bad["authority"] = True
    with pytest.raises(ValueError, match="non-authoritative"):
        build_duo_law_monitor_evidence_receipt(bad)
