from copy import deepcopy

import pytest

from xavi_memory.duo_law_monitor_evidence import build_duo_law_monitor_evidence_receipt
from xavi_memory.duo_law_monitor_evidence_chain import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA,
    verify_duo_law_monitor_evidence_chain,
    verify_duo_law_monitor_evidence_chain_entries,
)
from xavi_memory.duo_modulus_history_law_monitor import modulus_history_law_monitor


def _descriptor(history):
    return modulus_history_law_monitor(history, min_modulus=1, max_modulus=10, min_validated_transitions=1)


def _entries():
    descriptors = [_descriptor([5, 5, 5]), _descriptor([3, 5, 7, 9]), _descriptor([2, 3, 6, 1])]
    entries = []
    previous = None
    for descriptor in descriptors:
        receipt = build_duo_law_monitor_evidence_receipt(descriptor, previous_receipt_digest=previous)
        entries.append({"receipt": receipt, "descriptor": descriptor})
        previous = receipt["receiptDigest"]
    return entries


def test_chain_reverifies_receipts_and_links():
    entries = _entries()
    result = verify_duo_law_monitor_evidence_chain_entries(entries)
    assert result["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA
    assert result["entryCount"] == 3
    assert result["rootPreviousReceiptDigest"] is None
    assert result["firstReceiptDigest"] == entries[0]["receipt"]["receiptDigest"]
    assert result["lastReceiptDigest"] == entries[-1]["receipt"]["receiptDigest"]
    assert result["authority"] is False
    assert verify_duo_law_monitor_evidence_chain(result, entries) is True


def test_chain_supports_explicit_external_root_anchor():
    root = "duoid:shake256-512:" + "A" * 86
    descriptor = _descriptor([5, 5, 5])
    receipt = build_duo_law_monitor_evidence_receipt(descriptor, previous_receipt_digest=root)
    entries = [{"receipt": receipt, "descriptor": descriptor}]
    result = verify_duo_law_monitor_evidence_chain_entries(entries, expected_root_previous_receipt_digest=root)
    assert result["rootPreviousReceiptDigest"] == root
    assert verify_duo_law_monitor_evidence_chain(result, entries, expected_root_previous_receipt_digest=root)


def test_chain_fails_closed_on_source_receipt_or_link_tamper():
    entries = _entries()
    source_tamper = deepcopy(entries)
    source_tamper[1]["descriptor"]["modulusHistory"][0] = 4
    with pytest.raises(ValueError, match="verification failed"):
        verify_duo_law_monitor_evidence_chain_entries(source_tamper)

    receipt_tamper = deepcopy(entries)
    receipt_tamper[1]["receipt"]["currentStatus"] = "tampered"
    with pytest.raises(ValueError, match="verification failed"):
        verify_duo_law_monitor_evidence_chain_entries(receipt_tamper)

    link_tamper = deepcopy(entries)
    link_tamper[1]["receipt"] = build_duo_law_monitor_evidence_receipt(link_tamper[1]["descriptor"])
    with pytest.raises(ValueError, match="previous receipt link mismatch"):
        verify_duo_law_monitor_evidence_chain_entries(link_tamper)


def test_chain_verifier_rejects_chain_summary_tamper():
    entries = _entries()
    result = verify_duo_law_monitor_evidence_chain_entries(entries)
    tampered = deepcopy(result)
    tampered["entryCount"] = 4
    assert verify_duo_law_monitor_evidence_chain(tampered, entries) is False
