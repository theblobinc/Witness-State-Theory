import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
sha=hashlib.sha256(src.encode()).hexdigest()[:16]
s=json.load(open(LAB+"/data/lean_052_summary.json"))
cs=json.load(open(LAB+"/data/expanding_block_growth_052_summary.json"))
st=open(LAB+"/STATE.md").read(); doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print(json.dumps({"file_sha16": sha, "summary_sha": s.get("lean_file_sha256_16"), "promoted": s.get("promoted"),
 "has051": "exclusion_growth051" in src, "has052": "expanding_block_growth052" in src,
 "has052_L3": "expanding_block_growth_combined052" in src, "no_sorry": s.get("no_sorry_admit"),
 "block12_R": cs["expanding_blocks"]["(1, 2)"]["rows"] and [r["R"] for r in cs["expanding_blocks"]["(1, 2)"]["rows"]],
 "state_052": "Lean 052" in st, "doc_052": "Lean 052" in doc}))
