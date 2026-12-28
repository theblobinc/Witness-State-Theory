import json, ast
base = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab/staging754"
d = json.load(open(base + "/payloads2.json"))
out = {"prefix45": json.loads(d["prefix45"]) if isinstance(d["prefix45"], str) else d["prefix45"]}
rows = ast.literal_eval(d["step23"]) if isinstance(d["step23"], str) else d["step23"]
mins = [r["min_A23_desc"] for w, r in rows]
nond = [r["max_A23_nondesc"] for w, r in rows]
out["step23"] = {"classes": len(rows), "total_count": sum(r["count"] for w, r in rows),
                 "global_min_A23_desc": min(mins), "global_max_A23_nondesc": max(nond)}
json.dump(out, open(base + "/agg754.json", "w"), indent=1)
print("AGG_DONE", out["step23"])
