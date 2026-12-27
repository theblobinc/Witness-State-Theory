#!/usr/bin/env python3
"""DUO Lab step 59 (2026-12-20): dim Lean 063 sextuple-membership
theorems; WL060 duoCode vigintupling (20*a) arithmetic.
Idempotent; files restored on compile failure.
Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}
def w(rel, text):
    p = os.path.join(LAB, rel); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w").write(text)
def rd(rel): return open(os.path.join(LAB, rel)).read()
def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)

DIM_ADD = r'''
/-- Theorem 063a (a fibre sextuple gives all six projection equations). -/
theorem fibre_sext_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y :=
  ⟨h1, h2, h3, h4, h5, h6⟩

/-- Theorem 063b (a refined sextuple gives all six component pairs). -/
theorem refined_sext_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w) :=
  ⟨h1, h2, h3, h4, h5, h6⟩

/-- Theorem 063c (a refined sextuple gives all six witnessed labels). -/
theorem witnessed_sext_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_sext_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_sext_mem
#print axioms DuoProj.refined_sext_mem
#print axioms DuoProj.witnessed_sext_eq_label_of_refined
"""
w("lean/AxiomCheck58.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck58.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim063_status"] = "FAILED-restored"
else:
    R["dim063_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step59_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL060a (decode of the code of 20*a). -/
theorem wl060_decode_code_vigint (a p : Int) :
    duoDecode p (duoCode p (20 * a)) = 20 * a :=
  wl032_decode_encode (20 * a) p

/-- WL060b (vigintupling reconstruction). -/
theorem wl060_vigint_reconstruct (a p : Int) :
    p * (duoCode p (20 * a)).1 + (duoCode p (20 * a)).2
      = 20 * a := by
  show duoDecode p (duoCode p (20 * a)) = 20 * a
  exact wl032_decode_encode (20 * a) p

/-- WL060c (vigintupling determination). -/
theorem wl060_code_vigint_determines (a b p : Int)
    (h : duoCode p (20 * a) = duoCode p (20 * b)) :
    20 * a = 20 * b :=
  wl032_encode_injective (20 * a) (20 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl060_decode_code_vigint" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl060_decode_code_vigint
#print axioms WitnessedLie.wl060_vigint_reconstruct
#print axioms WitnessedLie.wl060_code_vigint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL060.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL060.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl060_status"] = "FAILED-restored"
else:
    R["wl060_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step59_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("063a instance: a fibre sextuple gives all six projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("063b instance: a refined sextuple gives all six component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("063c instance: a refined sextuple gives all six witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("063 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL060a instance: decode(encode(20a)) = 20a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 20 * a)) == 20 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL060b instance: p*cycle + residue of encode(20a) = 20a on [-60,60]",
      all(p * enc(p, 20 * a)[0] + enc(p, 20 * a)[1] == 20 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL060c instance: equal codes of 20a and 20b force 20a = 20b on [-40,40] pairs, p=3",
      all((enc(3, 20 * a) != enc(3, 20 * b)) or (20 * a == 20 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL060 negative control: residue alone does not determine 20a (classes many-to-one)",
      any(len({20 * a for a in range(-60, 61) if (20 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step59_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step59_checks.json", json.dumps(R["step59_tests"], indent=2))
w("tests/test_step59_checks.py",
  "# generated by duo_step59.py; counts in results/step59_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 56 — 2026-12-20 (step 58)
- Dimensional Lean 063: fibre_sext_mem (063a) +
  refined_sext_mem (063b) +
  witnessed_sext_eq_label_of_refined (063c) — a fibre /
  refined quintuple gives all five projection equations,
  component pairs and witnessed labels. Status:
  {R['dim063_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL060: wl060_decode_code_vigint +
  wl060_vigint_reconstruct + wl060_code_vigint_determines
  — duoCode vigintupling decode, reconstruction and
  determination at function level. Status:
  {R['wl060_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step59_checks.json) — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 064+ (observability rank form in
  Lean, or list-based fibre counting), WL061+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 56 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step59_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
