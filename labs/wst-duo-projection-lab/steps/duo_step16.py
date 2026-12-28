#!/usr/bin/env python3
"""DUO Lab step 16 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16): dim Lean 020 typed composition conditions (the
numerical interpretation of a witnessed composition is the staged
plain composition; equality of witnessed values at the first stage
forces equality of the composed numerical projections — composition
can only coarsen, never refine, the numerical layer), WL017
quotient bracket well-definedness (the algebraic core: residue
multiplication is independent of representative choice, via
Int.mul_emod, plus the concrete sl2 instance where representatives
1 and 3 of the same mod-2 class give the same reduced [E,F]
coefficient), finite checks for both over Z/Q.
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

# ---- Dimensional Lean 020 (typed composition conditions) ----
DIM_ADD = r'''
/-- Theorem 020a (witnessed composition, numerical layer): the
numerical interpretation of the witnessed composition
`Witnessed (Q ∘ P) W` is exactly the staged plain composition
`Q (P x)`. Typing/witnessing a composition does not alter its
numerical layer. -/
theorem typed_comp_fst {α : Type u} {β : Type v} {γ : Type w} {δ : Type w}
    (P : α → β) (Q : β → δ) (W : α → γ) (x : α) :
    Prod.fst (Witnessed (Q ∘ P) W x) = Q (P x) :=
  rfl

/-- Theorem 020b (composition coarsens the numerical layer):
equality of witnessed values at the first stage forces equality
of the composed numerical projections. Contrapositively, states
separated by the composition were already separated at the first
stage's numerical layer; composition never creates distinctions
the first stage did not have. -/
theorem typed_comp_coarsens {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) {a b : α}
    (h : Witnessed P W a = Witnessed P W b) :
    P a = P b ∧ (Q ∘ P) a = (Q ∘ P) b :=
  ⟨congrArg Prod.fst h, congrArg Q (congrArg Prod.fst h)⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "typed_comp_fst" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.typed_comp_fst
#print axioms DuoProj.typed_comp_coarsens
"""
w("lean/AxiomCheck13.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck13.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim020_status"] = "FAILED-restored"
else:
    R["dim020_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step16_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL017 (quotient bracket well-definedness) ----
WL_ADD = r'''
/-- WL017a (residue multiplication is well-defined): if
`a ≡ a' (mod 2)` and `b ≡ b' (mod 2)` then `a*b ≡ a'*b' (mod 2)`.
This is the algebraic core of quotient bracket well-definedness:
the reduced bracket table does not depend on the representatives
chosen for the coefficient classes. -/
theorem wl017_residue_mul_welldef (a a' b b' : Int)
    (ha : a % 2 = a' % 2) (hb : b % 2 = b' % 2) :
    (a * b) % 2 = (a' * b') % 2 := by
  rw [Int.mul_emod, Int.mul_emod, ha, hb]

/-- WL017b (concrete sl2 instance): the [E,F] = H coefficient 1
and its representative 3 in the same mod-2 class give the same
reduced bracket coefficient: (3*1) % 2 = (1*1) % 2, and 3 % 2 = 1. -/
theorem wl017_quotient_bracket_welldef :
    (3 : Int) % 2 = 1 ∧ (3 * 1 : Int) % 2 = (1 * 1 : Int) % 2 :=
  ⟨rfl, rfl⟩
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl017_residue_mul_welldef" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl017_residue_mul_welldef
#print axioms WitnessedLie.wl017_quotient_bracket_welldef
"""
w("lean/WitnessedLie/AxiomCheckWL017.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL017.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl017_status"] = "FAILED-restored"
else:
    R["wl017_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step16_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: typed composition over Q + quotient well-definedness over Z ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
from fractions import Fraction as Fr
def matvec(M, v):
    return tuple(sum(M[i][j] * v[j] for j in range(len(v))) for i in range(len(M)))
P1 = ((Fr(1), Fr(0), Fr(1)), (Fr(0), Fr(1), Fr(-1)))   # 3 -> 2
P2 = ((Fr(1), Fr(2)),)                                  # 2 -> 1
grid = [(Fr(a), Fr(b), Fr(c)) for a in range(-2, 3) for b in range(-2, 3) for c in range(-2, 3)]
check("staged composition equals direct composition on the grid",
      all(matvec(P2, matvec(P1, s)) == matvec(((Fr(1), Fr(2), Fr(-1)),), s) for s in grid))
comp_fibres = {}
for s in grid:
    comp_fibres.setdefault(matvec(P2, matvec(P1, s)), []).append(s)
first_fibres = {}
for s in grid:
    first_fibres.setdefault(matvec(P1, s), []).append(s)
check("composition coarsens: every first-stage fibre lies inside one composed fibre",
      all(len({matvec(P2, matvec(P1, s)) for s in f}) == 1 for f in first_fibres.values()))
check("coarsening is strict: some composed fibre merges >= 2 first-stage fibres",
      any(len({matvec(P1, s) for s in f}) >= 2 for f in comp_fibres.values()))
# Quotient well-definedness over Z on [-6,6]
box = list(range(-6, 7))
check("residue multiplication independent of representatives on [-6,6]",
      all((a * b) % 2 == (a2 * b2) % 2
          for a in box for a2 in box if a % 2 == a2 % 2
          for b in box for b2 in box if b % 2 == b2 % 2))
check("ideal (2) absorption: (2k)*x is even for k,x in [-6,6]",
      all((2 * k * x) % 2 == 0 for k in box for x in box))
check("sl2 [E,F] coefficient class: representatives 1,3,5,-1 all reduce to 1 mod 2",
      all(r % 2 == 1 for r in (1, 3, 5, -1)))
npass = sum(1 for _, c in tests if c)
R["step16_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step16_checks.json", json.dumps(R["step16_tests"], indent=2))
w("tests/test_step16_checks.py",
  "# generated by duo_step16.py; counts in results/step16_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 13 — 2026-12-20 (run 17, step 16; DATE/TIME filled at deploy)
- Dimensional Lean 020: typed_comp_fst (020a, numerical layer of
  a witnessed composition is the staged plain composition),
  typed_comp_coarsens (020b, first-stage witnessed equality forces
  composed numerical equality — composition only coarsens). Status:
  {R['dim020_status']}; compile rc {R['dim_lean_rc']}, axiom rc
  {R['dim_axiom_rc']}, sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL017: residue_mul_welldef (residue multiplication
  independent of representatives — algebraic core of quotient
  bracket well-definedness), quotient_bracket_welldef (concrete
  sl2 [E,F] representative instance). Status: {R['wl017_status']};
  compile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step16_checks.json): staged = direct composition on
  the Q grid, composition strictly coarsens first-stage fibres,
  residue multiplication representative-independent on [-6,6],
  ideal (2) absorption — computationally verified within these
  finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11) and 15 (Rev 12) landed first; deploy
  in order after step 11 reconciliation.
- Next: dimensional Lean 021+ (recursive projection / path
  independence in Lean), WL018+ (image of centre vs centre of
  quotient, concrete); S54.1 still UNRESOLVED.
"""
if "## Rev 13" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step16_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
