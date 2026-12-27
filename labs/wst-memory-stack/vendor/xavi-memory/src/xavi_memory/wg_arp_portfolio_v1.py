# SPDX-License-Identifier: MIT
"""Immutable NFS ARP portfolio candidates, rebuilt from committed float32 bytes.
No serialized FAISS binaries or private signing keys. A deployment-owned
current portfolio pin, access decision, witness resolver and revocation state
are required to serve. Caller must authenticate those inputs independently.
"""
from __future__ import annotations
import json
from pathlib import Path
import numpy as np
from . import wg_representation_contract_v1 as t
from .wg_arp_faiss_bridge_v1 import bind,profile
from .wg_arp_witness_readback_v1 import verify
from .wg_faiss_content_store_v1 import _private_dir,_publish,_read

SCHEMA="xavi-wg/arp-portfolio/v1"
def _scope(namespace,split):
    if not isinstance(namespace,str) or not 1<=len(namespace)<=256 or split not in ("development","heldout","review_only","operational"):raise ValueError("scope")
    return dict(namespace=namespace,split=split)
def _path(root,ref):
    if not t.ref_ok(ref):raise ValueError("ref")
    return root/(ref.split(":")[1]+".json")
def _record(space,values,attrs,byte_budget):
    b,a=bind(space,values,byte_budget=byte_budget,**attrs)
    r=dict(schema="xavi-wg/arp-portfolio-record/v1",space=space,binding=b,vector_f32le=a.tobytes().hex())
    return dict(r,record_ref=t.commit("PORTFOLIO-RECORD",t.canon(r)))
def _load_record(root,ref,remaining):
    r=json.loads(_read(_path(root,ref)));body={k:v for k,v in r.items() if k!="record_ref"}
    if r.get("schema")!="xavi-wg/arp-portfolio-record/v1" or r.get("record_ref")!=ref or t.commit("PORTFOLIO-RECORD",t.canon(body))!=ref:raise ValueError("record_integrity")
    s=t.checked_space(r["space"]);b=r["binding"];d=s["dimension"]
    if 4*d>remaining or len(r["vector_f32le"])!=8*d:raise ValueError("vector_budget")
    raw=bytes.fromhex(r["vector_f32le"]);a=np.frombuffer(raw,dtype="<f4")
    p=profile(s,b["arp"]["profile"]["encoder_id"])
    if not np.isfinite(a).all() or b["typed_binding"]["vector_ref"]!=t.commit("VECTOR",s["space_ref"].encode(),raw) or b["arp"]["vector_digest"]!=p.vector_digest(a.tolist(),max_dimension=remaining//4):raise ValueError("vector_integrity")
    bb={k:v for k,v in b.items() if k!="binding_ref"}
    if b["binding_ref"]!=t.commit("ARP-BRIDGE",t.canon(bb)):raise ValueError("binding_integrity")
    return s,b,a
def publish(root,entries,*,namespace,split,sequence,predecessor_ref,byte_budget,max_records=4096):
    root=Path(root);_private_dir(root);scope=_scope(namespace,split)
    if type(sequence) is not int or not 1<=sequence<=2**53-1 or (sequence==1 and predecessor_ref is not None) or (sequence>1 and not t.ref_ok(predecessor_ref)):raise ValueError("sequence")
    if type(byte_budget) is not int or byte_budget<4 or type(max_records) is not int or not 1<=max_records<=4096 or not isinstance(entries,list) or not 1<=len(entries)<=max_records:raise ValueError("budget")
    records=[];seen=set();used=0
    for entry in entries:
        s=t.checked_space(entry["space"]);d=s["dimension"]
        if used+4*d>byte_budget:raise ValueError("portfolio_budget")
        r=_record(s,entry["values"],entry["attrs"],byte_budget-used)
        # Bound serialized record sizes before any publication.
        if len(t.canon(r))>2*1024*1024:raise ValueError("record_budget")
        b=r["binding"];k=(s["space_ref"],b["arp"]["profile"]["encoder_id"],b["arp"]["object_id"],b["source_ref"],b["arp"]["witness_ref"])
        if k in seen:raise ValueError("duplicate_representation")
        seen.add(k);used+=4*d;records.append(r)
    m=dict(schema=SCHEMA,scope=scope,sequence=sequence,predecessor_ref=predecessor_ref,records=sorted(r["record_ref"] for r in records),raw_vector_bytes=used,production_authority=False)
    ref=t.commit("PORTFOLIO",t.canon(m))
    for r in records:_publish(_path(root,r["record_ref"]),t.canon(r))
    _publish(_path(root,ref),t.canon(dict(m,portfolio_ref=ref)))
    return dict(m,portfolio_ref=ref)
class RestoredPortfolio:
    def __init__(self,root,*,namespace,split,external_portfolio_ref,byte_budget,max_records=4096):
        import faiss
        root=Path(root);_private_dir(root);self.scope=_scope(namespace,split)
        if type(byte_budget) is not int or byte_budget<4 or type(max_records) is not int or not 1<=max_records<=4096:raise ValueError("budget")
        m=json.loads(_read(_path(root,external_portfolio_ref)));body={k:v for k,v in m.items() if k!="portfolio_ref"}
        if m.get("schema")!=SCHEMA or m.get("scope")!=self.scope or m.get("portfolio_ref")!=external_portfolio_ref or t.commit("PORTFOLIO",t.canon(body))!=external_portfolio_ref or m.get("production_authority") is not False:raise ValueError("portfolio_integrity")
        refs=m["records"]
        if not isinstance(refs,list) or not 1<=len(refs)<=max_records or len(set(refs))!=len(refs) or refs!=sorted(refs):raise ValueError("records")
        self._ref=external_portfolio_ref;self._budget=byte_budget;self._spaces={};used=0
        for ref in refs:
            s,b,a=_load_record(root,ref,byte_budget-used)
            p=profile(s,b["arp"]["profile"]["encoder_id"]);key=p.partition
            if key not in self._spaces:self._spaces[key]=dict(space=s,index=faiss.IndexFlatIP(s["dimension"]),rows=[])
            e=self._spaces[key];e["index"].add(a.reshape(1,-1));e["rows"].append(b);used+=a.nbytes
        if used!=m["raw_vector_bytes"]:raise ValueError("portfolio_size")
    def search(self,space,values,*,encoder_id,external_portfolio_ref,principal_ref,policy_head_ref,now,resolve,authorize,k=10):
        """Resolvers are injected by trusted service, not remote query payloads.
        Filter before scoring to avoid unauthorized hits crowding out results.
        Each eligible vector is cryptographically read back from actual FAISS.
        """
        if external_portfolio_ref!=self._ref:raise ValueError("portfolio_head_changed")
        if not callable(resolve) or not callable(authorize) or type(k) is not int or not 1<=k<=100:raise ValueError("query_contract")
        p=profile(space,encoder_id);e=self._spaces.get(p.partition)
        if e is None or e["space"]!=space:raise ValueError("unknown_space")
        q=t.vector(space,values,byte_budget=self._budget);hits=[]
        for i,b in enumerate(e["rows"]):
            if authorize(self.scope,principal_ref,b) is not True:continue
            try:
                ctx=resolve(b["arp"]["witness_ref"],b["binding_ref"])
                if not isinstance(ctx,dict):continue
                v=e["index"].reconstruct(i)
                checked=verify(b,space,v,ctx["receipt"],trusted_public_key=ctx["trusted_public_key"],issuer_ref=ctx["issuer_ref"],namespace=self.scope["namespace"],split=self.scope["split"],principal_ref=principal_ref,current_policy_head_ref=policy_head_ref,revoked_refs=ctx["revoked_refs"],now=now,byte_budget=self._budget)
                score=float(np.dot(q.astype(np.float64),v.astype(np.float64)))
                hits.append(dict(binding_ref=b["binding_ref"],object_ref=b["arp"]["object_id"],readback_ref=checked["readback_ref"],score_hex=score.hex()))
            except (ValueError,KeyError,TypeError):continue
        hits.sort(key=lambda x:(-float.fromhex(x["score_hex"]),x["binding_ref"]))
        r=dict(schema="xavi-wg/arp-portfolio-search/v1",portfolio_ref=self._ref,space_ref=space["space_ref"],scope=dict(self.scope),candidates=hits[:k],external_head_authenticated_here=False,production_authority=False,semantic_truth_verified=False)
        return dict(r,retrieval_ref=t.commit("PORTFOLIO-SEARCH",t.canon(r)))
