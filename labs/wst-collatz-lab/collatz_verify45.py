import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_049_summary.json"))
g=json.load(open(LAB+"/data/crossing_persistence_049_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has048":"crossing_dichotomy048" in src,"has049":"cap_chain049" in src,"has049_L5":"first_crossing_persistence049" in src,"checks":g.get("all_checks_pass"),"persist":g["own_trajectories"]["persistence_checks"],"fc_desc":g["own_trajectories"]["first_crossing_descent"],"fc_nd":g["own_trajectories"]["first_crossing_nondescent"],"state_049":"Lean 049 receipt" in st,"doc_049":"Lean 049" in doc}))
