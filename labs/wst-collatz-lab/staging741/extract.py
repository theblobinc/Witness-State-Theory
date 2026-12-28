import json, os, glob
# Run ON prod4 (coordination/light read): parse run 740's stored decision output
# (staging740/out_decision.log and/or decision_summary740.json and/or
# result_decision.json stdout) and extract the S/D decision invariant:
# for each k*, per bucket (Amin / Amin+1): best class S/D, min S/D, best ratio;
# then test candidate separators between the 27 Amin-winner k* and the 4
# Amin+1-winner k* {12,18,24,25}. Writes compact extract741.json.
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
D = LAB + "/staging740"
rep = {"files": {}}
data = None
for name in ["decision_summary740.json", "out_decision.log", "result_decision.json"]:
    p = os.path.join(D, name)
    if os.path.exists(p):
        rep["files"][name] = os.path.getsize(p)
    else:
        rep["files"][name] = None
# try sources in order
for name in ["decision_summary740.json", "out_decision.log"]:
    p = os.path.join(D, name)
    if os.path.exists(p) and data is None:
        try:
            txt = open(p).read()
            i = txt.find("{")
            data = json.loads(txt[i:])
            rep["parsed_from"] = name
        except Exception as e:
            rep.setdefault("parse_errors", {})[name] = str(e)[:120]
if data is None and rep["files"].get("result_decision.json"):
    try:
        rj = json.load(open(os.path.join(D, "result_decision.json")))
        so = rj.get("stdout", "")
        i = so.rfind("{")
        # stdout tail may be truncated at head; try last json-looking segment
        data = json.loads(so[so.find("{"):])
        rep["parsed_from"] = "result_decision.json"
    except Exception as e:
        rep.setdefault("parse_errors", {})["result_decision.json"] = str(e)[:120]
if data is None:
    rep["status"] = "NO_PARSEABLE_DECISION_OUTPUT"
else:
    per = data.get("per_kstar", data)
    rows = {}
    for k, v in per.items():
        amin = v.get("Amin")
        bs = v.get("buckets", {})
        row = {"winner": v.get("winner"), "argmin_n0": v.get("argmin_n0")}
        for A, b in bs.items():
            tag = "Amin" if int(A) == amin else "Amin+1"
            best = b.get("best") or {}
            row[tag] = {"count": b.get("count"),
                        "best_ratio": b.get("best_ratio_float"),
                        "best_SD": best.get("S_over_D"),
                        "best_n0": best.get("n0"),
                        "best_gap": best.get("gap_DminusP_over_P"),
                        "min_SD": b.get("min_S_over_D"),
                        "min_U": b.get("min_U_float")}
        rows[k] = row
    rep["per_kstar"] = rows
    exc = [k for k, r in rows.items() if r["winner"] == "Amin+1"]
    rep["exception_kstar"] = sorted(int(k) for k in exc)
    # candidate separator stats: winner-bucket best S/D, and Amin-bucket best S/D,
    # split by winner class
    def stats(sel):
        vals = []
        for k, r in rows.items():
            if sel(r):
                w = "Amin" if r["winner"] == "Amin" else "Amin+1"
                if r.get(w) and r[w].get("best_SD") is not None:
                    vals.append(r[w]["best_SD"])
        return {"n": len(vals), "min": min(vals) if vals else None, "max": max(vals) if vals else None}
    rep["winner_best_SD_when_Amin_wins"] = stats(lambda r: r["winner"] == "Amin")
    rep["winner_best_SD_when_Amin1_wins"] = stats(lambda r: r["winner"] == "Amin+1")
    amin_best = {"Amin_wins": [], "Amin1_wins": []}
    for k, r in rows.items():
        if r.get("Amin") and r["Amin"].get("best_SD") is not None:
            amin_best["Amin_wins" if r["winner"] == "Amin" else "Amin1_wins"].append(r["Amin"]["best_SD"])
    rep["Amin_bucket_best_SD"] = {kk: {"n": len(vv), "min": min(vv) if vv else None, "max": max(vv) if vv else None} for kk, vv in amin_best.items()}
    rep["status"] = "OK"
open(LAB + "/staging741/extract741.json", "w").write(json.dumps(rep))
print(json.dumps({"status": rep["status"], "files": rep["files"], "parsed_from": rep.get("parsed_from")}))
