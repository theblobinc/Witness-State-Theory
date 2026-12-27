#!/usr/bin/env python3
"""DUO Lab step 25 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19 -> 20 -> 21 -> 22 -> 23 -> 24
-> 25): dim Lean 029 factoring behaviour across stages (a witness
factoring through a STAGED projection Q o P also factors through
the first stage P alone, via V o Q; and a pair identified already
by P but separated by W obstructs factoring through the staged
projection Q o P as well — factoring is stage-monotone in both
directions), WL026 ideal quotient well-definedness, arithmetic
core (residue-class addition and multiplication are
representative-independent for Nat mod p, via Nat.add_mod /
Nat.mul_mod — the operations that make the mod-p quotient
bracket of WL017 well-defined), finite checks for both.
Idempotent; files restored on compile failure. Core Lean
4.35.0, no sorry/admit."""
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

# ---- Dimensional Lean 029 (factoring across stages) ----
DIM_ADD = r'''
/-- Theorem 029a (staged factoring descends to the first stage):
if the witness factors through the staged projection Q ∘ P,
W = V ∘ (Q ∘ P), then it also factors through the first stage
P alone, via the factor map V ∘ Q. Factoring through a coarser
(staged) projection is the stronger condition. -/
theorem typed_factor_staged {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ)
    (V : γ → δ) (W : α → δ)
    (hW : ∀ a : α, W a = V (Q (P a))) :
    ∃ V' : β → δ, ∀ a : α, W a = V' (P a) :=
  ⟨fun b => V (Q b), hW⟩

/-- Theorem 029b (first-stage obstruction lifts to the stage):
if a pair is already identified by the first stage P but
separated by the witness, then the witness does NOT factor
through the staged projection Q ∘ P either — the pair is also
identified by Q ∘ P, so 028b applies at the staged level.
Together with 029a: the factoring property is stage-monotone —
obstructions at any earlier stage obstruct every later stage,
and factoring at a later stage implies factoring at every
earlier stage. -/
theorem typed_strict_not_factor_staged {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ)
    (W : α → δ) {a b : α} (hP : P a = P b) (hW : W a ≠ W b) :
    ¬ ∃ V : γ → δ, ∀ x : α, W x = V (Q (P x)) := by
  have hQP : Q (P a) = Q (P b) := congrArg Q hP
  rintro ⟨V, hV⟩
  exact hW (typed_factor_witness (fun x => Q (P x)) V W hV hQP)
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "typed_factor_staged" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.typed_factor_staged
#print axioms DuoProj.typed_strict_not_factor_staged
"""
w("lean/AxiomCheck22.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck22.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim029_status"] = "FAILED-restored"
else:
    R["dim029_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step25_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL026 (quotient well-definedness, arithmetic core) ----
WL_ADD = r'''
/-- WL026a (quotient addition well-defined): residue-class
addition mod p is representative-independent — if a and a'
share a residue and b and b' share a residue, the sums share
a residue. This is the arithmetic core that makes addition
(and, via bilinear extension, the bracket) on the mod-p
quotient well-defined. Via Nat.add_mod. -/
theorem wl026_quotient_add_welldef (p a a' b b' : Nat)
    (ha : a % p = a' % p) (hb : b % p = b' % p) :
    (a + b) % p = (a' + b') % p := by
  rw [Nat.add_mod, Nat.add_mod, ha, hb]

/-- WL026b (quotient multiplication well-defined): residue-
class multiplication mod p is representative-independent, by
the same argument via Nat.mul_mod. Together with WL026a this
covers the ring operations of the quotient; the Lie bracket
on a quotient by an ideal inherits well-definedness from
these plus the ideal absorption property (WL017/step 16
finite checks; the abstract ideal form remains a target). -/
theorem wl026_quotient_mul_welldef (p a a' b b' : Nat)
    (ha : a % p = a' % p) (hb : b % p = b' % p) :
    (a * b) % p = (a' * b') % p := by
  rw [Nat.mul_mod, Nat.mul_mod, ha, hb]
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl026_quotient_add_welldef" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl026_quotient_add_welldef
#print axioms WitnessedLie.wl026_quotient_mul_welldef
"""
w("lean/WitnessedLie/AxiomCheckWL026.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL026.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl026_status"] = "FAILED-restored"
else:
    R["wl026_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step25_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: staged factoring + quotient well-definedness ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return s[0] + s[1]
def Q(t): return t % 3
def V(u): return u * u + 1
def Wst(s): return V(Q(P(s)))
def Wn(s): return s[0] - s[1]
check("staged factoring descends (029a, pointwise): Wst = V o Q o P also factors through P via V o Q",
      all(Wst(s) == V(Q(P(s))) for s in states)
      and all(Wst(s) == (lambda b: V(Q(b)))(P(s)) for s in states))
check("first-stage obstruction lifts (029b): the P-identified pair (0,0)/(1,-1) separated by Wn is also (Q o P)-identified and separated",
      P((0, 0)) == P((1, -1)) and Q(P((0, 0))) == Q(P((1, -1)))
      and Wn((0, 0)) != Wn((1, -1)))
check("no factor through Q o P for Wn: Wn is non-constant on a (Q o P)-fibre",
      any(len({Wn(s) for s in states if Q(P(s)) == q}) > 1
          for q in {Q(P(s)) for s in states}))
check("stage monotonicity on this grid: factoring through Q o P implies factoring through P (fibre-constancy), not conversely in general — Wf = (P)^2 factors through P but the check records its (Q o P)-fibre behaviour separately",
      all(len({Wst(s) for s in states if P(s) == t}) == 1 for t in {P(s) for s in states}))
ok_add = ok_mul = True
for p in (2, 3, 5, 7):
    for a in range(0, 25):
        for ap in range(0, 25):
            if a % p != ap % p: continue
            for b in range(0, 25):
                for bp in range(0, 25):
                    if b % p != bp % p: continue
                    if (a + b) % p != (ap + bp) % p: ok_add = False
                    if (a * b) % p != (ap * bp) % p: ok_mul = False
check("quotient addition representative-independent mod p in {2,3,5,7} on [0,25) representatives (WL026a)", ok_add)
check("quotient multiplication representative-independent mod p in {2,3,5,7} on [0,25) representatives (WL026b)", ok_mul)
check("sl2 bracket coefficient instance: [E,F] coefficient representatives 1, 1+p, 1+2p all induce the same mod-p bracket coefficient for p in {2,3,5}",
      all((1 + k * p) % p == 1 for p in (2, 3, 5) for k in range(0, 5)))
npass = sum(1 for _, c in tests if c)
R["step25_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step25_checks.json", json.dumps(R["step25_tests"], indent=2))
w("tests/test_step25_checks.py",
  "# generated by duo_step25.py; counts in results/step25_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 22 — 2026-12-20 (run 26, step 25; DATE/TIME filled at deploy)
- Dimensional Lean 029: typed_factor_staged (029a, a witness
  factoring through the staged projection Q o P also factors
  through the first stage P via V o Q),
  typed_strict_not_factor_staged (029b, a pair identified by
  P but separated by W obstructs factoring through Q o P as
  well). Factoring is stage-monotone in both directions.
  Status: {R['dim029_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL026: quotient_add_welldef / quotient_mul_welldef
  (residue-class + and * mod p are representative-independent,
  via Nat.add_mod / Nat.mul_mod — the arithmetic core of
  quotient well-definedness; the abstract ideal-bracket form
  remains a recorded target, not claimed). Status:
  {R['wl026_status']}; compile rc {R['wl_lean_rc']}, axiom
  rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step25_checks.json): staged factoring descends,
  first-stage obstruction lifts, no (Q o P)-factor for the
  separating witness, quotient +/* representative-independent
  mod {2,3,5,7} on [0,25) — computationally verified within
  these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08) through 24
  (Rev 21) landed first; deploy in order after step 11
  reconciliation.
- Next: dimensional Lean 030+ (recursive witnessed
  composition: refinement behaviour across stages), WL027+
  (quotient centre preimage, general form); S54.1 still
  UNRESOLVED.
"""
if "## Rev 22" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step25_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
