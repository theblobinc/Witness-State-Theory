import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_048_summary.json"))
g=json.load(open(LAB+"/data/crossing_dichotomy_048_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has047":"nd_bound047" in src,"has048":"descent_iff048" in src,"has048_L5":"crossing_dichotomy048" in src,"checks":g.get("all_checks_pass"),"dich":g["own_trajectories"]["dichotomy_checks"],"fc_desc":g["own_trajectories"]["first_crossing_descent"],"fc_nd":g["own_trajectories"]["first_crossing_nondescent"],"state_048":"Lean 048 receipt" in st,"doc_048":"Lean 048" in doc}))
