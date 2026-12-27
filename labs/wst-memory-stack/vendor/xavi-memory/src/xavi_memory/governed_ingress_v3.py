# SPDX-License-Identifier: MIT OR Apache-2.0
"""Shared ingress planning adapter, no authorization or execution.
Construct only inside the authenticated deployment; resolvers are not request fields.
"""
from __future__ import annotations
from copy import deepcopy
import math
from . import wg_representation_contract_v1 as t
from .replayed_context_candidate_v1 import prepare_replayed_context

def _checked_ref(value):
    if not t.ref_ok(value):raise ValueError("reference")
    return value
def _receipt(value,domain,field):
    if type(value) is not dict:raise ValueError("receipt")
    body={k:v for k,v in value.items() if k!=field}
    if value.get(field)!=t.commit(domain,t.canon(body)):raise ValueError("receipt_commitment")
    return value
def _fact(f,hit,head,principal):
    # Resolver is the deployment-owned verified evidence reader. A search hit
    # alone contains no semantic claims or calibrated confidence.
    fields={"binding_ref","readback_ref","head_ref","principal_ref","witness_ref","group_id","categories","confidence_ppm","provenance_ppm","freshness_ppm"}
    if type(f) is not dict or set(f)!=fields:raise ValueError("fact_fields")
    for n in ("binding_ref","readback_ref","head_ref","principal_ref","witness_ref","group_id"):_checked_ref(f[n])
    if f["binding_ref"]!=hit["binding_ref"] or f["readback_ref"]!=hit["readback_ref"] or f["head_ref"]!=head or f["principal_ref"]!=principal:raise ValueError("fact_binding")
    cats=f["categories"]
    if type(cats) is not list or not 1<=len(cats)<=32 or any(type(x) is not str or not 1<=len(x)<=64 or not x.isascii() for x in cats):raise ValueError("fact_categories")
    for n in ("confidence_ppm","provenance_ppm","freshness_ppm"):
        if type(f[n]) is not int or not 0<=f[n]<=1000000:raise ValueError("fact_weight")
    return dict(f,categories=sorted(set(cats)))

class GovernedIngress:
    def __init__(self,*,current_search,resolve_verified_fact,verify_current_admission,model_ref,type_domain_ref,encoder_id,namespace,split):
        if not callable(getattr(current_search,"search",None)) or not callable(resolve_verified_fact) or not callable(verify_current_admission):raise ValueError("deployment_services")
        self._search=current_search;self._facts=resolve_verified_fact;self._gate=verify_current_admission
        self._model=_checked_ref(model_ref);self._domain=_checked_ref(type_domain_ref)
        if type(encoder_id) is not str or not encoder_id or type(namespace) is not str or not namespace or split not in ("development","heldout","review_only","operational"):raise ValueError("configuration")
        self._encoder=encoder_id;self._scope={"namespace":namespace,"split":split}
    def prepare(self,records,*,expected_scopes,expected_head_ref,trusted_public_key,principal_ref,request_object_ref,context,expected_profile_ref,k=10):
        plan,_=self.prepare_with_receipt(records,expected_scopes=expected_scopes,expected_head_ref=expected_head_ref,trusted_public_key=trusted_public_key,principal_ref=principal_ref,request_object_ref=request_object_ref,context=context,expected_profile_ref=expected_profile_ref,k=k)
        return plan
    def prepare_with_receipt(self,records,*,expected_scopes,expected_head_ref,trusted_public_key,principal_ref,request_object_ref,context,expected_profile_ref,k=10):
        # expected scopes/head/key/principal/request binding derive from authenticated
        # service state, never from the untrusted HTTP request.
        principal=_checked_ref(principal_ref);_checked_ref(request_object_ref)
        if type(k) is not int or not 1<=k<=100:raise ValueError("k")
        prepared=prepare_replayed_context(context,records,expected_scopes=expected_scopes,expected_head_ref=expected_head_ref,expected_profile_ref=expected_profile_ref,trusted_public_key=trusted_public_key)
        if any(s["namespace"]!=self._scope["namespace"] or s["principal_ref"]!=principal for s in expected_scopes):raise ValueError("ingress_scope")
        object_ref=prepared["context_ref"]
        if object_ref!=request_object_ref:raise ValueError("request_binding")
        if self._gate(deepcopy(prepared),principal,request_object_ref) is not True:raise ValueError("current_admission_required")
        s=t.space(model_ref=self._model,projection_ref=prepared["profile_ref"],modality="text",dimension=prepared["feature_dimension"],type_domain_ref=self._domain)
        current=self._search.search(s,prepared["feature_vector"],encoder_id=self._encoder,principal_ref=principal,k=k)
        _receipt(current,"CURRENT-SEARCH","receipt_ref")
        if current.get("schema")!="xavi-wg/arp-current-search/v1" or current.get("head_pin_signature_verified") is not True or current.get("selected_candidate_access_rechecked") is not True or current.get("production_authority") is not False:raise ValueError("current_search_contract")
        head=_checked_ref(current["head_ref"]);out=_receipt(current["result"],"PORTFOLIO-SEARCH","retrieval_ref")
        if out.get("schema")!="xavi-wg/arp-portfolio-search/v1" or out.get("scope")!=self._scope or out.get("space_ref")!=s["space_ref"] or out.get("production_authority") is not False:raise ValueError("retrieval_scope")
        hits=out["candidates"]
        if type(hits) is not list or len(hits)>k:raise ValueError("candidate_limit")
        facts=[];seen=set()
        for hit in hits:
            if type(hit) is not dict or set(hit)!={"binding_ref","object_ref","readback_ref","score_hex"}:raise ValueError("hit_fields")
            for n in ("binding_ref","object_ref","readback_ref"):_checked_ref(hit[n])
            if hit["binding_ref"] in seen:raise ValueError("duplicate_binding")
            seen.add(hit["binding_ref"])
            if not math.isfinite(float.fromhex(hit["score_hex"])):raise ValueError("score")
            fact=self._facts(deepcopy(hit),head,principal)
            if fact is not None:facts.append(_fact(fact,hit,head,principal))
        # The deployment must recheck current policy/ACL after fact resolution
        # and bind the receipt to its own atomic or equivalent admission epoch.
        body={"schema":"xavi-wg/governed-ingress-plan/v2","request_object_ref":object_ref,"projection_ref":prepared["projection_ref"],"chain_receipt_ref":prepared["chain_receipt_ref"],"context_candidate_ref":prepared["candidate_ref"],"space_ref":s["space_ref"],"search_receipt_ref":current["receipt_ref"],"memory_head_ref":head,"facts":facts,"status":"evidence_available" if facts else "no_verified_semantic_facts","production_authority":False,"atomic_admission_verified":False}
        return dict(body,plan_ref=t.commit("GOVERNED-INGRESS-V2",t.canon(body))),deepcopy(current)
def router_witnesses(plan, *, authenticate_and_recheck):
    # Deployment-owned consumer verifier must authenticate plan origin and
    # check current policy/ACL epoch. A content commitment alone is not trust.
    _receipt(plan,"GOVERNED-INGRESS-V2","plan_ref")
    if not callable(authenticate_and_recheck) or authenticate_and_recheck(deepcopy(plan)) is not True:raise ValueError("consumer_admission_required")
    return [{"witness_ref":f["witness_ref"],"group_id":f["group_id"],"categories":f["categories"],"confidence":f["confidence_ppm"]/1000000,"provenance_quality":f["provenance_ppm"]/1000000,"freshness":f["freshness_ppm"]/1000000,"source":f["readback_ref"]} for f in plan["facts"]]
