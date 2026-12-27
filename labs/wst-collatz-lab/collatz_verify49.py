import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
sha=hashlib.sha256(src.encode()).hexdigest()[:16]
s=json.load(open(LAB+"/data/lean_053_summary.json"))
cs=json.load(open(LAB+"/data/contracting_iter_fixed_053_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16": sha, "summary_sha": s.get("lean_file_sha256_16"), "promoted": s.get("promoted"),
 "has052": "expanding_block_growth052" in src, "has053": "contracting_iter_fixed_eq053" in src,
 "has053_L5": "contracting_iter_fixed_bundle053" in src, "no_sorry": s.get("no_sorry_admit"),
 "total_cases": cs.get("total_cases"), "total_candidates": cs.get("total_candidates"),
 "verified": cs.get("verified_candidates"),
 "state_053": "Lean 053" in st, "doc_053": "Lean 053" in doc}))
