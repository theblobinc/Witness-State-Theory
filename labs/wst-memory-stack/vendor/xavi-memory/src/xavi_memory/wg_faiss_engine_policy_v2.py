# SPDX-License-Identifier: MIT OR Apache-2.0
"""Advisory tail-aware retrieval policy. No measurement authentication or admission.
Each row carries observed identity-match counts against a fixed exact reference.
The mean is recomputed, never accepted as a substitute for per-query evidence.
"""
from .wg_faiss_engine_policy_v1 import propose as legacy_propose
from .wg_faiss_v1 import commitment,ref_ok
from .crypto_primitives import contract_canonical_bytes
def propose(scope_ref,snapshot_ref,engine_ref,evaluation_ref,measurements,*,now_ms,reference_ref,top_k,require_exact=True):
    if not ref_ok(reference_ref) or type(top_k) is not int or not 1<=top_k<=100:raise ValueError("reference_scope")
    refs=(scope_ref,snapshot_ref,engine_ref,evaluation_ref)
    if not all(ref_ok(x) for x in refs) or type(now_ms) is not int or now_ms<1 or type(require_exact) is not bool:raise ValueError("policy_scope")
    if not isinstance(measurements,list) or len(measurements)>64:raise ValueError("measurement_budget")
    eligible=[]
    fields={"scope_ref","snapshot_ref","engine_ref","evaluation_ref","observed_ms","engine","config","queries","batch_us","exact_batch_us","heldout","synthetic","k","identity_hits_per_query","reference_ref"}
    for row in measurements:
        if not isinstance(row,dict) or set(row)!=fields:continue
        k,hits,n=row["k"],row["identity_hits_per_query"],row["queries"]
        if type(k) is not int or not 1<=k<=100 or type(n) is not int or not 128<=n<=8192:continue
        if not isinstance(hits,list) or len(hits)!=n or any(type(h) is not int or not 0<=h<=k for h in hits):continue
        if row["reference_ref"]!=reference_ref or k!=top_k:continue
        mean=sum(hits)*1000000//(n*k);worst=min(hits)*1000000//k
        if mean<990000 or worst<900000:continue
        old={key:value for key,value in row.items() if key not in ("k","identity_hits_per_query","reference_ref")}
        old["recall_ppm"]=mean
        candidate=legacy_propose(*refs,[old],now_ms=now_ms,require_exact=require_exact)
        if candidate["engine"]=="flat":continue
        evidence_ref=commitment("ENGINE-MEASUREMENT-V2",contract_canonical_bytes(row))
        eligible.append((row["batch_us"],-mean,-worst,evidence_ref,candidate,row["reference_ref"],k))
    chosen=min(eligible,key=lambda x:x[:4]) if eligible and not require_exact else None
    body=dict(schema="xavi-memory/wg-faiss-engine-proposal/v2",scope_ref=scope_ref,snapshot_ref=snapshot_ref,engine_ref=engine_ref,evaluation_ref=evaluation_ref,engine=chosen[4]["engine"] if chosen else "flat",config=dict(chosen[4]["config"]) if chosen else {},measurement_ref=chosen[3] if chosen else None,reference_ref=chosen[5] if chosen else None,k=chosen[6] if chosen else None,mean_identity_recall_ppm=-chosen[1] if chosen else None,worst_query_identity_recall_ppm=-chosen[2] if chosen else None,reason="measured_tail_candidate" if chosen else ("exact_required" if require_exact else "no_qualified_tail_measurements"),measurement_signature_verified=False,engine_activation_authorized=False,production_authority=False)
    return dict(body,proposal_ref=commitment("ENGINE-PROPOSAL-V2",contract_canonical_bytes(body)))
