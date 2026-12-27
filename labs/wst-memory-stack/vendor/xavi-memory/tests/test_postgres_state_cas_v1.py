# SPDX-License-Identifier: MIT
"""Storage finalization integration tests; disposable PostgreSQL only."""
import hashlib
import json
import os
import uuid
from concurrent.futures import ThreadPoolExecutor
from threading import Barrier

import pytest
from xavi_memory.storage import PostgresMemoryStore

DSN = os.environ.get("XAVI_DISPOSABLE_STATE_CAS_DSN")
pytestmark = pytest.mark.skipif(not DSN, reason="requires disposable PostgreSQL")
SCHEMA = "xavi-memory-state/v1"
DIM = 4


def digest(value):
    raw = json.dumps(value, sort_keys=True, separators=(",", ":"),
                     ensure_ascii=False).encode("utf-8")
    return "shake256-512:" + hashlib.shake_256(raw).hexdigest(64)


def genesis(namespace):
    return digest(dict(schema_version=SCHEMA, namespace=namespace, state_dim=DIM,
                       state_vector=[0.0]*DIM, step_count=0))


@pytest.fixture
def scope():
    return PostgresMemoryStore(DSN), "state-cas-" + uuid.uuid4().hex


def pending(store, ns, parent, name, *, step=1, operation="memory.step", details=None):
    state = digest([ns, parent, name])
    args = dict(namespace=ns, schema_version=SCHEMA, state_dim=DIM,
                state_vector=[0.1]*DIM, state_digest=state, checkpoint_digest="checkpoint",
                graph_root_digest="graph", step_count=step)
    cid = store.create_pending_commit(namespace=ns, schema_version=SCHEMA,
        operation=operation, parent_state_digest=parent, new_state_digest=state,
        checkpoint_digest="checkpoint", graph_root_digest="graph",
        authority_context={}, payload={"details": details or {}})
    return dict(args, commit_id=cid)


def record(name):
    return dict(modality="text", provenance={"admission_id": name})


def apply(store, args, name):
    return store.finalize_commit(**args, record=record(name))


def prepared(store, ns, parent, name, root, *, step=1, operation="memory.step", details=None):
    from xavi_memory.container_authority import ContainerWitnessAuthority
    authority = ContainerWitnessAuthority(root)
    ctx = authority.context(operation=operation, namespace=ns,
                            parent_state_digest=parent, details=details or {})
    state = digest([ns, parent, name])
    path = root / (name + ".json")
    path.write_text(json.dumps({"state_digest":state}))
    args = dict(namespace=ns, schema_version=SCHEMA, state_dim=DIM,
                state_vector=[0.1]*DIM, state_digest=state, checkpoint_digest="checkpoint",
                graph_root_digest="graph", step_count=step)
    cid = store.create_pending_commit(namespace=ns, schema_version=SCHEMA,
        operation=operation, parent_state_digest=parent, new_state_digest=state,
        checkpoint_digest="checkpoint", graph_root_digest="graph",
        authority_context=ctx, payload={"details":details or {}, "state_receipt":str(path)})
    receipt = authority.commit(authority_context=ctx,new_state_digest=state,state_path=str(path))
    return dict(args,commit_id=cid),receipt


def read_terminal(s,args,receipt):
    return s.terminal_witness_readback(commit_id=args["commit_id"],namespace=args["namespace"],
                                       new_state_digest=args["state_digest"],receipt=receipt)


def test_prepared_receipt_not_terminal_until_sql_commit(scope,tmp_path):
    s,n=scope
    a,r=prepared(s,n,genesis(n),"a",tmp_path)
    assert r["terminal_commit"] is False
    assert r["postgres_commit_verified"] is False
    assert s.bind_prepared_witness(commit_id=a["commit_id"],receipt=r)==r["commit_witness_id"]
    with pytest.raises(RuntimeError,match="committed_row_required"):
        read_terminal(s,a,r)
    apply(s,a,"a")
    t=read_terminal(s,a,r)
    assert t["terminal_commit"] is True and t["postgres_commit_verified"] is True
    assert t["training_authority"] is False and t["independent_custody_verified"] is False
    assert t["prepared_witness_ref"]==r["commit_witness_id"]
    assert read_terminal(s,a,r)==t
    with pytest.raises(RuntimeError,match="pending_required"):
        s.bind_prepared_witness(commit_id=a["commit_id"],receipt=r)


def test_cas_loser_prepared_receipt_never_terminal(scope,tmp_path):
    s,n=scope
    a,ar=prepared(s,n,genesis(n),"a",tmp_path)
    b,br=prepared(s,n,genesis(n),"b",tmp_path)
    for args,r in [(a,ar),(b,br)]:
        s.bind_prepared_witness(commit_id=args["commit_id"],receipt=r)
    apply(s,a,"a")
    with pytest.raises(RuntimeError,match="stale_predecessor"):
        apply(s,b,"b")
    s.mark_failed(b["commit_id"],"stale")
    with pytest.raises(RuntimeError,match="committed_row_required"):
        read_terminal(s,b,br)
    assert read_terminal(s,a,ar)["terminal_commit"] is True


def test_committed_unbound_receipt_rejected(scope,tmp_path):
    s,n=scope
    a,r=prepared(s,n,genesis(n),"a",tmp_path)
    apply(s,a,"a")
    with pytest.raises(RuntimeError,match="binding_mismatch"):
        read_terminal(s,a,r)


@pytest.mark.parametrize("field,value", [("new_state_digest","wrong"),
    ("terminal_commit",True),("commit_witness_id","wrong")])
def test_prepared_receipt_tampering(scope,tmp_path,field,value):
    s,n=scope
    a,r=prepared(s,n,genesis(n),"a",tmp_path)
    bad=dict(r,**{field:value})
    with pytest.raises(RuntimeError,match="prepared_witness"):
        s.bind_prepared_witness(commit_id=a["commit_id"],receipt=bad)
    s.bind_prepared_witness(commit_id=a["commit_id"],receipt=r)
    apply(s,a,"a")
    with pytest.raises(RuntimeError,match="prepared_witness"):
        read_terminal(s,a,bad)


def test_historical_terminal_receipt_after_successor(scope,tmp_path):
    s,n=scope
    a,r=prepared(s,n,genesis(n),"a",tmp_path)
    s.bind_prepared_witness(commit_id=a["commit_id"],receipt=r)
    apply(s,a,"a")
    t=read_terminal(s,a,r)
    b=pending(s,n,a["state_digest"],"b",step=2)
    apply(s,b,"b")
    assert read_terminal(s,a,r)==t
    with pytest.raises(RuntimeError,match="committed_row_required"):
        read_terminal(s,dict(a,namespace="wrong"),r)


def test_trust_terminal_readback(scope,tmp_path):
    s,n=scope
    a=pending(s,n,genesis(n),"a")
    mid=apply(s,a,"a")
    b,r=prepared(s,n,a["state_digest"],"b",tmp_path,operation="memory.promote",
                 details={"memory_id":mid,"trust_status":"promoted"})
    s.bind_prepared_witness(commit_id=b["commit_id"],receipt=r)
    s.finalize_trust_commit(**b,memory_id=mid,trust_status="promoted")
    t=read_terminal(s,b,r)
    assert t["operation"]=="memory.promote" and t["memory_id"]==mid


def test_recover_observation_after_terminal_readback_interruption(scope,tmp_path):
    s,n=scope
    a,r=prepared(s,n,genesis(n),"a",tmp_path)
    s.bind_prepared_witness(commit_id=a["commit_id"],receipt=r)
    mid=apply(s,a,"a")
    # Simulate a lost response after SQL commit; never replay the mutation.
    reopened=PostgresMemoryStore(DSN)
    recovered=reopened.recover_observation_witness(
        namespace=n,memory_id=mid,state_digest=a["state_digest"])
    assert recovered["prepared_witness"]==r
    assert recovered["terminal_readback"]==read_terminal(s,a,r)
    assert reopened.load_state(n)["step_count"]==1
    b=pending(s,n,a["state_digest"],"b",step=2)
    apply(s,b,"b")
    assert reopened.recover_observation_witness(
        namespace=n,memory_id=mid,state_digest=a["state_digest"])==recovered
    assert reopened.load_state(n)["step_count"]==2


def test_recover_legacy_observation_is_not_terminal_v2(scope):
    s,n=scope
    a=pending(s,n,genesis(n),"a")
    mid=apply(s,a,"a")
    assert s.recover_observation_witness(
        namespace=n,memory_id=mid,state_digest=a["state_digest"]) is None


@pytest.mark.parametrize("field",["namespace","memory_id","state_digest"])
def test_recover_observation_wrong_identity(scope,tmp_path,field):
    s,n=scope
    a,r=prepared(s,n,genesis(n),"a",tmp_path)
    s.bind_prepared_witness(commit_id=a["commit_id"],receipt=r)
    mid=apply(s,a,"a")
    args=dict(namespace=n,memory_id=mid,state_digest=a["state_digest"])
    args[field]=mid+1000 if field=="memory_id" else "wrong"
    with pytest.raises(RuntimeError,match="ambiguous_or_missing"):
        s.recover_observation_witness(**args)


def test_stale_parent_rolls_back_record(scope):
    s, n = scope
    a = pending(s,n,genesis(n),"a")
    b = pending(s,n,genesis(n),"b")
    apply(s,a,"a")
    with pytest.raises(RuntimeError,match="stale_predecessor"):
        apply(s,b,"b")
    assert s.load_state(n)["state_digest"] == a["state_digest"]
    assert s.record_by_admission_id(namespace=n,admission_id="b") is None
    c = pending(s,n,a["state_digest"],"c",step=2)
    apply(s,c,"c")
    assert s.load_state(n)["state_digest"] == c["state_digest"]


@pytest.mark.parametrize("existing", [False,True])
def test_concurrent_single_winner(scope,existing):
    s,n = scope
    parent, step = genesis(n), 1
    if existing:
        first = pending(s,n,parent,"first")
        apply(s,first,"first")
        parent,step = first["state_digest"],2
    candidates = [pending(s,n,parent,x,step=step) for x in ("a","b")]
    barrier = Barrier(2)
    def worker(pair):
        name,args = pair
        barrier.wait(timeout=10)
        try:
            apply(s,args,name)
            return name,True
        except RuntimeError as e:
            assert "stale_predecessor" in str(e)
            return name,False
    with ThreadPoolExecutor(max_workers=2) as pool:
        result = dict(pool.map(worker,zip(("a","b"),candidates)))
    assert list(result.values()).count(True)==1
    winner = "a" if result["a"] else "b"
    loser = "b" if winner=="a" else "a"
    assert s.load_state(n)["state_digest"]==candidates[("a","b").index(winner)]["state_digest"]
    assert s.record_by_admission_id(namespace=n,admission_id=loser) is None


def test_invalid_genesis(scope):
    s,n=scope
    a=pending(s,n,digest("wrong"),"a")
    with pytest.raises(RuntimeError,match="genesis_predecessor"):
        apply(s,a,"a")
    assert s.load_state(n) is None
    assert s.record_by_admission_id(namespace=n,admission_id="a") is None


@pytest.mark.parametrize("key,value",[("namespace","wrong"),("state_digest","wrong"),
                                       ("checkpoint_digest","wrong"),("graph_root_digest","wrong")])
def test_pending_identity_mismatch(scope,key,value):
    s,n=scope
    a=pending(s,n,genesis(n),"a")
    a[key]=value
    with pytest.raises(RuntimeError,match="pending_commit_mismatch"):
        apply(s,a,"a")
    assert s.load_state(n) is None
    assert s.load_state(a["namespace"]) is None
    assert s.record_by_admission_id(namespace=a["namespace"],admission_id="a") is None


def test_duplicate_pending_rejected(scope):
    s,n=scope
    a=pending(s,n,genesis(n),"a")
    apply(s,a,"a")
    with pytest.raises(RuntimeError,match="pending_commit_mismatch"):
        apply(s,a,"different")
    assert s.record_by_admission_id(namespace=n,admission_id="different") is None


def test_step_count_guard(scope):
    s,n=scope
    a=pending(s,n,genesis(n),"a")
    apply(s,a,"a")
    b=pending(s,n,a["state_digest"],"b",step=3)
    with pytest.raises(RuntimeError,match="step_count"):
        apply(s,b,"b")
    assert s.load_state(n)["step_count"]==1


def test_trust_transition_and_stale_rollback(scope):
    s,n=scope
    a=pending(s,n,genesis(n),"a")
    mid=apply(s,a,"a")
    b=pending(s,n,a["state_digest"],"b",operation="memory.promote",
              details={"memory_id":mid,"trust_status":"promoted"})
    c=pending(s,n,a["state_digest"],"c",operation="memory.reject",
              details={"memory_id":mid,"trust_status":"rejected"})
    s.finalize_trust_commit(**b,memory_id=mid,trust_status="promoted")
    with pytest.raises(RuntimeError,match="stale_predecessor"):
        s.finalize_trust_commit(**c,memory_id=mid,trust_status="rejected")
    assert s.record(memory_id=mid)["trust_status"]=="promoted"
    assert s.load_state(n)["state_digest"]==b["state_digest"]
    assert s.load_state(n)["step_count"]==1


def test_trust_pending_record_mismatch(scope):
    s,n=scope
    a=pending(s,n,genesis(n),"a")
    mid=apply(s,a,"a")
    b=pending(s,n,a["state_digest"],"b",operation="memory.promote",
              details={"memory_id":mid+1,"trust_status":"promoted"})
    with pytest.raises(RuntimeError,match="pending_trust_mismatch"):
        s.finalize_trust_commit(**b,memory_id=mid,trust_status="promoted")
    assert s.record(memory_id=mid)["trust_status"]=="candidate"
    assert s.load_state(n)["state_digest"]==a["state_digest"]
