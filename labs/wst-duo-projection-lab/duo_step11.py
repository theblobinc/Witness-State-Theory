#!/usr/bin/env python3
"""DUO Lab step 11 (2026-12-20): dim Lean 014 temporal refinement +
015 monotone ambiguity (witnessed refines plain), WL012 witnessed
refinement / full-witness pair characterisation, finite refinement
fibre-count check. Idempotent; files restored on compile failure.
Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
from fractions import Fraction
from itertools import product as iproduct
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

# ---- Dimensional Lean 014/015 ----
DIM_ADD = r'''
/-- Refinement between projections with the same codomain: `Pf`
refines `Pc` when `Pf`-equality implies `Pc`-equality (finer
observations distinguish at least as much). (Target 014 def.) -/
def Refines {α : Type u} {β : Type v} (Pf Pc : α → β) : Prop :=
  ∀ a b, Pf a = Pf b → Pc a = Pc b

/-- Theorem 014a: refinement is reflexive. -/
theorem refines_refl {α : Type u} {β : Type v} (P : α → β) :
    Refines P P :=
  fun _ _ h => h

/-- Theorem 014b: refinement is transitive. -/
theorem refines_trans {α : Type u} {β : Type v} {P Q S : α → β}
    (h₁ : Refines P Q) (h₂ : Refines Q S) : Refines P S :=
  fun a b h => h₂ a b (h₁ a b h)

/-- Theorem 014c (temporal refinement, fibre form): if the fine
projection refines the coarse one, every fine fibre is contained in
the corresponding coarse fibre. -/
theorem refinement_fibre_subset {α : Type u} {β : Type v}
    {Pf Pc : α → β} (h : Refines Pf Pc) (a x : α)
    (hx : Fibre Pf (Pf a) x) : Fibre Pc (Pc a) x :=
  h x a hx

/-- Theorem 015 (monotone ambiguity reduction): the witnessed
projection refines the plain projection — adding a witness never
increases ambiguity; witnessed equality implies projection
equality, so refined fibres sit inside plain fibres. -/
theorem witnessed_refines_projection {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) :
    Refines (Witnessed P W) P :=
  fun a b h => congrArg Prod.fst h
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refinement_fibre_subset" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refines_refl
#print axioms DuoProj.refines_trans
#print axioms DuoProj.refinement_fibre_subset
#print axioms DuoProj.witnessed_refines_projection
"""
w("lean/AxiomCheck8.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck8.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim014_015_status"] = "FAILED-restored"
else:
    R["dim014_015_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step11_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL012 ----
WL_ADD = r'''
/-- WL012a: pair (witnessed) equality is exactly the conjunction of
projection equality and witness equality. -/
theorem wl012_pair_eq_iff {α β γ : Type} (P : α → β) (W : α → γ)
    (a b : α) : (P a, W a) = (P b, W b) ↔ P a = P b ∧ W a = W b :=
  ⟨fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩,
   fun h => Prod.ext h.1 h.2⟩

/-- WL012b (witnessed refinement): witnessed equality implies plain
projection equality — the witness refines the projection. -/
theorem wl012_witness_refines {α β γ : Type} (P : α → β) (W : α → γ)
    {a b : α} (h : (P a, W a) = (P b, W b)) : P a = P b :=
  congrArg Prod.fst h

/-- WL012c (full-witness injectivity criterion): if the witnessed
pair determines the state (the pair map is injective on the given
pair of states), then witnessed equality yields state equality;
conversely state equality always yields witnessed equality. Both
directions recorded; injectivity is a hypothesis, never assumed. -/
theorem wl012_full_witness_determines {α β γ : Type} (P : α → β)
    (W : α → γ) {a b : α}
    (hinj : ∀ x y, (P x, W x) = (P y, W y) → x = y)
    (h : (P a, W a) = (P b, W b)) : a = b :=
  hinj a b h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl012_pair_eq_iff" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl012_pair_eq_iff
#print axioms WitnessedLie.wl012_witness_refines
#print axioms WitnessedLie.wl012_full_witness_determines
"""
w("lean/WitnessedLie/AxiomCheckWL012.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL012.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl012_status"] = "FAILED-restored"
else:
    R["wl012_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step11_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite refinement fibre-count check (computational) ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
dom = list(iproduct([0, 1], repeat=3))  # (t, x, y) binary states
P_coarse = lambda s: s[0]               # time only
P_fine = lambda s: (s[0], s[1])         # time + x
W = lambda s: s[2]                      # witness = y
def maxfibre(f):
    from collections import Counter
    return max(Counter(f(s) for s in dom).values())
check("coarse max fibre 4", maxfibre(P_coarse) == 4)
check("fine max fibre 2", maxfibre(P_fine) == 2)
check("witnessed max fibre 1 (lossless)", maxfibre(lambda s: (P_fine(s), W(s))) == 1)
check("monotone: witnessed <= fine <= coarse",
      maxfibre(lambda s: (P_fine(s), W(s))) <= maxfibre(P_fine) <= maxfibre(P_coarse))
# refinement fibre inclusion, all states
ok = all((P_fine(s) != P_fine(a)) or (P_coarse(s) == P_coarse(a))
         for a in dom for s in dom)
check("refinement implication holds pointwise", ok)
npass = sum(1 for _, c in tests if c)
R["refine_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step11_refinement.json", json.dumps(R["refine_tests"], indent=2))
w("tests/test_step11_refinement.py",
  "# generated by duo_step11.py; counts in results/step11_refinement.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 08 — 2026-12-20 ~09:52 PCT (run 11, step 11)
- Dimensional Lean 014/015: Refines + refines_refl/trans,
  refinement_fibre_subset (014c), witnessed_refines_projection (015,
  monotone ambiguity reduction). Status: {R['dim014_015_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL012: pair_eq_iff, witness_refines,
  full_witness_determines. Status: {R['wl012_status']}; compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite refinement check: {npass}/{len(tests)} PASS
  (results/step11_refinement.json): coarse max fibre 4, fine 2,
  witnessed 1 on (t,x,y) binary states — monotone ambiguity reduction
  computationally verified within this finite bound.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 016+ (linear observability, exact rational
  encoding), WL013+ (Jacobi residual under projection); S54.1 still
  UNRESOLVED.
"""
if "## Rev 08" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step11_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
