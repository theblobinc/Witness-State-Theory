import json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(LAB + "/data/lean_028_summary.json"))
src = open(LAB + "/lean/CollatzWitness.lean").read()
st = open(LAB + "/STATE.md").read()
print(json.dumps({
 "lean028_compile_rc": d["compile_rc"], "promoted": d["promoted"],
 "summary_sha": d.get("lean_file_sha256_16"), "file_sha": hashlib.sha256(src.encode()).hexdigest()[:16],
 "lean_bytes": len(src), "no_sorry": "sorry" not in src,
 "STATE_028": "Lean 028-030 receipt" in st,
 "has_endpoint_shift": "endpoint_shift_traj028" in src,
 "has_coeff_unique": "coeff_unique029" in src,
 "has_genuine_prefix": "genuine_prefix030" in src,
 "du": d["du_math"]}))
