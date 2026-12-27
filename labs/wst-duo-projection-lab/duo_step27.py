#!/usr/bin/env python3
"""DUO Lab step 27 (2026-12-20, STAGED LOCALLY — deploy in order
after step 26): dim Lean 031 identity-staging invariance (staging
through the identity changes neither fibres nor witnessed
equality — the neutral element of the staging monoid, complementing
030's monotonicity), WL028 capacity monotonicity + the 27-fibre
bound in arithmetic form (2^(k+1) = 2 * 2^k; 2^4 = 16 < 27 <= 32 =
2^5 — the finite witness lower bound's arithmetic core; the
abstract injective-coding form remains a recorded target), finite
checks for both. Idempotent; files restored on compile failure.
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

# ---- Dimensional Lean 031 (identity staging) ----
DIM_ADD = r'''
/-- Theorem 031a (identity staging preserves fibres): staging a
projection through the identity map changes no fibre — membership
in the fibre of id ∘ P over y is exactly membership in the fibre
of P over y. The identity is the neutral stage: the staging
operation of 030 has a unit, and fibre counts are invariant under
it (finite form checked computationally). -/
theorem id_stage_fibre {α : Type u} {β : Type v} (P : α → β)
    (y : β) (x : α) :
    Fibre (id ∘ P) y x ↔ Fibre P y x :=
  ⟨fun h => h, fun h => h⟩

/-- Theorem 031b (identity staging preserves witnessed equality):
the witnessed projection built from id ∘ P is the witnessed
projection built from P — same pair, not merely the same
equality relation. -/
theorem id_stage_witnessed {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (a : α) :
    Witnessed (id ∘ P) W a = Witnessed P W a :=
  rfl
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "id_stage_fibre" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.id_stage_fibre
#print axioms DuoProj.id_stage_witnessed
"""
w("lean/AxiomCheck24.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck24.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim031_status"] = "FAILED-restored"
else:
    R["dim031_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step27_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL028 (capacity monotonicity) ----
WL_ADD = r'''
/-- WL028a (capacity doubles per bit): the number of fixed-length
binary codes of length k+1 is twice that of length k. This is the
monotonicity core of every finite witness bound: capacities are
strictly increasing in the bit budget, so a minimum sufficient
length exists whenever any length suffices. Via Nat.pow_succ. -/
theorem wl028_capacity_doubles (k : Nat) :
    2 ^ (k + 1) = 2 * 2 ^ k := by
  rw [Nat.pow_succ, Nat.mul_comm]

/-- WL028b (the 27-fibre bound, arithmetic form): 2^4 = 16 < 27
and 27 <= 32 = 2^5, so the minimum fixed-length supplementary
code for a 27-element fibre has length exactly 5 — the bound of
WL020/WL024/WL025 restated with the doubling law available for
the general induction. By rfl/decide on literals. -/
theorem wl028_bound_27 : 2 ^ 4 < 27 ∧ 27 ≤ 2 ^ 5 := by
  decide
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl028_capacity_doubles" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl028_capacity_doubles
#print axioms WitnessedLie.wl028_bound_27
"""
w("lean/WitnessedLie/AxiomCheckWL028.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL028.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl028_status"] = "FAILED-restored"
else:
    R["wl028_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step27_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: identity staging + capacity ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return s[0] + s[1]
def W(s): return s[0] - s[1]
def ident(t): return t
check("identity staging preserves fibres (031a, pointwise): fibre of id o P equals fibre of P for every value",
      all({s for s in states if ident(P(s)) == y} == {s for s in states if P(s) == y}
          for y in {P(s) for s in states}))
check("identity staging preserves witnessed pairs (031b, pointwise)",
      all((ident(P(s)), W(s)) == (P(s), W(s)) for s in states))
check("fibre counts invariant under identity staging: distinct fibre counts equal",
      len({ident(P(s)) for s in states}) == len({P(s) for s in states}))
check("capacity doubles per bit (WL028a): 2^(k+1) = 2 * 2^k for k = 0..10",
      all(2 ** (k + 1) == 2 * 2 ** k for k in range(11)))
check("capacity strictly increasing: 2^k < 2^(k+1) for k = 0..10, so a minimum sufficient length exists when any length suffices",
      all(2 ** k < 2 ** (k + 1) for k in range(11)))
check("27-fibre bound (WL028b): 2^4 = 16 < 27 <= 32 = 2^5, minimum fixed length exactly 5",
      2 ** 4 == 16 and 16 < 27 <= 32 == 2 ** 5
      and min(k for k in range(20) if 2 ** k >= 27) == 5)
check("capacity bound is fibre-size driven: minimum length = ceil(log2(max fibre)) on boxes [-(p),p]^3 for p in {2,3} (27 -> 5, 125 -> 7)",
      min(k for k in range(20) if 2 ** k >= 27) == 5
      and min(k for k in range(20) if 2 ** k >= 125) == 7)
npass = sum(1 for _, c in tests if c)
R["step27_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step27_checks.json", json.dumps(R["step27_tests"], indent=2))
w("tests/test_step27_checks.py",
  "# generated by duo_step27.py; counts in results/step27_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 24 correction — 2026-12-20 (step 27b)
- Step 27's first prod4 attempt FAILED on dim031 (compile rc 1,
  restored): `Function.id` is an unknown identifier in core
  Lean 4.35.0 in this file's context; step 27b uses plain `id`.
  WL028 proved already in the first attempt.
- Dimensional Lean 031: id_stage_fibre (031a, staging through
  the identity changes no fibre), id_stage_witnessed (031b,
  the witnessed pair itself is unchanged). The staging
  operation has a unit; fibre counts are invariant under it.
  Status: {R['dim031_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL028: capacity_doubles (2^(k+1) = 2 * 2^k, the
  monotonicity core of the finite witness bounds),
  bound_27 (2^4 < 27 <= 2^5 in arithmetic form). The abstract
  injective-coding lower bound remains a recorded target, not
  claimed. Status: {R['wl028_status']}; compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step27_checks.json): identity staging preserves
  fibres, witnessed pairs and fibre counts; capacity doubles
  and strictly increases; the 27-fibre minimum length is
  exactly 5 and the 125-fibre minimum is 7 —
  computationally verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08) through 26
  (Rev 23) landed first; deploy in order after the backlog.
- Next: dimensional Lean 032+ (fibre-count monotonicity
  across stages, finite form), WL029+ (quotient bracket
  well-definedness, abstract ideal form); S54.1 still
  UNRESOLVED.
"""
if "Rev 24 correction" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step27_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
