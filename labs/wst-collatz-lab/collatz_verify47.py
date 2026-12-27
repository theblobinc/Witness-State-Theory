import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_051_summary.json"))
g=json.load(open(LAB+"/data/exclusion_growth_051_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has050":"rnd_persistence050" in src,"has051":"excluded_bound_below_rnd051" in src,"has051_L4":"exclusion_growth_combined051" in src,"checks":g.get("all_checks_pass"),"crossing_steps":g["own_trajectories"]["crossing_steps"],"excl":g["own_trajectories"]["exclusion_at_crossing"],"mono_checks":g["own_trajectories"]["mono_R_checks"],"state_051":"Lean 051 receipt" in st,"doc_051":"Lean 051" in doc}))
