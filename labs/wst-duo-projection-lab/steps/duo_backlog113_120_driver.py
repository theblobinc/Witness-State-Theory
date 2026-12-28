#!/usr/bin/env python3
"""Server-side orchestrator: run DUO lab steps 113..120 in order on prod4."""
import subprocess, json, os, time, gzip, base64
MATH = "/datastore2/xavi-wg/math"
LAB = MATH + "/wst-duo-projection-lab"
OUT = LAB + "/results/backlog113_120_receipt.json"
res = {"steps": [], "started": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}
for n in range(113, 121):
    if 114 <= n <= 119:
        raw = base64.b64decode(open(f"{MATH}/duo_step{n}.b64").read())
        p = f"{MATH}/duo_step{n}_dec.py"
        open(p, "wb").write(gzip.decompress(raw))
    else:
        p = f"{MATH}/duo_step{n}.py"
    if not os.path.exists(p):
        res["steps"].append({"step": n, "rc": None, "status": "MISSING"})
    else:
        r = subprocess.run(["/usr/bin/python3", p], capture_output=True, text=True, timeout=1200)
        res["steps"].append({"step": n, "rc": r.returncode,
                             "stdout_tail": (r.stdout or "")[-300:],
                             "stderr_tail": (r.stderr or "")[-300:]})
    res["updated"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    json.dump(res, open(OUT, "w"), indent=2)
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()
res["math_du_mb"] = int(du[0]) if du else None
res["done"] = True
json.dump(res, open(OUT, "w"), indent=2)
print(json.dumps({s["step"]: s["rc"] for s in res["steps"]}))
print("math_du_mb", res["math_du_mb"])
