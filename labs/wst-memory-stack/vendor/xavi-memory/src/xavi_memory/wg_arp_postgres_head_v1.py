# SPDX-License-Identifier: MIT
"""Transactional ARP head storage for a deployment-owned PostgreSQL connection.

No credentials, database provisioning, signer custody or production grant.
Callers must independently authenticate proposed pins and current policy.
Run initialize only as a separately authorized schema migration.
"""
from __future__ import annotations
import json
from . import wg_representation_contract_v1 as t
from .wg_arp_portfolio_head_v1 import verify_head,verify_transition
from .wg_arp_portfolio_v1 import _scope,RestoredPortfolio

DDL="""
CREATE TABLE IF NOT EXISTS xavi_arp_head_history_v1 (
 namespace TEXT NOT NULL, split TEXT NOT NULL,
 sequence BIGINT NOT NULL CHECK (sequence >= 1),
 head_ref TEXT NOT NULL, portfolio_ref TEXT NOT NULL,
 policy_ref TEXT NOT NULL, payload JSONB NOT NULL, receipts JSONB NOT NULL,
 PRIMARY KEY(namespace,split,sequence), UNIQUE(namespace,split,head_ref)
);
CREATE TABLE IF NOT EXISTS xavi_arp_current_head_v1 (
 namespace TEXT NOT NULL, split TEXT NOT NULL,
 sequence BIGINT NOT NULL CHECK (sequence >= 1),
 head_ref TEXT NOT NULL, portfolio_ref TEXT NOT NULL, policy_ref TEXT NOT NULL,
 PRIMARY KEY(namespace,split)
);
"""
class HeadConflict(ValueError):pass
def _require_idle(conn):
    # A nested psycopg transaction is only a savepoint. Never return a
    # successful authority update before the real outer commit.
    from psycopg.pq import TransactionStatus
    if conn.info.transaction_status!=TransactionStatus.IDLE:raise HeadConflict("top_level_transaction_required")
def initialize(conn):
    _require_idle(conn)
    with conn.transaction():
        with conn.cursor() as cur:cur.execute(DDL)
def _json(x):return t.canon(x).decode()
def _pack(receipts):
    return [dict(r,signature=r["signature"].hex()) for r in receipts]
def _unpack(rows):
    return [dict(r,signature=bytes.fromhex(r["signature"])) for r in rows]
def _row(row):
    if row is None:return None
    if isinstance(row,dict):return row["sequence"],row["head_ref"],row["portfolio_ref"],row["policy_ref"],row["payload"],row["receipts"]
    return tuple(row)
def _current(cur,scope,lock=False):
    if lock:
        # Lock the current pointer first; a fresh statement at READ COMMITTED
        # then sees the winning writer's committed history.
        cur.execute("SELECT sequence,head_ref,portfolio_ref,policy_ref FROM xavi_arp_current_head_v1 WHERE namespace=%s AND split=%s FOR UPDATE",(scope["namespace"],scope["split"]))
        pointer=cur.fetchone()
        if pointer is None:return None
        if isinstance(pointer,dict):pointer=tuple(pointer[k] for k in ("sequence","head_ref","portfolio_ref","policy_ref"))
        else:pointer=tuple(pointer)
        cur.execute("SELECT sequence,head_ref,portfolio_ref,policy_ref,payload,receipts FROM xavi_arp_head_history_v1 WHERE namespace=%s AND split=%s AND sequence=%s AND head_ref=%s AND portfolio_ref=%s AND policy_ref=%s",(scope["namespace"],scope["split"],*pointer))
        row=_row(cur.fetchone())
        if row is None:raise HeadConflict("current_history_missing")
        return row
    sql="""SELECT c.sequence,c.head_ref,c.portfolio_ref,c.policy_ref,h.payload,h.receipts
      FROM xavi_arp_current_head_v1 c
      JOIN xavi_arp_head_history_v1 h ON h.namespace=c.namespace AND h.split=c.split
      AND h.sequence=c.sequence AND h.head_ref=c.head_ref AND h.portfolio_ref=c.portfolio_ref AND h.policy_ref=c.policy_ref
      WHERE c.namespace=%s AND c.split=%s"""
    cur.execute(sql+(" FOR UPDATE OF c" if lock else ""),(scope["namespace"],scope["split"]))
    row=_row(cur.fetchone())
    if row is None:
        cur.execute("SELECT 1 FROM xavi_arp_current_head_v1 WHERE namespace=%s AND split=%s",(scope["namespace"],scope["split"]))
        if cur.fetchone() is not None:raise HeadConflict("current_history_missing")
        return None
    return row
def _verified(root,row,scope,*,external_head_ref,policy_ref,trust,revoked_refs):
    seq,href,pref,pol,head,receipts=row
    if (seq,href,pref,pol)!=(head["sequence"],head["head_ref"],head["portfolio_ref"],head["policy_ref"]):raise HeadConflict("stored_head_mismatch")
    m=verify_head(root,head,_unpack(receipts),**scope,external_head_ref=external_head_ref,external_policy_ref=policy_ref,trust=trust,revoked_refs=revoked_refs)
    return head,m

def advance(conn,root,head,receipts,*,namespace,split,expected_previous_ref,authorized_candidate_ref,policy_ref,trust,revoked_refs,byte_budget):
    _require_idle(conn)
    scope=_scope(namespace,split)
    # Verify the entire candidate and reconstruct its vectors before any SQL mutation.
    m=verify_head(root,head,receipts,**scope,external_head_ref=authorized_candidate_ref,external_policy_ref=policy_ref,trust=trust,revoked_refs=revoked_refs)
    RestoredPortfolio(root,**scope,external_portfolio_ref=m["portfolio_ref"],byte_budget=byte_budget)
    n=scope["namespace"];s=scope["split"];seq=head["sequence"];href=head["head_ref"];pref=head["portfolio_ref"]
    if expected_previous_ref is not None and not t.ref_ok(expected_previous_ref):raise ValueError("previous_ref")
    with conn.transaction():
        with conn.cursor() as cur:
            old=_current(cur,scope,lock=True)
            if old is None:
                if expected_previous_ref is not None or seq!=1 or head["predecessor_head_ref"] is not None or m["predecessor_ref"] is not None:raise HeadConflict("genesis_conflict")
                cur.execute("""INSERT INTO xavi_arp_current_head_v1(namespace,split,sequence,head_ref,portfolio_ref,policy_ref)
                    VALUES(%s,%s,%s,%s,%s,%s) ON CONFLICT(namespace,split) DO NOTHING""",(n,s,seq,href,pref,policy_ref))
            else:
                if old[1]==href:
                    _verified(root,old,scope,external_head_ref=href,policy_ref=policy_ref,trust=trust,revoked_refs=revoked_refs)
                    return dict(head_ref=href,sequence=seq,replayed=True,production_authority=False)
                if expected_previous_ref!=old[1]:raise HeadConflict("stale_predecessor")
                prev,pm=_verified(root,old,scope,external_head_ref=expected_previous_ref,policy_ref=policy_ref,trust=trust,revoked_refs=revoked_refs)
                verify_transition(prev,head,previous_manifest=pm,current_manifest=m,externally_authenticated_previous_ref=expected_previous_ref)
                cur.execute("""UPDATE xavi_arp_current_head_v1 SET sequence=%s,head_ref=%s,portfolio_ref=%s,policy_ref=%s
                    WHERE namespace=%s AND split=%s AND head_ref=%s AND sequence=%s AND policy_ref=%s""",(seq,href,pref,policy_ref,n,s,expected_previous_ref,prev["sequence"],policy_ref))
            if cur.rowcount!=1:raise HeadConflict("compare_and_swap_lost")
            cur.execute("""INSERT INTO xavi_arp_head_history_v1(namespace,split,sequence,head_ref,portfolio_ref,policy_ref,payload,receipts)
                VALUES(%s,%s,%s,%s,%s,%s,%s::jsonb,%s::jsonb)""",(n,s,seq,href,pref,policy_ref,_json(head),_json(_pack(receipts))))
    return dict(head_ref=href,sequence=seq,replayed=False,production_authority=False)

def read_current(conn,root,*,namespace,split,external_head_ref,policy_ref,trust,revoked_refs):
    _require_idle(conn)
    scope=_scope(namespace,split)
    with conn.transaction():
        with conn.cursor() as cur:
            row=_current(cur,scope)
            if row is None or row[1]!=external_head_ref:raise HeadConflict("external_current_head_mismatch")
            h,m=_verified(root,row,scope,external_head_ref=external_head_ref,policy_ref=policy_ref,trust=trust,revoked_refs=revoked_refs)
            return h,m
