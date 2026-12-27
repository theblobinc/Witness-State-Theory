import subprocess
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
for f in ("results/step139_dim_lean_output.txt", "results/lie_algebra/step139_wl_lean_output.txt"):
    print("==", f)
    r = subprocess.run(["grep", "-n", "error", LAB + "/" + f], capture_output=True, text=True)
    print(r.stdout[:3000] if r.stdout else "(no error lines)")
    r2 = subprocess.run(["head", "-c", "300", LAB + "/" + f], capture_output=True, text=True)
    print("HEAD:", r2.stdout)
import json
try:
    rec = json.load(open(LAB + "/results/step139_receipt.json"))
    for k in ("wl139_status", "wl_lean_rc", "dim143_status", "math_du_mb"):
        print(k, rec.get(k))
    print("WL_ERR:", str(rec.get("wl_lean_err"))[:1500])
except Exception as e:
    print("receipt err", e)
