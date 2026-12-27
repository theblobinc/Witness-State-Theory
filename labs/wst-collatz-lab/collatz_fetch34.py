import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("BYTES",len(src),"SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
print("has033","blockIter_formula033" in src,"has034","expanding_block_excluded034" in src,"has035","fixed_point_eq035" in src,"has036","nondescent_ineq036" in src)
print("ENDS_END", src.rstrip().endswith("end CollatzLab"))
st=open(LAB+"/STATE.md").read()
print("STATE_BYTES",len(st))
print(st[-600:])
