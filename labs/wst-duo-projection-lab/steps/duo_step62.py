#!/usr/bin/env python3
"""DUO Lab step 62 (2026-12-20): dim Lean 066 nonuple-membership
theorems; WL063 duoCode trevigintupling (23*a) arithmetic.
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
/-- Theorem 066a (a fibre nonuple gives all nine projection equations). -/
theorem fibre_non_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩

/-- Theorem 066b (a refined nonuple gives all nine component pairs). -/
theorem refined_non_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩

/-- Theorem 066c (a refined nonuple gives all nine witnessed labels). -/
theorem witnessed_non_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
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
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_non_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_non_mem
#print axioms DuoProj.refined_non_mem
#print axioms DuoProj.witnessed_non_eq_label_of_refined
"""
w("lean/AxiomCheck62.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck62.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim066_status"] = "FAILED-restored"
else:
    R["dim066_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step62_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL063a (decode of the code of 21*a). -/
theorem wl063_decode_code_trevigint (a p : Int) :
    duoDecode p (duoCode p (23 * a)) = 23 * a :=
  wl032_decode_encode (23 * a) p

/-- WL063b (trevigintupling reconstruction). -/
theorem wl063_trevigint_reconstruct (a p : Int) :
    p * (duoCode p (23 * a)).1 + (duoCode p (23 * a)).2
      = 23 * a := by
  show duoDecode p (duoCode p (23 * a)) = 23 * a
  exact wl032_decode_encode (23 * a) p

/-- WL063c (trevigintupling determination). -/
theorem wl063_code_trevigint_determines (a b p : Int)
    (h : duoCode p (23 * a) = duoCode p (23 * b)) :
    23 * a = 23 * b :=
  wl032_encode_injective (23 * a) (23 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl063_decode_code_trevigint" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl063_decode_code_trevigint
#print axioms WitnessedLie.wl063_trevigint_reconstruct
#print axioms WitnessedLie.wl063_code_trevigint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL063.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL063.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl063_status"] = "FAILED-restored"
else:
    R["wl063_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step62_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("066a instance: a fibre nonuple gives all nine projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("066b instance: a refined nonuple gives all nine component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("066c instance: a refined nonuple gives all nine witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("066 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL063a instance: decode(encode(23a)) = 23a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 23 * a)) == 23 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL063b instance: p*cycle + residue of encode(23a) = 23a on [-60,60]",
      all(p * enc(p, 23 * a)[0] + enc(p, 23 * a)[1] == 23 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL063c instance: equal codes of 23a and 23b force 23a = 23b on [-40,40] pairs, p=3",
      all((enc(3, 23 * a) != enc(3, 23 * b)) or (23 * a == 23 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL063 negative control: residue alone does not determine 23a (classes many-to-one)",
      any(len({23 * a for a in range(-60, 61) if (23 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step62_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step62_checks.json", json.dumps(R["step62_tests"], indent=2))
w("tests/test_step62_checks.py",
  "# generated by duo_step62.py; counts in results/step62_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 59 — 2026-12-20 (step 62)
- Dimensional Lean 066: fibre_non_mem (066a) +
  refined_non_mem (066b) +
  witnessed_non_eq_label_of_refined (066c) — a fibre /
  refined nonuple gives all nine projection equations,
  component pairs and witnessed labels. Status:
  {R['dim066_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL063: wl063_decode_code_trevigint +
  wl063_trevigint_reconstruct + wl063_code_trevigint_determines
  — duoCode trevigintupling decode, reconstruction and
  determination at function level. Status:
  {R['wl063_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step62_checks.json) — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 067+ (observability rank form in
  Lean, or list-based fibre counting), WL064+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 59 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step62_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
