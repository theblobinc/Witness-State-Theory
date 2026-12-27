# SPDX-License-Identifier: MIT
"""Evidence-ranked advisory caller for the shared representation-space planner.
Measurements are caller-provided candidate observations, not authenticated witnesses.
Never changes representation identities, checkpoint shapes, or execution authority.
"""
from .wg_representation_space_v1 import validate,plan,_ref,_commit

_FIELDS={"space","scope_ref","evaluation_ref","reference_ref","k","rows","queries","identity_hits","worst_hits","batch_us","index_bytes","observed_ms","heldout","synthetic"}
def _integer(x,lo,hi):
    return type(x) is int and lo<=x<=hi
def select(measurements,*,scope_ref,evaluation_ref,reference_ref,producer_ref,modality,role,metric,dtype,top_k,rows,queries,now_ms,available_bytes,available_index_bytes,max_batch_us,min_mean_ppm=990000,min_worst_ppm=900000,max_spaces=1):
    refs=(scope_ref,evaluation_ref,reference_ref,producer_ref)
    if not all(_ref(x) for x in refs) or role not in ("embedding","structural","witness_feature") or metric not in ("cosine","inner_product","l2") or dtype not in ("float32","float64") or not isinstance(modality,str) or not 1<=len(modality)<=128:raise ValueError("scope")
    if not (_integer(top_k,1,100) and _integer(rows,top_k,100000000) and _integer(queries,128,8192) and _integer(now_ms,1,2**53-1) and _integer(available_bytes,0,2**53-1) and _integer(available_index_bytes,0,2**53-1) and _integer(max_batch_us,1,2**53-1) and _integer(min_mean_ppm,0,1000000) and _integer(min_worst_ppm,0,1000000) and _integer(max_spaces,1,32)):raise ValueError("constraints")
    if not isinstance(measurements,list) or len(measurements)>256:raise ValueError("measurement_budget")
    eligible={};conflicts=set()
    for m in measurements:
        if not isinstance(m,dict) or set(m)!=_FIELDS:continue
        try:s=validate(m["space"])
        except (ValueError,TypeError,KeyError):continue
        if (s["producer_ref"],s["modality"],s["role"],s["metric"],s["dtype"])!=(producer_ref,modality,role,metric,dtype):continue
        if (m["scope_ref"],m["evaluation_ref"],m["reference_ref"])!=(scope_ref,evaluation_ref,reference_ref) or not _integer(m["k"],top_k,top_k) or not _integer(m["rows"],rows,rows):continue
        q,h,w=m["queries"],m["identity_hits"],m["worst_hits"]
        if not _integer(q,queries,queries) or not _integer(h,0,q*top_k) or not _integer(w,0,top_k):continue
        if not q*w<=h<=(q-1)*top_k+w:continue
        if m["heldout"] is not True or m["synthetic"] is not False or not _integer(m["observed_ms"],max(1,now_ms-86400000),now_ms):continue
        if not _integer(m["batch_us"],1,2**53-1) or not _integer(m["index_bytes"],1,2**53-1):continue
        # Reject inconsistent duplicate observations of the same space in this evaluation.
        key=s["space_ref"];evidence_ref=_commit("SELECTION-MEASUREMENT",m)
        if key in eligible and eligible[key][0]!=evidence_ref:conflicts.add(key)
        mean=h*1000000//(q*top_k);worst=w*1000000//top_k
        eligible[key]=(evidence_ref,s,mean,worst,m["batch_us"],m["index_bytes"])
    ordered=sorted((v for k,v in eligible.items() if k not in conflicts and v[2]>=min_mean_ppm and v[3]>=min_worst_ppm and v[4]<=max_batch_us),key=lambda v:(v[4],v[5],-v[3],-v[2],v[1]["space_ref"]))
    chosen=[];left=available_bytes;index_left=available_index_bytes
    for evidence_ref,s,mean,worst,latency,index_bytes in ordered:
        if len(chosen)>=max_spaces:break
        if index_bytes>index_left:continue
        p=plan([s],rows=rows,available_bytes=left,max_spaces=1)
        if not p["selected"]:continue
        item=p["selected"][0]
        chosen.append(dict(space=dict(item["space"]),raw_vector_bytes=item["raw_vector_bytes"],measured_index_bytes=index_bytes,mean_identity_recall_ppm=mean,worst_query_recall_ppm=worst,median_batch_us=latency,measurement_ref=evidence_ref))
        left=p["remaining_raw_vector_bytes"];index_left-=index_bytes
    body=dict(schema="xavi-wg/representation-selection/v1",scope_ref=scope_ref,evaluation_ref=evaluation_ref,reference_ref=reference_ref,producer_ref=producer_ref,modality=modality,role=role,metric=metric,dtype=dtype,top_k=top_k,rows=rows,queries=queries,observed_at_ms=now_ms,constraints=dict(available_bytes=available_bytes,available_index_bytes=available_index_bytes,max_batch_us=max_batch_us,min_mean_ppm=min_mean_ppm,min_worst_ppm=min_worst_ppm,max_spaces=max_spaces),selected=chosen,remaining_raw_vector_bytes=left,remaining_index_bytes=index_left,conflicting_space_refs=sorted(conflicts),measurement_signature_verified=False,semantic_truth_verified=False,runtime_capacity_verified=False,execution_authorized=False,checkpoint_resize_authorized=False,production_authority=False)
    return dict(body,selection_ref=_commit("SELECTION",body))


def select_typed(measurements,*,model_ref,type_domain_ref,role,modality,scope_ref,evaluation_ref,reference_ref,top_k,rows,queries,now_ms,available_bytes,available_index_bytes,max_batch_us,min_mean_ppm=990000,min_worst_ppm=900000,max_spaces=1):
    """Compose existing typed ARP identity with generic resource planning.

    Role is explicitly supplied in each measurement; neither role nor custody
    is inferred from a model alias. Only the original typed space is published
    in the returned candidate. The planning identity is not a retrieval key.
    """
    from .wg_representation_contract_v1 import checked_space
    from .wg_representation_space_v1 import space as planning_space
    if not _ref(model_ref) or not _ref(type_domain_ref):raise ValueError("typed_scope")
    if not isinstance(measurements,list) or len(measurements)>256:raise ValueError("measurement_budget")
    mapped=[];originals={}
    for m in measurements:
        if not isinstance(m,dict) or set(m)!=_FIELDS|{"role"} or m["role"]!=role:continue
        try:t=checked_space(m["space"])
        except (ValueError,TypeError,KeyError):continue
        if (t["model_ref"],t["type_domain_ref"],t["modality"])!=(model_ref,type_domain_ref,modality):continue
        try:g=planning_space(producer_ref=model_ref,projection_ref=t["projection_ref"],dimension=t["dimension"],modality=modality,role=role,metric="cosine",dtype="float32")
        except (ValueError,TypeError,KeyError):continue
        r={k:v for k,v in m.items() if k!="role"};r["space"]=g
        # The existing selector validates numeric fields and quarantines conflicts.
        # A mapping is one-to-one only under the exact pinned typed domain/role.
        mapped.append(r)
        originals[g["space_ref"]]=(dict(t),dict(m))
    proposal=select(mapped,scope_ref=scope_ref,evaluation_ref=evaluation_ref,reference_ref=reference_ref,producer_ref=model_ref,modality=modality,role=role,metric="cosine",dtype="float32",top_k=top_k,rows=rows,queries=queries,now_ms=now_ms,available_bytes=available_bytes,available_index_bytes=available_index_bytes,max_batch_us=max_batch_us,min_mean_ppm=min_mean_ppm,min_worst_ppm=min_worst_ppm,max_spaces=max_spaces)
    result=[]
    for item in proposal["selected"]:
        g=item["space"];t,_=originals[g["space_ref"]]
        # Find the exact accepted evidence, not merely the last supplied record.
        match=None
        for m in measurements:
            if not isinstance(m,dict) or set(m)!=_FIELDS|{"role"} or m.get("role")!=role or m.get("space")!=t:continue
            r={k:v for k,v in m.items() if k!="role"};r["space"]=g
            try:
                if _commit("SELECTION-MEASUREMENT",r)==item["measurement_ref"]:
                    match=_commit("TYPED-SELECTION-MEASUREMENT",m);break
            except (ValueError,TypeError,OverflowError):continue
        if match is None:raise ValueError("typed_measurement_binding")
        entry={k:v for k,v in item.items() if k not in ("space","measurement_ref")}
        entry.update(space=dict(t),role=role,planning_space_ref=g["space_ref"],planning_measurement_ref=item["measurement_ref"],typed_measurement_ref=match)
        result.append(entry)
    body={k:v for k,v in proposal.items() if k not in ("schema","selected","selection_ref","producer_ref","conflicting_space_refs")}
    body.update(schema="xavi-wg/typed-representation-selection/v1",model_ref=model_ref,type_domain_ref=type_domain_ref,selected=result,planning_selection_ref=proposal["selection_ref"],conflicting_planning_space_refs=proposal["conflicting_space_refs"])
    return dict(body,selection_ref=_commit("TYPED-SELECTION",body))
