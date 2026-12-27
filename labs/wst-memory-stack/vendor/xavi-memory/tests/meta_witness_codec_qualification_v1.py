from xavi_wg_faiss.meta_witness_codec_v1 import encode,decode,sign,verify,signing_message
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
import faiss,numpy as np,copy
objects=[{"type":"task","id":1},{"type":"source","name":"café","parts":[1,2,{"ok":True}]}]
a,b=map(encode,objects)
assert a["state"]["dimension"]!=b["state"]["dimension"]
assert encode({"id":1,"type":"task"})==a
key=Ed25519PrivateKey.from_private_bytes(bytes(range(32))) # public synthetic fixture, never deployment identity
for obj,e in zip(objects,[a,b]):
 d=e["state"]["dimension"]
 index=faiss.IndexFlatL2(d)
 index.add(np.asarray([e["vector"]],dtype=np.float32))
 reconstructed=index.reconstruct(0).tolist()
 recovered={"state":e["state"],"vector":reconstructed}
 assert decode(recovered)==obj
 assert signing_message(recovered)==signing_message(e)
 sig=sign(e,key)
 assert sig==sign(recovered,key) and verify(recovered,sig,key.public_key())
 tampered=copy.deepcopy(e);tampered["vector"][0]=1
 try:decode(tampered)
 except (ValueError,UnicodeError):pass
 else:raise AssertionError("tamper accepted")
for obj in [{"v":float("nan")},{"v":1.2},{"v":(1,2)},{"v":"e\u0301"}]:
 try:encode(obj)
 except ValueError:pass
 else:raise AssertionError("invalid canonical input accepted")
print("PASS: canonical order, variable dimensions, exact FAISS readback, SHAKE commitments, deterministic Ed25519 signatures, tamper rejection")
