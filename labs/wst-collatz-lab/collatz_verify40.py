import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_044_summary.json"))
g=json.load(open(LAB+"/data/growth_044_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has043":"empty_persists043" in src,"has044":"cum_rep044" in src,"has044_J8":"ones_unbounded044" in src,"growth_checks":g.get("all_checks_pass"),"cum_steps":g.get("cum_prefix_steps_checked"),"state_044":"Lean 044 receipt" in st,"doc_044":"Lean 044" in doc}))
