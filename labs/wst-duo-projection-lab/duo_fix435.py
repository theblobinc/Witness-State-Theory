#!/usr/bin/env python3
"""Step 435: variant search for 358/359/360 (unfold/show/refine proof styles
for the pattern-matching strictInc definitions) + 351 regex variant.
Install only standalone rc-0 bodies. Combined recompile + axioms + STATE."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 435}
MEM = "fun y hy => absurd hy (List.not_mem_nil y)"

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
    probe = LAB / f"lean/probe435_{n}_{tag}.lean"
    probe.write_text("namespace DuoProj\n" + body + "\nend DuoProj\n")
    rc, out = run_lean(probe)
    errs = [ln for ln in out.splitlines() if "error" in ln]
    probe.unlink()
    return rc, errs, out

def try_variants(n, variants):
    log = []
    for tag, body in variants:
        rc, errs, out = standalone(n, body, tag)
        log.append({"tag": tag, "rc": rc, "errs": len(errs), "lines": errs[:3]})
        if rc == 0:
            seg_path(n).write_text(seg_header(n) + body)
            return log, True
    (LAB / f"results/step435_{n}_fail.txt").write_text(out)
    return log, False

# ---------- 358 variants ----------
def inc358(style):
    if style == "unfold":
        a_ok = "by unfold strictInc358; exact ⟨" + MEM + ", trivial⟩"
        b_bad = "by intro h; unfold strictInc358 at h; have h10 : (1:Nat) < 0 := h.1 0 (List.mem_cons_self 0 []); omega"
        b_ok = "by unfold strictInc358; constructor; · intro y hy; rw [List.mem_singleton] at hy; omega; · unfold strictInc358; exact ⟨" + MEM + ", trivial⟩"
    else:
        a_ok = "by show (∀ y, y ∈ ([] : List Nat) → (0:Nat) < y) ∧ True; exact ⟨" + MEM + ", trivial⟩"
        b_bad = "by intro h; have h10 : (1:Nat) < 0 := h.1 0 (List.mem_cons_self 0 []); omega"
        b_ok = "by show (∀ y, y ∈ ([1] : List Nat) → (0:Nat) < y) ∧ strictInc358 [1]; constructor; · intro y hy; rw [List.mem_singleton] at hy; omega; · show (∀ y, y ∈ ([] : List Nat) → (1:Nat) < y) ∧ True; exact ⟨" + MEM + ", trivial⟩"
    return f"""
def strictInc358 : List Nat -> Prop
  | [] => True
  | x :: xs => (forall y, y ∈ xs -> x < y) /\\ strictInc358 xs

theorem step358_A_block_leads_not_distinct : ¬ ([0, 0] : List Nat).Nodup := by decide
theorem step358_A_rref_pivots_ok : strictInc358 [0] ∧ ([0] : List Nat).Nodup := by
  constructor
  · {a_ok}
  · decide
theorem step358_B_chrono_not_increasing : ¬ strictInc358 [1, 0] := {b_bad}
theorem step358_B_rref_pivots_ok : strictInc358 [0, 1] ∧ ([0, 1] : List Nat).Nodup := by
  constructor
  · {b_ok}
  · decide
theorem step358_A_concat_len_gt_rank : [0, 0].length = 2 ∧ ¬ ([0,0] : List Nat).length = 1 := by decide
"""
R["358"], R["358_installed"] = try_variants(358, [("unfold", inc358("unfold")), ("show", inc358("show"))])

# ---------- 359 variants ----------
base359 = seg_body(359)
def fix359(style):
    b = base359
    pre = "unfold strictInc359; " if style == "unfold" else ""
    show0 = "" if style == "unfold" else "show (∀ y, y ∈ ([] : List Nat) → (0:Nat) < y) ∧ True; "
    b = b.replace("theorem step359_cexA_scan_pivots_ok : strictInc359 [0] := by decide",
                  "theorem step359_cexA_scan_pivots_ok : strictInc359 [0] := by " + pre + show0 + "exact ⟨" + MEM + ", trivial⟩")
    inner1 = "⟨" + MEM + ", trivial⟩"
    if style == "unfold":
        b1 = "by unfold strictInc359; refine ⟨fun y hy => ?_, ?_⟩; · rw [List.mem_singleton] at hy; omega; · unfold strictInc359; exact " + inner1
    else:
        b1 = "by show (∀ y, y ∈ ([1] : List Nat) → (0:Nat) < y) ∧ strictInc359 [1]; refine ⟨fun y hy => ?_, ?_⟩; · rw [List.mem_singleton] at hy; omega; · show (∀ y, y ∈ ([] : List Nat) → (1:Nat) < y) ∧ True; exact " + inner1
    b = b.replace("theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] := by decide",
                  "theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] := " + b1)
    # filter theorem: constructor -> unfold + refine; rw -> simp only variant kept as alt below
    b = b.replace("    · rw [List.filter_cons, if_pos hp]\n      constructor",
                  "    · rw [List.filter_cons, if_pos hp]\n      unfold strictInc359\n      refine ⟨?_, ?_⟩")
    b = b.replace("    · rw [List.filter_cons, if_pos hp]\n      constructor",
                  "    · rw [List.filter_cons, if_pos hp]\n      refine ⟨?_, ?_⟩")
    # filter example: replace decide-based ending with explicit nested proof if present
    b = b.replace("""  apply strictInc359_filter
  decide""",
                  """  apply strictInc359_filter
  """ + ("by unfold strictInc359; refine ⟨?_, ?_⟩; · intro y hy; simp at hy; omega; · unfold strictInc359; refine ⟨?_, ?_⟩; · intro y hy; simp at hy; omega; · unfold strictInc359; refine ⟨?_, ?_⟩; · intro y hy; rw [List.mem_singleton] at hy; omega; · unfold strictInc359; exact ⟨" + MEM + ", trivial⟩" if style == "unfold" else "by decide"))
    return b
variants359 = []
for style in ("unfold", "show"):
    b = fix359(style)
    variants359.append((style, b))
    b2 = b.replace("rw [List.filter_cons, if_pos hp]", "simp only [List.filter_cons, if_pos hp]").replace("rw [List.filter_cons, if_neg hp]", "simp only [List.filter_cons, if_neg hp]")
    variants359.append((style + "simp", b2))
R["359"], R["359_installed"] = try_variants(359, variants359)

# ---------- 360 variants ----------
base360 = seg_body(360)
def fix360(style):
    b = base360
    inner = "⟨" + MEM + ", trivial⟩"
    if style == "unfold":
        a = "by constructor; · rfl; · unfold strictInc360; exact " + inner
        bb = "by unfold strictInc360; refine ⟨fun y hy => ?_, ?_⟩; · rw [List.mem_singleton] at hy; omega; · unfold strictInc360; exact " + inner
    else:
        a = "by constructor; · rfl; · show (∀ y, y ∈ ([] : List Nat) → (0:Nat) < y) ∧ True; exact " + inner
        bb = "by show (∀ y, y ∈ ([1] : List Nat) → (0:Nat) < y) ∧ strictInc360 [1]; refine ⟨fun y hy => ?_, ?_⟩; · rw [List.mem_singleton] at hy; omega; · show (∀ y, y ∈ ([] : List Nat) → (1:Nat) < y) ∧ True; exact " + inner
    b = re.sub(r"theorem step360_cexA_canonical[^\n]*", "theorem step360_cexA_canonical : ([0] : List Nat) = [0] ∧ strictInc360 [0] := " + a, b)
    b = re.sub(r"theorem step360_cexB_canonical[^\n]*", "theorem step360_cexB_canonical : strictInc360 [0, 1] := " + bb, b)
    return b
R["360"], R["360_installed"] = try_variants(360, [("unfold", fix360("unfold")), ("show", fix360("show"))])

# ---------- 351 regex variant ----------
b351 = seg_body(351)
cand351 = re.sub(r"simp \[rankFromSNF[^\]]*\]", "exact ih ht", b351)
if cand351 != b351:
    R["351"], R["351_installed"] = try_variants(351, [("iht", cand351)])
else:
    R["351"] = [{"tag": "iht", "note": "pattern still absent"}]; R["351_installed"] = False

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
(LAB / "results/step435_errors.txt").write_text(out2)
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
(LAB / "results/step435_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 435 — 2026-12-22 ~23:05 PCT (variant search: unfold/show styles for strictInc segments)
- Installed: 358={R['358_installed']}, 359={R['359_installed']}, 360={R['360_installed']}, 351={R['351_installed']}. Variant logs in results/step435_compile_receipt.json; failures in results/step435_<n>_fail.txt.
- Combined: segments {len(segs)}, theorems {len(theorems)}, compile rc {rc2}, errors {len(errlines)} by segment {json.dumps(R['errors_by_segment'])}; axiom rc {arc}, axiom_bad {len(bad)}; disk {disk} MB.
- Classification: computationally verified within stated bounds (receipts) / theorems in still-failing segments UNPROVED.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 436): remaining failing segments from the step435 receipt (378, 381-383, 369, 372, 375 + any of 351/358-360 still failing) — patch from results/step435_diag/fail files; per-segment standalone verification, then full recompile + axioms.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": rc2, "errors_by_segment": R["errors_by_segment"], "theorems": len(theorems),
                  "installed": {"358": R["358_installed"], "359": R["359_installed"], "360": R["360_installed"], "351": R["351_installed"]}}))
