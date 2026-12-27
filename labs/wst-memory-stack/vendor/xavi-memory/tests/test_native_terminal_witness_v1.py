# SPDX-License-Identifier: MIT
"""Native Memory terminal witness integration, disposable PostgreSQL only."""
import os
import uuid

import pytest

from xavi_memory.container_authority import ContainerWitnessAuthority
from xavi_memory.memory_core import XaviMemoryAuthority
from xavi_memory.storage import PostgresMemoryStore

DSN = os.environ.get("XAVI_DISPOSABLE_STATE_CAS_DSN")
pytestmark = pytest.mark.skipif(not DSN, reason="requires disposable PostgreSQL")


class IsolatedVectorIndex:
    """No external index or network dependency in this SQL/core test."""
    def __init__(self):
        self.points = {}

    def upsert(self, *, memory_id, vector, payload):
        self.points[memory_id] = (list(vector), dict(payload))

    def search(self, **kwargs):
        return []


def make_authority(root, store):
    memory = XaviMemoryAuthority(data_dir=root, state_dim=256,
                                 postgres_store=store, vector_store=IsolatedVectorIndex())
    witness = ContainerWitnessAuthority(root)
    memory.set_authority_context_provider(witness.context)
    memory.set_authority_commit_callback(witness.commit)
    return memory


@pytest.fixture
def scope(tmp_path):
    store = PostgresMemoryStore(DSN)
    memory = make_authority(tmp_path, store)
    user = "terminal-fixture-" + uuid.uuid4().hex
    return memory, store, user, memory.namespace_id(user)


def test_native_observation_and_admission_retry(scope):
    memory, store, user, namespace = scope
    args = dict(prompt="fixture alpha", response_text="fixture beta",
                user_id=user, metadata={"admission_id":"observation-one"})
    result = memory.step(**args)
    terminal = result["ledger_entry"]["authority_commit"]["terminal_readback"]
    assert terminal["terminal_commit"] is True
    assert terminal["training_authority"] is False
    assert terminal["namespace"] == namespace
    assert terminal["memory_id"] == result["memory_update"]["memory_id"]
    assert store.load_state(namespace)["step_count"] == 1
    repeated = memory.step(**args)
    assert repeated["memory_update"]["idempotent"] is True
    assert repeated["memory_update"]["commit_id"] == terminal["commit_id"]
    assert repeated["ledger_entry"]["authority_commit"]["terminal_readback"] == terminal
    assert repeated["gates"]["idempotency"]["recurrent_transition_applied"] is False
    assert store.load_state(namespace)["step_count"] == 1


def test_native_recovery_after_lost_terminal_response(scope, tmp_path, monkeypatch):
    memory, store, user, namespace = scope
    args = dict(prompt="fixture recover", response_text="fixture outcome",
                user_id=user, metadata={"admission_id":"recover-one"})
    def interrupted(**kwargs):
        raise RuntimeError("simulated terminal response interruption")
    with monkeypatch.context() as patch:
        patch.setattr(store, "terminal_witness_readback", interrupted)
        with pytest.raises(RuntimeError, match="simulated terminal response interruption"):
            memory.step(**args)
    before = store.load_state(namespace)
    assert before["step_count"] == 1
    committed = store.record_by_admission_id(namespace=namespace, admission_id="recover-one")
    assert committed is not None
    restarted = make_authority(tmp_path, PostgresMemoryStore(DSN))
    result = restarted.step(**args)
    assert result["memory_update"]["idempotent"] is True
    assert result["memory_update"]["memory_id"] == committed["memory_id"]
    terminal = result["ledger_entry"]["authority_commit"]["terminal_readback"]
    assert terminal["new_state_digest"] == before["state_digest"]
    assert terminal["terminal_commit"] is True
    assert restarted.store.load_state(namespace)["step_count"] == 1
    assert restarted.store.load_state(namespace)["state_digest"] == before["state_digest"]


def test_native_trust_terminal_reconciliation(scope):
    memory, store, user, namespace = scope
    result = memory.step(prompt="fixture trust", response_text="fixture observation",
                         user_id=user, metadata={"admission_id":"trust-one"})
    mid = result["memory_update"]["memory_id"]
    before = store.load_state(namespace)
    promoted = memory.promote(memory_id=mid, reason="fixture external gate")
    terminal = promoted["authority_commit"]["terminal_readback"]
    assert terminal["operation"] == "memory.promote"
    assert terminal["memory_id"] == mid
    assert terminal["parent_state_digest"] == before["state_digest"]
    assert terminal["terminal_commit"] is True
    assert terminal["training_authority"] is False
    assert store.record(memory_id=mid)["trust_status"] == "promoted"
    assert store.load_state(namespace)["step_count"] == before["step_count"]
    assert store.load_state(namespace)["state_digest"] == terminal["new_state_digest"]
