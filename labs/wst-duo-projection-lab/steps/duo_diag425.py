import json, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
out = (LAB / "results/step424_fuel.txt").read_text()
lines = out.splitlines()
errs = [ln for ln in lines if "error" in ln]
ctx = []
for i, ln in enumerate(lines):
    if "error" in ln:
        ctx.append("\n".join(lines[i:i+6]))
res = {"n_errors": len(errs), "errors": errs[:20], "contexts": ctx[:8]}
(LAB / "results/step425_diag.json").write_text(json.dumps(res, indent=1))
print(json.dumps({"n_errors": len(errs), "first": errs[:3]}))
