from xavi_wg_faiss.temporal_chain_replay_v1 import replay_chain
from xavi_wg_faiss.temporal_meta_witness_v1 import make,transition_ref
from xavi_wg_faiss.reversible_semantic_projection_v1 import sign_replay
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.exceptions import InvalidSignature
import copy
key=Ed25519PrivateKey.from_private_bytes(bytes(range(32)))
ref=lambda c:"shake256-512:"+c*128
rows=[];scopes=[];head=None
for i,d in enumerate([8,32,128],1):
 s={"namespace":"test","policy_ref":ref("a"),"principal_ref":ref("b"),"predecessor_ref":head,"sequence":i}
 t={"clock_ref":ref("c"),"observed_at_ns":100+i,"source_time_num":i,"source_time_den":1,"uncertainty_ns":1}
 p=make({"value":i},temporal=t,scope=s,feature_dimension=d);sig=sign_replay(p,s,key)
 rows.append({"projection":p,"scope":s,"signature":sig});scopes.append(dict(s));head=transition_ref(p,s,sig)
def run(r=rows,s=scopes,h=head,k=key.public_key()):
 return replay_chain(r,expected_scopes=s,expected_head_ref=h,trusted_public_key=k)
out=run();assert out==run()
assert [x["object"]["value"] for x in out["objects"]]==[1,2,3]
assert out["receipt"]["full_chain_verified"] and not out["receipt"]["production_authority"]
assert not out["receipt"]["replay_uniqueness_verified"] and not out["receipt"]["current_policy_verified"]
def reject(fn):
 try:fn()
 except (ValueError,InvalidSignature):return
 raise AssertionError("invalid chain accepted")
reject(lambda:run(r=rows[:2],s=scopes[:2]))
reject(lambda:run(r=[rows[0],rows[2]],s=[scopes[0],scopes[2]]))
reject(lambda:run(h=ref("d")))
reject(lambda:run(k=Ed25519PrivateKey.generate().public_key()))
changed=copy.deepcopy(rows);changed[1]["projection"]["vector"][0]+=1
reject(lambda:run(r=changed))
changed=copy.deepcopy(scopes);changed[1]["policy_ref"]=ref("e")
reject(lambda:run(s=changed))
print("PASS: anchored full-chain replay, deterministic receipt, variable dimensions, truncation/gap/tamper/wrong-key/policy rejection; no admission authority")
