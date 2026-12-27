# SPDX-License-Identifier: MIT
"""Memory adapter for detached dual-role custody evidence; no custodian writes."""
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
from cryptography.exceptions import InvalidSignature
from . import wg_representation_contract_v1 as t
from .wg_arp_release_checkpoint_v1 import _snapshot_locked
from .wg_arp_release_consumption_v1 import _ready

ROLES=("source_custody","independent_custody")
FLAGS=("external_pin_authenticated_here","external_successor_committed","atomic_acl_epoch_verified","release_authorized_here","production_authority")
FIELDS={"schema","ledger_ref","predecessor_checkpoint_ref","successor_checkpoint_ref","consumption_ref","local_checkpoint_and_consumption_atomic",*FLAGS}
def policy(keys):
    if type(keys) is not dict or set(keys)!=set(ROLES) or any(type(k) is not bytes or len(k)!=32 for k in keys.values()) or keys[ROLES[0]]==keys[ROLES[1]]:raise ValueError("distinct_custody_keys")
    refs={r:t.commit("RELEASE-CUSTODY-KEY",keys[r]) for r in ROLES}
    return t.commit("RELEASE-CUSTODY-POLICY",t.canon(refs)),refs
def _checkpoint(ledger,entries):
    b=dict(schema="xavi-wg/arp-release-checkpoint/v1",ledger_ref=ledger,record_count=len(entries),entries_ref=t.commit("RELEASE-CHECKPOINT-ENTRIES",t.canon(entries)),production_authority=False)
    return dict(b,checkpoint_ref=t.commit("RELEASE-CHECKPOINT",t.canon(b)))
def propose(conn,outcome,*,ledger_ref,external_predecessor_ref,policy_ref,max_records=4096):
    if not all(t.ref_ok(x) for x in (ledger_ref,external_predecessor_ref,policy_ref)):raise ValueError("external_context")
    if type(outcome) is not dict or set(outcome)!=FIELDS|{"transition_ref","receipt","successor"}:raise ValueError("transition_shape")
    b={k:outcome[k] for k in FIELDS}
    if b["schema"]!="xavi-wg/arp-guarded-consumption/v1" or b["ledger_ref"]!=ledger_ref or b["predecessor_checkpoint_ref"]!=external_predecessor_ref or b["local_checkpoint_and_consumption_atomic"] is not True or any(b[k] is not False for k in FLAGS) or t.commit("RELEASE-GUARDED-CONSUMPTION",t.canon(b))!=outcome["transition_ref"]:raise ValueError("transition_integrity")
    receipt=outcome["receipt"]
    if type(receipt) is not dict or receipt.get("consumption_ref")!=b["consumption_ref"] or t.commit("RELEASE-CONSUMPTION",t.canon({k:v for k,v in receipt.items() if k!="consumption_ref"}))!=b["consumption_ref"]:raise ValueError("receipt_integrity")
    _ready(conn);conn.execute("BEGIN")
    try:
        current,entries=_snapshot_locked(conn,ledger_ref=ledger_ref,max_records=max_records,with_entries=True)
        if current!=outcome["successor"] or current["checkpoint_ref"]!=b["successor_checkpoint_ref"]:raise ValueError("successor_changed")
        entry=[receipt["challenge_ref"],b["consumption_ref"]]
        if entries.count(entry)!=1:raise ValueError("receipt_missing")
        prior=[e for e in entries if e!=entry]
        if _checkpoint(ledger_ref,prior)["checkpoint_ref"]!=external_predecessor_ref:raise ValueError("predecessor_mismatch")
        conn.commit()
    except BaseException:
        conn.rollback();raise
    p=dict(schema="xavi-wg/arp-release-custody-proposal/v1",ledger_ref=ledger_ref,policy_ref=policy_ref,transition_ref=outcome["transition_ref"],predecessor_checkpoint_ref=external_predecessor_ref,successor_checkpoint_ref=current["checkpoint_ref"],consumption_ref=b["consumption_ref"],sequence=current["record_count"],production_authority=False)
    return dict(p,proposal_ref=t.commit("RELEASE-CUSTODY-PROPOSAL",t.canon(p)))
def signing_bytes(proposal,role,key_ref):
    if role not in ROLES or not t.ref_ok(key_ref):raise ValueError("custody_role")
    return bytes.fromhex(t.commit("RELEASE-CUSTODY-SIGNATURE",t.canon(dict(proposal_ref=proposal["proposal_ref"],role=role,key_ref=key_ref))).split(":")[1])
def verify(conn,outcome,proposal,signatures,*,ledger_ref,external_predecessor_ref,external_policy_ref,keys,revoked_refs,max_records=4096):
    p,refs=policy(keys)
    if p!=external_policy_ref or not isinstance(revoked_refs,(set,frozenset)):raise ValueError("custody_policy")
    current=propose(conn,outcome,ledger_ref=ledger_ref,external_predecessor_ref=external_predecessor_ref,policy_ref=p,max_records=max_records)
    if current!=proposal:raise ValueError("custody_proposal_changed")
    if (set(refs.values())|{p,ledger_ref,external_predecessor_ref,current["proposal_ref"],current["successor_checkpoint_ref"],current["consumption_ref"],current["transition_ref"]}) & revoked_refs:raise ValueError("custody_revoked")
    if type(signatures) is not dict or set(signatures)!=set(ROLES):raise ValueError("custody_signatures")
    for role in ROLES:
        s=signatures[role]
        if type(s) is not bytes or len(s)!=64:raise ValueError("custody_signature_shape")
        try:Ed25519PublicKey.from_public_bytes(keys[role]).verify(s,signing_bytes(current,role,refs[role]))
        except InvalidSignature:raise ValueError("custody_signature") from None
    if propose(conn,outcome,ledger_ref=ledger_ref,external_predecessor_ref=external_predecessor_ref,policy_ref=p,max_records=max_records)!=current:raise ValueError("custody_source_changed")
    body=dict(schema="xavi-wg/arp-release-custody-verification/v1",proposal_ref=current["proposal_ref"],policy_ref=p,source_readback_verified=True,dual_signatures_verified=True,external_pins_authenticated_here=False,custodian_cas_committed=False,external_anchor_updated=False,release_authorized_here=False,production_authority=False)
    return dict(body,verification_ref=t.commit("RELEASE-CUSTODY-VERIFICATION",t.canon(body)))
