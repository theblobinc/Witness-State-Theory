import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
out = {}
try:
    j = json.load(open(LAB + "/results/step135_receipt.json"))
    for k in ("dim139_status", "wl135_status", "dim_lean_rc", "wl_lean_rc",
              "dim_axiom_rc", "wl_axiom_rc", "dim_sorry_token", "wl_sorry_token",
              "math_du_mb"):
        out[k] = j.get(k)
except Exception as e:
    out["receipt_err"] = str(e)
for tag, rel in (("dim", "/results/step135_dim_lean_output.txt"),
                 ("wl", "/results/lie_algebra/step135_wl_lean_output.txt")):
    try:
        lines = open(LAB + rel).read().splitlines()
        errs = [l[:220] for l in lines if "error" in l.lower()][:6]
        out[tag + "_errors"] = errs
    except Exception as e:
        out[tag + "_errfile_err"] = str(e)
print(json.dumps(out)[:2800])
