#!/usr/bin/env python3
"""Step 433: fix 358 (List.Sorted -> strictInc358, core-only), 359/360
(decide on strictInc -> explicit constructor proofs; filter rewrite variants),
diagnose 351,369,372,375,378,381,382,383 standalone-in-namespace.
Install a patched segment only if its standalone error count strictly drops.
Then combined recompile + axioms + receipts + STATE entry."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 434}

def run_lean(path, timeout=600):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

def seg_path(n):
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    return h[0] if h else None

def seg_body(n):
    p = seg_path(n)
    if p is None: return None
    txt = p.read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]
    return txt

def seg_header(n):
    p = seg_path(n)
    txt = p.read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: return txt[:e + 2]
    return ""

def standalone(n, body, tag):
    probe = LAB / f"lean/probe434_{n}_{tag}.lean"
    probe.write_text("namespace DuoProj\n" + body + "\nend DuoProj\n")
    rc, out = run_lean(probe)
    errs = [ln for ln in out.splitlines() if "error" in ln]
    probe.unlink()
    return rc, errs, out

# ---------- candidate bodies ----------
INC358 = """
def strictInc358 : List Nat -> Prop
  | [] => True
  | x :: xs => (forall y, y \u2208 xs -> x < y) /\\ strictInc358 xs

theorem step358_A_block_leads_not_distinct : \u00ac ([0, 0] : List Nat).Nodup := by decide
theorem step358_A_rref_pivots_ok : strictInc358 [0] \u2227 ([0] : List Nat).Nodup := by
  constructor
  \u00b7 exact \u27e8fun y hy => (List.not_mem_nil y hy).elim, trivial\u27e9
  \u00b7 decide
theorem step358_B_chrono_not_increasing : \u00ac strictInc358 [1, 0] := by
  intro h
  have h10 : (1 : Nat) < 0 := h.1 0 (List.mem_cons_self 0 [])
  omega
theorem step358_B_rref_pivots_ok : strictInc358 [0, 1] \u2227 ([0, 1] : List Nat).Nodup := by
  constructor
  \u00b7 constructor
    \u00b7 intro y hy
      rw [List.mem_singleton] at hy
      omega
    \u00b7 exact \u27e8fun y hy => (List.not_mem_nil y hy).elim, trivial\u27e9
  \u00b7 decide
theorem step358_A_concat_len_gt_rank : [0, 0].length = 2 \u2227 \u00ac ([0,0] : List Nat).length = 1 := by decide
"""

def fix359(body):
    b = body
    # explicit proofs for the two concrete strictInc theorems (decide has no instance)
    b = b.replace("theorem step359_cexA_scan_pivots_ok : strictInc359 [0] := by decide",
                  "theorem step359_cexA_scan_pivots_ok : strictInc359 [0] :=\n  \u27e8fun y hy => (List.not_mem_nil y hy).elim, trivial\u27e9")
    b = b.replace("theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] := by decide",
                  "theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] :=\n  \u27e8fun y hy => by rw [List.mem_singleton] at hy; omega, \u27e8fun y hy => (List.not_mem_nil y hy).elim, trivial\u27e9\u27e9")
    b = b.replace("""  apply strictInc359_filter
  decide""",
                  """  apply strictInc359_filter
  exact \u27e8fun y hy => by
    have h1 : y = 1 \u2228 y = 2 \u2228 y = 3 := by
      have := hy; simp [List.mem_cons] at this; omega
    omega, \u27e8fun y hy => by
    have h1 : y = 2 \u2228 y = 3 := by
      have := hy; simp [List.mem_cons] at this; omega
    omega, \u27e8fun y hy => by
    rw [List.mem_singleton] at hy; omega,
    \u27e8fun y hy => (List.not_mem_nil y hy).elim, trivial\u27e9\u27e9\u27e9\u27e9""")
    return b

FILTER_VARIANTS = [
    ("orig", None),
    ("simp", [("rw [List.filter_cons, if_pos hp]", "simp only [List.filter_cons, if_pos hp]"),
              ("rw [List.filter_cons, if_neg hp]", "simp only [List.filter_cons, if_neg hp]")]),
    ("cases", [("by_cases hp : p x = true", "cases hpx : p x"),
               ("rw [List.filter_cons, if_pos hp]", "rw [List.filter_cons, if_pos hpx]"),
               ("rw [List.filter_cons, if_neg hp]", "rw [List.filter_cons, if_neg (by simp [hpx] : \u00ac p x = true)]")]),
]

def fix360(body):
    b = body
    b = b.replace("theorem step360_cexA_canonical : ([0] : List Nat) = [0] /\\ strictInc360 [0] := by decide",
                  "theorem step360_cexA_canonical : ([0] : List Nat) = [0] /\\ strictInc360 [0] :=\n  \u27e8rfl, \u27e8fun y hy => (List.not_mem_nil y hy).elim, trivial\u27e9\u27e9")
    b = b.replace("theorem step360_cexB_canonical : strictInc360 [0, 1] := by decide",
                  "theorem step360_cexB_canonical : strictInc360 [0, 1] :=\n  \u27e8fun y hy => by rw [List.mem_singleton] at hy; omega, \u27e8fun y hy => (List.not_mem_nil y hy).elim, trivial\u27e9\u27e9")
    return b

results = {}
# --- 358 ---
body358 = seg_body(358)
rc0, errs0, _ = standalone(358, body358, "orig")
rc1, errs1, out1 = standalone(358, INC358, "new")
results["358"] = {"orig_errs": len(errs0), "new_errs": len(errs1), "new_rc": rc1, "new_err_lines": errs1[:6]}
if rc1 == 0:
    p = seg_path(358)
    p.write_text(seg_header(358) + INC358)
    results["358"]["installed"] = True
else:
    (LAB / "results/step434_358_fail.txt").write_text(out1)

# --- 359 with filter variants ---
body359 = fix359(seg_body(359))
best = None
for tag, subs in FILTER_VARIANTS:
    b = body359
    if subs:
        for a, c in subs: b = b.replace(a, c)
    rc, errs, out = standalone(359, b, tag)
    results.setdefault("359_variants", []).append({"tag": tag, "rc": rc, "errs": len(errs), "lines": errs[:4]})
    if best is None or len(errs) < best[1]: best = (b, len(errs), rc, out)
if best and best[2] == 0:
    p = seg_path(359)
    p.write_text(seg_header(359) + best[0])
    results["359_installed"] = True
else:
    results["359_installed"] = False
    if best: (LAB / "results/step434_359_fail.txt").write_text(best[3])

# --- 360 ---
body360f = fix360(seg_body(360))
rc, errs, out = standalone(360, body360f, "fix")
results["360"] = {"rc": rc, "errs": len(errs), "lines": errs[:6]}
if rc == 0:
    p = seg_path(360)
    p.write_text(seg_header(360) + body360f)
    results["360_installed"] = True
else:
    results["360_installed"] = False
    (LAB / "results/step434_360_fail.txt").write_text(out)


# --- 351 variant: cons case closes by exact ih ht (per step433 diag tail) ---
body351 = seg_body(351)
if body351 is not None:
    rc0, errs0, _ = standalone(351, body351, "orig")
    cand = body351.replace("simp [rankFromSNF, hd]", "exact ih ht")
    rc1, errs1, out1 = standalone(351, cand, "iht") if cand != body351 else (1, ["no-pattern"], "")
    results["351"] = {"orig_errs": len(errs0), "cand_errs": len(errs1), "cand_rc": rc1, "lines": errs1[:4]}
    if rc1 == 0:
        pp = seg_path(351); pp.write_text(seg_header(351) + cand); results["351"]["installed"] = True
    else:
        (LAB / "results/step434_351_fail.txt").write_text(out1)

# --- diagnostics for the rest ---
diag = {}
for n in (351, 369, 372, 375, 378, 381, 382, 383):
    b = seg_body(n)
    if b is None: continue
    rc, errs, out = standalone(n, b, "diag")
    diag[str(n)] = {"rc": rc, "errs": errs[:8], "tail": out[-900:]}
    (LAB / f"results/step434_diag_{n}.txt").write_text(out)
R["segments"] = results
R["diag"] = diag

# --- combined recompile + axioms (pattern of step428) ---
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
(LAB / "results/step434_errors.txt").write_text(out2)
errlines = [ln for ln in out2.splitlines() if "error" in ln]
def seg_of(line):
    m = re.search(r":(\d+):\d+:", line)
    if not m: return None
    ln = int(m.group(1))
    for a, b, n in seg_ranges:
        if a <= ln <= b: return n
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
          "compile_rc": rc2, "error_count": len(errlines), "errors_by_segment": {k: len(v) for k, v in by_seg.items()},
          "axiom_rc": arc, "axiom_bad_count": len(bad), "math_disk_mb": disk})
(LAB / "results/step434_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 434 — 2026-12-22 ~22:53 PCT (excerpt-driven patches 358/359/360; diagnostics for the rest)
- 358 Sorted fix standalone rc {results['358']['new_rc']} (orig errs {results['358']['orig_errs']} -> new errs {results['358']['new_errs']}); installed={results['358'].get('installed', False)}. 359 variants: {json.dumps(results.get('359_variants'))}; installed={results.get('359_installed')}. 360 standalone rc {results['360']['rc']} errs {results['360']['errs']}; installed={results.get('360_installed')}.
- Diagnostics (standalone, namespace-wrapped): {json.dumps({k: len(v['errs']) for k, v in diag.items()})} error lines per segment; full outputs in results/step434_diag_<n>.txt.
- Combined: segments {len(segs)}, theorems {len(theorems)}, compile rc {rc2}, errors {len(errlines)} by segment {json.dumps(R['errors_by_segment'])}; axiom rc {arc}, axiom_bad {len(bad)}; disk {disk} MB.
- Classification: computationally verified within stated bounds (receipts) / theorems in still-failing segments UNPROVED.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 435): patch 381/382/383 + 378 from step434_diag files, then 351/369/372/375; per-segment standalone verification, then full recompile + axioms.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": rc2, "errors_by_segment": R["errors_by_segment"], "theorems": len(theorems),
                  "s358": results["358"], "s360": results["360"], "s359_installed": results.get("359_installed"),
                  "diag_err_counts": {k: len(v["errs"]) for k, v in diag.items()}}))
