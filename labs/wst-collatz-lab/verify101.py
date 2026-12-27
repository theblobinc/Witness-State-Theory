import os, json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD086 %s TAIL086 %s" % (len(st), "086 P2 prefix" in st[:3000], "Lean 086 receipt" in st[-7000:]))
for f in ("data/lean_086_summary.json", "data/collatz_p2_search_086_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1500])
cw = os.path.join(LAB, "lean", "CollatzWitness.lean")
data = open(cw, "rb").read()
print("CW sha", hashlib.sha256(data).hexdigest(), "bytes", len(data), "has086", b"p2_search_package086" in data)
import subprocess
print(subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip())
