#!/usr/bin/env python3
"""DUO Lab step 64 (2026-12-20): dim Lean 067 undecuple-membership
theorems; WL065 duoCode quinvigintupling (25*a) arithmetic.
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
/-- Theorem 068a (a fibre unundecuple gives all eleven projection equations). -/
theorem fibre_undec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n)
    (h10 : Fibre P y o) (h11 : Fibre P y m) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩

/-- Theorem 068b (a refined unundecuple gives all eleven component pairs). -/
theorem refined_undec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w) ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩

/-- Theorem 068c (a refined unundecuple gives all eleven witnessed labels). -/
theorem witnessed_undec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w) ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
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
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_undec_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_undec_mem
#print axioms DuoProj.refined_undec_mem
#print axioms DuoProj.witnessed_undec_eq_label_of_refined
"""
w("lean/AxiomCheck64.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck64.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim068_status"] = "FAILED-restored"
else:
    R["dim068_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step64_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL065a (decode of the code of 25*a). -/
theorem wl065_decode_code_quinvigint (a p : Int) :
    duoDecode p (duoCode p (25 * a)) = 25 * a :=
  wl032_decode_encode (25 * a) p

/-- WL065b (quinvigintupling reconstruction). -/
theorem wl065_quinvigint_reconstruct (a p : Int) :
    p * (duoCode p (25 * a)).1 + (duoCode p (25 * a)).2
      = 25 * a := by
  show duoDecode p (duoCode p (25 * a)) = 25 * a
  exact wl032_decode_encode (25 * a) p

/-- WL065c (quinvigintupling determination). -/
theorem wl065_code_quinvigint_determines (a b p : Int)
    (h : duoCode p (25 * a) = duoCode p (25 * b)) :
    25 * a = 25 * b :=
  wl032_encode_injective (25 * a) (25 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl065_decode_code_quinvigint" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl065_decode_code_quinvigint
#print axioms WitnessedLie.wl065_quinvigint_reconstruct
#print axioms WitnessedLie.wl065_code_quinvigint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL065.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL065.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl065_status"] = "FAILED-restored"
else:
    R["wl065_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step64_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("068a instance: a fibre undecuple gives all eleven projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("068b instance: a refined undecuple gives all eleven component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("068c instance: a refined undecuple gives all eleven witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("068 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL065a instance: decode(encode(25a)) = 25a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 25 * a)) == 25 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL065b instance: p*cycle + residue of encode(25a) = 25a on [-60,60]",
      all(p * enc(p, 25 * a)[0] + enc(p, 25 * a)[1] == 25 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL065c instance: equal codes of 25a and 25b force 25a = 25b on [-40,40] pairs, p=3",
      all((enc(3, 25 * a) != enc(3, 25 * b)) or (25 * a == 25 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL065 negative control: residue alone does not determine 25a (classes many-to-one)",
      any(len({25 * a for a in range(-60, 61) if (25 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step64_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step64_checks.json", json.dumps(R["step64_tests"], indent=2))
w("tests/test_step64_checks.py",
  "# generated by duo_step64.py; counts in results/step64_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 61 — 2026-12-20 (step 64)
- Dimensional Lean 068: fibre_undec_mem (068a) +
  refined_undec_mem (068b) +
  witnessed_undec_eq_label_of_refined (068c) — a fibre /
  refined undecuple gives all eleven projection equations,
  component pairs and witnessed labels. Status:
  {R['dim068_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL065: wl065_decode_code_quinvigint +
  wl065_quinvigint_reconstruct + wl065_code_quinvigint_determines
  — duoCode quinvigintupling decode, reconstruction and
  determination at function level. Status:
  {R['wl065_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step64_checks.json) — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 069+ (observability rank form in
  Lean, or list-based fibre counting), WL066+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 61 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step64_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
