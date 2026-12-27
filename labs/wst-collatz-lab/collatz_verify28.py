import json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(LAB + "/data/lean_025_summary.json"))
src = open(LAB + "/lean/CollatzWitness.lean").read()
st = open(LAB + "/STATE.md").read()
print(json.dumps({"compile_rc": d["compile_rc"], "promoted": d["promoted"],
  "summary_sha": d.get("lean_file_sha256_16"), "file_sha": hashlib.sha256(src.encode()).hexdigest()[:16],
  "bytes": len(src), "STATE_HAS_025": "Lean 025 receipt" in st, "du": d["du_math"]}))
