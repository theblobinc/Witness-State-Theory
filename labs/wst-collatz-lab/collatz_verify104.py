import os, json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD089 %s TAIL089 %s" % (len(st), "089 residual attack" in st[:3000], "Lean 089 receipt" in st[-7000:]))
for f in ("data/lean_089_summary.json", "data/collatz_bound_089_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1500])
cw = os.path.join(LAB, "lean", "CollatzWitness.lean")
data = open(cw, "rb").read()
print("CW sha", hashlib.sha256(data).hexdigest(), "bytes", len(data), "has089", b"residual_attack_package089" in data)
import subprocess
print(subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip())
