import subprocess, json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
for f in ("results/step139_dim_lean_output.txt", "results/lie_algebra/step139_wl_lean_output.txt"):
    print("==", f)
    r = subprocess.run(["grep", "-n", "error", LAB + "/" + f], capture_output=True, text=True)
    lines = (r.stdout or "(no error lines)").splitlines()
    print("\n".join(lines[:8])[:1500])
    if lines and ":" in lines[0]:
        try:
            ln = int(lines[0].split(":")[0])
            r2 = subprocess.run(["sed", "-n", f"{ln},{ln+10}p", LAB + "/" + f], capture_output=True, text=True)
            print("CTX:", r2.stdout[:2200])
        except Exception as e:
            print("ctx err", e)
rec = json.load(open(LAB + "/results/step139_receipt.json"))
for k in ("dim143_status", "wl139_status", "math_du_mb"):
    print(k, rec.get(k))
