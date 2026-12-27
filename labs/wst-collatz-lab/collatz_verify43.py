import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_047_summary.json"))
g=json.load(open(LAB+"/data/crossing_drop_047_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has046":"stable_run_length_bound046" in src,"has047":"nd_bound047" in src,"has047_L5":"first_drop_bounds047" in src,"checks":g.get("all_checks_pass"),"nd_instances":g["own_trajectories"]["nd_crossing_instances"],"forced":g["own_trajectories"]["descent_forced_ok"],"drops":g["own_trajectories"]["drop_steps"],"state_047":"Lean 047 receipt" in st,"doc_047":"Lean 047" in doc}))
