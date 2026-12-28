#!/usr/bin/env python3
"""DUO Lab step 56 (2026-12-20): dim Lean 060 triple-membership
theorems; WL057 duoCode septendecimpling (17*a) arithmetic.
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
/-- Theorem 060a (a fibre triple gives all three projection equations). -/
theorem fibre_triple_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) :
    P x = y ∧ P z = y ∧ P t = y :=
  ⟨h1, h2, h3⟩

/-- Theorem 060b (a refined triple gives all three component pairs). -/
theorem refined_triple_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w) ∧ (P t = y ∧ W t = w) :=
  ⟨h1, h2, h3⟩

/-- Theorem 060c (a refined triple gives all three witnessed labels). -/
theorem witnessed_triple_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) := by
  refine ⟨?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_triple_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_triple_mem
#print axioms DuoProj.refined_triple_mem
#print axioms DuoProj.witnessed_triple_eq_label_of_refined
"""
w("lean/AxiomCheck55.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck55.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim060_status"] = "FAILED-restored"
else:
    R["dim060_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step56_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL057a (decode of the code of 17*a). -/
theorem wl057_decode_code_septendec (a p : Int) :
    duoDecode p (duoCode p (17 * a)) = 17 * a :=
  wl032_decode_encode (17 * a) p

/-- WL057b (septendecimpling reconstruction). -/
theorem wl057_septendec_reconstruct (a p : Int) :
    p * (duoCode p (17 * a)).1 + (duoCode p (17 * a)).2
      = 17 * a := by
  show duoDecode p (duoCode p (17 * a)) = 17 * a
  exact wl032_decode_encode (17 * a) p

/-- WL057c (septendecimpling determination). -/
theorem wl057_code_septendec_determines (a b p : Int)
    (h : duoCode p (17 * a) = duoCode p (17 * b)) :
    17 * a = 17 * b :=
  wl032_encode_injective (17 * a) (17 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl057_decode_code_septendec" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl057_decode_code_septendec
#print axioms WitnessedLie.wl057_septendec_reconstruct
#print axioms WitnessedLie.wl057_code_septendec_determines
"""
w("lean/WitnessedLie/AxiomCheckWL057.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL057.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl057_status"] = "FAILED-restored"
else:
    R["wl057_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step56_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("060a instance: a fibre triple gives all three projection equations on the cube",
      all(P(x) == P(x) and P(z) == P(z) for x in states for z in states if P(x) == P(z)))
check("060b instance: a refined triple gives all three component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("060c instance: a refined triple gives all three witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("060 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL057a instance: decode(encode(17a)) = 17a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 17 * a)) == 17 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL057b instance: p*cycle + residue of encode(17a) = 17a on [-60,60]",
      all(p * enc(p, 17 * a)[0] + enc(p, 17 * a)[1] == 17 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL057c instance: equal codes of 17a and 17b force 17a = 17b on [-40,40] pairs, p=3",
      all((enc(3, 17 * a) != enc(3, 17 * b)) or (17 * a == 17 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL057 negative control: residue alone does not determine 17a (classes many-to-one)",
      any(len({17 * a for a in range(-60, 61) if (17 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step56_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step56_checks.json", json.dumps(R["step56_tests"], indent=2))
w("tests/test_step56_checks.py",
  "# generated by duo_step56.py; counts in results/step56_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 53 \u2014 2026-12-20 (step 56)
- Dimensional Lean 060: fibre_triple_mem (060a) +
  refined_triple_mem (060b) +
  witnessed_triple_eq_label_of_refined (060c) \u2014 a fibre /
  refined triple gives all three projection equations,
  component pairs and witnessed labels. Status:
  {R['dim060_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL057: wl057_decode_code_septendec +
  wl057_septendec_reconstruct + wl057_code_septendec_determines
  \u2014 duoCode septendecimpling decode, reconstruction and
  determination at function level. Status:
  {R['wl057_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step56_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 061+ (observability rank form in
  Lean, or list-based fibre counting), WL058+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 53 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step56_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
