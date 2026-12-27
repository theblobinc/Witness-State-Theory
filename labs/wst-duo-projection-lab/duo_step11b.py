#!/usr/bin/env python3
"""DUO Lab step 11b (2026-12-20): correction to step 11. The 015
statement as staged was ILL-TYPED: Refines requires both maps to
share a codomain, but Witnessed P W : alpha -> beta x gamma while
P : alpha -> beta, so `Refines (Witnessed P W) P` does not typecheck
(step 11 dim compile rc 1, file restored; WL012 and the finite
check in step 11 were unaffected). Correction recorded: 015 is
stated directly (witnessed equality implies projection equality),
NOT via Refines. This script adds the full 014 block (Refines,
refl/trans, fibre subset) plus the corrected direct 015.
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

/-- Theorem 015 (monotone ambiguity reduction), CORRECTED
STATEMENT (step 11b, 2026-12-20): the staged form
`Refines (Witnessed P W) P` is ill-typed — Refines shares one
codomain, while Witnessed P W lands in β × γ and P in β. Stated
directly: witnessed equality implies projection equality, so
every witnessed (refined) fibre is contained in the plain fibre
over the same value. This is the content 015 was always meant to
carry; the correction is recorded here and in STATE.md. -/
theorem witnessed_refines_projection {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {a b : α}
    (h : Witnessed P W a = Witnessed P W b) : P a = P b :=
  congrArg Prod.fst h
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
w("results/step11b_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 08 correction — 2026-12-20 (step 11b)
- Step 11's dimensional block FAILED on prod4 (compile rc 1,
  file restored): the staged 015 statement
  `Refines (Witnessed P W) P` is ill-typed (Refines shares one
  codomain; Witnessed lands in beta x gamma, P in beta).
  Step 11b re-stated 015 directly (witnessed equality implies
  projection equality) and landed the full 014 block
  (Refines/refl/trans/fibre-subset) with it. Status:
  {R['dim014_015_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- WL012 and step 11's finite refinement check were unaffected
  (separate file / pure Python; see step 11 receipt).
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
"""
if "## Rev 08 correction" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step11b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
