import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("BYTES",len(src),"SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
print("has049","first_crossing_persistence049" in src,"has048","crossing_dichotomy048" in src)
print("ENDS_END", src.rstrip().endswith("end CollatzLab"))
st=open(LAB+"/STATE.md").read()
print("STATE_BYTES",len(st))
print(st[-250:])
