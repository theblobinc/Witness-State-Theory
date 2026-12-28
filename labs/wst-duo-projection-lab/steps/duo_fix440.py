#!/usr/bin/env python3
"""Step 440: fix spurious-application idiom in 381/382/383
(hcost is a Prop hypothesis already at k; `hcost k` = Function expected.
Confirmed lines: 381:82, 382:42/64/72, 383:47/65 from step439 bodies.)
Variants: hcost-only fix, hcost+hamb fix. 359: dump filter lines 28-50,
try filter_cons_of_pos/of_neg simp variants. Install standalone rc-0 only.
Combined recompile + axioms + STATE."""
import json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 440}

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
    probe = LAB / f"lean/probe440_{n}_{tag}.lean"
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
    (LAB / f"results/step440_{n}_fail.txt").write_text(last)
    return log, False

for n in (381, 382, 383):
    b = seg_body(n)
    v1 = b.replace("have h2 := hcost k", "have h2 := hcost").replace("have h3 := hcost k", "have h3 := hcost")
    v2 = v1.replace("have h2 := hamb k", "have h2 := hamb").replace("have h3 := hamb k", "have h3 := hamb")
    vs = [("hcost", v1)] if v1 != b else []
    if v2 != v1: vs.append(("hcosthamb", v2))
    R[str(n)], R[f"{n}_installed"] = try_variants(n, vs) if vs else ([{"note": "no hcost pattern"}], False)

# 359 filter diagnostics + variants
b359 = seg_body(359)
lines359 = b359.splitlines()
R["359_lines_28_50"] = [f"{i+1}: {lines359[i]}" for i in range(27, min(50, len(lines359)))]
def fix359(style):
    b = b359
    # term-style cex (proved good in 439: errors dropped to filter-only)
    MEM = "fun y hy => (List.not_mem_nil hy).elim"
    inner0 = "\u27e8" + MEM + ", trivial\u27e9"
    b = re.sub(r"theorem step359_cexA_scan_pivots_ok[^\n]*", "theorem step359_cexA_scan_pivots_ok : strictInc359 [0] := " + inner0, b)
    b = re.sub(r"theorem step359_cexB_scan_pivots_ok[^\n]*", "theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] := \u27e8fun y hy => by rw [List.mem_singleton] at hy; omega, " + inner0 + "\u27e9", b)
    if style == "ofpos":
        b = b.replace("rw [List.filter_cons, if_pos hp]", "simp only [List.filter_cons_of_pos hp]")
        b = b.replace("rw [List.filter_cons, if_neg hp]", "simp only [List.filter_cons_of_neg hp]")
    elif style == "simpall":
        b = b.replace("rw [List.filter_cons, if_pos hp]", "simp [hp]")
        b = b.replace("rw [List.filter_cons, if_neg hp]", "simp [hp]")
    elif style == "filtereq":
        b = b.replace("rw [List.filter_cons, if_pos hp]", "rw [List.filter_cons_of_pos hp]")
        b = b.replace("rw [List.filter_cons, if_neg hp]", "rw [List.filter_cons_of_neg hp]")
    return b
R["359"], R["359_installed"] = try_variants(359, [(s, fix359(s)) for s in ("ofpos", "filtereq", "simpall", "cexonly")])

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
(LAB / "results/step440_errors.txt").write_text(out2)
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
(LAB / "results/step440_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 440 \u2014 2026-12-22 ~23:30 PCT (381-383 spurious-application fix + 359 filter variants)
- Installed: 381={R.get('381_installed')}, 382={R.get('382_installed')}, 383={R.get('383_installed')}, 359={R['359_installed']}. 359 filter lines in results/step440_compile_receipt.json; failures in results/step440_<n>_fail.txt.
- Combined: segments {len(segs)}, theorems {len(theorems)}, compile rc {rc2}, errors {len(errlines)} by segment {json.dumps(R['errors_by_segment'])}; axiom rc {arc}, axiom_bad {len(bad)}; disk {disk} MB.
- Classification: computationally verified within stated bounds (receipts) / theorems in still-failing segments UNPROVED.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 441): remaining failing segments from step440 receipt (351, 359 filter, 369, 372, 375, 378 + any left) \u2014 per-segment standalone verification, full recompile + axioms.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": rc2, "errors_by_segment": R["errors_by_segment"], "theorems": len(theorems),
                  "installed": {"381": R.get("381_installed"), "382": R.get("382_installed"), "383": R.get("383_installed"), "359": R["359_installed"]}}))
