# SPDX-License-Identifier: MIT
"""WG-FAISS: independently witnessed immutable typed retrieval snapshots.

The caller supplies trust anchors from an authenticated external policy, never
from a search request or from a snapshot. This module verifies custody, not
semantic truth or WG-SFM Memory admission. Indexes are rebuilt from committed
vectors; untrusted serialized FAISS indexes are never loaded.
"""
from __future__ import annotations
import json,re,hmac
import numpy as np
from .crypto_primitives import framed_shake256_digest,contract_canonical_bytes
from .semantic_candidate_index_v1 import type_domain,exact_typed_fingerprint,_vector,fingerprint

UPSTREAM_COMMIT="e8234e563f1ecef5f036e83c3cfee366d3f1fbca"
REF=re.compile(r"shake256-512:[a-f0-9]{128}\Z")
ROLES=("source_custody","independent_semantic_review")
def ref_ok(v):return isinstance(v,str) and REF.fullmatch(v) is not None
def commitment(label,*fields):
    return "shake256-512:"+framed_shake256_digest("XAVI/WG-FAISS/"+label+"/v1",fields).hex()
def _canon(x):return contract_canonical_bytes(x)
def _text(v):return isinstance(v,str) and 0<len(v)<=512 and not any(c in v for c in "\x00\r\n")
def _scope(scope):
    if not isinstance(scope,dict) or set(scope)!={"namespace","split","projection_ref","domain","dimension","policy_ref"}:raise ValueError("scope")
    if not _text(scope["namespace"]) or scope["split"] not in ("development","heldout","review_only","operational"):raise ValueError("partition")
    if not ref_ok(scope["projection_ref"]) or not ref_ok(scope["policy_ref"]):raise ValueError("scope_commitment")
    if type(scope["dimension"]) is not int or not 8<=scope["dimension"]<=4096:raise ValueError("dimension")
    if not isinstance(scope["domain"],dict) or scope["domain"]!=type_domain(**scope["domain"]):raise ValueError("typed_domain")
    return json.loads(_canon(scope))
def _row(scope,row):
    required={"object_ref","source_ref","raw_value","vector","perceived_witness_state","witness_refs"}
    if not isinstance(row,dict) or set(row)!=required:raise ValueError("entry_fields")
    if not ref_ok(row["object_ref"]) or not ref_ok(row["source_ref"]):raise ValueError("object_source_commitment")
    if not _text(row["perceived_witness_state"]):raise ValueError("witness_state")
    wr=row["witness_refs"]
    if not isinstance(wr,list) or len(wr)>64 or not all(ref_ok(x) for x in wr):raise ValueError("witness_refs")
    exact_typed_fingerprint(scope["domain"],row["raw_value"]) # native lexeme validation only
    v=_vector(row["vector"],scope["dimension"])
    claim={"domain":scope["domain"],"raw_value":row["raw_value"]}
    meta=dict(object_ref=row["object_ref"],source_ref=row["source_ref"],
              typed_claim_ref=commitment("TYPED-CLAIM",_canon(claim)),
              vector_ref=commitment("VECTOR-F32LE",v.astype("<f4").tobytes()),
              semantic_fingerprint=fingerprint(v),
              perceived_witness_state=row["perceived_witness_state"],witness_refs=sorted(set(wr)))
    meta["entry_ref"]=commitment("ENTRY",_canon(scope),_canon(meta))
    return meta,v
def _prepare(scope,rows,sequence,predecessor_ref):
    scope=_scope(scope)
    if type(sequence) is not int or not 1<=sequence<=2**53-1:raise ValueError("sequence")
    if (sequence==1 and predecessor_ref is not None) or (sequence>1 and not ref_ok(predecessor_ref)):raise ValueError("predecessor")
    if not isinstance(rows,list) or not 1<=len(rows)<=100000 or len(rows)*scope["dimension"]>32_000_000:raise ValueError("snapshot_budget")
    pairs=[_row(scope,r) for r in rows];pairs.sort(key=lambda r:r[0]["entry_ref"])
    if len({r[0]["entry_ref"] for r in pairs})!=len(pairs):raise ValueError("duplicate_entry")
    manifest=dict(schema="xavi-memory/wg-faiss-snapshot/v1",engine_commit=UPSTREAM_COMMIT,
                  metric="cosine-f32",scope=scope,sequence=sequence,predecessor_ref=predecessor_ref,
                  entries=[r[0] for r in pairs])
    snapshot_ref=commitment("SNAPSHOT",_canon(manifest))
    return manifest,snapshot_ref,pairs
def propose_snapshot(scope,rows,*,sequence=1,predecessor_ref=None):
    m,r,_=_prepare(scope,rows,sequence,predecessor_ref)
    return dict(manifest=m,snapshot_ref=r,admission_authorized=False)
def signing_message(snapshot_ref,role,key_id):
    if not ref_ok(snapshot_ref) or role not in ROLES or not _text(key_id):raise ValueError("signature_scope")
    return bytes.fromhex(commitment("SNAPSHOT-WITNESS",_canon(dict(snapshot_ref=snapshot_ref,role=role,key_id=key_id))).split(":",1)[1])
def trust_policy_ref(trust):
    # Only deployment-owned, authenticated trust anchors may supply this policy.
    if not isinstance(trust,dict) or set(trust)!=set(ROLES):raise ValueError("witness_quorum")
    anchors=[]
    for role in ROLES:
        t=trust[role]
        if not isinstance(t,dict) or set(t)!={"key_id","public_key"} or not _text(t["key_id"]) or type(t["public_key"]) is not bytes or len(t["public_key"])!=32:raise ValueError("trust_anchor")
        anchors.append(dict(role=role,key_id=t["key_id"],public_key_hex=t["public_key"].hex()))
    if len({a["key_id"] for a in anchors})!=2 or len({a["public_key_hex"] for a in anchors})!=2:raise ValueError("nonindependent_keys")
    return commitment("TRUST-POLICY",_canon(anchors))
def _verify(snapshot_ref,receipts,trust,policy_ref):
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
    if trust_policy_ref(trust)!=policy_ref:raise ValueError("trust_policy_mismatch")
    if not isinstance(receipts,list) or len(receipts)!=len(ROLES):raise ValueError("witness_quorum")
    for role in ROLES:
        matches=[r for r in receipts if isinstance(r,dict) and r.get("role")==role]
        if len(matches)!=1:raise ValueError("witness_role")
        r=matches[0];t=trust[role]
        if set(r)!={"role","key_id","snapshot_ref","signature"} or r["key_id"]!=t["key_id"] or r["snapshot_ref"]!=snapshot_ref:raise ValueError("witness_binding")
        if type(r["signature"]) is not bytes or len(r["signature"])!=64:raise ValueError("signature_encoding")
        Ed25519PublicKey.from_public_bytes(t["public_key"]).verify(r["signature"],signing_message(snapshot_ref,role,t["key_id"]))
class GovernedIndex:
    def __init__(self,scope,rows,*,sequence,predecessor_ref,expected_snapshot_ref,receipts,trust,backend="faiss"):
        if not ref_ok(expected_snapshot_ref):raise ValueError("external_head_required")
        m,r,pairs=_prepare(scope,rows,sequence,predecessor_ref)
        if not hmac.compare_digest(r,expected_snapshot_ref):raise ValueError("snapshot_mismatch")
        _verify(r,receipts,trust,m['scope']['policy_ref'])
        if backend not in ("faiss","numpy"):raise ValueError("backend")
        self._scope=m["scope"];self._ref=r;self._rows=tuple(meta for meta,_ in pairs)
        self._vectors=np.ascontiguousarray(np.stack([v for _,v in pairs]),dtype=np.float32)
        self._vectors.setflags(write=False);self._engine=None;self._backend=backend
        if backend=="faiss":
            import faiss
            self._engine=faiss.IndexFlatIP(self._scope["dimension"]);self._engine.add(self._vectors)
            if self._engine.ntotal!=len(self._rows):raise ValueError("index_count")
    def search(self,vector,*,scope,expected_snapshot_ref,k=10):
        if _scope(scope)!=self._scope or expected_snapshot_ref!=self._ref:raise ValueError("query_scope_or_head")
        if type(k) is not int or not 1<=k<=100:raise ValueError("query_budget")
        q=_vector(vector,self._scope["dimension"]);n=min(k,len(self._rows))
        if self._engine is not None:
            _,ids=self._engine.search(q.reshape(1,-1),n);selected=[int(i) for i in ids[0]]
        else:selected=np.argsort(-(self._vectors@q),kind="stable")[:n].tolist()
        if len(selected)!=n or len(set(selected))!=n or any(i<0 or i>=len(self._rows) for i in selected):raise ValueError("invalid_index_result")
        hits=[]
        for i in selected:
            row=self._rows[i];v=self._vectors[i]
            if commitment("VECTOR-F32LE",v.astype("<f4").tobytes())!=row["vector_ref"]:raise ValueError("vector_integrity")
            hits.append(dict(json.loads(_canon(row)),similarity_hex=float(np.dot(v.astype(np.float64),q.astype(np.float64))).hex(),
                             native_comparison_required=True))
        hits.sort(key=lambda h:(-float.fromhex(h["similarity_hex"]),h["entry_ref"]))
        out=dict(schema="xavi-memory/wg-faiss-retrieval/v1",snapshot_ref=self._ref,scope=json.loads(_canon(self._scope)),
                 query_ref=commitment("QUERY-F32LE",q.astype("<f4").tobytes()),backend=self._backend,candidates=hits,
                 snapshot_signatures_verified=True,signer_independence_verified=False,semantic_truth_verified=False,
                 extrapolation_authorized=False,memory_admitted=False,production_authority=False)
        return dict(out,retrieval_ref=commitment("RETRIEVAL",_canon(out)))
