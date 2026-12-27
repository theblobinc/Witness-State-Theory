import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD084 %s TAIL084 %s" % (len(st), "084 stabilized" in st[:3000], "Lean 084 receipt" in st[-6000:]))
for f in ("data/lean_084_summary.json", "data/collatz_density_084_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1400])
