import json
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows = rep["decision_rows"]
# PREDICTIVE per-bucket test (run 743): for each k*, compute for EACH bucket b in
# {Amin, Amin+1} the quantity Q_b = (P/D)*U_Q of that bucket's best-ratio class,
# via the exact identity Q = (S/D)/gap = best_SD / best_gap (U_Q typed rational).
# Prediction rules use BOTH buckets (never the winner's identity):
#  rule_minQ: winner = bucket with smaller Q_b
#  rule_maxQ: winner = bucket with larger Q_b
#  rule_minSD / rule_maxSD, rule_minGap / rule_maxGap, rule_minRatio (sanity: by
#  construction the global argmin is the bucket with smaller best_ratio -> 31/31 expected)
# Also: single-bucket thresholds on Q_Amin alone and Q_Amin1 alone (best accuracy),
# and the sign/margin of Q_Amin - Q_Amin1 vs winner.
def acc(rule):
    ok = 0; n = 0; detail = []
    for k, r in sorted(rows.items(), key=lambda kv: int(kv[0])):
        a, b = r.get("Amin"), r.get("Amin+1")
        if not a or not b: continue
        if a.get("best_SD") is None or b.get("best_SD") is None: continue
        if not a.get("best_gap") or not b.get("best_gap"): continue
        qa = a["best_SD"] / a["best_gap"]; qb = b["best_SD"] / b["best_gap"]
        pred = rule(a, b, qa, qb)
        if pred is None: continue
        n += 1; good = (pred == r["winner"]); ok += good
        detail.append({"k": int(k), "winner": r["winner"], "Q_Amin": qa, "Q_Amin1": qb,
                       "pred": pred, "correct": good})
    return {"correct": ok, "n": n, "detail": detail}
res = {"n_rows": len(rows)}
res["rule_minQ"] = acc(lambda a, b, qa, qb: "Amin" if qa < qb else "Amin+1")
res["rule_maxQ"] = acc(lambda a, b, qa, qb: "Amin" if qa > qb else "Amin+1")
res["rule_minSD"] = acc(lambda a, b, qa, qb: "Amin" if a["best_SD"] < b["best_SD"] else "Amin+1")
res["rule_maxSD"] = acc(lambda a, b, qa, qb: "Amin" if a["best_SD"] > b["best_SD"] else "Amin+1")
res["rule_minGap"] = acc(lambda a, b, qa, qb: "Amin" if a["best_gap"] < b["best_gap"] else "Amin+1")
res["rule_maxGap"] = acc(lambda a, b, qa, qb: "Amin" if a["best_gap"] > b["best_gap"] else "Amin+1")
res["rule_minRatio"] = acc(lambda a, b, qa, qb: "Amin" if a["best_ratio"] < b["best_ratio"] else "Amin+1")
# margins: Q_Amin - Q_Amin1 ranges by winner
dm = res["rule_minQ"]["detail"]
res["dQ_Amin_wins"] = [d["Q_Amin"] - d["Q_Amin1"] for d in dm if d["winner"] == "Amin"]
res["dQ_Amin1_wins"] = [d["Q_Amin"] - d["Q_Amin1"] for d in dm if d["winner"] == "Amin+1"]
res["Q_Amin_range_Amin_wins"] = [min(d["Q_Amin"] for d in dm if d["winner"] == "Amin"), max(d["Q_Amin"] for d in dm if d["winner"] == "Amin")] if any(d["winner"] == "Amin" for d in dm) else None
res["Q_Amin_range_Amin1_wins"] = [min(d["Q_Amin"] for d in dm if d["winner"] == "Amin+1"), max(d["Q_Amin"] for d in dm if d["winner"] == "Amin+1")] if any(d["winner"] == "Amin+1" for d in dm) else None
for kk in ("rule_minQ", "rule_maxQ", "rule_minSD", "rule_maxSD", "rule_minGap", "rule_maxGap", "rule_minRatio"):
    res[kk] = {"correct": res[kk]["correct"], "n": res[kk]["n"]}
open(LAB + "/staging743/predictive743.json", "w").write(json.dumps(res))
print(json.dumps({k: res[k] for k in ("n_rows", "rule_minQ", "rule_maxQ", "rule_minSD", "rule_maxSD", "rule_minGap", "rule_maxGap", "rule_minRatio", "Q_Amin_range_Amin_wins", "Q_Amin_range_Amin1_wins")}))
print("dQ_Amin_wins_range", [min(res["dQ_Amin_wins"]), max(res["dQ_Amin_wins"])] if res["dQ_Amin_wins"] else None)
print("dQ_Amin1_wins_range", [min(res["dQ_Amin1_wins"]), max(res["dQ_Amin1_wins"])] if res["dQ_Amin1_wins"] else None)
print("minQ_failures", [d["k"] for d in dm if not d["correct"]])
