import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
sha=hashlib.sha256(src.encode()).hexdigest()[:16]
s=json.load(open(LAB+"/data/lean_055_summary.json"))
cs=json.load(open(LAB+"/data/collatz_coprime_055_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16": sha, "summary_sha": s.get("lean_file_sha256_16"), "promoted": s.get("promoted"),
 "has054": "hdiv_discharge054" in src, "has055": "collatz_expanding_bundle055" in src,
 "has055_L0": "coprime_collatz055" in src, "has_helper": "two_le_two_pow055" in src, "no_sorry": s.get("no_sorry_admit"),
 "total_cases": cs.get("total_cases"), "all_checks_pass": cs.get("all_checks_pass"),
 "state_055": "Lean 055" in st, "doc_055": "Lean 055" in doc, "du": s.get("du_math")}))
