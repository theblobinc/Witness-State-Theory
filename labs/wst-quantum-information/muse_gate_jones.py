#!/usr/bin/env python3
import hashlib, os, subprocess, sys, datetime
ROOT="/datastore2/xavi-wg/math/wst-quantum-information"
ts=datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
ev=os.path.join(ROOT,"evidence",f"jones-polynomial-{ts}")
os.makedirs(ev, exist_ok=True)
lines=[f"evidence_dir={ev}"]
ENV=dict(os.environ, PYTHONPATH=ROOT)
def run(label, argv):
    p=subprocess.run(argv, cwd=ROOT, capture_output=True, text=True, timeout=900, env=ENV)
    tail=(p.stdout.strip().splitlines() or [""])[-1]
    lines.append(f"{label}: rc={p.returncode} last={tail[:120]}")
    if p.returncode!=0: lines.append(f"{label}_stderr_tail: {p.stderr.strip()[-300:]}")
    return p.returncode
rcs=[]
rcs.append(run("suite_jones",[sys.executable,"verification/verify_jones_polynomial.py"]))
rcs.append(run("reg_linking",[sys.executable,"verification/verify_polygonal_linking.py"]))
rcs.append(run("reg_twisted_3d",[sys.executable,"verification/verify_twisted_homology_3d.py"]))
rcs.append(run("reg_weighted_twisted",[sys.executable,"verification/verify_weighted_twisted_homology.py"]))
lean=subprocess.run(["which","lean"],capture_output=True,text=True)
if lean.returncode==0:
    rcs.append(run("lean_kernel",[lean.stdout.strip(),"formal/JonesPolynomial.lean"]))
else:
    lines.append("lean_kernel: rc=127 last=lean not found")
    rcs.append(127)
for rel in ["wsqit/jones_polynomial.py","verification/verify_jones_polynomial.py","formal/JonesPolynomial.lean","manuscript/jones-polynomial.md"]:
    h=hashlib.sha256(open(os.path.join(ROOT,rel),"rb").read()).hexdigest()
    lines.append(f"sha256 {rel} {h}")
lines.append("OVERALL=" + ("PASS" if all(r==0 for r in rcs) else "FAIL"))
open(os.path.join(ev,"results.txt"),"w").write("\n".join(lines)+"\n")
print("\n".join(lines))
