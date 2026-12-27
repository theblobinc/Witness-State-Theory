import json
import math
from copy import deepcopy
from pathlib import Path

import pytest

from xavi_memory.memory_core import (
    RUNTIME_STATE_DIGEST_SCHEME,
    RUNTIME_STATE_MIGRATION_SCHEMA,
    XaviMemoryAuthority,
    _storage_stable_json,
    shake_ref,
)
from test_memory_core import FakeStore, FakeVector


def test_storage_stable_json_normalizes_signed_zero_and_rejects_nonfinite():
    raw={"a":-0.0,"b":[0.0,{"c":-0.0}]}
    stable=_storage_stable_json(raw)
    assert math.copysign(1.0,stable["a"]) == 1.0
    assert math.copysign(1.0,stable["b"][1]["c"]) == 1.0
    assert _storage_stable_json(stable)==stable
    with pytest.raises(ValueError): _storage_stable_json({"x":float("nan")})
    with pytest.raises(ValueError): _storage_stable_json({"x":float("inf")})


def test_new_runtime_records_use_jsonb_stable_digest_scheme(tmp_path: Path):
    store=FakeStore(); vector=FakeVector()
    memory=XaviMemoryAuthority(data_dir=tmp_path,state_dim=256,postgres_store=store,vector_store=vector)
    memory.set_authority_context_provider(lambda **kw:{"epoch":1,"parent_state_digest":kw["parent_state_digest"],"namespace":kw["namespace"],"global_commit_sequence":1,"lease_witness_digest":"l","precommit_witness_id":"w","precommit_payload_digest":"p"})
    memory.set_authority_commit_callback(lambda **kw:{"advanced":True,"parent_state_digest":kw["new_state_digest"]})
    out=memory.step(prompt="stable",response_text="runtime",input_vector=[0.0]*256,modality="synthetic")
    row=store.record(memory_id=out["memory_update"]["memory_id"])
    content=row["content"]
    assert content["runtime_state_digest_scheme"]==RUNTIME_STATE_DIGEST_SCHEME
    assert content["runtime_state_digest"]==shake_ref(_storage_stable_json(content["runtime_state"]))


def _flip_first_positive_zero(value):
    if isinstance(value,dict):
        for key in value:
            changed,new=_flip_first_positive_zero(value[key])
            if changed:
                value[key]=new; return True,value
    elif isinstance(value,list):
        for i,item in enumerate(value):
            changed,new=_flip_first_positive_zero(item)
            if changed:
                value[i]=new; return True,value
    elif isinstance(value,float) and value==0.0 and math.copysign(1.0,value)>0:
        return True,-0.0
    return False,value


def test_legacy_jsonb_signed_zero_requires_bound_migration_receipt(tmp_path: Path):
    store=FakeStore(); vector=FakeVector()
    memory=XaviMemoryAuthority(data_dir=tmp_path,state_dim=256,postgres_store=store,vector_store=vector)
    memory.set_authority_context_provider(lambda **kw:{"epoch":1,"parent_state_digest":kw["parent_state_digest"],"namespace":kw["namespace"],"global_commit_sequence":1,"lease_witness_digest":"l","precommit_witness_id":"w","precommit_payload_digest":"p"})
    memory.set_authority_commit_callback(lambda **kw:{"advanced":True,"parent_state_digest":kw["new_state_digest"]})
    out=memory.step(prompt="legacy",response_text="signed zero",input_vector=[0.0]*256,modality="synthetic")
    mid=out["memory_update"]["memory_id"]
    row=store.record(memory_id=mid)
    persisted=_storage_stable_json(row["content"]["runtime_state"])
    legacy=deepcopy(persisted)
    changed,legacy=_flip_first_positive_zero(legacy)
    assert changed
    assert shake_ref(legacy) != shake_ref(persisted)
    old_digest=shake_ref(legacy); storage_digest=shake_ref(persisted)
    assert old_digest != storage_digest
    row["content"].pop("runtime_state_digest_scheme",None)
    row["content"]["runtime_state"]=persisted
    row["content"]["runtime_state_digest"]=old_digest
    with pytest.raises(RuntimeError,match="runtime state digest mismatch"):
        XaviMemoryAuthority(data_dir=tmp_path,state_dim=256,postgres_store=store,vector_store=vector)
    receipt={
        "schema_version":RUNTIME_STATE_MIGRATION_SCHEMA,
        "namespace":row["namespace"],
        "memory_id":mid,
        "state_digest":row["state_digest"],
        "checkpoint_digest":row["checkpoint_digest"],
        "legacy_runtime_state_digest":old_digest,
        "storage_runtime_state_digest":storage_digest,
        "runtime_state_digest_scheme":RUNTIME_STATE_DIGEST_SCHEME,
        "normalization":"jsonb-signed-zero/v1",
        "proof_kind":"deterministic-pre-jsonb-reconstruction",
    }
    receipt["receipt_digest"]=shake_ref(receipt)
    root=tmp_path/"runtime-state-migrations"; root.mkdir()
    (root/f"{mid}.json").write_text(json.dumps(receipt,sort_keys=True),encoding="utf-8")
    restarted=XaviMemoryAuthority(data_dir=tmp_path,state_dim=256,postgres_store=store,vector_store=vector)
    assert restarted.core.runtime_state_digest()==storage_digest
