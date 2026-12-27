import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
s=json.load(open(LAB+"/data/lean_043_summary.json"))
p=json.load(open(LAB+"/data/persist_043_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":s.get("lean_file_sha256_16"),"promoted":s.get("promoted"),"has042":"nd_single_in_all_intervals042" in src,"has043":"empty_persists043" in src,"has043_I5":"empty_persists_unbounded043" in src,"persist_checks":p.get("all_checks_pass"),"prefixes":p.get("prefixes_checked"),"state_043":"Lean 043 receipt" in st,"doc_043":"Lean 043" in doc}))
