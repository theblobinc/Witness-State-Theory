#!/usr/bin/env python3
"""Step 439: print exact bodies of 351/359/360/381/382/383 (numbered) +
term-style cex variants for 360/359 (358's successful style: pure term
anon-constructors, no tactic bullets). Install only standalone rc-0.
Combined recompile + axioms + STATE."""
import json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 439}
MEM = "fun y hy => (List.not_mem_nil hy).elim"

def run_lean(path, timeout=600):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

def seg_path(n):
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    return h[0] if h else None

def seg_body(n):
    txt = seg_path(n).read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]
    return txt

def seg_header(n):
    txt = seg_path(n).read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: return txt[:e + 2]
    return ""

def standalone(n, body, tag):
    probe = LAB / f"lean/probe439_{n}_{tag}.lean"
    probe.write_text("namespace DuoProj\n" + body + "\nend DuoProj\n")
    rc, out = run_lean(probe)
    errs = [ln for ln in out.splitlines() if "error" in ln]
    probe.unlink()
    return rc, errs, out

def try_variants(n, variants):
    log, last = [], ""
    for tag, body in variants:
        if body is None: continue
        rc, errs, out = standalone(n, body, tag)
        last = out
        log.append({"tag": tag, "rc": rc, "errs": len(errs), "lines": errs[:4]})
        if rc == 0:
            seg_path(n).write_text(seg_header(n) + body)
            return log, True
    (LAB / f"results/step439_{n}_fail.txt").write_text(last)
    return log, False

# ---------- print bodies ----------
printout = {}
for n in (351, 359, 360):
    lines = seg_body(n).splitlines()
    printout[str(n)] = [f"{i+1}: {ln}" for i, ln in enumerate(lines)]
for n in (381, 382, 383):
    lines = seg_body(n).splitlines()
    printout[str(n)] = [f"{i+1}: {ln}" for i, ln in enumerate(lines) if "have h" in ln or "theorem" in ln]
(LAB / "results/step439_bodies.json").write_text(json.dumps(printout, indent=1))
R["bodies_printed"] = list(printout.keys())

# ---------- 360 term-style ----------
base360 = seg_body(360)
def fix360(style):
    b = base360
    inner0 = "\u27e8" + MEM + ", trivial\u27e9"
    if style == "term":
        a = ":= \u27e8rfl, " + inner0 + "\u27e9"
        bb = ":= \u27e8fun y hy => by rw [List.mem_singleton] at hy; omega, " + inner0 + "\u27e9"
    else:  # term with show-typed inner for [1]
        a = ":= \u27e8rfl, " + inner0 + "\u27e9"
        bb = ":= \u27e8fun y hy => by rw [List.mem_singleton] at hy; omega, (" + inner0 + " : strictInc360 [1])\u27e9"
    b = re.sub(r"theorem step360_cexA_canonical[^\n]*", "theorem step360_cexA_canonical : ([0] : List Nat) = [0] \u2227 strictInc360 [0] " + a, b)
    b = re.sub(r"theorem step360_cexB_canonical[^\n]*", "theorem step360_cexB_canonical : strictInc360 [0, 1] " + bb, b)
    return b
R["360"], R["360_installed"] = try_variants(360, [(s, fix360(s)) for s in ("term", "termtyped")])

# ---------- 359 term-style cex (filter theorem untouched) ----------
base359 = seg_body(359)
def fix359(style):
    b = base359
    inner0 = "\u27e8" + MEM + ", trivial\u27e9"
    a = ":= " + inner0
    bb = ":= \u27e8fun y hy => by rw [List.mem_singleton] at hy; omega, " + inner0 + "\u27e9"
    b = re.sub(r"theorem step359_cexA_scan_pivots_ok[^\n]*", "theorem step359_cexA_scan_pivots_ok : strictInc359 [0] " + a, b)
    b = re.sub(r"theorem step359_cexB_scan_pivots_ok[^\n]*", "theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] " + bb, b)
    return b
R["359_cex"], R["359_cex_changed"] = try_variants(359, [("termcex", fix359("term"))]) if "by decide" in base359 or "strictInc359 [0]" in base359 else ([], False)
# note: try_variants installs only on full-segment rc 0; filter errors will block it -- record separately
R["359_installed"] = R.get("359_cex_changed", False)

# ---------- combined ----------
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
rc2, out2 = run_lean(cp, timeout=900)
(LAB / "results/step439_errors.txt").write_text(out2)
errlines = [ln for ln in out2.splitlines() if "error" in ln]
def seg_of(line):
    m = re.search(r":(\d+):\d+:", line)
    if not m: return None
    ln = int(m.group(1))
    for a, bb, n in seg_ranges:
        if a <= ln <= bb: return n
    return "base"
by_seg = {}
for e in errlines: by_seg.setdefault(str(seg_of(e)), []).append(e[:180])
ax = LAB / "lean" / "ProjectionFibresQueueAxioms.lean"
ax.write_text(combined + "\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n")
arc, aout = run_lean(ax, timeout=900)
bad = [ln for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    disk = int(du.stdout.split()[0])
except Exception as e:
    disk = str(e)
R.update({"segments_found": len(segs), "missing_steps": missing, "theorems": len(theorems),
          "compile_rc": rc2, "error_count": len(errlines),
          "errors_by_segment": {k: len(v) for k, v in by_seg.items()},
          "axiom_rc": arc, "axiom_bad_count": len(bad), "math_disk_mb": disk})
(LAB / "results/step439_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 439 \u2014 2026-12-22 ~23:20 PCT (term-style cex variants 359/360 + exact bodies printed)
- Installed: 360={R['360_installed']}, 359={R['359_installed']}. Bodies: results/step439_bodies.json; variant logs in results/step439_compile_receipt.json.
- Combined: segments {len(segs)}, theorems {len(theorems)}, compile rc {rc2}, errors {len(errlines)} by segment {json.dumps(R['errors_by_segment'])}; axiom rc {arc}, axiom_bad {len(bad)}; disk {disk} MB.
- Classification: computationally verified within stated bounds (receipts) / theorems in still-failing segments UNPROVED.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 440): patch 351 cons case + 359 filter + 381-383 erroneous-application idiom from step439 bodies; then 378/369/372/375; per-segment standalone verification, full recompile + axioms.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": rc2, "errors_by_segment": R["errors_by_segment"], "theorems": len(theorems),
                  "installed": {"360": R["360_installed"], "359": R["359_installed"]},
                  "bodies": {k: v for k, v in printout.items() if k in ("351", "381", "382", "383")}}))
