#!/usr/bin/env python3
"""DUO Lab step 41 (2026-12-20): dim Lean 045 refined
co-membership characterizations (co-members of one refined
fibre have equal witnessed projections; equal labels give
equal witnessed projections; distinct witnessed projections
give distinct label pairs); WL042 duoCode arithmetic
(doubling decode, doubling reconstruction, doubling
determination). Idempotent; files restored on compile
failure. Core Lean 4.35.0, no sorry/admit."""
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
/-- Theorem 045a (co-members share witnessed projection):
two states in the same refined fibre have equal witnessed
projections. -/
theorem refined_pair_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx.1, hz.1, hx.2, hz.2]

/-- Theorem 045b (equal labels give witnessed equality):
states whose witnessed projections equal the same label
pair have equal witnessed projections. -/
theorem witnessed_eq_of_label_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x z : α}
    (hx : Witnessed P W x = (y, w₀))
    (hz : Witnessed P W z = (y, w₀)) :
    Witnessed P W x = Witnessed P W z :=
  hx.trans hz.symm

/-- Theorem 045c (distinct witnessed, distinct labels):
states with distinct witnessed projections have distinct
label pairs (P x, W x) and (P z, W z). -/
theorem label_pair_ne_of_witnessed_ne {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {x z : α} (h : Witnessed P W x ≠ Witnessed P W z) :
    (P x, W x) ≠ (P z, W z) :=
  h
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refined_pair_witnessed_eq" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refined_pair_witnessed_eq
#print axioms DuoProj.witnessed_eq_of_label_eq
#print axioms DuoProj.label_pair_ne_of_witnessed_ne
"""
w("lean/AxiomCheck41.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck41.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim045_status"] = "FAILED-restored"
else:
    R["dim045_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step41_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL042a (decode of the code of 2*a): the signed DUO
code of a doubled integer decodes back exactly. -/
theorem wl042_decode_code_double (a p : Int) :
    duoDecode p (duoCode p (2 * a)) = 2 * a :=
  wl032_decode_encode (2 * a) p

/-- WL042b (doubling reconstruction): the cycle component
times p plus the residue component of the code of 2*a is
exactly 2*a. -/
theorem wl042_double_reconstruct (a p : Int) :
    p * (duoCode p (2 * a)).1 + (duoCode p (2 * a)).2
      = 2 * a := by
  show duoDecode p (duoCode p (2 * a)) = 2 * a
  exact wl032_decode_encode (2 * a) p

/-- WL042c (doubling determination): equal codes of 2*a
and 2*b force 2*a = 2*b (via WL032c). -/
theorem wl042_code_double_determines (a b p : Int)
    (h : duoCode p (2 * a) = duoCode p (2 * b)) :
    2 * a = 2 * b :=
  wl032_encode_injective (2 * a) (2 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl042_decode_code_double" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl042_decode_code_double
#print axioms WitnessedLie.wl042_double_reconstruct
#print axioms WitnessedLie.wl042_code_double_determines
"""
w("lean/WitnessedLie/AxiomCheckWL042.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL042.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl042_status"] = "FAILED-restored"
else:
    R["wl042_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step41_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
def Wit(s): return (P(s), W(s))
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("045a instance: co-members of one refined fibre have equal witnessed projections on the cube",
      all(Wit(x) == Wit(z) for v in fib.values() for x in v for z in v))
check("045b instance: states sharing a label pair have equal witnessed projections on the cube",
      all((Wit(x) != k or Wit(z) != k or Wit(x) == Wit(z)) for k in fib for x in states for z in states))
check("045c instance: distinct witnessed projections give distinct label pairs on the cube",
      all(Wit(x) == Wit(z) or (P(x), W(x)) != (P(z), W(z)) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL042a instance: decode(encode(2a)) = 2a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 2 * a)) == 2 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL042b instance: p*cycle + residue of encode(2a) = 2a on [-60,60]",
      all(p * enc(p, 2 * a)[0] + enc(p, 2 * a)[1] == 2 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL042c instance: equal codes of 2a and 2b force 2a = 2b on [-40,40] pairs, p=3",
      all((enc(3, 2 * a) != enc(3, 2 * b)) or (2 * a == 2 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL042 negative control: residue alone does not determine 2a (classes many-to-one)",
      any(len({2 * a for a in range(-60, 61) if (2 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step41_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step41_checks.json", json.dumps(R["step41_tests"], indent=2))
w("tests/test_step41_checks.py",
  "# generated by duo_step41.py; counts in results/step41_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 38 \u2014 2026-12-20 (step 41)
- Dimensional Lean 045: refined_pair_witnessed_eq (045a) +
  witnessed_eq_of_label_eq (045b) +
  label_pair_ne_of_witnessed_ne (045c) \u2014 co-members of
  one refined fibre share a witnessed projection, equal
  labels give witnessed equality, and distinct witnessed
  projections give distinct label pairs. Status:
  {R['dim045_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL042: wl042_decode_code_double +
  wl042_double_reconstruct + wl042_code_double_determines
  \u2014 duoCode doubling decode, doubling reconstruction
  and doubling determination at function level. Status:
  {R['wl042_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step41_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 046+ (observability rank form in
  Lean, or list-based fibre counting), WL043+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 38 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step41_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
