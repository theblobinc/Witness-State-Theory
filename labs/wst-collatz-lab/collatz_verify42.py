import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_046_summary.json"))
g=json.load(open(LAB+"/data/stable_upper_046_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has045":"stable_run045" in src,"has046":"stable_run_length_bound046" in src,"has046_L4":"stable_run_empty_persists046" in src,"checks":g.get("all_checks_pass"),"l1":g["own_trajectories"]["l1_hyp"],"l2":g["own_trajectories"]["l2_hyp"],"runs":g["own_trajectories"]["stable_runs"],"state_046":"Lean 046 receipt" in st,"doc_046":"Lean 046" in doc}))
