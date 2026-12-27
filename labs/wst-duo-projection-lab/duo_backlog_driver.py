#!/usr/bin/env python3
"""Server-side orchestrator: run DUO lab steps 11..26 in order on prod4.
Each step script is idempotent and restores files on compile failure.
Writes results/backlog11_26_receipt.json incrementally."""
import subprocess, json, os, time
MATH = "/datastore2/xavi-wg/math"
LAB = MATH + "/wst-duo-projection-lab"
OUT = LAB + "/results/backlog11_26_receipt.json"
res = {"steps": [], "started": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}
for n in range(11, 27):
    p = f"{MATH}/duo_step{n}.py"
    if not os.path.exists(p):
        res["steps"].append({"step": n, "rc": None, "status": "MISSING"})
    else:
        r = subprocess.run(["/usr/bin/python3", p], capture_output=True, text=True, timeout=1200)
        res["steps"].append({"step": n, "rc": r.returncode,
                             "stdout_tail": (r.stdout or "")[-400:],
                             "stderr_tail": (r.stderr or "")[-400:]})
    res["updated"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    json.dump(res, open(OUT, "w"), indent=2)
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()
res["math_du_mb"] = int(du[0]) if du else None
res["done"] = True
json.dump(res, open(OUT, "w"), indent=2)
print(json.dumps({s["step"]: s["rc"] for s in res["steps"]}))
print("math_du_mb", res["math_du_mb"])
