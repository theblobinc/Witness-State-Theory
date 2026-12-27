#!/usr/bin/env python3
import json, pathlib, re, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
def run_lean(path, timeout=600):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)
def seg_body(n):
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    txt = h[0].read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]
    return txt
R = {}
# standalone self-contained segments
for n in (378, 375, 369):
    p = LAB / f"lean/diag442_{n}.lean"
    p.write_text("namespace DuoProj\n" + seg_body(n) + "\nend DuoProj\n")
    rc, out = run_lean(p)
    R[f"standalone_{n}"] = {"rc": rc, "errors": [ln for ln in out.splitlines() if "error" in ln][:20]}
    (LAB / f"results/step442_{n}_standalone.txt").write_text(out)
    p.unlink()
# 372 with prefix 348+369+370
for label, nums in (("372pref", (348, 369, 370, 372)),):
    p = LAB / f"lean/diag442_{label}.lean"
    p.write_text("namespace DuoProj\n" + "\n".join(seg_body(n) for n in nums) + "\nend DuoProj\n")
    rc, out = run_lean(p)
    R[label] = {"rc": rc, "errors": [ln for ln in out.splitlines() if "error" in ln][:20]}
    (LAB / f"results/step442_{label}.txt").write_text(out)
    p.unlink()
# combined error context: parse step441_errors.txt line numbers, map via combined file
errs = (LAB / "results/step441_errors.txt").read_text().splitlines()
comb = (LAB / "lean" / "ProjectionFibresQueue.lean").read_text().splitlines()
ctx = []
for ln in errs:
    m = re.search(r":(\d+):(\d+):", ln)
    if m:
        L = int(m.group(1))
        ctx.append({"err": ln[:200], "line": L,
                    "context": comb[max(0, L-3):L+2] if L <= len(comb) else []})
R["combined_context"] = ctx
(LAB / "results/step442_diag2.json").write_text(json.dumps(R, indent=1))
print(json.dumps({k: (v if not isinstance(v, list) else len(v)) for k, v in R.items()})[:1500])
