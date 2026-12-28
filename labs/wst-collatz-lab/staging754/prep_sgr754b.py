import json
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
src = open(LAB + "/staging749/sgr749.py").read()
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows_full = rep["decision_rows"]
rows = {}
for k, r in rows_full.items():
    nr = {"winner": r["winner"]}
    for bname in ("Amin", "Amin+1"):
        b = r.get(bname)
        if b:
            nr[bname] = {"best_n0": b["best_n0"], "best_ratio": b["best_ratio"]}
    rows[k] = nr
old_load = 'rep = json.load(open(LAB + "/staging741/extract741b.json"))\nrows = rep["decision_rows"]'
assert old_load in src
src = src.replace(old_load, 'rows = json.loads(' + repr(json.dumps(rows)) + ')')
old_write = 'open(LAB + "/staging749/sgr749.json", "w").write(json.dumps(res))'
assert old_write in src
src = src.replace(old_write, 'pass  # fleet job: result via stdout')
open(LAB + "/staging754/sgr754b.py", "w").write(src)
print("SGR754B_PREPARED", len(src))
