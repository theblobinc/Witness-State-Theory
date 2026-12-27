import json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(LAB + "/data/lean_027_summary.json"))
src = open(LAB + "/lean/CollatzWitness.lean").read()
st = open(LAB + "/STATE.md").read()
rm = open(LAB + "/ROADMAP.md").read()
mr = json.load(open(LAB + "/data/minreal_001_summary.json"))
cz = json.load(open(LAB + "/data/census_002_summary.json"))
print(json.dumps({
 "lean027_compile_rc": d["compile_rc"], "promoted": d["promoted"],
 "summary_sha": d.get("lean_file_sha256_16"), "file_sha": hashlib.sha256(src.encode()).hexdigest()[:16],
 "lean_bytes": len(src), "no_sorry": "sorry" not in src,
 "STATE_campaign": "Minimum-realizer campaign adopted" in st,
 "STATE_027": "Lean 027 receipt" in st,
 "ROADMAP_campaign": "Recursive Minimum Realizers" in rm,
 "census_last_ge": cz.get("last_ge_max"), "census_fd60975": cz.get("first_descent_60975"),
 "census_old_key_gone": "nondesc_max" not in cz,
 "minreal_tests": mr["cross_validation"], "minreal_engine_sha": mr["engine_sha256_16"],
 "doc_exists_bytes": len(open(LAB + "/docs/MINIMUM_REALIZERS.md").read()),
 "du": d["du_math"]}))
