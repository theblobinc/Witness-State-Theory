from xavi_wg_faiss.temporal_meta_witness_v1 import make,verify_transition,transition_ref
from xavi_wg_faiss.reversible_semantic_projection_v1 import sign_replay,reverse
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
import faiss,numpy as np
key=Ed25519PrivateKey.from_private_bytes(bytes(range(32)))
ref=lambda c:"shake256-512:"+c*128
s={"namespace":"test","policy_ref":ref("a"),"principal_ref":ref("b"),"predecessor_ref":None,"sequence":1}
t={"clock_ref":ref("c"),"observed_at_ns":100,"source_time_num":3,"source_time_den":2,"uncertainty_ns":1}
p=make({"value":1},temporal=t,scope=s,feature_dimension=16)
sig=sign_replay(p,s,key)
r=verify_transition(p,s,sig,trusted_public_key=key.public_key(),expected_scope=s)
assert r["temporal_link_verified"] and not r["production_authority"]
s2=dict(s,sequence=2,predecessor_ref=transition_ref(p,s,sig))
t2=dict(t,observed_at_ns=101,source_time_num=1) # late source event, increasing observation time
p2=make({"value":2},temporal=t2,scope=s2,feature_dimension=32)
i=faiss.IndexFlatL2(p2["state"]["dimension"]);i.add(np.array([p2["vector"]],dtype=np.float32))
q={"state":p2["state"],"vector":i.reconstruct(0).tolist()}
assert reverse(q)["temporal"]==t2
prior={"projection":p,"scope":s,"signature":sig}
r=verify_transition(q,s2,sign_replay(q,s2,key),trusted_public_key=key.public_key(),expected_scope=s2,prior=prior)
assert r["temporal_link_verified"] and not r["freshness_verified"] and not r["full_chain_verified"]
for bads,badt in [(dict(s2,predecessor_ref=ref("d")),t2),(s2,dict(t2,observed_at_ns=99))]:
 bad=make({"value":2},temporal=badt,scope=bads,feature_dimension=32)
 try:verify_transition(bad,bads,sign_replay(bad,bads,key),trusted_public_key=key.public_key(),expected_scope=bads,prior=prior)
 except ValueError:pass
 else:raise AssertionError("invalid transition accepted")
print("PASS: temporal exact replay, rational source time, signed predecessor, variable dimension, late events, regression rejection, no gate authority")
