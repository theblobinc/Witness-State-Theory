from copy import deepcopy

import pytest

from xavi_memory.duo_law_monitor_evidence import build_duo_law_monitor_evidence_receipt
from xavi_memory.duo_law_monitor_evidence_chain import verify_duo_law_monitor_evidence_chain_entries
from xavi_memory.duo_law_monitor_evidence_chain_extension import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_SCHEMA,
    extend_duo_law_monitor_evidence_chain,
    verify_duo_law_monitor_evidence_chain_extension,
)
from xavi_memory.duo_modulus_history_law_monitor import modulus_history_law_monitor


def _descriptor(history):
    return modulus_history_law_monitor(history, min_modulus=1, max_modulus=10, min_validated_transitions=1)


def _entries():
    histories = ([5, 5, 5], [3, 5, 7, 9], [2, 3, 6, 1], [8, 8, 8], [4, 6, 8, 10])
    entries = []
    previous = None
    for history in histories:
        descriptor = _descriptor(list(history))
        receipt = build_duo_law_monitor_evidence_receipt(descriptor, previous_receipt_digest=previous)
        entries.append({"receipt": receipt, "descriptor": descriptor})
        previous = receipt["receiptDigest"]
    return entries


def test_checkpoint_extension_matches_full_replay_exactly():
    entries = _entries()
    base = verify_duo_law_monitor_evidence_chain_entries(entries[:2])
    extension = extend_duo_law_monitor_evidence_chain(
        base,
        entries[2:],
        expected_base_chain_digest=base["chainDigest"],
    )
    full = verify_duo_law_monitor_evidence_chain_entries(entries)
    assert extension["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_SCHEMA
    assert extension["baseEntryCount"] == 2
    assert extension["suffixEntryCount"] == 3
    assert extension["combinedEntryCount"] == 5
    assert extension["combinedChain"] == full
    assert extension["combinedChainDigest"] == full["chainDigest"]
    assert extension["authority"] is False
    assert verify_duo_law_monitor_evidence_chain_extension(
        extension,
        base,
        entries[2:],
        expected_base_chain_digest=base["chainDigest"],
    )


def test_extension_requires_expected_checkpoint_digest_and_fails_on_base_substitution():
    entries = _entries()
    base = verify_duo_law_monitor_evidence_chain_entries(entries[:2])
    wrong = "duoid:shake256-512:" + "A" * 86
    with pytest.raises(ValueError, match="does not match expected checkpoint"):
        extend_duo_law_monitor_evidence_chain(base, entries[2:], expected_base_chain_digest=wrong)

    tampered = deepcopy(base)
    tampered["statusTimeline"][0] = "tampered"
    with pytest.raises(ValueError, match="checkpoint digest verification failed"):
        extend_duo_law_monitor_evidence_chain(
            tampered,
            entries[2:],
            expected_base_chain_digest=base["chainDigest"],
        )


def test_extension_reverifies_suffix_source_receipts_and_link():
    entries = _entries()
    base = verify_duo_law_monitor_evidence_chain_entries(entries[:2])

    source_tamper = deepcopy(entries[2:])
    source_tamper[0]["descriptor"]["modulusHistory"][0] = 9
    with pytest.raises(ValueError, match="verification failed"):
        extend_duo_law_monitor_evidence_chain(
            base,
            source_tamper,
            expected_base_chain_digest=base["chainDigest"],
        )

    link_tamper = deepcopy(entries[2:])
    link_tamper[0]["receipt"] = build_duo_law_monitor_evidence_receipt(link_tamper[0]["descriptor"])
    with pytest.raises(ValueError, match="previous receipt link mismatch"):
        extend_duo_law_monitor_evidence_chain(
            base,
            link_tamper,
            expected_base_chain_digest=base["chainDigest"],
        )


def test_extension_supports_externally_rooted_base_chain():
    root = "duoid:shake256-512:" + "B" * 86
    entries = _entries()
    rebuilt = []
    previous = root
    for row in entries[:3]:
        descriptor = row["descriptor"]
        receipt = build_duo_law_monitor_evidence_receipt(descriptor, previous_receipt_digest=previous)
        rebuilt.append({"receipt": receipt, "descriptor": descriptor})
        previous = receipt["receiptDigest"]
    base = verify_duo_law_monitor_evidence_chain_entries(
        rebuilt[:2], expected_root_previous_receipt_digest=root
    )
    extension = extend_duo_law_monitor_evidence_chain(
        base,
        rebuilt[2:],
        expected_base_chain_digest=base["chainDigest"],
    )
    full = verify_duo_law_monitor_evidence_chain_entries(
        rebuilt, expected_root_previous_receipt_digest=root
    )
    assert extension["combinedChain"] == full
    assert extension["combinedChain"]["rootPreviousReceiptDigest"] == root
