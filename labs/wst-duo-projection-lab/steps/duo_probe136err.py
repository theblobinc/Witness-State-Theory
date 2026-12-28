import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
out = {}
try:
    j = json.load(open(LAB + "/results/step136_receipt.json"))
    for k in ("dim140_status", "wl136_status", "dim_lean_rc", "wl_lean_rc", "math_du_mb"):
        out[k] = j.get(k)
    out["dim_lean_err_tail"] = str(j.get("dim_lean_err"))[-400:]
except Exception as e:
    out["receipt_err"] = str(e)
try:
    lines = open(LAB + "/results/step136_dim_lean_output.txt").read().splitlines()
    out["dim_errors"] = [l[:220] for l in lines if "error" in l.lower()][:6]
except Exception as e:
    out["errfile_err"] = str(e)
try:
    lines = open(LAB + "/lean/AxiomCheck140.lean").read().splitlines()
    out["axiomcheck_lines"] = len(lines)
except Exception as e:
    out["ac_err"] = str(e)
print(json.dumps(out)[:2800])
