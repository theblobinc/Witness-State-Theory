import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD083 %s TAIL083 %s" % (len(st), "083 mixed" in st[:3000], "Lean 083 receipt" in st[-6000:]))
for f in ("data/lean_083_summary.json", "data/collatz_mixed_083_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1400])
