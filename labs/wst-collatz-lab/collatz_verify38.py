import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_042_summary.json"))
nd=json.load(open(LAB+"/data/nd_042_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has041":"irr_down041" in src,"has042":"nd_single_in_all_intervals042" in src,"has042_H5":"nd_empty_imp_unbounded042" in src,"nd_checks":nd.get("all_checks_pass"),"nd_prefixes":nd.get("prefixes_checked"),"state_042":"Lean 042 receipt" in st,"doc_042":"Lean 042" in doc}))
