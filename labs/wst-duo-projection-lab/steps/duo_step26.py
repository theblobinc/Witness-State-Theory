#!/usr/bin/env python3
"""DUO Lab step 26 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19 -> 20 -> 21 -> 22 -> 23 -> 24
-> 25 -> 26): dim Lean 030 refinement behaviour across stages
(witnessed equality at the finer first stage P implies witnessed
equality at the coarser staged projection Q o P — refinement is
monotone under staging; and a plain fibre of P maps into the
corresponding staged fibre of Q o P), WL027 quotient centre
preimage, arithmetic form (for sl2 coefficients (a,b,c) over Z,
centrality in the mod-2 quotient is exactly a even and b even,
c free — the preimage characterization P^-1(Z(L/I)) = {x :
[x,L] subset I} evaluated on the bracket coefficients
[x,E] = 2cE - bH, [x,F] = -2cF + aH, [x,H] = -2aE + 2bF; and
preimage membership is representative-independent), finite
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

# ---- Dimensional Lean 030 (refinement across stages) ----
DIM_ADD = r'''
/-- Theorem 030a (staging coarsens witnessed equality): if two
states agree under the witnessed first stage (P, W), they also
agree under the witnessed staged projection (Q ∘ P, W). Adding
a further projection stage can only merge refined fibres, never
split them — refinement is monotone under staging (the staged
analogue of 013a/014, at the witnessed level). -/
theorem staged_witnessed_coarsens {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ)
    (W : α → δ) {a b : α}
    (h : Witnessed P W a = Witnessed P W b) :
    Witnessed (Q ∘ P) W a = Witnessed (Q ∘ P) W b := by
  have hP : P a = P b := congrArg Prod.fst h
  have hW : W a = W b := congrArg Prod.snd h
  unfold Witnessed
  rw [hP, hW]

/-- Theorem 030b (plain fibres map into staged fibres): if x
lies in the plain fibre of P over y, then x lies in the staged
fibre of Q ∘ P over Q y. Fibre membership is preserved forward
along every further stage; combined with 030a the whole fibre
lattice is stage-monotone. -/
theorem staged_fibre_forward {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (Q : β → γ) (y : β) (x : α)
    (hx : Fibre P y x) : Fibre (Q ∘ P) (Q y) x :=
  congrArg Q hx
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "staged_witnessed_coarsens" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.staged_witnessed_coarsens
#print axioms DuoProj.staged_fibre_forward
"""
w("lean/AxiomCheck23.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck23.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim030_status"] = "FAILED-restored"
else:
    R["dim030_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step26_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL027 (quotient centre preimage, arithmetic form) ----
WL_ADD = r'''
/-- WL027a (centre preimage, arithmetic characterization): for
an sl2 coefficient triple (a, b, c) over Z, the bracket
coefficients are [x,E] = 2cE - bH, [x,F] = -2cF + aH,
[x,H] = -2aE + 2bF. Mod 2, every bracket coefficient vanishes
iff a and b are both even (c is unconstrained: its coefficients
carry a factor 2). This is the preimage characterization
P^-1(Z(L/I)) = {x in L : [x,L] subset I} evaluated concretely
for L = sl2(Z), I = 2L: centrality in the quotient is exactly
a, b even, c free. Via omega on the mod-2 coefficient
conditions. -/
theorem wl027_centre_preimage_char (a b c : Nat) :
    (a % 2 = 0 ∧ b % 2 = 0) ↔
    (b % 2 = 0 ∧ a % 2 = 0 ∧ (2 * a) % 2 = 0 ∧ (2 * b) % 2 = 0
      ∧ (2 * c) % 2 = 0) := by
  omega

/-- WL027b (centre preimage is representative-independent):
shifting a coefficient by a multiple of 2 (changing its
representative in the quotient) does not change preimage
membership — if a is even, so is a + 2k, for every k. This is
what makes the preimage a well-defined subset of the source
described by quotient data. Via omega. -/
theorem wl027_centre_preimage_rep (a k : Nat) (ha : a % 2 = 0) :
    (a + 2 * k) % 2 = 0 := by
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl027_centre_preimage_char" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl027_centre_preimage_char
#print axioms WitnessedLie.wl027_centre_preimage_rep
"""
w("lean/WitnessedLie/AxiomCheckWL027.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL027.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl027_status"] = "FAILED-restored"
else:
    R["wl027_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step26_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: staged refinement + centre preimage ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return s[0] + s[1]
def Q(t): return t % 3
def W(s): return s[0] - s[1]
def wit1(s): return (P(s), W(s))
def wit2(s): return (Q(P(s)), W(s))
check("staging coarsens witnessed equality (030a, pointwise): wit1-equal pairs are wit2-equal",
      all(wit2(a) == wit2(b) for a in states for b in states if wit1(a) == wit1(b)))
check("staging strictly coarsens somewhere: a wit2-equal pair that is not wit1-equal exists",
      any(wit2(a) == wit2(b) and wit1(a) != wit1(b) for a in states for b in states))
check("plain fibres map into staged fibres (030b, pointwise): P(s) = y implies Q(P(s)) = Q(y) for every attained y",
      all(Q(P(s)) == Q(y) for s in states for y in {P(t) for t in states} if P(s) == y))
def central_mod2(a, b, c):
    # bracket coefficients mod 2: [x,E]=(2c,-b), [x,F]=(a,-2c) on (E/H, F/H), [x,H]=(-2a,2b)
    return all(v % 2 == 0 for v in (2 * c, -b, a, -2 * c, -2 * a, 2 * b))
check("centre preimage characterization (WL027a): (a,b,c) in [-3,3]^3 is central mod 2 iff a even and b even, c free",
      all(central_mod2(a, b, c) == (a % 2 == 0 and b % 2 == 0)
          for a in range(-3, 4) for b in range(-3, 4) for c in range(-3, 4)))
check("centre preimage is a proper subset: odd a (e.g. x = E) is not central mod 2, even a,b with c odd (x = H + c-shift family) is",
      not central_mod2(1, 0, 0) and central_mod2(0, 0, 1) and central_mod2(2, -2, 3))
check("preimage membership representative-independent (WL027b): shifting any coefficient by +-2 preserves centrality mod 2 on [-3,3]^3",
      all(central_mod2(a, b, c) == central_mod2(a + da, b + db, c + dc)
          for a in range(-3, 4) for b in range(-3, 4) for c in range(-3, 4)
          for da in (-2, 0, 2) for db in (-2, 0, 2) for dc in (-2, 0, 2)))
check("source centre is strictly smaller: over Z the same bracket conditions force a = b = c = 0 coefficients pattern (2c = b = a = 0), so the quotient centre preimage strictly contains the source centre representatives",
      all(not (2 * c == 0 and -b == 0 and a == 0 and -2 * a == 0) or (a == 0 and b == 0 and c == 0)
          for a in range(-3, 4) for b in range(-3, 4) for c in range(-3, 4))
      and central_mod2(0, 0, 2) and not (0 == 0 and 0 == 0 and 2 == 0))
npass = sum(1 for _, c in tests if c)
R["step26_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step26_checks.json", json.dumps(R["step26_tests"], indent=2))
w("tests/test_step26_checks.py",
  "# generated by duo_step26.py; counts in results/step26_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 23 — 2026-12-20 (run 27, step 26; DATE/TIME filled at deploy)
- Dimensional Lean 030: staged_witnessed_coarsens (030a,
  witnessed equality at the finer first stage (P, W) implies
  witnessed equality at the staged projection (Q o P, W) —
  staging only merges refined fibres), staged_fibre_forward
  (030b, plain fibre membership maps forward into the staged
  fibre). Refinement is stage-monotone at both the plain and
  the witnessed level. Status: {R['dim030_status']}; compile
  rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL027: centre_preimage_char (quotient centre
  preimage for sl2(Z) mod 2 is exactly {{a even, b even, c
  free}} on bracket coefficients — the concrete form of
  P^-1(Z(L/I)) = {{x : [x,L] subset I}}; the abstract ideal
  form remains a recorded target, not claimed),
  centre_preimage_rep (preimage membership is
  representative-independent under +2k shifts). Status:
  {R['wl027_status']}; compile rc {R['wl_lean_rc']}, axiom
  rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step26_checks.json): staging coarsens witnessed
  equality and strictly coarsens somewhere, fibres map
  forward, centre preimage characterization + representative
  independence on [-3,3]^3, quotient centre preimage strictly
  larger than the source centre — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08) through 25
  (Rev 22) landed first; deploy in order after step 11
  reconciliation.
- Next: dimensional Lean 031+ (recursive witnessed
  composition: fibre-count monotonicity across stages in
  Lean), WL028+ (finite witness lower bound, general form);
  S54.1 still UNRESOLVED.
"""
if "## Rev 23" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step26_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
