import json, os
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rep = {}
# 1) copy fleet logs for prefix39/step17 and read their JSON lines
import glob
rec = os.path.expanduser("~/.local/state/wst-fleet/receipts")
for name, job in [("prefix39", "wst-python-817726540c1fde1d22d2"), ("step17", "wst-python-bc09f3dd23f2de7da38d")]:
    p = os.path.join(rec, job + ".log")
    txt = open(p).read() if os.path.exists(p) else ""
    rep[name + "_log_chars"] = len(txt)
    # script output is a JSON line; find last line starting with {
    got = None
    for line in txt.splitlines():
        line = line.strip()
        if line.startswith("{") and "survivors" in line or line.startswith("{") and "qualifying" in line:
            try: got = json.loads(line)
            except Exception: pass
    rep[name] = got
# 2) parse full decision output from out_decision.log
p = LAB + "/staging740/out_decision.log"
txt = open(p).read()
rep["out_decision_chars"] = len(txt)
data = None
for line in txt.splitlines():
    line = line.strip()
    if line.startswith("{") and "per_kstar" in line:
        try: data = json.loads(line)
        except Exception: pass
if data is None:
    i = txt.find("{")
    try: data = json.loads(txt[i:])
    except Exception as e: rep["decision_parse_error"] = str(e)[:150]
if data:
    per = data["per_kstar"]
    rows = {}
    for k, v in per.items():
        amin = v["Amin"]; bs = v["buckets"]; row = {"winner": v["winner"], "argmin_n0": v["argmin_n0"]}
        for A, b in bs.items():
            tag = "Amin" if int(A) == amin else "Amin+1"
            best = b.get("best") or {}
            row[tag] = {"count": b["count"], "best_ratio": b["best_ratio_float"],
                        "best_SD": best.get("S_over_D"), "best_n0": best.get("n0"),
                        "best_gap": best.get("gap_DminusP_over_P"),
                        "min_SD": b.get("min_S_over_D"), "min_U": b.get("min_U_float")}
        rows[k] = row
    rep["decision_rows"] = rows
    rep["exception_kstar"] = sorted(int(k) for k, r in rows.items() if r["winner"] == "Amin+1")
    def wsd(winner):
        vals = []
        for k, r in rows.items():
            if r["winner"] == winner:
                w = "Amin" if winner == "Amin" else "Amin+1"
                if r.get(w) and r[w].get("best_SD") is not None: vals.append((int(k), r[w]["best_SD"]))
        return vals
    rep["winner_best_SD_Amin_wins"] = wsd("Amin")
    rep["winner_best_SD_Amin1_wins"] = wsd("Amin+1")
    amin_best = {"Amin_wins": [], "Amin1_wins": []}
    for k, r in rows.items():
        if r.get("Amin") and r["Amin"].get("best_SD") is not None:
            amin_best["Amin_wins" if r["winner"] == "Amin" else "Amin1_wins"].append((int(k), r["Amin"]["best_SD"]))
    rep["Amin_bucket_best_SD"] = amin_best
    rep["decision_status"] = "OK"
open(LAB + "/staging741/extract741b.json", "w").write(json.dumps(rep))
print(json.dumps({"decision_status": rep.get("decision_status"), "prefix39": rep.get("prefix39"), "step17_qual": (rep.get("step17") or {}).get("qualifying")}))
