import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
sha=hashlib.sha256(src.encode()).hexdigest()[:16]
s=json.load(open(LAB+"/data/lean_054_summary.json"))
cs=json.load(open(LAB+"/data/hdiv_discharge_054_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16": sha, "summary_sha": s.get("lean_file_sha256_16"), "promoted": s.get("promoted"),
 "has053": "contracting_iter_fixed_bundle053" in src, "has054": "hdiv_discharge054" in src,
 "has054_L4": "expanding_block_growth_discharge054" in src, "no_sorry": s.get("no_sorry_admit"),
 "total_cases": cs.get("total_cases"), "all_checks_pass": cs.get("all_checks_pass"),
 "state_054": "Lean 054" in st, "doc_054": "Lean 054" in doc}))
