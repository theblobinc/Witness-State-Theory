#!/usr/bin/env python3
"""Step 438: diagnostics for all remaining failing segments + variant patches
for 360 (tail-show full strictInc + unfold before nested anon-ctor),
359 (unfold+refine filter, simp only [List.filter] variants),
351 (exact-line read; cons-case goal is ht itself -> exact ht / exact ih ht).
Install only standalone rc-0. Combined recompile + axioms + STATE."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 438}
MEM = "fun y hy => (List.not_mem_nil hy).elim"
FAILING = [351, 359, 360, 369, 372, 375, 378, 381, 382, 383]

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
    probe = LAB / f"lean/probe438_{n}_{tag}.lean"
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
    (LAB / f"results/step438_{n}_fail.txt").write_text(last)
    return log, False

# ---------- diagnostics ----------
diag = {}
for n in FAILING:
    p = seg_path(n)
    diag[str(n)] = {"file": p.name if p else None,
                    "lines": seg_body(n).splitlines()[:60] if p else []}
    f = LAB / f"results/step437_{n}_fail.txt"
    if f.exists(): diag[str(n)]["prev_fail_tail"] = f.read_text()[-1500:]
(LAB / "results/step438_diag.json").write_text(json.dumps(diag, indent=1))
R["diag_segments"] = list(diag.keys())

# ---------- 360 variants ----------
base360 = seg_body(360)
inner = "\u27e8" + MEM + ", trivial\u27e9"
def fix360(style):
    b = base360
    if style == "tailshow":
        a = "by refine \u27e8rfl, ?_\u27e9; show strictInc360 [0]; unfold strictInc360; exact " + inner
        bb = ("by refine \u27e8fun y hy => ?_, ?_\u27e9; \u00b7 rw [List.mem_singleton] at hy; omega; "
              "\u00b7 show strictInc360 [1]; unfold strictInc360; exact " + inner)
    elif style == "tailshow2":
        a = "by constructor; \u00b7 rfl; \u00b7 show strictInc360 [0]; unfold strictInc360; exact " + inner
        bb = ("by show (\u2200 y, y \u2208 ([1] : List Nat) \u2192 (0:Nat) < y) \u2227 strictInc360 [1]; "
              "refine \u27e8fun y hy => ?_, ?_\u27e9; \u00b7 rw [List.mem_singleton] at hy; omega; "
              "\u00b7 unfold strictInc360; exact " + inner)
    else:  # unfoldall
        a = "by unfold strictInc360; exact \u27e8rfl, " + inner + "\u27e9"
        bb = "by unfold strictInc360; refine \u27e8fun y hy => ?_, ?_\u27e9; \u00b7 rw [List.mem_singleton] at hy; omega; \u00b7 unfold strictInc360; exact " + inner
    b = re.sub(r"theorem step360_cexA_canonical[^\n]*", "theorem step360_cexA_canonical : ([0] : List Nat) = [0] \u2227 strictInc360 [0] := " + a, b)
    b = re.sub(r"theorem step360_cexB_canonical[^\n]*", "theorem step360_cexB_canonical : strictInc360 [0, 1] := " + bb, b)
    return b
R["360"], R["360_installed"] = try_variants(360, [(s, fix360(s)) for s in ("tailshow", "tailshow2", "unfoldall")])

# ---------- 359 variants ----------
base359 = seg_body(359)
def fix359(style):
    b = base359
    # filter theorem proof: unfold + refine at constructor sites; filter rw variants
    if "simpfilter" in style:
        b = b.replace("rw [List.filter_cons, if_pos hp]", "simp only [List.filter_cons, if_pos hp]")
        b = b.replace("rw [List.filter_cons, if_neg hp]", "simp only [List.filter_cons, if_neg hp]")
    if "filteronly" in style:
        b = b.replace("rw [List.filter_cons, if_pos hp]", "simp only [List.filter, if_pos hp]")
        b = b.replace("rw [List.filter_cons, if_neg hp]", "simp only [List.filter, if_neg hp]")
    b = b.replace("constructor", "unfold strictInc359\n      refine \u27e8?_, ?_\u27e9") if "unfold" in style else b
    return b
# only apply if the base still contains those patterns; record pattern presence
R["359_patterns"] = {"filter_cons": base359.count("List.filter_cons"), "constructor": base359.count("constructor")}
R["359"], R["359_installed"] = try_variants(359, [(s, fix359(s)) for s in ("unfold", "unfold+simpfilter", "unfold+filteronly", "simpfilter")])

# ---------- 351 variants ----------
b351 = seg_body(351)
R["351_head"] = b351.splitlines()[:20]
cands = []
for tag, pat, rep in [
    ("exact_ht", r"^[^\n]*simp \[rankFromSNF[^\n]*$", "exact ht"),
    ("exact_ih_ht", r"^[^\n]*simp \[rankFromSNF[^\n]*$", "exact ih ht"),
    ("exact_ht_any", r"^[^\n]*simp[^\n]*rankFromSNF[^\n]*$", "  exact ht"),
    ("exact_ih_any", r"^[^\n]*simp[^\n]*rankFromSNF[^\n]*$", "  exact ih ht"),
]:
    c = re.sub(pat, rep, b351, flags=re.M)
    if c != b351: cands.append((tag, c))
R["351_candidates"] = [t for t, _ in cands]
if cands:
    R["351"], R["351_installed"] = try_variants(351, cands)
else:
    R["351"] = [{"note": "no simp rankFromSNF line matched; see 351_head in receipt"}]; R["351_installed"] = False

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
(LAB / "results/step438_errors.txt").write_text(out2)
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
(LAB / "results/step438_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 438 \u2014 2026-12-22 ~23:08 PCT (360 tail-show / 359 filter / 351 exact-line patches + full diag)
- Installed: 360={R['360_installed']}, 359={R['359_installed']}, 351={R['351_installed']}. Diagnostics: results/step438_diag.json (bodies+prev fails for {FAILING}); variant logs in results/step438_compile_receipt.json; failures in results/step438_<n>_fail.txt.
- Combined: segments {len(segs)}, theorems {len(theorems)}, compile rc {rc2}, errors {len(errlines)} by segment {json.dumps(R['errors_by_segment'])}; axiom rc {arc}, axiom_bad {len(bad)}; disk {disk} MB.
- Classification: computationally verified within stated bounds (receipts) / theorems in still-failing segments UNPROVED.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 439): remaining failing segments from step438 receipt (378, 381-383, 369, 372, 375 + any still failing) \u2014 patch from step438 diag/fail files; per-segment standalone verification, then full recompile + axioms.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": rc2, "errors_by_segment": R["errors_by_segment"], "theorems": len(theorems),
                  "installed": {"360": R["360_installed"], "359": R["359_installed"], "351": R["351_installed"]}}))
