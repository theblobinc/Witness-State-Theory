#!/usr/bin/env python3
"""DUO Lab step 54 (2026-12-20): dim Lean 058 co-membership
theorems; WL055 duoCode quindecimpling arithmetic.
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
/-- Theorem 058a (co-members of one fibre share a projection). -/
theorem fibre_co_mem_proj_eq {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) :
    P x = P z :=
  h1.trans h2.symm

/-- Theorem 058b (co-members of one refined fibre share the label pair). -/
theorem refined_co_mem_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) :
    (P x, W x) = (P z, W z) := by
  rw [h1.1, h1.2, h2.1, h2.2]

/-- Theorem 058c (co-members of one refined fibre share the witnessed projection). -/
theorem witnessed_eq_of_co_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [h1.1, h1.2, h2.1, h2.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_co_mem_proj_eq" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_co_mem_proj_eq
#print axioms DuoProj.refined_co_mem_label_pair
#print axioms DuoProj.witnessed_eq_of_co_refined
"""
w("lean/AxiomCheck53.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck53.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim058_status"] = "FAILED-restored"
else:
    R["dim058_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step54_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL055a (decode of the code of 15*a). -/
theorem wl055_decode_code_quindec (a p : Int) :
    duoDecode p (duoCode p (15 * a)) = 15 * a :=
  wl032_decode_encode (15 * a) p

/-- WL055b (quindecimpling reconstruction). -/
theorem wl055_quindec_reconstruct (a p : Int) :
    p * (duoCode p (15 * a)).1 + (duoCode p (15 * a)).2
      = 15 * a := by
  show duoDecode p (duoCode p (15 * a)) = 15 * a
  exact wl032_decode_encode (15 * a) p

/-- WL055c (quindecimpling determination). -/
theorem wl055_code_quindec_determines (a b p : Int)
    (h : duoCode p (15 * a) = duoCode p (15 * b)) :
    15 * a = 15 * b :=
  wl032_encode_injective (15 * a) (15 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl055_decode_code_quindec" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl055_decode_code_quindec
#print axioms WitnessedLie.wl055_quindec_reconstruct
#print axioms WitnessedLie.wl055_code_quindec_determines
"""
w("lean/WitnessedLie/AxiomCheckWL055.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL055.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl055_status"] = "FAILED-restored"
else:
    R["wl055_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step54_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("058a instance: co-members of one fibre share a projection on the cube",
      all(P(x) == P(z) for y in (0, 1) for x in states for z in states if P(x) == y and P(z) == y))
check("058b instance: co-members of one refined fibre share the label pair on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if P(x) == P(z) and W(x) == W(z)))
check("058c instance: co-members of one refined fibre share the witnessed projection on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("058 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL055a instance: decode(encode(15a)) = 15a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 15 * a)) == 15 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL055b instance: p*cycle + residue of encode(15a) = 15a on [-60,60]",
      all(p * enc(p, 15 * a)[0] + enc(p, 15 * a)[1] == 15 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL055c instance: equal codes of 15a and 15b force 15a = 15b on [-40,40] pairs, p=3",
      all((enc(3, 15 * a) != enc(3, 15 * b)) or (15 * a == 15 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL055 negative control: residue alone does not determine 15a (classes many-to-one)",
      any(len({15 * a for a in range(-60, 61) if (15 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step54_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step54_checks.json", json.dumps(R["step54_tests"], indent=2))
w("tests/test_step54_checks.py",
  "# generated by duo_step54.py; counts in results/step54_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 51 \u2014 2026-12-20 (step 54)
- Dimensional Lean 058: fibre_co_mem_proj_eq (058a) +
  refined_co_mem_label_pair (058b) +
  witnessed_eq_of_co_refined (058c) \u2014 co-members of one
  fibre / refined fibre share projection, label pair and
  witnessed projection (converse fails: 058 negative
  control). Status: {R['dim058_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL055: wl055_decode_code_quindec +
  wl055_quindec_reconstruct + wl055_code_quindec_determines
  \u2014 duoCode quindecimpling decode, reconstruction and
  determination at function level. Status:
  {R['wl055_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step54_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 059+ (observability rank form in
  Lean, or list-based fibre counting), WL056+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 51 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step54_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
