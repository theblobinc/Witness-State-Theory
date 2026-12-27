import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD081 %s TAIL081 %s" % (len(st), "081 lift" in st[:3000], "Lean 081 receipt" in st[-6000:]))
for f in ("data/lean_081_summary.json", "data/collatz_chain_081_summary.json"):
    d = json.load(open(os.path.join(LAB, f)))
    print(f, json.dumps(d)[:1400])
