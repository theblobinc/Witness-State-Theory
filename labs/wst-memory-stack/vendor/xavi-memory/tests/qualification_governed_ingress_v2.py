# Synthetic dependency-boundary qualification; not a live policy or database test.
import hashlib,copy
from xavi_memory import wg_representation_contract_v1 as t
from xavi_memory.temporal_meta_witness_v1 import make,transition_ref
from xavi_memory.reversible_semantic_projection_v1 import sign_replay
from xavi_memory.governed_ingress_v2 import GovernedIngress,router_witnesses
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
import faiss,numpy as np
ref=lambda c:"shake256-512:"+c*128
key=Ed25519PrivateKey.from_private_bytes(bytes(range(32)))
obj={"type":"source","body":"python tests"}
principal=ref("b")
s={"namespace":"test","policy_ref":ref("a"),"principal_ref":principal,"predecessor_ref":None,"sequence":1}
time={"clock_ref":ref("c"),"observed_at_ns":100,"source_time_num":1,"source_time_den":1,"uncertainty_ns":1}
p=make(obj,temporal=time,scope=s,feature_dimension=32);sig=sign_replay(p,s,key);head=transition_ref(p,s,sig)
rows=[{"projection":p,"scope":s,"signature":sig}]
request_ref="shake256-512:"+hashlib.shake_256(t.canon(obj)).hexdigest(64)
class Search:
 def __init__(self):self.calls=0;self.bad=False;self.empty=False
 def search(self,space,values,*,encoder_id,principal_ref,k):
  self.calls+=1
  assert principal_ref==principal and space["dimension"]==32 and encoder_id=="fixture"
  v=t.vector(space,values,byte_budget=4096)
  i=faiss.IndexFlatIP(32);i.add(v.reshape(1,-1));scores,ids=i.search(v.reshape(1,-1),1)
  assert ids[0,0]==0
  h={"binding_ref":ref("d"),"object_ref":ref("e"),"readback_ref":ref("f"),"score_hex":float(scores[0,0]).hex()}
  out={"schema":"xavi-wg/arp-portfolio-search/v1","scope":{"namespace":"test","split":"development"},"space_ref":space["space_ref"],"portfolio_ref":ref("1"),"candidates":[] if self.empty else [h],"production_authority":False}
  out["retrieval_ref"]=t.commit("PORTFOLIO-SEARCH",t.canon(out))
  r={"schema":"xavi-wg/arp-current-search/v1","result":out,"head_ref":ref("2"),"head_pin_signature_verified":True,"selected_candidate_access_rechecked":True,"production_authority":False}
  r["receipt_ref"]=t.commit("CURRENT-SEARCH",t.canon(r))
  if self.bad:r["head_ref"]=ref("3")
  return r
search=Search()
def facts(hit,h,p):
 return dict(binding_ref=hit["binding_ref"],readback_ref=hit["readback_ref"],head_ref=h,principal_ref=p,witness_ref=ref("4"),group_id=ref("5"),categories=["coding"],confidence_ppm=600000,provenance_ppm=700000,freshness_ppm=800000)
def adapter(gate=lambda *a:True,resolver=facts):
 return GovernedIngress(current_search=search,resolve_verified_fact=resolver,verify_current_admission=gate,model_ref=ref("6"),type_domain_ref=ref("7"),encoder_id="fixture",namespace="test",split="development")
def prep(a=None,r=request_ref,ctx=obj,profile=p["state"]["profile_ref"]):
 return (a or adapter()).prepare(rows,expected_scopes=[s],expected_head_ref=head,trusted_public_key=key.public_key(),principal_ref=principal,request_object_ref=r,context=ctx,expected_profile_ref=profile)
def reject(fn):
 try:fn()
 except ValueError:return
 raise AssertionError("invalid path accepted")
plan=prep();assert plan==prep()
assert plan["status"]=="evidence_available" and not plan["production_authority"] and not plan["atomic_admission_verified"]
w=router_witnesses(plan,authenticate_and_recheck=lambda p:p==plan)
assert w[0]["confidence"]==0.6 and w[0]["freshness"]==0.8
reject(lambda:router_witnesses(plan,authenticate_and_recheck=lambda p:False))
forged=copy.deepcopy(plan);forged["facts"][0]["confidence_ppm"]=1000000
forged.pop("plan_ref");forged["plan_ref"]=t.commit("GOVERNED-INGRESS-V2",t.canon(forged))
reject(lambda:router_witnesses(forged,authenticate_and_recheck=lambda p:p==plan))
n=search.calls;reject(lambda:prep(adapter(gate=lambda *a:False)));assert search.calls==n
reject(lambda:prep(r=ref("9")));assert search.calls==n
reject(lambda:prep(ctx={"type":"source","body":"changed"}));assert search.calls==n
reject(lambda:prep(profile=ref("8")));assert search.calls==n
search.bad=True;reject(prep);search.bad=False
reject(lambda:prep(adapter(resolver=lambda *a:dict(facts(*a),principal_ref=ref("9")))))
search.empty=True;assert prep()["status"]=="no_verified_semantic_facts"
print("PASS: independently pinned profile and exact context, signed request binding, native FAISS feature retrieval fixture, receipt integrity, explicit empty evidence, fact scope, pre/post gate denial, forged plan rejection; no live authority")
