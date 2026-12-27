# SPDX-License-Identifier: MIT
"""Local single-use release challenge consumption candidate.

Caller supplies authenticated context to the detached verifier. This SQLite
fixture demonstrates transaction semantics, not a distributed ACL fence.
A committed record is never a reusable release grant. Restored older database
files require an independent continuity anchor, outside this module.
"""
import sqlite3,json
from . import wg_representation_contract_v1 as t
from .wg_arp_release_epoch_v1 import verify
TABLE="wg_arp_release_consumption_v1"
def _ready(conn):
    if not isinstance(conn,sqlite3.Connection) or conn.in_transaction:raise ValueError("top_level_transaction_required")
    if conn.execute("PRAGMA synchronous").fetchone()[0]<2 or conn.execute("PRAGMA journal_mode").fetchone()[0].lower() not in ("wal","delete","truncate","persist"):raise ValueError("durable_database_required")
def initialize(conn):
    _ready(conn)
    conn.execute("BEGIN IMMEDIATE")
    try:
        conn.execute("CREATE TABLE IF NOT EXISTS "+TABLE+" (challenge_ref TEXT PRIMARY KEY NOT NULL, consumption_ref TEXT NOT NULL UNIQUE, payload TEXT NOT NULL)")
        conn.commit()
    except BaseException:
        conn.rollback();raise
def _consume_locked(conn,result,envelope,*,expected,public_key,external_key_ref,revoked_refs,clock):
    # Internal helper; caller owns BEGIN IMMEDIATE and the outer commit.
    if not conn.in_transaction:raise ValueError("transaction_required")
    checked=verify(result,envelope,expected=expected,public_key=public_key,external_key_ref=external_key_ref,revoked_refs=revoked_refs,clock=clock)
    challenge=checked["challenge_ref"]
    if conn.execute("SELECT 1 FROM "+TABLE+" WHERE challenge_ref=?",(challenge,)).fetchone() is not None:raise ValueError("challenge_already_consumed")
    now=clock()
    if type(now) is not int or not envelope["payload"]["issued_at"]<=now<checked["expires_at"]:raise ValueError("release_expired_before_commit")
    body=dict(schema="xavi-wg/arp-release-consumption/v1",challenge_ref=challenge,verification_ref=checked["verification_ref"],search_ref=checked["search_ref"],head_ref=checked["head_ref"],acl_epoch_ref=checked["acl_epoch_ref"],revocation_ref=checked["revocation_ref"],consumed_at=now,expires_at=checked["expires_at"],local_challenge_consumed=True,external_pins_authenticated_here=False,atomic_acl_epoch_verified=False,release_authorized_here=False,production_authority=False)
    ref=t.commit("RELEASE-CONSUMPTION",t.canon(body))
    conn.execute("INSERT INTO "+TABLE+" (challenge_ref,consumption_ref,payload) VALUES (?,?,?)",(challenge,ref,t.canon(body).decode()))
    return dict(body,consumption_ref=ref)
def _check_commit_time(receipt,clock):
    final=clock()
    if type(final) is not int or not receipt["consumed_at"]<=final<receipt["expires_at"]:raise ValueError("release_expired_before_commit")
def consume(conn,result,envelope,*,expected,public_key,external_key_ref,revoked_refs,clock):
    """Local fixture only, without independent checkpoint enforcement."""
    _ready(conn)
    conn.execute("BEGIN IMMEDIATE")
    try:
        receipt=_consume_locked(conn,result,envelope,expected=expected,public_key=public_key,external_key_ref=external_key_ref,revoked_refs=revoked_refs,clock=clock)
        _check_commit_time(receipt,clock)
        conn.commit()
    except BaseException:
        conn.rollback();raise
    return receipt
def read_consumed(conn,challenge_ref,*,external_consumption_ref):
    _ready(conn)
    if not t.ref_ok(challenge_ref) or not t.ref_ok(external_consumption_ref):raise ValueError("consumption_pin")
    row=conn.execute("SELECT consumption_ref,payload FROM "+TABLE+" WHERE challenge_ref=?",(challenge_ref,)).fetchone()
    if row is None:raise ValueError("consumption_missing")
    ref,raw=row;body=json.loads(raw)
    if ref!=external_consumption_ref or body.get("challenge_ref")!=challenge_ref or body.get("schema")!="xavi-wg/arp-release-consumption/v1" or body.get("local_challenge_consumed") is not True or any(body.get(k) is not False for k in ("external_pins_authenticated_here","atomic_acl_epoch_verified","release_authorized_here","production_authority")) or t.commit("RELEASE-CONSUMPTION",t.canon(body))!=ref:raise ValueError("consumption_integrity")
    return dict(body,consumption_ref=ref)
