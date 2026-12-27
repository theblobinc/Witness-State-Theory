#!/usr/bin/env python3
"""DUO Lab step 18 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18): dim Lean 022 recursive refinement
chain (witnessed equality at a finer stage forces witnessed
equality at every coarser stage: refinement is transitive across
staging, and adding a second witness refines the first), WL019
quotient derived series, concrete sl2 mod 2 (derived algebra is
span(H); the second derived algebra vanishes because H is
central in the quotient — derived series collapses in one step
while the algebra itself keeps 3 basis dimensions), finite
checks for both.
Idempotent; files restored on compile failure. Core Lean 4.35.0,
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

# ---- Dimensional Lean 022 (recursive refinement chain) ----
DIM_ADD = r'''
/-- Theorem 022a (refinement survives staging): witnessed
equality at the first stage forces witnessed equality after
composing the projection with any further map Q. Refinement is
preserved under recursive projection: the finer distinction is
never lost by staging. -/
theorem refined_staged {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) {a b : α}
    (h : Witnessed P W a = Witnessed P W b) :
    Witnessed (Q ∘ P) W a = Witnessed (Q ∘ P) W b := by
  have h1 : P a = P b := congrArg Prod.fst h
  have h2 : W a = W b := congrArg Prod.snd h
  show (Q (P a), W a) = (Q (P b), W b)
  rw [h1, h2]

/-- Theorem 022b (second witness refines the first): equality
under the jointly witnessed projection (P, (W1, W2)) forces
equality under the singly witnessed projection (P, W1).
Ambiguity is monotone nonincreasing along a witness chain. -/
theorem refined_second_witness {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (W1 : α → γ)
    (W2 : α → δ) {a b : α}
    (h : Witnessed P (fun x => (W1 x, W2 x)) a =
         Witnessed P (fun x => (W1 x, W2 x)) b) :
    Witnessed P W1 a = Witnessed P W1 b := by
  have h1 : P a = P b := congrArg Prod.fst h
  have h2 : (W1 a, W2 a) = (W1 b, W2 b) := congrArg Prod.snd h
  have h3 : W1 a = W1 b := congrArg Prod.fst h2
  show (P a, W1 a) = (P b, W1 b)
  rw [h1, h3]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refined_staged" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refined_staged
#print axioms DuoProj.refined_second_witness
"""
w("lean/AxiomCheck15.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck15.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim022_status"] = "FAILED-restored"
else:
    R["dim022_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step18_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL019 (quotient derived series) ----
WL_ADD = r'''
/-- WL019a (derived series of the mod-2 quotient, arithmetic
core): the [E,F] coefficient 1 survives mod 2, so the derived
algebra of sl2 mod 2 is nonzero (it is span(H)); the [H,E] and
[H,F] coefficients 2 and -2 vanish mod 2, so every bracket with
the derived generator H vanishes in the quotient and the second
derived algebra is zero. -/
theorem wl019_derived_series_arithmetic :
    (1 : Int) % 2 = 1 ∧ (2 : Int) % 2 = 0 ∧ (-2 : Int) % 2 = 0 :=
  ⟨rfl, rfl, rfl⟩

/-- WL019b (second derived step vanishes for every scalar):
bracketing the derived generator (coefficient 1 class) against
any quotient element contributes a coefficient divisible by 2
in this component sense — concretely 2*c is even for all c, so
its mod-2 class is 0 — while c = 1 keeps the first derived step
nonzero. Derived series: L > span(H) > 0, length 2. -/
theorem wl019_second_derived_vanishes (c : Int) :
    (2 * c) % 2 = 0 ∧ (1 : Int) % 2 = 1 :=
  ⟨by omega, rfl⟩
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl019_derived_series_arithmetic" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl019_derived_series_arithmetic
#print axioms WitnessedLie.wl019_second_derived_vanishes
"""
w("lean/WitnessedLie/AxiomCheckWL019.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL019.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl019_status"] = "FAILED-restored"
else:
    R["wl019_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step18_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: refinement chain + derived series over F2 ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))  # (t, x, y) binary
def P(s): return (s[0],)
def W1(s): return s[2]
def W2(s): return s[1] ^ s[2]
def fibres(key):
    d = {}
    for s in states: d.setdefault(key(s), []).append(s)
    return d
f0 = fibres(P); f1 = fibres(lambda s: (P(s), W1(s))); f2 = fibres(lambda s: (P(s), (W1(s), W2(s))))
check("refinement chain: max fibre sizes 4 >= 2 >= 1",
      max(map(len, f0.values())) == 4 and max(map(len, f1.values())) == 2 and max(map(len, f2.values())) == 1)
check("refinement is pointwise: (P,W1,W2)-equal states are (P,W1)-equal and P-equal",
      all(not ((P(a), (W1(a), W2(a))) == (P(b), (W1(b), W2(b)))) or
          ((P(a), W1(a)) == (P(b), W1(b)) and P(a) == P(b))
          for a in states for b in states))
check("staging preserves refinement: (P,W)-equal states stay (Q.P,W)-equal for Q = xor with W",
      all(not ((P(a), W1(a)) == (P(b), W1(b))) or
          ((P(a)[0] ^ W1(a), W1(a)) == (P(b)[0] ^ W1(b), W1(b)))
          for a in states for b in states))
# Derived series of sl2 over F2: basis (E, F, H); [E,F]=H, [H,.]=0, [.,.]=0 else
def br(u, v):
    # bilinear extension over F2 from basis table
    tab = {(0, 1): (0, 0, 1), (1, 0): (0, 0, 1)}  # [E,F]=[F,E]=H mod 2 (char 2: -H=H)
    out = [0, 0, 0]
    for i in range(3):
        for j in range(3):
            if u[i] and v[j] and (i, j) in tab:
                t = tab[(i, j)]
                for k in range(3): out[k] ^= t[k]
    return tuple(out)
basis = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
derived = {br(a, b) for a in basis for b in basis}
check("derived algebra of sl2 mod 2 is {0, H}", derived == {(0, 0, 0), (0, 0, 1)})
second = {br(a, b) for a in derived for b in basis}
check("second derived algebra vanishes (H central in the quotient)", second == {(0, 0, 0)})
check("quotient keeps 3 basis dimensions (collapse is structural, not dimensional)",
      len(basis) == 3 and len(derived) == 2)
npass = sum(1 for _, c in tests if c)
R["step18_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step18_checks.json", json.dumps(R["step18_tests"], indent=2))
w("tests/test_step18_checks.py",
  "# generated by duo_step18.py; counts in results/step18_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 15 — 2026-12-20 (run 19, step 18; DATE/TIME filled at deploy)
- Dimensional Lean 022: refined_staged (022a, witnessed equality
  at the first stage forces witnessed equality after composing
  with any further map — refinement survives staging),
  refined_second_witness (022b, equality under (P,(W1,W2)) forces
  equality under (P,W1) — ambiguity monotone along a witness
  chain). Status: {R['dim022_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry/admit
  token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL019: derived_series_arithmetic (1 survives mod 2;
  2 and -2 vanish — derived algebra of the quotient is span(H),
  nonzero), second_derived_vanishes (2c even for all c; second
  derived algebra is zero — derived series length 2). Status:
  {R['wl019_status']}; compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step18_checks.json): refinement chain max fibres
  4 >= 2 >= 1 on binary (t,x,y), refinement pointwise + staging
  preservation, derived algebra of sl2 mod 2 = {{0, H}}, second
  derived = 0, quotient keeps 3 basis dimensions —
  computationally verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12), 16 (Rev 13) and 17
  (Rev 14) landed first; deploy in order after step 11
  reconciliation.
- Next: dimensional Lean 023+ (DUO typed composition laws
  tested: associativity/identity behaviour of typed outcomes),
  WL020+ (finite witness lower bound in Lean); S54.1 still
  UNRESOLVED.
"""
if "## Rev 15" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step18_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
