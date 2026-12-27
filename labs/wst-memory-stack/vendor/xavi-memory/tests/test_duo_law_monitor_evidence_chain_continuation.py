from copy import deepcopy

import pytest

from xavi_memory.duo_law_monitor_evidence import build_duo_law_monitor_evidence_receipt
from xavi_memory.duo_law_monitor_evidence_chain import verify_duo_law_monitor_evidence_chain_entries
from xavi_memory.duo_law_monitor_evidence_chain_continuation import (
    DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_SCHEMA,
    continue_duo_law_monitor_evidence_chain_checkpoints,
    verify_duo_law_monitor_evidence_chain_continuation,
)
from xavi_memory.duo_modulus_history_law_monitor import modulus_history_law_monitor


def _entries(root=None):
    histories = ([5, 5, 5], [3, 5, 7, 9], [2, 3, 6, 1], [8, 8, 8], [4, 6, 8, 10])
    rows = []
    previous = root
    for history in histories:
        descriptor = modulus_history_law_monitor(list(history), min_modulus=1, max_modulus=10, min_validated_transitions=1)
        receipt = build_duo_law_monitor_evidence_receipt(descriptor, previous_receipt_digest=previous)
        rows.append({"receipt": receipt, "descriptor": descriptor})
        previous = receipt["receiptDigest"]
    return rows


def test_multi_checkpoint_continuation_equals_direct_and_full_chain():
    rows = _entries()
    base = verify_duo_law_monitor_evidence_chain_entries(rows[:1])
    result = continue_duo_law_monitor_evidence_chain_checkpoints(
        base,
        [[rows[1]], [rows[2]], rows[3:]],
        expected_base_chain_digest=base["chainDigest"],
    )
    full = verify_duo_law_monitor_evidence_chain_entries(rows)
    assert result["schema"] == DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_SCHEMA
    assert result["batchSuffixEntryCounts"] == [1, 1, 2]
    assert result["finalChain"] == full
    assert result["finalChainDigest"] == full["chainDigest"]
    assert result["directCombinedChainDigest"] == full["chainDigest"]
    assert result["associativityVerified"] is True
    assert result["authority"] is False
    assert verify_duo_law_monitor_evidence_chain_continuation(
        result,
        base,
        [[rows[1]], [rows[2]], rows[3:]],
        expected_base_chain_digest=base["chainDigest"],
    )


def test_different_batch_groupings_produce_same_final_chain_identity():
    rows = _entries()[:4]
    base = verify_duo_law_monitor_evidence_chain_entries(rows[:1])
    a = continue_duo_law_monitor_evidence_chain_checkpoints(base, [[rows[1]], rows[2:]], expected_base_chain_digest=base["chainDigest"])
    b = continue_duo_law_monitor_evidence_chain_checkpoints(base, [rows[1:3], [rows[3]]], expected_base_chain_digest=base["chainDigest"])
    c = continue_duo_law_monitor_evidence_chain_checkpoints(base, [[rows[1]], [rows[2]], [rows[3]]], expected_base_chain_digest=base["chainDigest"])
    assert a["finalChain"] == b["finalChain"] == c["finalChain"]
    assert a["finalChainDigest"] == b["finalChainDigest"] == c["finalChainDigest"]
    assert a["continuationDigest"] != b["continuationDigest"]


def test_each_step_is_checkpoint_bound_and_suffix_tamper_fails_closed():
    rows = _entries()[:3]
    base = verify_duo_law_monitor_evidence_chain_entries(rows[:1])
    wrong = "duoid:shake256-512:" + "A" * 86
    with pytest.raises(ValueError, match="does not match expected checkpoint"):
        continue_duo_law_monitor_evidence_chain_checkpoints(base, [[rows[1]], [rows[2]]], expected_base_chain_digest=wrong)
    tampered = deepcopy(rows[2])
    tampered["descriptor"]["modulusHistory"][0] = 9
    with pytest.raises(ValueError, match="verification failed"):
        continue_duo_law_monitor_evidence_chain_checkpoints(base, [[rows[1]], [tampered]], expected_base_chain_digest=base["chainDigest"])


def test_external_root_survives_multiple_checkpoints():
    root = "duoid:shake256-512:" + "B" * 86
    rows = _entries(root)[:4]
    base = verify_duo_law_monitor_evidence_chain_entries(rows[:1], expected_root_previous_receipt_digest=root)
    result = continue_duo_law_monitor_evidence_chain_checkpoints(base, [[rows[1]], [rows[2]], [rows[3]]], expected_base_chain_digest=base["chainDigest"])
    full = verify_duo_law_monitor_evidence_chain_entries(rows, expected_root_previous_receipt_digest=root)
    assert result["finalChain"] == full
    assert result["finalChain"]["rootPreviousReceiptDigest"] == root
