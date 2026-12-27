import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_045_summary.json"))
g=json.load(open(LAB+"/data/stable_045_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has044":"cum_rep044" in src,"has045":"stable_run045" in src,"has045_K6":"ones_never_stable045" in src,"stable_checks":g.get("all_checks_pass"),"steps":g.get("total_steps"),"stable_steps":g.get("stable_steps"),"state_045":"Lean 045 receipt" in st,"doc_045":"Lean 045" in doc}))
