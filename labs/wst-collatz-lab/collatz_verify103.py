import os, json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD088 %s TAIL088 %s" % (len(st), "088 bound attack" in st[:3000], "Lean 088 receipt" in st[-7000:]))
for f in ("data/lean_088_summary.json", "data/collatz_bound_088_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1500])
cw = os.path.join(LAB, "lean", "CollatzWitness.lean")
data = open(cw, "rb").read()
print("CW sha", hashlib.sha256(data).hexdigest(), "bytes", len(data), "has088", b"bound_attack_package088" in data)
import subprocess
print(subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip())
