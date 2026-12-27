import json, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
out = {}
for name in ["step419_fuel.txt", "step419_bounds_alone.txt"]:
    p = LAB / "results" / name
    out[name] = p.read_text()[-1800:] if p.exists() else "MISSING"
try:
    R = json.loads((LAB / "results/step419_compile_receipt.json").read_text())
    out["unfold_tails"] = {k: v["tail"][-400:] for k, v in R.get("unfold_variants", {}).items()}
    out["errors_by_segment"] = {k: R.get("errors_by_segment", {}).get(k) for k in ("350","351","358","359","360")}
    out["fuel_tail"] = R.get("fuel_candidate", {}).get("tail", "")[-800:]
    out["bounds_tail"] = R.get("bounds_alone", {}).get("full", "")[-800:]
except Exception as e:
    out["receipt_error"] = str(e)
p358 = sorted((LAB / "lean").glob("step358_*.lean"))
if p358:
    out["seg358_head"] = "\n".join(p358[0].read_text().splitlines()[:30])
(LAB / "results/step420_excerpt.json").write_text(json.dumps(out, indent=1))
print(json.dumps({"keys": list(out.keys())}))
