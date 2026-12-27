# SPDX-License-Identifier: MIT OR Apache-2.0
"""Non-authorizing FAISS candidate retrieval over existing WG Memory objects.

Source identity and witness data are immutable references; lossy binary
fingerprints are never exact identities. No persistence, signing, promotion,
or model training occurs here. Index one authorized visibility partition at
a time; access control is the caller's responsibility.
"""
from __future__ import annotations
import hashlib
import json
import math
import re
from collections import Counter
from dataclasses import dataclass

SCHEMA="xavi-faiss-candidate/v1"
BITS=1024
MAX_NODES=8192
MAX_DEPTH=32
TYPED_STATES=frozenset(("Empty","Unknown","Unobserved","Impossible","BelowResolution","Same","Realized","NoObservedEvents"))
GLYPHS="123456789abcdefghijk"

def ordinal(n):
    if type(n) is not int or n<1:raise ValueError("one-origin ordinal required")
    out=""
    while n:
        n,i=divmod(n-1,20);out=GLYPHS[i]+out
    return out

def canonical(value):
    return json.dumps(value,ensure_ascii=False,sort_keys=True,separators=(",",":"),allow_nan=False).encode("utf-8")

def digest(domain,value):
    return hashlib.sha256(domain.encode()+b"\x00"+canonical(value)).hexdigest()

def project(body):
    """Exact type projection and separate approximate feature set.

    JSON null, missing key, numeric zero and typed states remain distinct.
    Existing signed bodies and legacy ordinals are not changed.
    """
    features=Counter();count=0
    def emit(kind,path,value):
        features[canonical([kind,path,value]).decode()]+=1
    def walk(v,path,depth):
        nonlocal count
        count+=1
        if count>MAX_NODES or depth>MAX_DEPTH:raise ValueError("projection budget exceeded")
        if v is None:kind="json-null-untyped"
        elif type(v) is bool:kind="boolean"
        elif type(v) is int:kind="integer"
        elif type(v) is float:
            if not math.isfinite(v):raise ValueError("nonfinite value")
            kind="float"
        elif type(v) is str:kind="string"
        elif type(v) is list:kind="array"
        elif type(v) is dict:kind="object"
        else:raise ValueError("non-JSON type")
        emit("type",path,kind)
        if kind=="object":
            if any(type(k) is not str for k in v):raise ValueError("non-string key")
            state={k:v[k] for k in ("state","type","zero_type","null_type","epistemic_state","witness_state") if k in v and type(v[k]) is str}
            for k,s in state.items():
                emit("state",path+[k],s)
            return {"type":kind,"states":state,"fields":{k:walk(v[k],path+[k],depth+1) for k in sorted(v)}}
        if kind=="array":
            return {"type":kind,"items":[walk(x,path+[{"codec":"duo-meta-bijective-20/v1","token":ordinal(i)}],depth+1) for i,x in enumerate(v,1)]}
        out={"type":kind}
        if kind=="string" and v in TYPED_STATES:
            out["typed_state"]=v;emit("typed-state",path,v)
        # Tokens are candidate features, never authoritative state labels.
        if kind=="string":
            for token in re.findall(r"\w+",v.casefold())[:64]:
                if len(token)<=128:emit("token",[],token)
        elif kind in ("integer","float") and v==0:
            out["numeric_zero"]=True;emit("numeric-zero",path,kind)
        return out
    shape=walk(body,[],1)
    return shape,features

def binary_fingerprint(features):
    """Versioned 1024-bit feature-presence sketch; collisions are expected."""
    code=bytearray(BITS//8)
    for f in features:
        raw=hashlib.sha256(b"xavi-meta-feature/v1\x00"+f.encode()).digest()
        for offset in (0,4,8):
            bit=int.from_bytes(raw[offset:offset+4],"big")%BITS
            code[bit//8]|=1<<(bit%8)
    return bytes(code)

@dataclass(frozen=True)
class Candidate:
    source_id:str
    content_digest:str
    type_digest:str
    fingerprint:bytes

def candidate(source_id,body):
    if not isinstance(source_id,str) or not source_id or len(source_id)>512:raise ValueError("invalid source reference")
    raw=canonical(body)
    if len(raw)>2*1024*1024:raise ValueError("body budget exceeded")
    shape,features=project(body)
    return Candidate(source_id,digest("xavi-meta-content/v1",body),digest("xavi-meta-types/v1",shape),binary_fingerprint(features))

class CandidateIndex:
    """One in-memory, partition-scoped candidate index; single writer."""
    def __init__(self,partition,*,embedding_dim=None,embedding_space=None,capacity=100000):
        import faiss
        import numpy as np
        if not isinstance(partition,str) or not partition or len(partition)>256:raise ValueError("partition required")
        if type(capacity) is not int or not 1<=capacity<=100000:raise ValueError("invalid capacity")
        if embedding_dim is not None and (type(embedding_dim) is not int or not 1<=embedding_dim<=4096 or not isinstance(embedding_space,str) or not embedding_space):raise ValueError("embedding identity required")
        self.faiss,self.np=faiss,np
        self.partition=partition;self.capacity=capacity
        self.embedding_space=embedding_space;self.embedding_dim=embedding_dim
        self.binary=faiss.IndexBinaryFlat(BITS)
        self.dense=faiss.IndexFlatIP(embedding_dim) if embedding_dim else None
        self.rows=[];self.ids=set()
        self.poisoned=False

    def _vector(self,v,space):
        if self.dense is None or space!=self.embedding_space:raise ValueError("embedding space mismatch")
        x=self.np.asarray(v,dtype=self.np.float32)
        if x.shape!=(self.embedding_dim,) or not self.np.isfinite(x).all():raise ValueError("invalid embedding")
        norm=float(self.np.linalg.norm(x.astype(self.np.float64)))
        if not math.isfinite(norm) or norm<=0:raise ValueError("empty embedding")
        return self.np.ascontiguousarray((x.astype(self.np.float64)/norm).astype(self.np.float32).reshape(1,-1))

    def add(self,source_id,body,*,embedding=None,embedding_space=None):
        if self.poisoned:raise RuntimeError("rebuild candidate index")
        if source_id in self.ids:raise ValueError("duplicate source identity")
        if len(self.rows)>=self.capacity:raise RuntimeError("candidate capacity reached")
        row=candidate(source_id,body)
        vector=self._vector(embedding,embedding_space) if self.dense is not None else None
        if self.dense is None and embedding is not None:raise ValueError("dense index disabled")
        try:
            self.binary.add(self.np.frombuffer(row.fingerprint,dtype=self.np.uint8).reshape(1,-1).copy())
            if self.dense is not None:self.dense.add(vector)
            self.rows.append(row);self.ids.add(source_id)
        except BaseException:
            self.poisoned=True;raise
        return row

    def search(self,body,*,k=10,embedding=None,embedding_space=None):
        if self.poisoned:raise RuntimeError("rebuild candidate index")
        if type(k) is not int or not 1<=k<=100:raise ValueError("invalid k")
        q=candidate("query",body)
        hits={}
        def take(dist,ids,metric):
            for score,i in zip(dist[0],ids[0]):
                i=int(i)
                if i<0:continue
                row=self.rows[i]
                hit=hits.setdefault(i,{"source_id":row.source_id,"content_digest":row.content_digest,"type_digest":row.type_digest,"exact_content_match":row.content_digest==q.content_digest,"exact_type_match":row.type_digest==q.type_digest})
                hit[metric]=int(score) if metric=="hamming_distance" else float(score)
        if self.rows:
            dist,ids=self.binary.search(self.np.frombuffer(q.fingerprint,dtype=self.np.uint8).reshape(1,-1).copy(),min(k,len(self.rows)))
            take(dist,ids,"hamming_distance")
            if embedding is not None:
                dist,ids=self.dense.search(self._vector(embedding,embedding_space),min(k,len(self.rows))) if self.dense is not None else (None,None)
                if dist is None:raise ValueError("dense index disabled")
                take(dist,ids,"cosine_similarity")
        return {"schema":SCHEMA,"partition":self.partition,"authority":"candidate_observation_only","training_admission":"NotAdmitted","execution_authority":False,"signature_verified":False,"query_type_digest":q.type_digest,"candidates":list(hits.values())}
