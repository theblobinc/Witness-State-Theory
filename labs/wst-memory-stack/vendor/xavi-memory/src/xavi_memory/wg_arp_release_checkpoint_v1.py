# SPDX-License-Identifier: MIT
"""Candidate checkpoint and local guarded consumption of release ledger.

External current pins must be authenticated by the deployment. The guarded
transaction does not serialize an external custodian or authorize release.
"""
import json
from . import wg_representation_contract_v1 as t
from .wg_arp_release_consumption_v1 import TABLE,_ready,_consume_locked,_check_commit_time

def _snapshot_locked(conn,*,ledger_ref,max_records=4096,with_entries=False):
    if not conn.in_transaction:raise ValueError("transaction_required")
    if not t.ref_ok(ledger_ref) or type(max_records) is not int or not 1<=max_records<=65536:raise ValueError("checkpoint_scope")
    rows=conn.execute("SELECT challenge_ref,consumption_ref,payload FROM "+TABLE+" ORDER BY challenge_ref LIMIT ?",(max_records+1,)).fetchall()
    if len(rows)>max_records:raise ValueError("checkpoint_budget")
    entries=[]
    for challenge,ref,raw in rows:
        if not t.ref_ok(challenge) or not t.ref_ok(ref) or not isinstance(raw,str) or len(raw)>16384:raise ValueError("checkpoint_record")
        body=json.loads(raw)
        if not isinstance(body,dict) or body.get("schema")!="xavi-wg/arp-release-consumption/v1" or body.get("challenge_ref")!=challenge or body.get("local_challenge_consumed") is not True or any(body.get(k) is not False for k in ("external_pins_authenticated_here","atomic_acl_epoch_verified","release_authorized_here","production_authority")) or t.commit("RELEASE-CONSUMPTION",t.canon(body))!=ref:raise ValueError("consumption_integrity")
        entries.append([challenge,ref])
    body=dict(schema="xavi-wg/arp-release-checkpoint/v1",ledger_ref=ledger_ref,record_count=len(entries),entries_ref=t.commit("RELEASE-CHECKPOINT-ENTRIES",t.canon(entries)),production_authority=False)
    result=dict(body,checkpoint_ref=t.commit("RELEASE-CHECKPOINT",t.canon(body)))
    return (result,entries) if with_entries else result

def snapshot(conn,*,ledger_ref,max_records=4096):
    _ready(conn)
    conn.execute("BEGIN")
    try:
        result=_snapshot_locked(conn,ledger_ref=ledger_ref,max_records=max_records)
        conn.commit()
        return result
    except BaseException:
        conn.rollback();raise

def verify_checkpoint(conn,*,ledger_ref,external_checkpoint_ref,max_records=4096):
    if not t.ref_ok(external_checkpoint_ref):raise ValueError("external_checkpoint_required")
    result=snapshot(conn,ledger_ref=ledger_ref,max_records=max_records)
    if result["checkpoint_ref"]!=external_checkpoint_ref:raise ValueError("checkpoint_mismatch")
    return dict(result,checkpoint_matches_external_pin=True,external_pin_authenticated_here=False,atomic_future_consumption_verified=False,release_authorized_here=False)

def consume_with_checkpoint(conn,result,envelope,*,ledger_ref,external_checkpoint_ref,expected,public_key,external_key_ref,revoked_refs,clock,max_records=4096):
    """Check exact predecessor and append under one local writer lock."""
    if not t.ref_ok(external_checkpoint_ref):raise ValueError("external_checkpoint_required")
    _ready(conn)
    conn.execute("BEGIN IMMEDIATE")
    try:
        before,prior_entries=_snapshot_locked(conn,ledger_ref=ledger_ref,max_records=max_records,with_entries=True)
        if before["checkpoint_ref"]!=external_checkpoint_ref:raise ValueError("checkpoint_mismatch")
        receipt=_consume_locked(conn,result,envelope,expected=expected,public_key=public_key,external_key_ref=external_key_ref,revoked_refs=revoked_refs,clock=clock)
        after,next_entries=_snapshot_locked(conn,ledger_ref=ledger_ref,max_records=max_records,with_entries=True)
        if after["record_count"]!=before["record_count"]+1:raise ValueError("checkpoint_count")
        # Count alone cannot detect replacement of a prior receipt by a trigger.
        expected_entries=sorted(prior_entries+[[receipt["challenge_ref"],receipt["consumption_ref"]]])
        if next_entries!=expected_entries:raise ValueError("checkpoint_not_append_only")
        body=dict(schema="xavi-wg/arp-guarded-consumption/v1",ledger_ref=ledger_ref,predecessor_checkpoint_ref=before["checkpoint_ref"],successor_checkpoint_ref=after["checkpoint_ref"],consumption_ref=receipt["consumption_ref"],local_checkpoint_and_consumption_atomic=True,external_pin_authenticated_here=False,external_successor_committed=False,atomic_acl_epoch_verified=False,release_authorized_here=False,production_authority=False)
        outcome=dict(body,transition_ref=t.commit("RELEASE-GUARDED-CONSUMPTION",t.canon(body)),receipt=receipt,successor=after)
        _check_commit_time(receipt,clock)
        conn.commit()
    except BaseException:
        conn.rollback();raise
    return outcome
