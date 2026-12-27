import json, itertools
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows = rep["decision_rows"]
# features per k*: winning-bucket best_SD (x) and best_gap (y); also Amin-bucket pair
data = []
for k, r in sorted(rows.items(), key=lambda kv: int(kv[0])):
    w = r["winner"]; wb = r.get(w)
    ab = r.get("Amin")
    if wb and wb.get("best_SD") is not None and wb.get("best_gap") is not None:
        data.append({"k": int(k), "winner": w, "win_SD": wb["best_SD"], "win_gap": wb["best_gap"],
                     "amin_SD": ab["best_SD"] if ab else None, "amin_gap": ab["best_gap"] if ab else None,
                     "win_ratio": wb.get("best_ratio"), "amin_ratio": ab.get("best_ratio") if ab else None})
def best_sep(pts, fx, fy):
    # axis-aligned quadrant / halfplane thresholds on (fx, fy): try all threshold pairs, 4 orientations on each axis combo incl single-axis
    xs = sorted(set(fx(p) for p in pts)); ys = sorted(set(fy(p) for p in pts))
    xt = [None] + [(a+b)/2 for a, b in zip(xs, xs[1:])]
    yt = [None] + [(a+b)/2 for a, b in zip(ys, ys[1:])]
    best = None
    for tx in xt:
        for ty in yt:
            if tx is None and ty is None: continue
            for sx in (1, -1):
                for sy in (1, -1):
                    ok = 0
                    for p in pts:
                        pred_exc = True
                        if tx is not None: pred_exc = pred_exc and ((fx(p)-tx)*sx > 0)
                        if ty is not None: pred_exc = pred_exc and ((fy(p)-ty)*sy > 0)
                        if pred_exc == (p["winner"] == "Amin+1"): ok += 1
                    if best is None or ok > best["correct"]:
                        best = {"correct": ok, "n": len(pts), "tx": tx, "ty": ty, "sx": sx, "sy": sy}
    return best
res = {"n_rows": len(data), "exceptions": [d["k"] for d in data if d["winner"]=="Amin+1"]}
res["win_SD_x_win_gap"] = best_sep(data, lambda p: p["win_SD"], lambda p: p["win_gap"])
res["amin_SD_x_amin_gap"] = best_sep(data, lambda p: p["amin_SD"], lambda p: p["amin_gap"])
# product and ratio single quantities derived from the pair
for name, f in [("win_SD*win_gap", lambda p: p["win_SD"]*p["win_gap"]), ("win_SD/win_gap", lambda p: p["win_SD"]/p["win_gap"] if p["win_gap"] else None),
                ("amin_SD*amin_gap", lambda p: p["amin_SD"]*p["amin_gap"]), ("win_ratio", lambda p: p["win_ratio"])]:
    vals = [(f(p), p["winner"]) for p in data if f(p) is not None]
    aw = [v for v, w in vals if w == "Amin"]; a1 = [v for v, w in vals if w == "Amin+1"]
    sep = bool(aw and a1 and (max(a1) < min(aw) or max(aw) < min(a1)))
    # best single threshold accuracy
    cand = sorted(set(v for v, _ in vals)); bestacc = 0
    for i in range(len(cand)-1):
        t = (cand[i]+cand[i+1])/2
        for sgn in (1, -1):
            acc = sum(1 for v, w in vals if ((v-t)*sgn > 0) == (w == "Amin+1"))
            bestacc = max(bestacc, acc)
    res[name] = {"separates": sep, "best_threshold_correct": bestacc, "n": len(vals),
                 "Amin_range": [min(aw), max(aw)] if aw else None, "Amin1_range": [min(a1), max(a1)] if a1 else None}
res["rows"] = data
open(LAB + "/staging742/twovar742.json", "w").write(json.dumps(res))
print(json.dumps({k: res[k] for k in ("n_rows","exceptions","win_SD_x_win_gap","amin_SD_x_amin_gap","win_SD*win_gap","win_SD/win_gap","amin_SD*amin_gap","win_ratio")}))
