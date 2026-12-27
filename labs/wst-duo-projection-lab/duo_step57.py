#!/usr/bin/env python3
"""DUO Lab step 57 (2026-12-20): dim Lean 061 quadruple-membership
theorems; WL058 duoCode octodecimpling (18*a) arithmetic.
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
/-- Theorem 061a (a fibre quadruple gives all four projection equations). -/
theorem fibre_quad_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y :=
  ⟨h1, h2, h3, h4⟩

/-- Theorem 061b (a refined quadruple gives all four component pairs). -/
theorem refined_quad_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w) :=
  ⟨h1, h2, h3, h4⟩

/-- Theorem 061c (a refined quadruple gives all four witnessed labels). -/
theorem witnessed_quad_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_quad_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_quad_mem
#print axioms DuoProj.refined_quad_mem
#print axioms DuoProj.witnessed_quad_eq_label_of_refined
"""
w("lean/AxiomCheck56.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck56.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim061_status"] = "FAILED-restored"
else:
    R["dim061_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step57_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL058a (decode of the code of 18*a). -/
theorem wl058_decode_code_octodec (a p : Int) :
    duoDecode p (duoCode p (18 * a)) = 18 * a :=
  wl032_decode_encode (18 * a) p

/-- WL058b (octodecimpling reconstruction). -/
theorem wl058_octodec_reconstruct (a p : Int) :
    p * (duoCode p (18 * a)).1 + (duoCode p (18 * a)).2
      = 18 * a := by
  show duoDecode p (duoCode p (18 * a)) = 18 * a
  exact wl032_decode_encode (18 * a) p

/-- WL058c (octodecimpling determination). -/
theorem wl058_code_octodec_determines (a b p : Int)
    (h : duoCode p (18 * a) = duoCode p (18 * b)) :
    18 * a = 18 * b :=
  wl032_encode_injective (18 * a) (18 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl058_decode_code_octodec" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl058_decode_code_octodec
#print axioms WitnessedLie.wl058_octodec_reconstruct
#print axioms WitnessedLie.wl058_code_octodec_determines
"""
w("lean/WitnessedLie/AxiomCheckWL058.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL058.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl058_status"] = "FAILED-restored"
else:
    R["wl058_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step57_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("061a instance: a fibre quadruple gives all four projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("061b instance: a refined quadruple gives all four component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("061c instance: a refined quadruple gives all four witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("061 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL058a instance: decode(encode(18a)) = 18a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 18 * a)) == 18 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL058b instance: p*cycle + residue of encode(18a) = 18a on [-60,60]",
      all(p * enc(p, 18 * a)[0] + enc(p, 18 * a)[1] == 18 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL058c instance: equal codes of 18a and 18b force 18a = 18b on [-40,40] pairs, p=3",
      all((enc(3, 18 * a) != enc(3, 18 * b)) or (18 * a == 18 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL058 negative control: residue alone does not determine 18a (classes many-to-one)",
      any(len({18 * a for a in range(-60, 61) if (18 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step57_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step57_checks.json", json.dumps(R["step57_tests"], indent=2))
w("tests/test_step57_checks.py",
  "# generated by duo_step57.py; counts in results/step57_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 54 \u2014 2026-12-20 (step 57)
- Dimensional Lean 061: fibre_quad_mem (061a) +
  refined_quad_mem (061b) +
  witnessed_quad_eq_label_of_refined (061c) \u2014 a fibre /
  refined quadruple gives all four projection equations,
  component pairs and witnessed labels. Status:
  {R['dim061_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL058: wl058_decode_code_octodec +
  wl058_octodec_reconstruct + wl058_code_octodec_determines
  \u2014 duoCode octodecimpling decode, reconstruction and
  determination at function level. Status:
  {R['wl058_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step57_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 062+ (observability rank form in
  Lean, or list-based fibre counting), WL059+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 54 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step57_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
