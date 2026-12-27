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

/-- Theorem 004 (witness-refinement monotonicity): if `W'` is a coarsening
of `W` (i.e. `W' = f ∘ W`), then the `W`-refined fibre is contained in the
`W'`-refined fibre at the transported witness value. Finer witnesses refine
fibres; coarser witnesses can only merge them. -/
theorem refined_fibre_mono {α : Type u} {β : Type v} {γ : Type w} {δ : Type w}
    (P : α → β) (W : α → γ) (W' : α → δ) (f : γ → δ)
    (hf : ∀ x, W' x = f (W x)) (y : β) (wv : γ) (x : α)
    (hx : RefinedFibre P W y wv x) : RefinedFibre P W' y (f wv) x :=
  ⟨hx.1, by rw [hf x, hx.2]⟩

/-- Theorem 005 (joint injectivity ⟺ refined fibres are singletons):
the witnessed projection `x ↦ (P x, W x)` is injective iff every
witness-refined fibre contains at most one state. This is the abstract
reconstruction-uniqueness condition: a decoder, if one exists, is unique
on refined fibres, and refined-fibre singletons are exactly what a
decoder needs. (Existence of a decoder from injectivity is the
choice-dependent direction and is NOT claimed here.) -/
theorem witnessed_injective_iff_refined_singleton
    {α : Type u} {β : Type v} {γ : Type w} (P : α → β) (W : α → γ) :
    (∀ a b, Witnessed P W a = Witnessed P W b → a = b) ↔
    (∀ (y : β) (wv : γ) (a b : α),
      RefinedFibre P W y wv a → RefinedFibre P W y wv b → a = b) := by
  constructor
  · intro h y wv a b ha hb
    exact h a b (Prod.ext (ha.1.trans hb.1.symm) (ha.2.trans hb.2.symm))
  · intro h a b hab
    exact h (P a) (W a) a b ⟨rfl, rfl⟩
      ⟨(congrArg Prod.fst hab).symm, (congrArg Prod.snd hab).symm⟩

/-- Theorem 006 (singleton refined fibres from joint injectivity):
under joint injectivity of `(P, W)`, any two states in the same
witness-refined fibre are equal. -/
theorem refined_fibre_singleton_of_injective
    {α : Type u} {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    (hinj : ∀ a b, Witnessed P W a = Witnessed P W b → a = b)
    (y : β) (wv : γ) (a b : α)
    (ha : RefinedFibre P W y wv a) (hb : RefinedFibre P W y wv b) : a = b :=
  (witnessed_injective_iff_refined_singleton P W).1 hinj y wv a b ha hb

/-- Staged witness for the composition `Q ∘ P`: the first-stage witness
together with the second-stage witness evaluated at the projected state. -/
def StagedWitness {α : Type u} {β : Type v} {γ : Type w} {δ : Type w}
    (P : α → β) (W : α → γ) (V : β → δ) (x : α) : γ × δ :=
  (W x, V (P x))

/-- Theorem 007 (witnessed composition): the witnessed projection of the
composition with the staged witness is the pair of the composed
projection and the staged witness, definitionally. -/
theorem staged_witnessed_eq {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) (V : β → δ) (x : α) :
    Witnessed (Q ∘ P) (StagedWitness P W V) x =
      (Q (P x), (W x, V (P x))) :=
  rfl

/-- Theorem 007b: a state in the staged refined fibre lies in the
first-stage refined fibre (at its own projected value): staging refines,
it never coarsens the first stage. -/
theorem staged_refined_fibre_to_first {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ)
    (V : β → δ) (z : δ) (wv : γ × δ) (x : α)
    (hx : RefinedFibre (Q ∘ P) (StagedWitness P W V) z wv x) :
    RefinedFibre P W (P x) wv.1 x :=
  ⟨rfl, congrArg Prod.fst hx.2⟩

/-- Theorem 007c: staged witnessed equality implies staged-witness
equality and composed-projection equality. (It does NOT imply
first-stage projection equality `P a = P b` — only `Q (P a) = Q (P b)`;
that correction is recorded here rather than claiming the stronger,
false statement.) -/
theorem staged_eq_implies_first_eq {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) (V : β → δ)
    {a b : α}
    (h : Witnessed (Q ∘ P) (StagedWitness P W V) a =
         Witnessed (Q ∘ P) (StagedWitness P W V) b) :
    StagedWitness P W V a = StagedWitness P W V b ∧ Q (P a) = Q (P b) :=
  ⟨congrArg Prod.snd h, congrArg Prod.fst h⟩

/-- Theorem 008 (reversible composition): if `(P, W)` admits a decoder
`D₁` and `(Q, V)` admits a decoder `D₂`, then the staged witnessed
projection of `Q ∘ P` admits the composed decoder
`p ↦ D₁ (D₂ (p.1, p.2.2), p.2.1)`. Exact reconstruction composes. -/
theorem reversible_composition {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) (V : β → δ)
    (D₁ : β × γ → α) (D₂ : δ × δ → β)
    (hD₁ : ∀ x, D₁ (Witnessed P W x) = x)
    (hD₂ : ∀ y, D₂ (Witnessed Q V y) = y) :
    ∃ D : δ × (γ × δ) → α,
      ∀ x, D (Witnessed (Q ∘ P) (StagedWitness P W V) x) = x :=
  ⟨fun p => D₁ (D₂ (p.1, p.2.2), p.2.1), fun x => by
    show D₁ (D₂ (Q (P x), V (P x)), W x) = x
    rw [show D₂ (Q (P x), V (P x)) = P x from hD₂ (P x)]
    exact hD₁ x⟩

end DuoProj

#print axioms DuoProj.reversible_composition
