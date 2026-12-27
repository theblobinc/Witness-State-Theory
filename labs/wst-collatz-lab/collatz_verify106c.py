import os, json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD091 %s TAIL091 %s" % (len(st), "091 q=0 genuine-residue" in st[:3000], "Lean 091 receipt" in st[-7000:]))
for f in ("data/lean_091_summary.json", "data/collatz_bound_091_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1500])
cw = os.path.join(LAB, "lean", "CollatzWitness.lean")
data = open(cw, "rb").read()
print("CW sha", hashlib.sha256(data).hexdigest(), "bytes", len(data), "has091", b"q0_classification_package091" in data)
import subprocess
print(subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip())
