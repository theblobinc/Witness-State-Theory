# SPDX-License-Identifier: MIT
"""Bounded typed semantic candidate retrieval, not witness admission.

FAISS positions are local implementation identifiers. Exact object and typed
claim hashes remain independent of dense vectors or lossy binary sketches.
One instance is isolated by namespace, split, projection and typed domain.
"""
from __future__ import annotations
import hashlib,json,re
import numpy as np

_SHA=re.compile(r"[a-f0-9]{64}\Z")
def _sha(x):return isinstance(x,str) and _SHA.fullmatch(x) is not None
def _ref(x):return isinstance(x,str) and 0<len(x)<=512 and not any(c in x for c in "\x00\r\n")
def canonical(x):
    return json.dumps(x,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False).encode()
def digest(domain,x):
    return hashlib.sha256(("XAVI/"+domain+"/v1\0").encode()+canonical(x)).hexdigest()
def type_domain(*,value_type,state,zero_type=None,codec=None,unit=None):
    if not _ref(value_type) or state not in ("observed","absent","unknown","not_applicable","extrapolated"):
        raise ValueError("invalid_type_domain")
    if any(v is not None and not _ref(v) for v in (zero_type,codec,unit)):
        raise ValueError("invalid_type_attribute")
    return dict(value_type=value_type,state=state,zero_type=zero_type,codec=codec,unit=unit)
def exact_typed_fingerprint(domain,raw_value):
    if domain!=type_domain(**domain):raise ValueError("invalid_type_domain")
    if raw_value is not None and not isinstance(raw_value,str):raise ValueError("native_lexeme_required")
    if domain["state"] in ("absent","unknown","not_applicable"):
        if raw_value is not None:raise ValueError("null_state_has_value")
    elif raw_value is None:raise ValueError("value_missing")
    if domain["value_type"] in ("integer","decimal","number","quantity","float","rational") and raw_value is not None:
        from decimal import Decimal,InvalidOperation
        try:
            n=Decimal(raw_value)
        except InvalidOperation:
            if domain["codec"] is None:raise ValueError("numeric_codec_required")
        else:
            if not n.is_finite():raise ValueError("nonfinite")
            if n.is_zero() and domain["zero_type"] is None:raise ValueError("untyped_zero")
    return digest("TYPED-CLAIM",{"domain":domain,"raw_value":raw_value})
def _vector(value,d):
    a=np.asarray(value,dtype=np.float32)
    if a.shape!=(d,) or not np.isfinite(a).all():raise ValueError("invalid_vector")
    n=float(np.linalg.norm(a.astype(np.float64)))
    if not n>0:raise ValueError("empty_projection")
    return np.ascontiguousarray(a/n,dtype=np.float32)
def fingerprint(vector):
    # Approximate sign sketch, not a cryptographic hash or trained LSH.
    return np.packbits(vector>=0,bitorder="big").tobytes().hex()
class SemanticCandidateIndex:
    def __init__(self,*,namespace,split,projection_sha256,domain,dimension,backend="faiss",max_rows=100000):
        if not _ref(namespace) or split not in ("development","heldout","review_only","operational") or not _sha(projection_sha256):
            raise ValueError("invalid_index_scope")
        if type(dimension) is not int or not 8<=dimension<=4096 or type(max_rows) is not int or not 1<=max_rows<=100000:
            raise ValueError("index_budget")
        if domain!=type_domain(**domain):raise ValueError("invalid_type_domain")
        if backend not in ("faiss","numpy"):raise ValueError("invalid_backend")
        self.scope=dict(namespace=namespace,split=split,projection_sha256=projection_sha256,domain=dict(domain),dimension=dimension)
        self.backend=backend;self.max_rows=max_rows;self.rows=[];self.vectors=[];self.ids={}
        self.index=None
        if backend=="faiss":
            import faiss
            self.index=faiss.IndexFlatIP(dimension)
    def add(self,*,object_digest,source_digest,raw_value,vector,witness_state="unverified",signature_refs=()):
        if not _ref(object_digest) or not _ref(source_digest) or not _ref(witness_state):
            raise ValueError("invalid_provenance")
        if not isinstance(signature_refs,(list,tuple)) or len(signature_refs)>64 or any(not _ref(x) for x in signature_refs):
            raise ValueError("signature_refs")
        typed=exact_typed_fingerprint(self.scope["domain"],raw_value)
        v=_vector(vector,self.scope["dimension"])
        row=dict(object_digest=object_digest,source_digest=source_digest,typed_claim_sha256=typed,
                 vector_sha256=hashlib.sha256(v.astype("<f4").tobytes()).hexdigest(),
                 semantic_fingerprint=fingerprint(v),perceived_witness_state=witness_state,
                 signature_refs=sorted(set(signature_refs)),signature_verified=False)
        row["entry_sha256"]=digest("SEMANTIC-INDEX-ENTRY",dict(scope=self.scope,row=row))
        eid=row["entry_sha256"]
        if eid in self.ids:return eid
        if len(self.rows)>=self.max_rows:raise ValueError("index_full")
        if self.index is not None:self.index.add(v.reshape(1,-1))
        else:self.vectors.append(v)
        self.ids[eid]=len(self.rows);self.rows.append(row)
        return eid
    def search(self,vector,*,k=10,query_domain,namespace,split,projection_sha256):
        if (namespace,split,projection_sha256,query_domain)!=(self.scope["namespace"],self.scope["split"],self.scope["projection_sha256"],self.scope["domain"]):
            raise ValueError("cross_scope_search")
        if type(k) is not int or not 1<=k<=100:raise ValueError("search_budget")
        v=_vector(vector,self.scope["dimension"]);n=min(k,len(self.rows));hits=[]
        if n:
            if self.index is not None:
                scores,ids=self.index.search(v.reshape(1,-1),n)
                pairs=zip(scores[0],ids[0])
            else:
                scores=np.stack(self.vectors)@v
                order=np.argsort(-scores,kind="stable")[:n]
                pairs=((scores[i],i) for i in order)
            for score,i in pairs:
                if i<0:continue
                hits.append(dict(self.rows[int(i)],similarity=float(score),relationship="candidate_only",native_comparison_required=True))
        return dict(schema="xavi-memory/semantic-candidate-search/v1",backend=self.backend,scope=dict(self.scope),
                    candidates=hits,independent_witness_required=True,signature_verified=False,
                    extrapolation_authorized=False,memory_admitted=False)
