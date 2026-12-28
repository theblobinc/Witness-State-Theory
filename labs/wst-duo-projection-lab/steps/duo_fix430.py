#!/usr/bin/env python3
"""Step 430: full diagnostic of remaining queue error segments.
Recompiles combined queue file, captures FULL error blocks (error line +
following context lines) per segment for 351,358,359,360,369,372,375,378,
381,382,383; greps each segment file for Mathlib-only idioms; writes
results/step430_diag.json + step430_errors_full.txt. No patches."""
import hashlib, json, pathlib, re, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 430}
def run_lean(path, timeout=1200):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)
QUEUE = list(range(348, 354)) + list(range(358, 390))
segs, missing = [], []
for n in QUEUE:
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if h: segs.append((n, h[0]))
    else: missing.append(n)
base = (LAB / "lean" / "ProjectionFibres.lean").read_text()
idx = base.rfind("end DuoProj")
body, theorems, seg_ranges = "", [], []
for n, p in segs:
    txt = p.read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]
    start_line = base[:idx].count("\n") + body.count("\n") + 2
    body += "\n" + txt + "\n"
    seg_ranges.append((start_line, start_line + txt.count("\n"), n))
    theorems += re.findall(r"^theorem\s+(\S+)", txt, flags=re.M)
combined = base[:idx] + body + "\n" + base[idx:]
cp = LAB / "lean" / "ProjectionFibresQueue.lean"
cp.write_text(combined)
rc2, out2 = run_lean(cp)
(LAB / "results/step430_errors_full.txt").write_text(out2)
lines = out2.splitlines()
def seg_of(ln):
    for a, b, n in seg_ranges:
        if a <= ln <= b: return n
    return "base"
blocks = {}
for i, ln in enumerate(lines):
    m = re.search(r":(\d+):\d+:", ln)
    if "error" in ln and m:
        s = str(seg_of(int(m.group(1))))
        blk = "\n".join(lines[i:i+6])
        blocks.setdefault(s, []).append(blk[:900])
IDIOMS = ["set ", "obtain ", "push_neg", "by_contra", "conv_lhs", "not_le",
          "List.Sorted", "rcases", "rintro", "simp only", "norm_num", "linarith",
          "omega", "aesop", "exact?", "apply?", "field_simp", "ring_nf"]
idiom_map = {}
for n, p in segs:
    t = p.read_text()
    hits = {w: t.count(w) for w in IDIOMS if t.count(w)}
    if hits: idiom_map[str(n)] = hits
R.update({"segments_found": len(segs), "missing_steps": missing,
          "theorems_extracted": len(theorems), "compile_rc": rc2,
          "error_blocks_by_segment": blocks, "idiom_hits": idiom_map})
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    R["math_disk_mb"] = int(du.stdout.split()[0])
except Exception as e:
    R["math_disk_error"] = str(e)
(LAB / "results/step430_diag.json").write_text(json.dumps(R, indent=1))
print(json.dumps({"segments": len(segs), "compile_rc": rc2,
                  "error_segments": sorted(blocks.keys()),
                  "counts": {k: len(v) for k, v in blocks.items()}}))
