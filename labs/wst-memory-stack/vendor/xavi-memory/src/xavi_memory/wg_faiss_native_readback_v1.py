# SPDX-License-Identifier: MIT
"""Bridge governed retrieval to canonical DUO meta-object occurrence readback.

Source references are native semantic content identities, not a new identity
scheme. A fetched occurrence is a content-addressed observation, not proof of
physical custody, correctness, or semantic equivalence.
"""
from __future__ import annotations
import base64,hmac,json
from .crypto_primitives import semantic_content_id,DUOID_PREFIX
from .wg_faiss_v1 import commitment,_canon,ref_ok
from .semantic_candidate_index_v1 import type_domain

NATIVE_DOMAIN=type_domain(value_type="native-meta-object/v2",state="observed")
OBJECT_TYPE="duotronic_meta_object/v2"
OCCURRENCE_TYPE="duotronic_meta_object_occurrence/v2"

def native_ref(cid):
    if not isinstance(cid,str) or not cid.startswith(DUOID_PREFIX):raise ValueError("native_id")
    suffix=cid[len(DUOID_PREFIX):]
    try:raw=base64.b64decode(suffix+"="*((-len(suffix))%4),altchars=b"-_",validate=True)
    except (ValueError,TypeError):raise ValueError("native_id") from None
    if len(raw)!=64 or base64.urlsafe_b64encode(raw).rstrip(b"=").decode()!=suffix:raise ValueError("native_id")
    return "shake256-512:"+raw.hex()

def native_id(ref):
    if not ref_ok(ref):raise ValueError("native_ref")
    return DUOID_PREFIX+base64.urlsafe_b64encode(bytes.fromhex(ref.split(":",1)[1])).rstrip(b"=").decode()

def _check(row,expected_type):
    if not isinstance(row,dict) or row.get("content_type")!=expected_type or not isinstance(row.get("body"),dict):
        raise ValueError("native_content_type")
    body=row["body"]
    if body.get("schema_version")!=expected_type:raise ValueError("native_schema")
    cid=semantic_content_id(expected_type,body)
    if cid!=row.get("semantic_content_id"):raise ValueError("native_content_digest")
    return cid,body

def index_row(meta,occurrence,*,vector,perceived_witness_state,witness_refs):
    cid,body=_check(meta,OBJECT_TYPE)
    oid,ob=_check(occurrence,OCCURRENCE_TYPE)
    if ob.get("meta_object_id")!=cid:raise ValueError("native_occurrence_binding")
    return dict(object_ref=native_ref(cid),source_ref=native_ref(oid),
                raw_value=_canon(body).decode(),vector=vector,
                perceived_witness_state=perceived_witness_state,witness_refs=list(witness_refs))

def _closure(fetch,cid,occurrence,budget):
    """Check actual recursive native commitments and declared occurrence closure.
    A composition membership proof is separate: occurrences do not commit to
    their composition ID, so do not infer membership from a root ID alone.
    """
    root=occurrence.get("information_content_id")
    native_ref(root)
    rid,_=_check(fetch(root),"wgrnn_information_object/v3")
    if rid!=root:raise ValueError("information_root_mismatch")
    declared=occurrence.get("descendant_meta_object_ids")
    if not isinstance(declared,list) or len(declared)>4096 or any(not isinstance(x,str) for x in declared) or len(set(declared))!=len(declared):
        raise ValueError("invalid_declared_closure")
    found=set();active=set()
    def visit(key,depth):
        if depth>16 or key in active:raise ValueError("native_cycle_or_depth")
        if key in found:return
        budget[0]-=1
        if budget[0]<0:raise ValueError("native_readback_budget")
        native_ref(key)
        actual,body=_check(fetch(key),OBJECT_TYPE)
        if actual!=key:raise ValueError("child_identity")
        children=body.get("children")
        if not isinstance(children,list) or len(children)>4096:raise ValueError("child_references")
        active.add(key)
        for child in children:
            if not isinstance(child,dict) or set(child)!={"role","ordinal","meta_object_id"} or not isinstance(child["role"],str) or type(child["ordinal"]) is not int:
                raise ValueError("child_reference_shape")
            visit(child["meta_object_id"],depth+1)
        active.remove(key);found.add(key)
    visit(cid,1)
    if found!=set(declared):raise ValueError("declared_closure_mismatch")
    return dict(information_content_id=root,closure_size=len(found),closure_ref=commitment("NATIVE-CLOSURE",_canon(sorted(found))),composition_membership_verified=False)

def readback(result,fetch):
    """Fetch original content from trusted graph store, rehash, and withhold
    any unresolvable or tampered hit. No caller-provided signature booleans are
    accepted as independent authority by this function."""
    if not isinstance(result,dict) or result.get("schema")!="xavi-memory/wg-faiss-retrieval/v1":
        raise ValueError("retrieval_schema")
    body={k:v for k,v in result.items() if k!="retrieval_ref"}
    if result.get("retrieval_ref")!=commitment("RETRIEVAL",_canon(body)):raise ValueError("retrieval_digest")
    scope=result.get("scope",{})
    if scope.get("domain")!=NATIVE_DOMAIN:raise ValueError("native_domain")
    hits=result.get("candidates")
    if not isinstance(hits,list) or len(hits)>100:raise ValueError("retrieval_budget")
    out=[];withheld=[];budget=[16384]
    for hit in hits:
        try:
            cid=native_id(hit["object_ref"]);oid=native_id(hit["source_ref"])
            m,mb=_check(fetch(cid),OBJECT_TYPE);o,ob=_check(fetch(oid),OCCURRENCE_TYPE)
            if m!=cid or o!=oid or ob.get("meta_object_id")!=cid:raise ValueError("native_occurrence_binding")
            typed=commitment("TYPED-CLAIM",_canon(dict(domain=NATIVE_DOMAIN,raw_value=_canon(mb).decode())))
            if not hmac.compare_digest(typed,hit["typed_claim_ref"]):raise ValueError("typed_claim_mismatch")
            closure=_closure(fetch,cid,ob,budget)
            out.append(dict(entry_ref=hit["entry_ref"],meta_object_id=cid,occurrence_id=oid,
                            typed_claim_ref=typed,native_content_integrity_verified=True,**closure,
                            source_custody_verified=False,semantic_truth_verified=False))
        except (KeyError,TypeError,ValueError,OSError):
            withheld.append(hit.get("entry_ref") if isinstance(hit,dict) else None)
    receipt=dict(schema="xavi-memory/wg-faiss-native-readback/v1",retrieval_ref=result["retrieval_ref"],
                 matched=out,withheld=withheld,source_custody_verified=False,semantic_truth_verified=False,
                 extrapolation_authorized=False,memory_admitted=False,production_authority=False)
    return dict(receipt,readback_ref=commitment("NATIVE-READBACK",_canon(receipt)))
