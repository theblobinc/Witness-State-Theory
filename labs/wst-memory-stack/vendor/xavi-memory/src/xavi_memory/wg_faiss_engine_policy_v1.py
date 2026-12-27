# SPDX-License-Identifier: MIT OR Apache-2.0
"""Advisory retrieval engine selection, not witness or execution authority.
Measurements must bind to the exact partition, model, index configuration,
evaluation corpus, and engine artifact. Exact is the fail-closed default.
"""
import math
from .wg_faiss_v1 import commitment,ref_ok
from .crypto_primitives import contract_canonical_bytes

def propose(scope_ref,snapshot_ref,engine_ref,evaluation_ref,measurements,*,now_ms,require_exact=True):
    refs=(scope_ref,snapshot_ref,engine_ref,evaluation_ref)
    if not all(ref_ok(x) for x in refs) or type(now_ms) is not int or now_ms<1 or type(require_exact) is not bool:
        raise ValueError("policy_scope")
    if not isinstance(measurements,list) or len(measurements)>64:raise ValueError("measurement_budget")
    # No measurement is a signature or an authorization. Even a qualifying
    # result only proposes an engine for separate evaluation/admission.
    rows=[]
    for r in measurements:
        fields={"scope_ref","snapshot_ref","engine_ref","evaluation_ref","observed_ms","engine","config","queries","recall_ppm","batch_us","exact_batch_us","heldout","synthetic"}
        if not isinstance(r,dict) or set(r)!=fields:continue
        if tuple(r[k] for k in ("scope_ref","snapshot_ref","engine_ref","evaluation_ref"))!=refs:continue
        if any(type(r[k]) is not int for k in ("observed_ms","queries","recall_ppm","batch_us","exact_batch_us")):continue
        if not 0<=now_ms-r["observed_ms"]<=86400000 or r["queries"]<128 or not 0<=r["recall_ppm"]<=1000000 or not 0<r["batch_us"]<r["exact_batch_us"]:continue
        if r["heldout"] is not True or r["synthetic"] is not False or r["recall_ppm"]<990000:continue
        e,c=r["engine"],r["config"]
        if not isinstance(c,dict):continue
        if e=="ivfflat":
            if set(c)!={"nlist","nprobe"} or any(type(c[k]) is not int for k in c) or not 1<=c["nprobe"]<=c["nlist"]<=4096:continue
        elif e=="hnsw":
            if set(c)!={"m","ef_search"} or any(type(c[k]) is not int for k in c) or not 4<=c["m"]<=64 or not 16<=c["ef_search"]<=1024:continue
        else:continue
        rows.append(r)
    chosen=None if require_exact or not rows else min(rows,key=lambda r:(r["batch_us"],-r["recall_ppm"],contract_canonical_bytes(r)))
    body={"schema":"xavi-memory/wg-faiss-engine-proposal/v1","scope_ref":scope_ref,"snapshot_ref":snapshot_ref,"engine_ref":engine_ref,"evaluation_ref":evaluation_ref,"engine":chosen["engine"] if chosen else "flat","config":dict(chosen["config"]) if chosen else {},"reason":"measured_candidate" if chosen else ("exact_required" if require_exact else "no_qualified_measurements"),"measurement_ref":commitment("ENGINE-MEASUREMENT",contract_canonical_bytes(chosen)) if chosen else None,"measurement_signature_verified":False,"engine_activation_authorized":False,"extrapolation_authorized":False,"production_authority":False}
    return dict(body,proposal_ref=commitment("ENGINE-PROPOSAL",contract_canonical_bytes(body)))
