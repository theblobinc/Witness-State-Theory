import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("BYTES",len(src),"SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
print("has036","nondescent_ineq036" in src,"has037","combined_upper037" in src,"has038","dual_bound_excludes038" in src,"has039","periodic_expanding_excluded039" in src)
print("ENDS_END", src.rstrip().endswith("end CollatzLab"))
st=open(LAB+"/STATE.md").read()
print("STATE_BYTES",len(st))
print(st[-500:])
