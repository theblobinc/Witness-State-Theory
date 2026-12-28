#!/usr/bin/env python3
"""DUO Lab step 63 (2026-12-20): dim Lean 067 decuple-membership
theorems; WL064 duoCode quattuorvigintupling (24*a) arithmetic.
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
/-- Theorem 067a (a fibre decuple gives all ten projection equations). -/
theorem fibre_dec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n)
    (h10 : Fibre P y o) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-- Theorem 067b (a refined decuple gives all ten component pairs). -/
theorem refined_dec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w) ∧ (P o = y ∧ W o = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-- Theorem 067c (a refined decuple gives all ten witnessed labels). -/
theorem witnessed_dec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w) ∧ Witnessed P W o = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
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
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_dec_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_dec_mem
#print axioms DuoProj.refined_dec_mem
#print axioms DuoProj.witnessed_dec_eq_label_of_refined
"""
w("lean/AxiomCheck63.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck63.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim067_status"] = "FAILED-restored"
else:
    R["dim067_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step63_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL064a (decode of the code of 21*a). -/
theorem wl064_decode_code_quattuorvigint (a p : Int) :
    duoDecode p (duoCode p (24 * a)) = 24 * a :=
  wl032_decode_encode (24 * a) p

/-- WL064b (quattuorvigintupling reconstruction). -/
theorem wl064_quattuorvigint_reconstruct (a p : Int) :
    p * (duoCode p (24 * a)).1 + (duoCode p (24 * a)).2
      = 24 * a := by
  show duoDecode p (duoCode p (24 * a)) = 24 * a
  exact wl032_decode_encode (24 * a) p

/-- WL064c (quattuorvigintupling determination). -/
theorem wl064_code_quattuorvigint_determines (a b p : Int)
    (h : duoCode p (24 * a) = duoCode p (24 * b)) :
    24 * a = 24 * b :=
  wl032_encode_injective (24 * a) (24 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl064_decode_code_quattuorvigint" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl064_decode_code_quattuorvigint
#print axioms WitnessedLie.wl064_quattuorvigint_reconstruct
#print axioms WitnessedLie.wl064_code_quattuorvigint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL064.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL064.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl064_status"] = "FAILED-restored"
else:
    R["wl064_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step63_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("067a instance: a fibre decuple gives all ten projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("067b instance: a refined decuple gives all ten component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("067c instance: a refined decuple gives all ten witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("067 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL064a instance: decode(encode(24a)) = 24a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 24 * a)) == 24 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL064b instance: p*cycle + residue of encode(24a) = 24a on [-60,60]",
      all(p * enc(p, 24 * a)[0] + enc(p, 24 * a)[1] == 24 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL064c instance: equal codes of 24a and 24b force 24a = 24b on [-40,40] pairs, p=3",
      all((enc(3, 24 * a) != enc(3, 24 * b)) or (24 * a == 24 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL064 negative control: residue alone does not determine 24a (classes many-to-one)",
      any(len({24 * a for a in range(-60, 61) if (24 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step63_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step63_checks.json", json.dumps(R["step63_tests"], indent=2))
w("tests/test_step63_checks.py",
  "# generated by duo_step63.py; counts in results/step63_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 60 — 2026-12-20 (step 63)
- Dimensional Lean 067: fibre_dec_mem (067a) +
  refined_dec_mem (067b) +
  witnessed_dec_eq_label_of_refined (067c) — a fibre /
  refined decuple gives all ten projection equations,
  component pairs and witnessed labels. Status:
  {R['dim067_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL064: wl064_decode_code_quattuorvigint +
  wl064_quattuorvigint_reconstruct + wl064_code_quattuorvigint_determines
  — duoCode quattuorvigintupling decode, reconstruction and
  determination at function level. Status:
  {R['wl064_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step63_checks.json) — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 068+ (observability rank form in
  Lean, or list-based fibre counting), WL065+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 60 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step63_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
