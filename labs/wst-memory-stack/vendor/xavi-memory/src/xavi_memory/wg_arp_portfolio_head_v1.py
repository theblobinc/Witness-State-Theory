# SPDX-License-Identifier: MIT
"""Detached, dual-signed ARP portfolio head and continuity verification.
The caller must authenticate the current head and trust policy independently.
This module cannot establish global freshness or durable CAS on its own.
"""
from __future__ import annotations
import json
from pathlib import Path
from .wg_faiss_v1 import ROLES,trust_policy_ref
from . import wg_representation_contract_v1 as t
from .wg_arp_portfolio_v1 import _scope,_path,SCHEMA
from .wg_faiss_content_store_v1 import _read,_private_dir

HEAD_SCHEMA="xavi-wg/arp-portfolio-head/v1"
def manifest(root,ref,*,namespace,split):
    root=Path(root);_private_dir(root)
    m=json.loads(_read(_path(root,ref)))
    b={k:v for k,v in m.items() if k!="portfolio_ref"}
    if m.get("schema")!=SCHEMA or m.get("scope")!=_scope(namespace,split) or m.get("portfolio_ref")!=ref or t.commit("PORTFOLIO",t.canon(b))!=ref or m.get("production_authority") is not False:raise ValueError("portfolio_integrity")
    return m
def propose(m,*,policy_ref,previous=None):
    if not t.ref_ok(policy_ref) or not t.ref_ok(m["portfolio_ref"]):raise ValueError("head_ref")
    scope=_scope(**m["scope"]);seq=m["sequence"]
    if type(seq) is not int or not 1<=seq<=2**53-1:raise ValueError("sequence")
    if previous is None:
        if seq!=1 or m["predecessor_ref"] is not None:raise ValueError("genesis")
        pred=None
    else:
        _validate(previous)
        if previous["scope"]!=scope or previous["policy_ref"]!=policy_ref:raise ValueError("scope_or_policy_rotation")
        if seq!=previous["sequence"]+1 or m["predecessor_ref"]!=previous["portfolio_ref"]:raise ValueError("rollback_fork_or_gap")
        pred=previous["head_ref"]
    body=dict(schema=HEAD_SCHEMA,scope=scope,sequence=seq,portfolio_ref=m["portfolio_ref"],predecessor_head_ref=pred,policy_ref=policy_ref)
    return dict(body,head_ref=t.commit("PORTFOLIO-HEAD",t.canon(body)))
def _validate(h):
    if not isinstance(h,dict) or set(h)!={"schema","scope","sequence","portfolio_ref","predecessor_head_ref","policy_ref","head_ref"} or h["schema"]!=HEAD_SCHEMA:raise ValueError("head_shape")
    if h["scope"]!=_scope(**h["scope"]) or not all(t.ref_ok(h[k]) for k in ("head_ref","portfolio_ref","policy_ref")):raise ValueError("head_scope")
    n=h["sequence"]
    if type(n) is not int or not 1<=n<=2**53-1 or (n==1 and h["predecessor_head_ref"] is not None) or (n>1 and not t.ref_ok(h["predecessor_head_ref"])):raise ValueError("head_sequence")
    if t.commit("PORTFOLIO-HEAD",t.canon({k:v for k,v in h.items() if k!="head_ref"}))!=h["head_ref"]:raise ValueError("head_integrity")
def signing_bytes(head_ref,role,key_id):
    if not t.ref_ok(head_ref) or role not in ROLES or not isinstance(key_id,str) or not 1<=len(key_id)<=512:raise ValueError("signing_scope")
    return bytes.fromhex(t.commit("PORTFOLIO-HEAD-SIGNATURE",t.canon(dict(head_ref=head_ref,role=role,key_id=key_id))).split(":")[1])
def verify_head(root,head,receipts,*,namespace,split,external_head_ref,external_policy_ref,trust,revoked_refs):
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
    from cryptography.exceptions import InvalidSignature
    _validate(head)
    if head["scope"]!=_scope(namespace,split) or head["head_ref"]!=external_head_ref or head["policy_ref"]!=external_policy_ref or trust_policy_ref(trust)!=external_policy_ref:raise ValueError("external_pin_mismatch")
    if not isinstance(revoked_refs,(set,frozenset)):raise ValueError("revocation_state_required")
    if any(x in revoked_refs for x in (head["head_ref"],head["portfolio_ref"],external_policy_ref)):raise ValueError("revoked_head")
    if not isinstance(receipts,list) or len(receipts)!=len(ROLES):raise ValueError("witness_quorum")
    for role in ROLES:
        rows=[r for r in receipts if isinstance(r,dict) and r.get("role")==role]
        if len(rows)!=1:raise ValueError("witness_role")
        r=rows[0];key=trust[role]
        if set(r)!={"role","head_ref","key_id","signature"} or r["head_ref"]!=external_head_ref or r["key_id"]!=key["key_id"] or type(r["signature"]) is not bytes or len(r["signature"])!=64:raise ValueError("witness_binding")
        if key["key_id"] in revoked_refs:raise ValueError("revoked_signer")
        try:Ed25519PublicKey.from_public_bytes(key["public_key"]).verify(r["signature"],signing_bytes(external_head_ref,role,key["key_id"]))
        except InvalidSignature:raise ValueError("signature") from None
    m=manifest(root,head["portfolio_ref"],namespace=namespace,split=split)
    if m["sequence"]!=head["sequence"]:raise ValueError("manifest_sequence")
    return m
def verify_transition(previous,current,*,previous_manifest,current_manifest,externally_authenticated_previous_ref):
    # Both heads must already have passed verify_head with trusted pins.
    _validate(previous);_validate(current)
    if previous["head_ref"]!=externally_authenticated_previous_ref:raise ValueError("previous_pin")
    if previous_manifest["portfolio_ref"]!=previous["portfolio_ref"] or current_manifest["portfolio_ref"]!=current["portfolio_ref"]:raise ValueError("manifest_binding")
    if propose(current_manifest,policy_ref=previous["policy_ref"],previous=previous)!=current:raise ValueError("transition_mismatch")
    return dict(previous_head_ref=previous["head_ref"],current_head_ref=current["head_ref"],continuity_checked=True,external_monotonicity_verified_here=False,production_authority=False)
