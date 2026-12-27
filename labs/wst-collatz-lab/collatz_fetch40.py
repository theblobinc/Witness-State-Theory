import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("BYTES",len(src),"SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
print("has044","cum_rep044" in src,"has043","empty_persists043" in src)
print("HEAD",repr(src[:300]))
print("ENDS_END", src.rstrip().endswith("end CollatzLab"))
st=open(LAB+"/STATE.md").read()
print("STATE_BYTES",len(st))
print(st[-250:])
