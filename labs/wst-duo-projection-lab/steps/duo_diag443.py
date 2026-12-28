#!/usr/bin/env python3
import json, pathlib, re, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
def run_lean(path, timeout=900):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)
combined = (LAB / "lean" / "ProjectionFibresQueue.lean").read_text()
theorems = re.findall(r"^theorem\s+(\S+)", combined, flags=re.M)
R = {"theorems": len(theorems)}
# variant A: qualified names appended after end
axA = LAB / "lean" / "diag443_axiomsA.lean"
axA.write_text(combined + "\n" + "\n".join(f"#print axioms DuoProj.{t}" for t in theorems) + "\n")
rcA, outA = run_lean(axA)
errA = [ln for ln in outA.splitlines() if "error" in ln]
sorryA = [ln for ln in outA.splitlines() if "sorryAx" in ln]
R["A"] = {"rc": rcA, "errors": len(errA), "sorry": len(sorryA), "first_errors": errA[:5], "first_sorry": sorryA[:5]}
(LAB / "results/step443_axiomsA.txt").write_text(outA)
axA.unlink()
(LAB / "results/step443_axiom_diag.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:1200])
