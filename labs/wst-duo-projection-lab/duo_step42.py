#!/usr/bin/env python3
"""DUO Lab step 42 (2026-12-20): dim Lean 046 fibre
co-membership component equalities (plain fibre pair
projection equality; refined pair projection equality;
refined pair witness equality); WL043 duoCode tripling
arithmetic (tripling decode, tripling reconstruction,
tripling determination). Idempotent; files restored on
compile failure. Core Lean 4.35.0, no sorry/admit."""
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
/-- Theorem 046a (plain fibre pair projection equality):
two states in the same plain fibre have equal projections. -/
theorem fibre_pair_proj_eq {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (hz : Fibre P y z) :
    P x = P z := by
  show P x = P z
  rw [hx, hz]

/-- Theorem 046b (refined pair projection equality):
two states in the same refined fibre have equal
projections. -/
theorem refined_pair_proj_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    P x = P z := by
  show P x = P z
  rw [hx.1, hz.1]

/-- Theorem 046c (refined pair witness equality):
two states in the same refined fibre have equal
witnesses. -/
theorem refined_pair_wit_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    W x = W z := by
  show W x = W z
  rw [hx.2, hz.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_pair_proj_eq" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_pair_proj_eq
#print axioms DuoProj.refined_pair_proj_eq
#print axioms DuoProj.refined_pair_wit_eq
"""
w("lean/AxiomCheck42.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck42.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim046_status"] = "FAILED-restored"
else:
    R["dim046_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step42_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL043a (decode of the code of 3*a): the signed DUO
code of a tripled integer decodes back exactly. -/
theorem wl043_decode_code_triple (a p : Int) :
    duoDecode p (duoCode p (3 * a)) = 3 * a :=
  wl032_decode_encode (3 * a) p

/-- WL043b (tripling reconstruction): the cycle component
times p plus the residue component of the code of 3*a is
exactly 3*a. -/
theorem wl043_triple_reconstruct (a p : Int) :
    p * (duoCode p (3 * a)).1 + (duoCode p (3 * a)).2
      = 3 * a := by
  show duoDecode p (duoCode p (3 * a)) = 3 * a
  exact wl032_decode_encode (3 * a) p

/-- WL043c (tripling determination): equal codes of 3*a
and 3*b force 3*a = 3*b (via WL032c). -/
theorem wl043_code_triple_determines (a b p : Int)
    (h : duoCode p (3 * a) = duoCode p (3 * b)) :
    3 * a = 3 * b :=
  wl032_encode_injective (3 * a) (3 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl043_decode_code_triple" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl043_decode_code_triple
#print axioms WitnessedLie.wl043_triple_reconstruct
#print axioms WitnessedLie.wl043_code_triple_determines
"""
w("lean/WitnessedLie/AxiomCheckWL043.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL043.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl043_status"] = "FAILED-restored"
else:
    R["wl043_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step42_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s in states: fib.setdefault(P(s), set()).add(s)
check("046a instance: co-members of one plain fibre have equal projections on the cube",
      all(P(x) == P(z) for v in fib.values() for x in v for z in v))
rfib = {}
for s in states: rfib.setdefault((P(s), W(s)), set()).add(s)
check("046b instance: co-members of one refined fibre have equal projections on the cube",
      all(P(x) == P(z) for v in rfib.values() for x in v for z in v))
check("046c instance: co-members of one refined fibre have equal witnesses on the cube",
      all(W(x) == W(z) for v in rfib.values() for x in v for z in v))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL043a instance: decode(encode(3a)) = 3a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 3 * a)) == 3 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL043b instance: p*cycle + residue of encode(3a) = 3a on [-60,60]",
      all(p * enc(p, 3 * a)[0] + enc(p, 3 * a)[1] == 3 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL043c instance: equal codes of 3a and 3b force 3a = 3b on [-40,40] pairs, p=3",
      all((enc(3, 3 * a) != enc(3, 3 * b)) or (3 * a == 3 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL043 negative control: residue alone does not determine 3a (classes many-to-one)",
      any(len({3 * a for a in range(-60, 61) if (3 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step42_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step42_checks.json", json.dumps(R["step42_tests"], indent=2))
w("tests/test_step42_checks.py",
  "# generated by duo_step42.py; counts in results/step42_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 39 \u2014 2026-12-20 (step 42)
- Dimensional Lean 046: fibre_pair_proj_eq (046a) +
  refined_pair_proj_eq (046b) + refined_pair_wit_eq
  (046c) \u2014 plain and refined fibre co-members share
  projections, and refined co-members share witnesses.
  Status: {R['dim046_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL043: wl043_decode_code_triple +
  wl043_triple_reconstruct + wl043_code_triple_determines
  \u2014 duoCode tripling decode, tripling reconstruction
  and tripling determination at function level. Status:
  {R['wl043_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step42_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 047+ (observability rank form in
  Lean, or list-based fibre counting), WL044+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 39 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step42_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
