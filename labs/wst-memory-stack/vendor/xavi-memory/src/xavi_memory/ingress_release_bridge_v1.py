# SPDX-License-Identifier: MIT OR Apache-2.0
"""Bind existing guarded ARP release consumption/custody to exact ingress V2.
Candidate-only local ledger operation. No remote authorization or execution.
"""
from copy import deepcopy
from . import wg_representation_contract_v1 as t
from .wg_arp_release_epoch_v1 import search_ref
from .wg_arp_release_checkpoint_v1 import consume_with_checkpoint
from .wg_arp_release_custody_v1 import verify as verify_custody
from .governed_ingress_v2 import _receipt

def challenge_ref(plan, *, request_nonce_ref, principal_ref):
    _receipt(plan,"GOVERNED-INGRESS-V2","plan_ref")
    if plan.get("schema")!="xavi-wg/governed-ingress-plan/v2" or plan.get("production_authority") is not False or plan.get("atomic_admission_verified") is not False:raise ValueError("candidate_plan_required")
    if not all(t.ref_ok(x) for x in (request_nonce_ref,principal_ref,plan["plan_ref"])):raise ValueError("challenge_context")
    return t.commit("INGRESS-RELEASE-CHALLENGE",t.canon({"plan_ref":plan["plan_ref"],"request_nonce_ref":request_nonce_ref,"principal_ref":principal_ref}))

def _bound(plan,result,expected,request_nonce_ref):
    if type(expected) is not dict:raise ValueError("expected_release")
    principal=expected["principal_ref"]
    challenge=challenge_ref(plan,request_nonce_ref=request_nonce_ref,principal_ref=principal)
    if expected["challenge_ref"]!=challenge:raise ValueError("plan_challenge_mismatch")
    if search_ref(result)!=plan["search_receipt_ref"] or expected["search_ref"]!=plan["search_receipt_ref"] or result["head_ref"]!=plan["memory_head_ref"] or expected["head_ref"]!=plan["memory_head_ref"]:raise ValueError("plan_search_binding")
    if result["result"].get("space_ref")!=plan["space_ref"]:raise ValueError("plan_space_binding")
    hits={x["binding_ref"]:x for x in result["result"]["candidates"]}
    if len(hits)!=len(result["result"]["candidates"]):raise ValueError("duplicate_search_binding")
    seen=set()
    for fact in plan["facts"]:
        b=fact["binding_ref"]
        if b in seen or b not in hits or fact["readback_ref"]!=hits[b]["readback_ref"] or fact["head_ref"]!=expected["head_ref"] or fact["principal_ref"]!=principal:raise ValueError("plan_fact_binding")
        seen.add(b)
    return challenge

def consume_plan(conn,plan,result,envelope,*,expected,request_nonce_ref,authenticate_plan,ledger_ref,external_checkpoint_ref,public_key,external_key_ref,revoked_refs,clock,max_records=4096):
    # Expectations and callback are deployment-owned; never supplied by HTTP clients.
    if not callable(authenticate_plan) or authenticate_plan(deepcopy(plan)) is not True:raise ValueError("plan_authentication_required")
    _bound(plan,result,expected,request_nonce_ref)
    if plan["plan_ref"] in revoked_refs:raise ValueError("plan_revoked")
    return consume_with_checkpoint(conn,result,envelope,ledger_ref=ledger_ref,external_checkpoint_ref=external_checkpoint_ref,expected=expected,public_key=public_key,external_key_ref=external_key_ref,revoked_refs=revoked_refs,clock=clock,max_records=max_records)

def verify_plan_custody(conn,plan,result,outcome,proposal,signatures,*,expected,request_nonce_ref,authenticate_plan,ledger_ref,external_predecessor_ref,external_policy_ref,keys,revoked_refs,max_records=4096):
    if not callable(authenticate_plan) or authenticate_plan(deepcopy(plan)) is not True:raise ValueError("plan_authentication_required")
    challenge=_bound(plan,result,expected,request_nonce_ref)
    if plan["plan_ref"] in revoked_refs:raise ValueError("plan_revoked")
    receipt=outcome["receipt"]
    if receipt["challenge_ref"]!=challenge or receipt["search_ref"]!=plan["search_receipt_ref"] or receipt["head_ref"]!=plan["memory_head_ref"] or receipt["acl_epoch_ref"]!=expected["acl_epoch_ref"] or receipt["revocation_ref"]!=expected["revocation_ref"]:raise ValueError("consumption_plan_binding")
    checked=verify_custody(conn,outcome,proposal,signatures,ledger_ref=ledger_ref,external_predecessor_ref=external_predecessor_ref,external_policy_ref=external_policy_ref,keys=keys,revoked_refs=revoked_refs,max_records=max_records)
    body={"schema":"xavi-wg/ingress-release-custody-candidate/v1","plan_ref":plan["plan_ref"],"search_ref":plan["search_receipt_ref"],"challenge_ref":challenge,"consumption_ref":outcome["consumption_ref"],"successor_checkpoint_ref":outcome["successor_checkpoint_ref"],"custody_verification_ref":checked["verification_ref"],"local_consumption_verified":True,"dual_custody_signatures_verified":True,"external_anchor_updated":False,"atomic_acl_epoch_verified":False,"release_authorized_here":False,"production_authority":False}
    return dict(body,candidate_ref=t.commit("INGRESS-RELEASE-CUSTODY",t.canon(body)))
