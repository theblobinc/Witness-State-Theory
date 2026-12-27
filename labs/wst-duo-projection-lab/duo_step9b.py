#!/usr/bin/env python3
"""DUO Lab step 9b (2026-12-20): fix dimensional Lean 012d proof.
Step 9's Prod.ext/congrArg elaboration failed for
joint_witnessed_determines_factors (the file was restored intact;
012a-c were proved in the failed compile's axiom output but are NOT
counted until the whole file compiles). This patch re-proves 012d by
unfolding Witnessed to a literal pair and rewriting components.
Idempotent. Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

def rd(rel):
    return open(os.path.join(LAB, rel)).read()

def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)

ADD = r'''
/-- Theorem 012a (joint witness refines each factor, first): a state in
the refined fibre of the joint witness `(W₁, W₂)` lies in the refined
fibre of `W₁` alone. Adding a witness never enlarges a fibre. -/
theorem joint_refined_subset_first {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (W₁ : α → γ) (W₂ : α → δ)
    (y : β) (w₁ : γ) (w₂ : δ) (x : α)
    (hx : RefinedFibre P (fun x => (W₁ x, W₂ x)) y (w₁, w₂) x) :
    RefinedFibre P W₁ y w₁ x :=
  ⟨hx.1, congrArg Prod.fst hx.2⟩

/-- Theorem 012b (joint witness refines each factor, second). -/
theorem joint_refined_subset_second {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (W₁ : α → γ) (W₂ : α → δ)
    (y : β) (w₁ : γ) (w₂ : δ) (x : α)
    (hx : RefinedFibre P (fun x => (W₁ x, W₂ x)) y (w₁, w₂) x) :
    RefinedFibre P W₂ y w₂ x :=
  ⟨hx.1, congrArg Prod.snd hx.2⟩

/-- Theorem 012c (witness refinement monotonicity): if `W₁` factors
through `W₂` (`W₁ = f ∘ W₂`), then every `W₂`-refined fibre is
contained in a `W₁`-refined fibre: a finer witness refines at least as
much. Ambiguity is monotone non-increasing under witness refinement. -/
theorem witness_refinement_mono {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (W₁ : α → γ) (W₂ : α → δ)
    (f : δ → γ) (hf : ∀ x, W₁ x = f (W₂ x))
    (y : β) (w₂ : δ) (x : α) (hx : RefinedFibre P W₂ y w₂ x) :
    RefinedFibre P W₁ y (f w₂) x :=
  ⟨hx.1, (hf x).trans (congrArg f hx.2)⟩

/-- Theorem 012d: joint witnessed equality implies each factor's
witnessed equality (the joint witnessed projection determines both
factor witnessed projections). Proof corrected in step 9b: unfold
`Witnessed` to the literal pair and rewrite the components (the
step-9 `Prod.ext`/`congrArg` form failed to elaborate). -/
theorem joint_witnessed_determines_factors {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (W₁ : α → γ) (W₂ : α → δ)
    {a b : α}
    (h : Witnessed P (fun x => (W₁ x, W₂ x)) a =
         Witnessed P (fun x => (W₁ x, W₂ x)) b) :
    Witnessed P W₁ a = Witnessed P W₁ b ∧
    Witnessed P W₂ a = Witnessed P W₂ b := by
  have hP : P a = P b := congrArg Prod.fst h
  have hW : (W₁ a, W₂ a) = (W₁ b, W₂ b) := congrArg Prod.snd h
  have h1 : W₁ a = W₁ b := congrArg Prod.fst hW
  have h2 : W₂ a = W₂ b := congrArg Prod.snd hW
  constructor
  · show (P a, W₁ a) = (P b, W₁ b)
    rw [hP, h1]
  · show (P a, W₂ a) = (P b, W₂ b)
    rw [hP, h2]
'''
src = rd("lean/ProjectionFibres.lean")
orig_dim = src
if "joint_refined_subset_first" not in src:
    src = src.replace("\nend DuoProj", ADD + "\nend DuoProj")
    w("lean/ProjectionFibres.lean", src)
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.joint_refined_subset_first
#print axioms DuoProj.joint_refined_subset_second
#print axioms DuoProj.witness_refinement_mono
#print axioms DuoProj.joint_witnessed_determines_factors
"""
w("lean/AxiomCheck6.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck6.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig_dim)
    lean_run("lean/ProjectionFibres.lean")
    R["dim012_status"] = "FAILED-restored"
else:
    R["dim012_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2
R["dim_axiom_out"] = out2[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step9b_dim_lean_output.txt",
  f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 06 correction — 2026-12-20 ~09:40 PCT (run 9, step 9b)
- Dimensional Lean 012 re-attempted with the corrected 012d proof
  (unfold Witnessed, rewrite components). Status: {R['dim012_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
"""
if "Rev 06 correction" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step9b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:800])
