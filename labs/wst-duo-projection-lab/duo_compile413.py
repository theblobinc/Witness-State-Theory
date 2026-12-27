#!/usr/bin/env python3
"""Step 413 compile driver: build combined queue file, compile, axiom-inspect.
Does NOT modify lean/ProjectionFibres.lean. Writes receipt JSON."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
QUEUE = list(range(348, 354)) + list(range(358, 390))

segs = []
missing = []
for n in QUEUE:
    hits = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if hits:
        segs.append(hits[0])
    else:
        missing.append(n)

base = (LAB / "lean" / "ProjectionFibres.lean").read_text()
marker = "end DuoProj"
idx = base.rfind(marker)
receipt = {"queue_steps": QUEUE, "segments_found": len(segs), "missing_steps": missing}
if idx < 0:
    receipt["error"] = "end DuoProj not found"
    (LAB / "results" / "step413_compile_receipt.json").write_text(json.dumps(receipt, indent=1))
    print(json.dumps(receipt)); sys.exit(1)

body = ""
theorems = []
for p in segs:
    txt = p.read_text()
    body += "\n" + txt + "\n"
    theorems += re.findall(r"^theorem\s+(\S+)", txt, flags=re.M)

combined = base[:idx] + body + "\n" + base[idx:]
combined_path = LAB / "lean" / "ProjectionFibresQueue.lean"
combined_path.write_text(combined)
receipt["theorems_extracted"] = len(theorems)
receipt["sorry_admit_wordboundary"] = bool(re.search(r"\b(sorry|admit)\b", body))

def run_lean(path):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=1200)
    return r.returncode, (r.stdout + r.stderr)[-3000:]

rc, out = run_lean(combined_path)
receipt["compile_rc"] = rc
receipt["compile_tail"] = out[-1500:]

ax_path = LAB / "lean" / "ProjectionFibresQueueAxioms.lean"
ax_path.write_text(combined + "\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n")
arc, aout = run_lean(ax_path)
receipt["axiom_rc"] = arc
bad = [ln for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()]
receipt["axiom_bad_lines"] = bad[:20]
receipt["axiom_output_tail"] = aout[-1500:]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    receipt["math_disk_mb"] = int(du.stdout.split()[0])
except Exception as e:
    receipt["math_disk_error"] = str(e)
(LAB / "results" / "step413_compile_receipt.json").write_text(json.dumps(receipt, indent=1))
print(json.dumps({k: receipt[k] for k in ("segments_found", "missing_steps", "theorems_extracted", "compile_rc", "axiom_rc", "axiom_bad_lines")}))
