/-
Step 452: recursive witness refinement, abstract layer (adopted directive
B.6). Core Lean 4.35.0 only; no Mathlib, no custom axioms.
Content: joint (two-stage) witnessed equality implies each stage's
witnessed equality and the plain projection equality (fibre inclusion at
the level of equality relations); task ambiguity is monotone: any pair
still task-ambiguous after refinement was already task-ambiguous at the
earlier stage; and task determination is preserved under refinement (a
stage witness that determines the task is not needed again -- the joint
witness determines it too). These are the abstract monotonicity facts the
engine's finite b_min monotonicity instantiates; the finite counting
statement itself is computationally verified (results/step452_recursive_
refinement.json), not claimed here.
-/

namespace DuoProj452

/-- Joint witnessed equality implies first-stage witnessed equality. -/
theorem joint_wit_eq_imp_stage_wit_eq {α β γ δ : Type} (P : α → β)
    (W1 : α → γ) (W2 : α → δ) (x y : α)
    (h : P x = P y ∧ W1 x = W1 y ∧ W2 x = W2 y) :
    P x = P y ∧ W1 x = W1 y :=
  ⟨h.1, h.2.1⟩

/-- Joint witnessed equality implies the plain projection equality. -/
theorem joint_wit_eq_imp_proj_eq {α β γ δ : Type} (P : α → β)
    (W1 : α → γ) (W2 : α → δ) (x y : α)
    (h : P x = P y ∧ W1 x = W1 y ∧ W2 x = W2 y) :
    P x = P y :=
  h.1

/-- Refinement shrinks task ambiguity: a pair still ambiguous for the
task f after the joint refinement was already ambiguous at stage one. -/
theorem refined_ambiguous_imp_stage_ambiguous {α β γ δ ε : Type}
    (P : α → β) (W1 : α → γ) (W2 : α → δ) (f : α → ε) (x y : α)
    (h : P x = P y ∧ W1 x = W1 y ∧ W2 x = W2 y ∧ f x ≠ f y) :
    P x = P y ∧ W1 x = W1 y ∧ f x ≠ f y :=
  ⟨h.1, h.2.1, h.2.2.2⟩

/-- And it was already ambiguous at the bare projection. -/
theorem refined_ambiguous_imp_proj_ambiguous {α β γ δ ε : Type}
    (P : α → β) (W1 : α → γ) (W2 : α → δ) (f : α → ε) (x y : α)
    (h : P x = P y ∧ W1 x = W1 y ∧ W2 x = W2 y ∧ f x ≠ f y) :
    P x = P y ∧ f x ≠ f y :=
  ⟨h.1, h.2.2.2⟩

/-- Task determination is preserved under refinement: if the first-stage
witness already determines f on each fibre, so does the joint witness. -/
theorem joint_determines_of_stage_determines {α β γ δ ε : Type}
    (P : α → β) (W1 : α → γ) (W2 : α → δ) (f : α → ε)
    (hdet : ∀ x y : α, P x = P y → W1 x = W1 y → f x = f y)
    (x y : α) (hP : P x = P y) (h1 : W1 x = W1 y)
    (h2 : W2 x = W2 y) :
    f x = f y :=
  hdet x y hP h1

/-- Two-stage chain: joint ambiguity implies stage ambiguity implies
projection ambiguity, as one conjunction. -/
theorem ambiguity_chain {α β γ δ ε : Type}
    (P : α → β) (W1 : α → γ) (W2 : α → δ) (f : α → ε) (x y : α)
    (h : P x = P y ∧ W1 x = W1 y ∧ W2 x = W2 y ∧ f x ≠ f y) :
    (P x = P y ∧ W1 x = W1 y ∧ f x ≠ f y) ∧ (P x = P y ∧ f x ≠ f y) :=
  ⟨refined_ambiguous_imp_stage_ambiguous P W1 W2 f x y h,
   refined_ambiguous_imp_proj_ambiguous P W1 W2 f x y h⟩

end DuoProj452

#print axioms DuoProj452.joint_wit_eq_imp_stage_wit_eq
#print axioms DuoProj452.joint_wit_eq_imp_proj_eq
#print axioms DuoProj452.refined_ambiguous_imp_stage_ambiguous
#print axioms DuoProj452.refined_ambiguous_imp_proj_ambiguous
#print axioms DuoProj452.joint_determines_of_stage_determines
#print axioms DuoProj452.ambiguity_chain
