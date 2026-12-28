#!/usr/bin/env python3
"""DUO Lab step 22 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19 -> 20 -> 21 -> 22): dim Lean
026 typed composition conditions (when a witness factors through
the first projection, first-projection equality alone forces
witnessed equality — the exact condition under which a staged
witness adds no distinctions beyond its first stage), WL023
quotient centre preimage in arithmetic form (the mod-2 quotient
centre preimage for sl2: an integer element aE+bF+cH is central
in the quotient iff a and b are even, c unrestricted — the
bracket coefficients 2c and the surviving a,b coefficients),
finite checks for both. Idempotent; files restored on compile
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

# ---- Dimensional Lean 026 (typed composition conditions) ----
DIM_ADD = r'''
/-- Theorem 026a (factoring witness adds nothing): if the
witness factors through the first projection (W = V ∘ P),
then equality of the first projection alone forces equality
of the witnesses — a factored witness carries no distinctions
beyond its first stage. -/
theorem typed_factor_witness {α : Type u} {β : Type v} {δ : Type w}
    (P : α → β) (V : β → δ) (W : α → δ)
    (hW : ∀ a : α, W a = V (P a)) {a b : α} (h : P a = P b) :
    W a = W b := by
  rw [hW a, hW b, h]

/-- Theorem 026b (witnessed equality under a factoring witness,
both directions): with W factoring through P, witnessed
equality under P is exactly first-projection equality — the
typed layer is then a function of the numerical layer, and
the staged fibre equals the plain fibre. -/
theorem typed_factor_witnessed_eq {α : Type u} {β : Type v}
    {δ : Type w} (P : α → β) (V : β → δ) (W : α → δ)
    (hW : ∀ a : α, W a = V (P a)) {a b : α} :
    Witnessed P W a = Witnessed P W b ↔ P a = P b := by
  constructor
  · intro h
    exact congrArg Prod.fst h
  · intro h
    show (P a, W a) = (P b, W b)
    rw [h, typed_factor_witness P V W hW h]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "typed_factor_witness" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.typed_factor_witness
#print axioms DuoProj.typed_factor_witnessed_eq
"""
w("lean/AxiomCheck19.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck19.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim026_status"] = "FAILED-restored"
else:
    R["dim026_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step22_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL023 (quotient centre preimage, arithmetic) ----
WL_ADD = r'''
/-- WL023a (centre-preimage, even coefficients stay in the
kernel): if n is even (the E/F coefficient of a lift vanishes
mod 2), then every representative 2k + n of its class also
vanishes mod 2 — membership in the centre preimage is a
property of the class, not of the chosen representative. -/
theorem wl023_preimage_even (n k : Nat) (h : n % 2 = 0) :
    (2 * k + n) % 2 = 0 := by
  omega

/-- WL023b (centre-preimage, odd coefficients excluded): an
odd E/F coefficient never vanishes mod 2 under any change of
representative — the corresponding element is NOT in the
preimage of the quotient centre, however it is lifted. -/
theorem wl023_preimage_odd (n k : Nat) (h : n % 2 = 1) :
    (2 * k + n) % 2 ≠ 0 := by
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl023_preimage_even" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl023_preimage_even
#print axioms WitnessedLie.wl023_preimage_odd
"""
w("lean/WitnessedLie/AxiomCheckWL023.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL023.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl023_status"] = "FAILED-restored"
else:
    R["wl023_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step22_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: factoring witnesses + centre preimage ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return s[0] + s[1]
def V(t): return t * t
def Wf(s): return V(P(s))
def Wn(s): return s[0] - s[1]
check("factoring witness: P a = P b forces Wf a = Wf b on every pair",
      all(Wf(a) == Wf(b) for a in states for b in states if P(a) == P(b)))
check("factoring witness: witnessed equality under P is exactly P equality (pointwise)",
      all(((P(a), Wf(a)) == (P(b), Wf(b))) == (P(a) == P(b))
          for a in states for b in states))
check("non-factoring witness DOES refine: Wn separates states P identifies",
      any(P(a) == P(b) and Wn(a) != Wn(b) for a in states for b in states))
# sl2 over Z: x = aE + bF + cH; [x,E] = -bH + 2cE, [x,F] = aH - 2cF, [x,H] = -2aE + 2bF (coeff triples in (E,F,H))
def brackets(a, b, c):
    return {"E": (2*c, 0, -b), "F": (0, -2*c, a), "H": (-2*a, 2*b, 0)}
def central_mod2(a, b, c):
    return all(all(v % 2 == 0 for v in t) for t in brackets(a, b, c).values())
box = range(-3, 4)
check("centre preimage mod 2: aE+bF+cH central in quotient iff a even and b even (c free), on [-3,3]^3",
      all(central_mod2(a, b, c) == (a % 2 == 0 and b % 2 == 0)
          for a in box for b in box for c in box))
check("representative independence: shifting a,b,c by 2 never changes quotient centrality",
      all(central_mod2(a, b, c) == central_mod2(a+2, b, c) == central_mod2(a, b+2, c) == central_mod2(a, b, c+2)
          for a in box for b in box for c in box))
check("induced centrality is new: H (a=b=0,c=1) lies in the centre preimage while E (a=1) does not",
      central_mod2(0, 0, 1) and central_mod2(0, 0, 3) and not central_mod2(1, 0, 0))
check("source centre is trivial in this family: central over Z (exact, not mod 2) forces a=b=c=0 on the box",
      all(not all(all(v == 0 for v in t) for t in brackets(a, b, c).values())
          or (a, b, c) == (0, 0, 0) for a in box for b in box for c in box))
npass = sum(1 for _, c in tests if c)
R["step22_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step22_checks.json", json.dumps(R["step22_tests"], indent=2))
w("tests/test_step22_checks.py",
  "# generated by duo_step22.py; counts in results/step22_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 19 — 2026-12-20 (run 23, step 22; DATE/TIME filled at deploy)
- Dimensional Lean 026: typed_factor_witness (026a, a witness
  factoring through the first projection is forced by first-
  projection equality), typed_factor_witnessed_eq (026b, BOTH
  directions: witnessed equality is exactly first-projection
  equality under a factoring witness). Status:
  {R['dim026_status']}; compile rc {R['dim_lean_rc']}, axiom
  rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL023: preimage_even / preimage_odd (centre
  preimage membership is representative-independent: even
  E/F coefficients stay in the kernel under any lift, odd
  ones never enter it). Status: {R['wl023_status']}; compile
  rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step22_checks.json): factoring witness adds no
  distinctions, non-factoring witness refines, sl2 centre
  preimage mod 2 is exactly {{a even, b even, c free}} on
  [-3,3]^3, representative independence, source centre
  trivial in the family — computationally verified within
  these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12), 16 (Rev 13), 17
  (Rev 14), 18 (Rev 15), 19 (Rev 16), 20 (Rev 17) and 21
  (Rev 18) landed first; deploy in order after step 11
  reconciliation.
- Next: dimensional Lean 027+ (typed composition conditions,
  converse direction: non-factoring witnesses and strict
  refinement criteria), WL024+ (finite witness lower bound
  in Lean); S54.1 still UNRESOLVED.
"""
if "## Rev 19" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step22_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
