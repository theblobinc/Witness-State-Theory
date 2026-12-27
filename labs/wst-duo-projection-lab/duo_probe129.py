#!/usr/bin/env python3
import os, json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
out = {}
for name, rel in (("dim", "results/step129_dim_lean_output.txt"),
                  ("wl", "results/lie_algebra/step129_wl_lean_output.txt")):
    try:
        txt = open(os.path.join(LAB, rel)).read()
        lines = txt.splitlines()
        errs = []
        for idx, l in enumerate(lines):
            if "error" in l.lower():
                errs.append(" | ".join(lines[idx:idx+7]))
        out[name + "_errors"] = errs[:12]
        out[name + "_tail"] = txt[-600:]
    except Exception as e:
        out[name + "_read_error"] = str(e)
try:
    rec = json.loads(open(os.path.join(LAB, "results/step129_receipt.json")).read())
    out["receipt"] = {k: rec.get(k) for k in ("dim133_status", "wl129_status", "dim_lean_rc", "wl_lean_rc", "math_du_mb")}
    out["receipt_tests"] = rec.get("step129_tests")
except Exception as e:
    out["receipt_error"] = str(e)
open(os.path.join(LAB, "results/probe129_receipt.json"), "w").write(json.dumps(out, indent=2))
summary = {"dim_errors": out.get("dim_errors"), "wl_errors": out.get("wl_errors"), "receipt": out.get("receipt"), "tests": (out.get("receipt_tests") or {}).get("pass")}
print(json.dumps(summary)[:850])
