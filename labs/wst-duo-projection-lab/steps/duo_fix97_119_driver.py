#!/usr/bin/env python3
"""Server-side orchestrator: re-run DUO lab steps 97..119 (at->atv fix) in order on prod4."""
import subprocess, json, os, time, gzip, base64
MATH = "/datastore2/xavi-wg/math"
LAB = MATH + "/wst-duo-projection-lab"
OUT = LAB + "/results/fix97_119_receipt.json"
res = {"steps": [], "started": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}
for n in range(97, 120):
    raw = base64.b64decode(open(f"{MATH}/duo_step{n}.b64").read())
    p = f"{MATH}/duo_step{n}_dec.py"
    open(p, "wb").write(gzip.decompress(raw))
    r = subprocess.run(["/usr/bin/python3", p], capture_output=True, text=True, timeout=1200)
    entry = {"step": n, "rc": r.returncode, "stdout_tail": (r.stdout or "")[-300:], "stderr_tail": (r.stderr or "")[-300:]}
    try:
        rec = json.load(open(f"{LAB}/results/step{n}_receipt.json"))
        # dim status key varies: dimXXX_status
        dk = [k for k in rec if k.startswith("dim") and k.endswith("_status")]
        wk = [k for k in rec if k.startswith("wl") and k.endswith("_status")]
        entry["dim_status"] = {k: rec[k] for k in dk}
        entry["wl_status"] = {k: rec[k] for k in wk}
        entry["dim_lean_rc"] = rec.get("dim_lean_rc"); entry["dim_axiom_rc"] = rec.get("dim_axiom_rc")
        entry["wl_lean_rc"] = rec.get("wl_lean_rc"); entry["wl_axiom_rc"] = rec.get("wl_axiom_rc")
        t = rec.get(f"step{n}_tests") or {}
        entry["tests"] = {"pass": t.get("pass"), "fail": t.get("fail")}
    except Exception as e:
        entry["receipt_error"] = str(e)
    res["steps"].append(entry)
    res["updated"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    json.dump(res, open(OUT, "w"), indent=2)
# STATE correction entry (guarded)
try:
    state = open(f"{LAB}/STATE.md").read()
    marker = "## Rev 117 correction — dim101-123 at-fix batch (2026-12-21)"
    if marker not in state:
        lines = [marker, "- Binder `at` (a Lean keyword) renamed to `atv` in the DIM blocks of steps 97-119; WL blocks untouched (already proved). Re-run in order 97->119 as one orchestrated batch."]
        for e in res["steps"]:
            lines.append(f"- step {e['step']}: rc {e['rc']}, dim {e.get('dim_status')}, wl {e.get('wl_status')}, tests {e.get('tests')}")
        open(f"{LAB}/STATE.md", "w").write(state.rstrip() + "\n\n" + "\n".join(lines) + "\n")
        res["state_correction_appended"] = True
    else:
        res["state_correction_appended"] = False
except Exception as e:
    res["state_correction_error"] = str(e)
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()
res["math_du_mb"] = int(du[0]) if du else None
res["done"] = True
json.dump(res, open(OUT, "w"), indent=2)
print(json.dumps({s["step"]: s["rc"] for s in res["steps"]}))
print("math_du_mb", res["math_du_mb"])
