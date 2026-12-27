from xavi_wg_faiss.reversible_semantic_projection_v1 import project,reverse,search_vector,sign_replay,verify_replay
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.exceptions import InvalidSignature
import faiss,numpy as np,copy
key=Ed25519PrivateKey.from_private_bytes(bytes(range(32)))
obj={"type":"source","body":"café code witness","meta":{"count":7}}
scope={"namespace":"synthetic-test","policy_ref":"shake256-512:"+"a"*128,"principal_ref":"shake256-512:"+"b"*128,"predecessor_ref":None,"sequence":1}
for d in (8,32,128):
 p=project(obj,feature_dimension=d)
 assert p==project({"meta":{"count":7},"body":"café code witness","type":"source"},feature_dimension=d)
 ix=faiss.IndexFlatL2(p["state"]["dimension"])
 ix.add(np.array([p["vector"]],dtype=np.float32))
 q={"state":p["state"],"vector":ix.reconstruct(0).tolist()}
 assert reverse(q)==obj and len(search_vector(q))==d
 sig=sign_replay(p,scope,key);assert sign_replay(q,scope,key)==sig
 receipt=verify_replay(q,scope,sig,trusted_public_key=key.public_key(),expected_scope=scope)
 assert receipt["replay_verified"] and not receipt["production_authority"] and receipt["witness_gate_required"]
 bad=copy.deepcopy(q);bad["vector"][0]+=1
 try:reverse(bad)
 except ValueError:pass
 else:raise AssertionError("feature tampering")
 wrong=dict(scope,namespace="different")
 try:verify_replay(q,scope,sig,trusted_public_key=key.public_key(),expected_scope=wrong)
 except ValueError:pass
 else:raise AssertionError("wrong scope accepted")
 try:verify_replay(q,wrong,sig,trusted_public_key=key.public_key(),expected_scope=wrong)
 except InvalidSignature:pass
 else:raise AssertionError("signature replay across scope accepted")
assert project(obj,feature_dimension=8)["state"]["projection_ref"]!=project(obj,feature_dimension=32)["state"]["projection_ref"]
print("PASS: reversible features+residual, variable dimensions, exact FAISS replay, scoped signatures, tamper rejection, no execution authority")
