import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_050_summary.json"))
g=json.load(open(LAB+"/data/rnd_persistence_050_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has049":"first_crossing_persistence049" in src,"has050":"rnd_capped_at_crossing050" in src,"has050_L4":"rnd_persistence050" in src,"checks":g.get("all_checks_pass"),"rnd_cap_checks":g["own_trajectories"]["rnd_cap_checks"],"fc_desc":g["own_trajectories"]["first_crossing_descent"],"fc_nd":g["own_trajectories"]["first_crossing_nondescent"],"state_050":"Lean 050 receipt" in st,"doc_050":"Lean 050" in doc}))
