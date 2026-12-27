import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD079 %s TAIL079 %s" % (len(st), "079 amortized" in st[:3000], "Lean 079 receipt" in st[-6000:]))
for f in ("data/lean_079_summary.json", "data/collatz_density_p2_079_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1200])
