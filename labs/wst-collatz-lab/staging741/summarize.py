import json
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows = rep["decision_rows"]
out = {"exception_kstar": rep["exception_kstar"], "n_kstar": len(rows)}
exc = {}
for k, r in rows.items():
    if r["winner"] == "Amin+1":
        exc[k] = r
out["exception_rows"] = exc
# candidate separator test: quantity q, winners split by q value
cands = {}
def get(r, path):
    cur = r
    for p in path:
        if cur is None: return None
        cur = cur.get(p)
    return cur
paths = {"Amin.best_SD": ["Amin", "best_SD"], "Amin.min_SD": ["Amin", "min_SD"],
         "Amin1.best_SD": ["Amin+1", "best_SD"], "Amin1.min_SD": ["Amin+1", "min_SD"],
         "Amin.best_gap": ["Amin", "best_gap"], "Amin1.best_gap": ["Amin+1", "best_gap"],
         "Amin.min_U": ["Amin", "min_U"], "Amin1.min_U": ["Amin+1", "min_U"],
         "Amin.best_ratio": ["Amin", "best_ratio"], "Amin1.best_ratio": ["Amin+1", "best_ratio"],
         "Amin.count": ["Amin", "count"], "Amin1.count": ["Amin+1", "count"]}
for name, path in paths.items():
    aw = [get(r, path) for r in rows.values() if r["winner"] == "Amin"]
    a1 = [get(r, path) for r in rows.values() if r["winner"] == "Amin+1"]
    aw = [x for x in aw if x is not None]; a1 = [x for x in a1 if x is not None]
    sep = None
    if aw and a1:
        if max(a1) < min(aw): sep = "Amin1_wins_all_below"
        elif max(aw) < min(a1): sep = "Amin_wins_all_below"
    cands[name] = {"Amin_wins_range": [min(aw), max(aw)] if aw else None,
                   "Amin1_wins_range": [min(a1), max(a1)] if a1 else None, "separates": sep}
out["candidates"] = cands
open(LAB + "/staging741/summary741.json", "w").write(json.dumps(out))
print(json.dumps(out)[:1800])
