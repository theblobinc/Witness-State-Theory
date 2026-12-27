import os, json, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
for f in ["data/lean_078_summary.json", "data/collatz_p1p2_078_summary.json", "data/lean_078_compile.log", "lean/Work078.lean", "lean/block078.txt"]:
    p = os.path.join(LAB, f)
    print(f, os.path.exists(p), os.path.getsize(p) if os.path.exists(p) else None)
src = open(os.path.join(LAB, "lean", "CollatzWitness.lean")).read()
print("078_in_promoted_file", "p1_p2_core_package078" in src)
summ = os.path.join(LAB, "data", "lean_078_summary.json")
if os.path.exists(summ):
    d = json.load(open(summ))
    print(json.dumps({k: d.get(k) for k in ("promoted", "compile_rc", "candidate_sha256_full", "hash_match", "axioms_clean")}))
    print("COMPILE_TAIL", (d.get("compile_output_tail") or "")[-1500:])
else:
    p = subprocess.run(["/usr/bin/python3", "/datastore2/xavi-wg/math/collatz_lean78.py"], capture_output=True, text=True, timeout=1500, cwd="/datastore2/xavi-wg/math/wst-collatz-lab/lean")
    print("DRIVER_RERUN_RC", p.returncode)
    print("OUT_TAIL", (p.stdout or "")[-1200:])
    print("ERR_TAIL", (p.stderr or "")[-1800:])
