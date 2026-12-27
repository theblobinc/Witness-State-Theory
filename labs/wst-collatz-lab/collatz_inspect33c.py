import os, json, hashlib
MATH = "/datastore2/xavi-wg/math"
LAB = MATH + "/wst-collatz-lab"
for f in sorted(os.listdir(MATH)):
    if "collatz" in f and ("33" in f or "verify" in f):
        print("MATHROOT", f, os.path.getsize(os.path.join(MATH, f)))
sp = LAB + "/data/lean_033_summary.json"
print("SUMMARY_EXISTS", os.path.exists(sp))
if os.path.exists(sp):
    print(open(sp).read()[:1500])
src = open(LAB + "/lean/CollatzWitness.lean").read()
print("LEAN_SHA16", hashlib.sha256(src.encode()).hexdigest()[:16], "BYTES", len(src))
print("HAS034", "expanding_block_excluded034" in src)
print("WORK033_EXISTS", os.path.exists(LAB + "/lean/Work033.lean"))
print("BLOCK034_MATHROOT", os.path.exists(MATH + "/collatz_block034.txt"), "BLOCK035_MATHROOT", os.path.exists(MATH + "/collatz_block035.txt"))
print("STATE_033", "Lean 033-035 receipt" in open(LAB + "/STATE.md").read())
