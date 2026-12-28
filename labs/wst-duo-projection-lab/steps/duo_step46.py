#!/usr/bin/env python3
"""DUO Lab step 46 (2026-12-20): dim Lean 050 equality
congruence for fibres/witnessed/refined; WL047
duoCode septupling arithmetic. Idempotent; files
restored on compile failure. Core Lean 4.35.0,
no sorry/admit."""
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
/-- Theorem 050a (plain fibre equality from state equality). -/
theorem fibre_pair_of_eq {α : Type u} {β : Type v}
    (P : α → β) {x y : α} (h : x = y) :
    P x = P y :=
  congrArg P h

/-- Theorem 050b (witnessed equality from state equality). -/
theorem witnessed_pair_of_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x y : α} (h : x = y) :
    Witnessed P W x = Witnessed P W y := by
  subst h; rfl

/-- Theorem 050c (refined co-membership from state equality). -/
theorem refined_of_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x y : α} (h : x = y) :
    RefinedFibre P W (P x) (W x) y := by
  subst h; exact ⟨rfl, rfl⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_pair_of_eq" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_pair_of_eq
#print axioms DuoProj.witnessed_pair_of_eq
#print axioms DuoProj.refined_of_eq
"""
w("lean/AxiomCheck46.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck46.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim050_status"] = "FAILED-restored"
else:
    R["dim050_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step46_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL047a (decode of the code of 7*a). -/
theorem wl047_decode_code_sept (a p : Int) :
    duoDecode p (duoCode p (7 * a)) = 7 * a :=
  wl032_decode_encode (7 * a) p

/-- WL047b (septupling reconstruction). -/
theorem wl047_sept_reconstruct (a p : Int) :
    p * (duoCode p (7 * a)).1 + (duoCode p (7 * a)).2
      = 7 * a := by
  show duoDecode p (duoCode p (7 * a)) = 7 * a
  exact wl032_decode_encode (7 * a) p

/-- WL047c (septupling determination). -/
theorem wl047_code_sept_determines (a b p : Int)
    (h : duoCode p (7 * a) = duoCode p (7 * b)) :
    7 * a = 7 * b :=
  wl032_encode_injective (7 * a) (7 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl047_decode_code_sept" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl047_decode_code_sept
#print axioms WitnessedLie.wl047_sept_reconstruct
#print axioms WitnessedLie.wl047_code_sept_determines
"""
w("lean/WitnessedLie/AxiomCheckWL047.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL047.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl047_status"] = "FAILED-restored"
else:
    R["wl047_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step46_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("050a instance: equal states have equal projections on the cube",
      all(P(x) == P(y) for x in states for y in states if x == y))
check("050b instance: equal states have equal witnessed projections on the cube",
      all((P(x), W(x)) == (P(y), W(y)) for x in states for y in states if x == y))
check("050c instance: equal states are refined co-members on the cube",
      all((P(x), W(x)) == (P(y), W(y)) for x in states for y in states if x == y))
check("050 negative control: distinct states can share a projection (converse fails)",
      any(x != y and P(x) == P(y) for x in states for y in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL047a instance: decode(encode(7a)) = 7a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 7 * a)) == 7 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL047b instance: p*cycle + residue of encode(7a) = 7a on [-60,60]",
      all(p * enc(p, 7 * a)[0] + enc(p, 7 * a)[1] == 7 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL047c instance: equal codes of 7a and 7b force 7a = 7b on [-40,40] pairs, p=3",
      all((enc(3, 7 * a) != enc(3, 7 * b)) or (7 * a == 7 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL047 negative control: residue alone does not determine 7a (classes many-to-one)",
      any(len({7 * a for a in range(-60, 61) if (7 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step46_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step46_checks.json", json.dumps(R["step46_tests"], indent=2))
w("tests/test_step46_checks.py",
  "# generated by duo_step45.py; counts in results/step46_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 43 \u2014 2026-12-20 (step 46)
- Dimensional Lean 050: fibre_pair_of_eq (050a) +
  witnessed_pair_of_eq (050b) + refined_of_eq
  (050c) \u2014 state equality implies projection,
  witnessed and refined co-membership equalities
  (congruence); the converse fails (050 negative
  control). Status: {R['dim050_status']}; compile
  rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL047: wl047_decode_code_sept +
  wl047_sept_reconstruct + wl047_code_sept_determines
  \u2014 duoCode septupling decode, reconstruction and
  determination at function level. Status:
  {R['wl047_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step46_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 051+ (observability rank form in
  Lean, or list-based fibre counting), WL048+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 43 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step46_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
