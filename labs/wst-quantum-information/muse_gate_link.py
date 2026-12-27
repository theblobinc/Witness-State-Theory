#!/usr/bin/env python3
"""Gate runner: WSQIT polygonal knot/linking iteration (Muse run, 2026-12-13).
Runs the targeted polygonal-linking suite plus the preceding twisted-homology
regression suites, attempts the Lean kernel, writes an evidence directory."""
import hashlib, os, subprocess, sys, datetime

ROOT = "/datastore2/xavi-wg/math/wst-quantum-information"
ts = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
ev = os.path.join(ROOT, "evidence", f"polygonal-linking-{ts}")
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

rc_main = run("suite_linking", [sys.executable, "verification/verify_polygonal_linking.py"])
rc_r1 = run("reg_twisted_3d", [sys.executable, "verification/verify_twisted_homology_3d.py"])
rc_r2 = run("reg_weighted_twisted", [sys.executable, "verification/verify_weighted_twisted_homology.py"])

lean = subprocess.run(["which", "lean"], capture_output=True, text=True)
if lean.stdout.strip():
    rc_lean = run("lean_kernel", ["lean", "formal/PolygonalLinking.lean"])
else:
    lines.append("lean_kernel: SKIPPED lean not on PATH")
    rc_lean = None

# disk + counts
import shutil
du = subprocess.run(["du", "-sb", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
lines.append(f"math_du_bytes={du.stdout.strip().split()[0] if du.stdout.strip() else '?'}")
for d in ["wsqit", "verification", "formal", "manuscript", "evidence"]:
    lines.append(f"count_{d}={len(os.listdir(os.path.join(ROOT, d)))}")
up = subprocess.run(["cat", "/proc/loadavg"], capture_output=True, text=True)
lines.append(f"loadavg={up.stdout.strip()}")

srcs = ["wsqit/polygonal_linking.py", "verification/verify_polygonal_linking.py",
        "formal/PolygonalLinking.lean", "manuscript/polygonal-linking.md",
        "muse_gate_link.py"]
with open(os.path.join(ev, "sha256.txt"), "w") as fh:
    for s in srcs:
        data = open(os.path.join(ROOT, s), "rb").read()
        fh.write(f"{hashlib.sha256(data).hexdigest()}  {s}\n")
ok = rc_main == 0 and rc_r1 == 0 and rc_r2 == 0 and rc_lean in (0, None)
lines.append(f"OVERALL={'PASS' if ok else 'FAIL'} lean_rc={rc_lean}")
open(os.path.join(ev, "results.txt"), "w").write("\n".join(lines) + "\n")
print("; ".join(lines)[:380])
sys.exit(0 if ok else 1)
