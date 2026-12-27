/-
DUO Matrix Dimensional Projections — Lean formalization, theorems 001-003.
Core Lean 4.35.0 only; no Mathlib, no unproved axioms, no placeholders.
Definitions: a projection is any function P : α → β (the conventional
framework is developed computationally in src/exact_matrix.py; the Lean
project formalizes the fibre/witness theory abstractly).
Corrections recorded (2026-12-20): (1) fibres are predicate-valued
functions rather than set-builder terms — set-builder notation is not
available in the core-only configuration; the predicate form is
definitionally the same object. (2) `Type u` universe form is used —
the starred universe notation is Mathlib syntax, not core Lean.
-/

universe u v w

namespace DuoProj

/-- Observable fibre of `P` over `y`, as a predicate on states. (001 def) -/
def Fibre {α : Type u} {β : Type v} (P : α → β) (y : β) (x : α) : Prop :=
  P x = y

/-- Witness-refined fibre: projecting to `y` with witness value `w`. -/
def RefinedFibre {α : Type u} {β : Type v} {γ : Type w} (P : α → β)
    (W : α → γ) (y : β) (w : γ) (x : α) : Prop :=
  P x = y ∧ W x = w

/-- Witnessed projection `P_w (x) = (P x, W x)`. -/
def Witnessed {α : Type u} {β : Type v} {γ : Type w} (P : α → β)
    (W : α → γ) (x : α) : β × γ :=
  (P x, W x)

/-- Theorem 001: fibre membership is exactly the projection equation. -/
theorem fibre_mem {α : Type u} {β : Type v} (P : α → β) (y : β) (x : α) :
    Fibre P y x ↔ P x = y :=
  Iff.rfl

/-- The projection equivalence relation: `a ∼ b` iff `P a = P b`. -/
def ProjEq {α : Type u} {β : Type v} (P : α → β) (a b : α) : Prop :=
  P a = P b

/-- Theorem 002: `ProjEq P` is an equivalence relation. -/
theorem projEq_equivalence {α : Type u} {β : Type v} (P : α → β) :
    Equivalence (ProjEq P) :=
  ⟨fun _ => rfl, fun h => h.symm, fun h₁ h₂ => h₁.trans h₂⟩

/-- Theorem 003: the witness-refined fibre is contained in the observable
fibre: every state in the refined fibre lies in the plain fibre. -/
theorem refined_fibre_subset {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (y : β) (w : γ) (x : α)
    (hx : RefinedFibre P W y w x) : Fibre P y x :=
  hx.1

/-- Anchor chain, projection side: equal witnessed projections imply equal
numerical projections (same state ⇒ same witnessed projection ⇒ same
numerical projection; the last step is this theorem). -/
theorem witnessed_eq_implies_projection_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {a b : α}
    (h : Witnessed P W a = Witnessed P W b) : P a = P b :=
  congrArg Prod.fst h

end DuoProj

#print axioms DuoProj.fibre_mem
#print axioms DuoProj.projEq_equivalence
#print axioms DuoProj.refined_fibre_subset
#print axioms DuoProj.witnessed_eq_implies_projection_eq
