import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD080 %s TAIL080 %s" % (len(st), "080 stabilized" in st[:3000], "Lean 080 receipt" in st[-6000:]))
for f in ("data/lean_080_summary.json", "data/collatz_stab_cont_080_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1400])
