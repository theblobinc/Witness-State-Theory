#!/usr/bin/env python3
"""Step 415 compile driver v2: like 413 but strips each segment's leading
/* ... */ header block (C-style comment, invalid Lean — root cause of the
step413 compile_rc 1). Originals unmodified; combined copy only."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
QUEUE = list(range(348, 354)) + list(range(358, 390))

segs, missing, stripped = [], [], []
for n in QUEUE:
    hits = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if hits:
        segs.append((n, hits[0]))
    else:
        missing.append(n)

base = (LAB / "lean" / "ProjectionFibres.lean").read_text()
idx = base.rfind("end DuoProj")
receipt = {"queue_steps": QUEUE, "segments_found": len(segs), "missing_steps": missing}
if idx < 0:
    receipt["error"] = "end DuoProj not found"
    (LAB / "results" / "step415_compile_receipt.json").write_text(json.dumps(receipt, indent=1))
    print(json.dumps(receipt)); sys.exit(1)

body, theorems = "", []
for n, p in segs:
    txt = p.read_text()
    if txt.lstrip().startswith("/*"):
        end = txt.find("*/")
        if end >= 0:
            txt = txt[end + 2:]
            stripped.append(n)
    body += "\n" + txt + "\n"
    theorems += re.findall(r"^theorem\s+(\S+)", txt, flags=re.M)

receipt["headers_stripped"] = stripped
combined = base[:idx] + body + "\n" + base[idx:]
combined_path = LAB / "lean" / "ProjectionFibresQueue.lean"
combined_path.write_text(combined)
receipt["theorems_extracted"] = len(theorems)
receipt["sorry_admit_wordboundary_body"] = bool(re.search(r"\b(sorry|admit)\b", body))

def run_lean(path):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=1200)
    return r.returncode, (r.stdout + r.stderr)

rc, out = run_lean(combined_path)
receipt["compile_rc"] = rc
receipt["compile_errors"] = [ln for ln in out.splitlines() if "error" in ln][:40]
receipt["compile_tail"] = out[-1200:]

ax_path = LAB / "lean" / "ProjectionFibresQueueAxioms.lean"
ax_path.write_text(combined + "\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n")
arc, aout = run_lean(ax_path)
receipt["axiom_rc"] = arc
receipt["axiom_bad_lines"] = [ln for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:20]
receipt["axiom_output_tail"] = aout[-1200:]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    receipt["math_disk_mb"] = int(du.stdout.split()[0])
except Exception as e:
    receipt["math_disk_error"] = str(e)
(LAB / "results" / "step415_compile_receipt.json").write_text(json.dumps(receipt, indent=1))
print(json.dumps({k: receipt[k] for k in ("segments_found", "missing_steps", "headers_stripped", "theorems_extracted", "compile_rc", "axiom_rc")}))
