import json, hashlib, os
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
MATH="/datastore2/xavi-wg/math"
for p in [MATH+"/collatz_block053.txt", MATH+"/collatz_lean49.py", LAB+"/data/lean_053_summary.json", LAB+"/lean/Work053.lean"]:
    print(p, os.path.exists(p), os.path.getsize(p) if os.path.exists(p) else None)
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("SHA16", hashlib.sha256(src.encode()).hexdigest()[:16], "has053", "contracting_iter_fixed053" in src)
sp = LAB+"/data/lean_053_summary.json"
if os.path.exists(sp):
    s=json.load(open(sp)); print("SUMMARY", json.dumps({k: s.get(k) for k in ("compile_rc","promoted","lean_file_sha256_16","total_cases","total_candidates")}))
