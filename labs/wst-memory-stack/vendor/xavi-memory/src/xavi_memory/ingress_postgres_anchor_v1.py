# SPDX-License-Identifier: MIT OR Apache-2.0
"""Deployment-owned PostgreSQL checkpoint anchor candidate, not an execution gate."""
from . import wg_representation_contract_v1 as t
from .ingress_release_bridge_v1 import verify_plan_custody
from .wg_arp_postgres_head_v1 import _require_idle
DDL="""
CREATE TABLE IF NOT EXISTS xavi_ingress_anchor_v1 (
 ledger_ref TEXT PRIMARY KEY, checkpoint_ref TEXT NOT NULL,
 sequence BIGINT NOT NULL CHECK (sequence >= 0));
CREATE TABLE IF NOT EXISTS xavi_ingress_anchor_history_v1 (
 ledger_ref TEXT NOT NULL REFERENCES xavi_ingress_anchor_v1(ledger_ref),
 sequence BIGINT NOT NULL CHECK (sequence > 0),
 predecessor_ref TEXT NOT NULL, successor_ref TEXT NOT NULL,
 challenge_ref TEXT NOT NULL, receipt_ref TEXT NOT NULL, payload JSONB NOT NULL,
 PRIMARY KEY(ledger_ref,sequence), UNIQUE(ledger_ref,challenge_ref),
 UNIQUE(ledger_ref,successor_ref), UNIQUE(ledger_ref,receipt_ref));
"""
def initialize(conn):
    _require_idle(conn)
    with conn.transaction():
        conn.execute(DDL)
def enroll(conn,*,ledger_ref,genesis_ref,authorize_genesis):
    _require_idle(conn)
    if not all(t.ref_ok(v) for v in (ledger_ref,genesis_ref)):raise ValueError("anchor_reference")
    with conn.transaction():
        if not callable(authorize_genesis) or authorize_genesis(ledger_ref,genesis_ref) is not True:raise ValueError("genesis_authority")
        r=conn.execute("INSERT INTO xavi_ingress_anchor_v1 VALUES (%s,%s,0) ON CONFLICT DO NOTHING RETURNING ledger_ref",(ledger_ref,genesis_ref)).fetchone()
        if r is None:raise ValueError("ledger_exists")
def read_head(conn,ledger_ref):
    _require_idle(conn)
    with conn.transaction():
        row=conn.execute("SELECT checkpoint_ref,sequence FROM xavi_ingress_anchor_v1 WHERE ledger_ref=%s",(ledger_ref,)).fetchone()
        if row is None:raise ValueError("unknown_ledger")
        return {"ledger_ref":ledger_ref,"checkpoint_ref":row[0],"sequence":row[1]}
def commit_checkpoint(conn,local_conn,plan,result,outcome,proposal,signatures,*,expected,request_nonce_ref,authenticate_plan,ledger_ref,external_predecessor_ref,external_policy_ref,keys,revoked_refs,clock,recheck_current,max_records=4096):
    _require_idle(conn)
    with conn.transaction():
        row=conn.execute("SELECT checkpoint_ref,sequence FROM xavi_ingress_anchor_v1 WHERE ledger_ref=%s FOR UPDATE",(ledger_ref,)).fetchone()
        if row is None or row[0]!=external_predecessor_ref:raise ValueError("anchor_predecessor_conflict")
        checked=verify_plan_custody(local_conn,plan,result,outcome,proposal,signatures,expected=expected,request_nonce_ref=request_nonce_ref,authenticate_plan=authenticate_plan,ledger_ref=ledger_ref,external_predecessor_ref=external_predecessor_ref,external_policy_ref=external_policy_ref,keys=keys,revoked_refs=revoked_refs,max_records=max_records)
        if proposal["sequence"]!=row[1]+1 or checked["successor_checkpoint_ref"]==row[0]:raise ValueError("anchor_sequence")
        expires=outcome["receipt"]["expires_at"]
        now=clock()
        if type(now) is not int or not outcome["receipt"]["consumed_at"]<=now<expires:raise ValueError("anchor_expired")
        if not callable(recheck_current) or recheck_current(conn,expected,checked) is not True:raise ValueError("anchor_current_authority")
        body={"schema":"xavi-wg/ingress-anchor-commit/v1","ledger_ref":ledger_ref,"sequence":row[1]+1,"predecessor_ref":row[0],"successor_ref":checked["successor_checkpoint_ref"],"challenge_ref":checked["challenge_ref"],"plan_ref":checked["plan_ref"],"custody_candidate_ref":checked["candidate_ref"],"consumption_ref":checked["consumption_ref"],"committed_at":now,"postgres_anchor_committed":True,"distributed_acl_atomicity_verified":False,"release_authorized_here":False,"production_authority":False}
        receipt=dict(body,receipt_ref=t.commit("INGRESS-ANCHOR-COMMIT",t.canon(body)))
        from psycopg.types.json import Jsonb
        conn.execute("INSERT INTO xavi_ingress_anchor_history_v1 VALUES (%s,%s,%s,%s,%s,%s,%s)",(ledger_ref,body["sequence"],row[0],body["successor_ref"],body["challenge_ref"],receipt["receipt_ref"],Jsonb(receipt)))
        updated=conn.execute("UPDATE xavi_ingress_anchor_v1 SET checkpoint_ref=%s,sequence=%s WHERE ledger_ref=%s AND checkpoint_ref=%s AND sequence=%s",(body["successor_ref"],body["sequence"],ledger_ref,row[0],row[1]))
        if updated.rowcount!=1:raise ValueError("anchor_cas_failed")
        final=clock()
        if type(final) is not int or not now<=final<expires:raise ValueError("anchor_expired_before_commit")
    return receipt
def read_commit(conn,*,ledger_ref,sequence,expected_receipt_ref):
    _require_idle(conn)
    with conn.transaction():
        row=conn.execute("SELECT receipt_ref,payload FROM xavi_ingress_anchor_history_v1 WHERE ledger_ref=%s AND sequence=%s",(ledger_ref,sequence)).fetchone()
        if row is None or row[0]!=expected_receipt_ref:raise ValueError("anchor_receipt_missing")
        p=row[1]
        if p.get("receipt_ref")!=row[0] or t.commit("INGRESS-ANCHOR-COMMIT",t.canon({k:v for k,v in p.items() if k!="receipt_ref"}))!=row[0] or p.get("ledger_ref")!=ledger_ref or p.get("sequence")!=sequence:raise ValueError("anchor_receipt_integrity")
        return p
