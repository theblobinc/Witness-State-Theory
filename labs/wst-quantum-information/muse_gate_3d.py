#!/usr/bin/env python3
"""Gate runner: WSQIT 3D twisted homology iteration (Muse run, 2026-12-13).
Runs the targeted 3D suite plus preceding twisted-homology regression
suites, attempts the Lean kernel, and writes an evidence directory."""
import glob, hashlib, os, subprocess, sys, datetime

ROOT = "/datastore2/xavi-wg/math/wst-quantum-information"
ts = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
ev = os.path.join(ROOT, "evidence", f"twisted-homology-3d-{ts}")
os.makedirs(ev, exist_ok=True)
lines = [f"evidence_dir={ev}"]

ENV = dict(os.environ, PYTHONPATH=ROOT)
def run(label, argv, cwd=ROOT):
    p = subprocess.run(argv, cwd=cwd, capture_output=True, text=True, timeout=600, env=ENV)
    tail = (p.stdout.strip().splitlines() or [""])[-1]
    lines.append(f"{label}: rc={p.returncode} last={tail[:120]}")
    if p.returncode != 0:
        lines.append(f"{label}_stderr_tail: {p.stderr.strip()[-300:]}")
    return p.returncode

rc_main = run("suite_3d", [sys.executable, "verification/verify_twisted_homology_3d.py"])
regs = sorted(f for f in glob.glob(os.path.join(ROOT, "verification", "*twisted*"))
              if "3d" not in os.path.basename(f) and f.endswith(".py"))
lines.append(f"regression_suites={[os.path.basename(r) for r in regs]}")
rc_regs = [run("reg_" + os.path.basename(r), [sys.executable, r]) for r in regs]

lean = subprocess.run(["which", "lean"], capture_output=True, text=True)
if lean.stdout.strip():
    rc_lean = run("lean_kernel", ["lean", "formal/TwistedHomology3D.lean"])
else:
    lines.append("lean_kernel: SKIPPED lean not on PATH")
    rc_lean = None

srcs = ["wsqit/twisted_homology_3d.py", "verification/verify_twisted_homology_3d.py",
        "formal/TwistedHomology3D.lean", "manuscript/twisted-homology-3d.md",
        "muse_gate_3d.py"]
with open(os.path.join(ev, "sha256.txt"), "w") as fh:
    for s in srcs:
        data = open(os.path.join(ROOT, s), "rb").read()
        fh.write(f"{hashlib.sha256(data).hexdigest()}  {s}\n")
ok = rc_main == 0 and all(r == 0 for r in rc_regs) and rc_lean in (0, None)
lines.append(f"OVERALL={'PASS' if ok else 'FAIL'} lean_rc={rc_lean}")
open(os.path.join(ev, "results.txt"), "w").write("\n".join(lines) + "\n")
print("; ".join(lines)[:380])
sys.exit(0 if ok else 1)
