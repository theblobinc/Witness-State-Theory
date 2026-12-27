import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("BYTES",len(src),"SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
print("has054","hdiv_discharge054" in src,"has053","contracting_iter_fixed_bundle053" in src,"has052","expanding_block_growth052" in src,"has034","coprime_pow_pow034" in src)
print("ENDS_END", src.rstrip().endswith("end CollatzLab"))
st=open(LAB+"/STATE.md").read()
print("STATE_TAIL:", st[-200:].replace("\n"," | "))
