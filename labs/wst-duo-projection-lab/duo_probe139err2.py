import subprocess, json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
for f in ("results/step139_dim_lean_output.txt", "results/lie_algebra/step139_wl_lean_output.txt"):
    print("==", f)
    r = subprocess.run(["sed", "-n", "80,100p", LAB + "/" + f], capture_output=True, text=True)
    print(r.stdout[:3500])
rec = json.load(open(LAB + "/results/step139_receipt.json"))
for k in ("wl139_status", "wl_lean_rc", "wl_axiom_rc", "math_du_mb"):
    print(k, rec.get(k))
print("WL_ERR_TAIL:", str(rec.get("wl_lean_err"))[-800:])
