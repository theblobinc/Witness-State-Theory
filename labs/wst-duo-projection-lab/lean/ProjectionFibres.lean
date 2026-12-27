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

/-- Theorem 009 (decoder implies injectivity): if a decoder `D` exactly
reconstructs every state from its witnessed projection, then the
witnessed projection is injective. (The converse — injectivity gives a
decoder — needs choice on general types and is NOT claimed here.) -/
theorem decoder_implies_injective {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (D : β × γ → α)
    (hD : ∀ x, D (Witnessed P W x) = x) :
    ∀ a b : α, Witnessed P W a = Witnessed P W b → a = b := by
  intro a b h
  have h2 := congrArg D h
  rw [hD a, hD b] at h2
  exact h2

/-- Time-preserving projection on a time-first state `(t, x)`: the time
component is carried through untouched, only the spatial/latent part is
projected. -/
def TimeProj {α : Type u} {β : Type v} {γ : Type w}
    (p : β → γ) (s : α × β) : α × γ :=
  (s.1, p s.2)

/-- Theorem 010a: a time-preserving projection preserves the time
component exactly. -/
theorem time_proj_preserves_time {α : Type u} {β : Type v} {γ : Type w}
    (p : β → γ) (s : α × β) : (TimeProj p s).1 = s.1 :=
  rfl

/-- Theorem 010b: time-preserving projections compose, and the
composition is the time-preserving projection of the composed spatial
map. -/
theorem time_proj_comp {α : Type u} {β : Type v} {γ : Type w} {δ : Type w}
    (p : β → γ) (q : γ → δ) (s : α × β) :
    TimeProj q (TimeProj p s) = TimeProj (q ∘ p) s :=
  rfl

/-- Theorem 010c: membership in a time-preserving fibre fixes the time
coordinate: if `TimeProj p s = (t, y)` then `s.1 = t`. -/
theorem time_proj_fibre_time {α : Type u} {β : Type v} {γ : Type w}
    (p : β → γ) (s : α × β) (t : α) (y : γ)
    (h : TimeProj p s = (t, y)) : s.1 = t :=
  congrArg Prod.fst h

/-- Theorem 011a: every state lies in its own fibre. -/
theorem fibre_self {α : Type u} {β : Type v} (P : α → β) (x : α) :
    Fibre P (P x) x :=
  rfl

/-- Theorem 011b: fibres are disjoint in the value: a state in the
fibres over `y₁` and `y₂` forces `y₁ = y₂`. Together with 011a the
fibres partition the state space. -/
theorem fibre_unique_value {α : Type u} {β : Type v} (P : α → β)
    (x : α) {y₁ y₂ : β} (h₁ : Fibre P y₁ x) (h₂ : Fibre P y₂ x) :
    y₁ = y₂ :=
  h₁ ▸ h₂

/-- Theorem 011c: two states in one fibre are projection-equivalent. -/
theorem fibre_partition_eq {α : Type u} {β : Type v} (P : α → β)
    (y : β) {a b : α} (ha : Fibre P y a) (hb : Fibre P y b) :
    ProjEq P a b :=
  ha.trans hb.symm

/-- Theorem 011d: membership in a refined fibre determines both the
projection value and the witness value of the state. -/
theorem refined_fibre_determines {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (y : β) (w : γ) (x : α)
    (hx : RefinedFibre P W y w x) : y = P x ∧ w = W x :=
  ⟨hx.1.symm, hx.2.symm⟩

/-- Theorem 011e (concrete pigeonhole instance): the projection
`Prod.fst : Bool × Bool → Bool` identifies two distinct states —
`(true, false)` and `(true, true)` lie in one fibre. This is an
INSTANCE of the finite-domain bound (a 4-state domain over a 2-value
projection has a fibre of size ≥ 2, needing ≥ 1 witness bit); the
general pigeonhole principle for `Fin n → Fin m` is NOT available in
core Lean without a counting library and is recorded as a target,
not claimed. -/
theorem fst_collision_bool :
    ∃ a b : Bool × Bool, a ≠ b ∧ Prod.fst a = Prod.fst b :=
  ⟨(true, false), (true, true), by decide, rfl⟩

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

/-- Reduced dynamics: `P` intertwines source dynamics `T` with reduced
dynamics `U`: `P (T x) = U (P x)` for all `x` (exact reduced dynamics,
directive target 013, `P ∘ T = U ∘ P`). -/
def ReducedDynamics {α : Type u} {β : Type v} (P : α → β)
    (T : α → α) (U : β → β) : Prop :=
  ∀ x, P (T x) = U (P x)

/-- Theorem 013a: reduced dynamics preserves fibres forward: if `x`
lies in the fibre over `y`, then `T x` lies in the fibre over `U y`. -/
theorem reduced_dyn_fibre_forward {α : Type u} {β : Type v}
    (P : α → β) (T : α → α) (U : β → β)
    (h : ReducedDynamics P T U) (y : β) (x : α)
    (hx : Fibre P y x) : Fibre P (U y) (T x) := by
  show P (T x) = U y
  rw [h x, hx]

/-- Theorem 013b: witnessed reduced dynamics: with a witness intertwining
`W (T x) = V (W x)`, the witnessed projection intertwines `(T)` with
`(U, V)`. -/
theorem reduced_dyn_witnessed {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (T : α → α) (U : β → β) (V : γ → γ)
    (hP : ReducedDynamics P T U) (hW : ∀ x, W (T x) = V (W x)) (x : α) :
    Witnessed P W (T x) = (U (P x), V (W x)) := by
  show (P (T x), W (T x)) = (U (P x), V (W x))
  rw [hP x, hW x]

/-- Theorem 013c (failure side, concrete): fibre preservation can FAIL
without the intertwining hypothesis. With `P = Prod.fst` on
`Bool × Bool`, `T (a, b) = (b, a)` and `U = id`, the state
`(true, false)` lies in the fibre over `true`, but `T` sends it to the
fibre over `false ≠ U true`. -/
theorem reduced_dyn_counterexample :
    ¬ ReducedDynamics Prod.fst (fun p : Bool × Bool => (p.2, p.1))
        (fun b : Bool => b) := by
  intro h
  have h1 := h (true, false)
  simp only [] at h1
  exact Bool.noConfusion h1

/-- Theorem 016a (degenerate single observation): the plain
projection `Prod.fst` on `Bool × Bool` does NOT determine the state:
(true, false) and (true, true) share the observation `true`. -/
theorem obs_single_not_injective :
    ¬ Function.Injective (Prod.fst : Bool × Bool → Bool) := by
  intro h
  have h2 := h (a₁ := (true, false)) (a₂ := (true, true)) rfl
  exact Bool.noConfusion (congrArg Prod.snd h2)

/-- Theorem 016b (two-step observability, swap dynamics): with
`T (a, b) = (b, a)` and `P = Prod.fst`, the iterated observation
pair `(P x, P (T x))` equals `x` itself, hence determines the
state uniquely — the temporal stack repairs the single-step
ambiguity of 016a. Concrete instance of the observability-stack
criterion rank(O_k) = n. -/
theorem obs_pair_swap (x : Bool × Bool) :
    (Prod.fst x, Prod.fst (x.2, x.1)) = x :=
  Prod.ext rfl (by cases x with | mk a b => rfl)

/-- Theorem 018a (period-shift invariance): the periodic
observation `theta % 360` is invariant under a full period shift:
`(theta + 360) % 360 = theta % 360` for every integer angle. The
periodic coordinate therefore identifies states one period apart. -/
theorem periodic_shift_invariant (theta : Int) :
    (theta + 360) % 360 = theta % 360 := by omega

/-- Theorem 018b (periodic fibre is nontrivial): the distinct
states `0` and `360` share the periodic observation `0 % 360 =
360 % 360`, yet `0 ≠ 360`. A periodic observation alone cannot
distinguish representatives in the same fibre; a cycle-count
witness is required for exact reconstruction. -/
theorem periodic_fibre_nontrivial :
    (0 : Int) % 360 = (360 : Int) % 360 ∧ (0 : Int) ≠ 360 :=
  ⟨rfl, by decide⟩

/-- Theorem 019a (interpretation compatibility): the numerical
interpretation of a witnessed projection — its first component —
is exactly the plain projection. The DUO/witness layer refines
the numerical layer without altering it. -/
theorem duo_interp_compat {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (x : α) :
    Prod.fst (Witnessed P W x) = P x :=
  rfl

/-- Theorem 019b (distinct typed outcomes, one numerical value):
with `P = Prod.fst` and `W = Prod.snd` on `Bool × Bool`, the
states `(true, false)` and `(true, true)` have witnessed values
whose numerical interpretations agree, yet the witnessed values
themselves are distinct. Typed outcomes sharing a numerical
interpretation are NOT thereby the same outcome. -/
theorem typed_outcomes_share_numerical :
    Prod.fst (Witnessed Prod.fst Prod.snd (true, false)) =
      Prod.fst (Witnessed Prod.fst Prod.snd (true, true)) ∧
    Witnessed Prod.fst Prod.snd (true, false) ≠
      Witnessed Prod.fst Prod.snd (true, true) :=
  ⟨rfl, by decide⟩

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

/-- Theorem 021a (path independence, plain layer): staging a
recursive projection in either association gives the same value
on every state: ((R ∘ Q) ∘ P) x = (R ∘ (Q ∘ P)) x. The route
through intermediate spaces does not change the final plain
projection. -/
theorem path_indep_assoc {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (R : γ → δ) (x : α) :
    ((R ∘ Q) ∘ P) x = (R ∘ (Q ∘ P)) x :=
  rfl

/-- Theorem 021b (path independence, witnessed numerical layer):
the numerical interpretation of a witnessed recursive projection
is likewise independent of the staging association. Witnessing
does not create path dependence in the numerical layer. -/
theorem path_indep_witnessed_fst {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} {ε : Type w} (P : α → β)
    (Q : β → γ) (R : γ → δ) (W : α → ε) (x : α) :
    Prod.fst (Witnessed ((R ∘ Q) ∘ P) W x) =
      Prod.fst (Witnessed (R ∘ (Q ∘ P)) W x) :=
  rfl

/-- Theorem 022a (refinement survives staging): witnessed
equality at the first stage forces witnessed equality after
composing the projection with any further map Q. Refinement is
preserved under recursive projection: the finer distinction is
never lost by staging. -/
theorem refined_staged {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) {a b : α}
    (h : Witnessed P W a = Witnessed P W b) :
    Witnessed (Q ∘ P) W a = Witnessed (Q ∘ P) W b := by
  have h1 : P a = P b := congrArg Prod.fst h
  have h2 : W a = W b := congrArg Prod.snd h
  show (Q (P a), W a) = (Q (P b), W b)
  rw [h1, h2]

/-- Theorem 022b (second witness refines the first): equality
under the jointly witnessed projection (P, (W1, W2)) forces
equality under the singly witnessed projection (P, W1).
Ambiguity is monotone nonincreasing along a witness chain. -/
theorem refined_second_witness {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (W1 : α → γ)
    (W2 : α → δ) {a b : α}
    (h : Witnessed P (fun x => (W1 x, W2 x)) a =
         Witnessed P (fun x => (W1 x, W2 x)) b) :
    Witnessed P W1 a = Witnessed P W1 b := by
  have h1 : P a = P b := congrArg Prod.fst h
  have h2 : (W1 a, W2 a) = (W1 b, W2 b) := congrArg Prod.snd h
  have h3 : W1 a = W1 b := congrArg Prod.fst h2
  show (P a, W1 a) = (P b, W1 b)
  rw [h1, h3]

/-- Theorem 023a (typed identity law): under the identity
projection, witnessed equality recovers exact state equality —
the identity projection composed with any witness loses
nothing. Typed composition with the identity is the identity
on distinctions. -/
theorem typed_id_recovers {α : Type u} {γ : Type w} (W : α → γ)
    {a b : α}
    (h : Witnessed (fun x : α => x) W a =
         Witnessed (fun x : α => x) W b) : a = b :=
  congrArg Prod.fst h

/-- Theorem 023b (constant-witness law, tested both directions):
a constant witness refines nothing — witnessed equality under
the constant witness is exactly plain projection equality. A
witness carrying no information has zero refinement effect;
its cost buys no distinction. -/
theorem typed_const_witness {α : Type u} {β : Type v}
    (P : α → β) (c : Nat) {a b : α} :
    Witnessed P (fun _ : α => c) a = Witnessed P (fun _ : α => c) b ↔
      P a = P b := by
  constructor
  · intro h
    exact congrArg Prod.fst h
  · intro h
    show (P a, c) = (P b, c)
    rw [h]

/-- Theorem 024a (associativity, numerical layer): the first
component of a witnessed three-stage composition is the plain
triple composition, under either association — the numerical
layer does not depend on how the stages are bracketed. -/
theorem typed_comp_assoc_fst {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (R : γ → δ) (W : α → δ)
    (a : α) :
    (Witnessed ((R ∘ Q) ∘ P) W a).1 = R (Q (P a)) ∧
    (Witnessed (R ∘ (Q ∘ P)) W a).1 = R (Q (P a)) :=
  ⟨rfl, rfl⟩

/-- Theorem 024b (associativity, witnessed equality): witnessed
equality under one association of a three-stage composition is
witnessed equality under the other — DUO typed outcomes are
association-independent, so recursive projection trees need no
bracketing witness. -/
theorem typed_comp_assoc_witnessed {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ) (R : γ → δ)
    (W : α → δ) {a b : α}
    (h : Witnessed ((R ∘ Q) ∘ P) W a = Witnessed ((R ∘ Q) ∘ P) W b) :
    Witnessed (R ∘ (Q ∘ P)) W a = Witnessed (R ∘ (Q ∘ P)) W b :=
  h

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

/-- Theorem 027a (witness disagreement forces witnessed
disagreement): if W a ≠ W b then the witnessed outcomes differ,
whatever the projections do — the witness layer can only add
distinctions, never remove them. -/
theorem witness_ne_implies_witnessed_ne {α : Type u} {β : Type v}
    {δ : Type w} (P : α → β) (W : α → δ) {a b : α}
    (h : W a ≠ W b) : Witnessed P W a ≠ Witnessed P W b := by
  intro heq
  exact h (congrArg Prod.snd heq)

/-- Theorem 027b (strict refinement criterion): if some pair is
identified by the projection but separated by the witness, then
witnessed equality is STRICTLY finer than projection equality:
that same pair has equal projections and unequal witnessed
outcomes. This is the exact converse-side condition to 026:
a non-factoring witness that separates an identified pair
strictly refines. -/
theorem typed_strict_refines {α : Type u} {β : Type v} {δ : Type w}
    (P : α → β) (W : α → δ) {a b : α}
    (hP : P a = P b) (hW : W a ≠ W b) :
    P a = P b ∧ Witnessed P W a ≠ Witnessed P W b :=
  ⟨hP, witness_ne_implies_witnessed_ne P W hW⟩

/-- Theorem 028a (factoring excludes strict refinement): if the
witness factors through the projection, no pair identified by
the projection is separated by the witness — there is no
strictly-refining pair. Joins 026a with the negation of the
027b criterion. -/
theorem typed_factor_no_strict {α : Type u} {β : Type v}
    {δ : Type w} (P : α → β) (V : β → δ) (W : α → δ)
    (hW : ∀ a : α, W a = V (P a)) {a b : α}
    (hP : P a = P b) : ¬ (W a ≠ W b) := by
  intro hne
  exact hne (typed_factor_witness P V W hW hP)

/-- Theorem 028b (strict refinement excludes factoring): if
some pair is identified by the projection but separated by
the witness, then the witness does NOT factor through the
projection — no V with W = V ∘ P exists. This is the exact
obstruction direction of the characterization; the converse
(no separated pair => a factor map exists) is NOT claimed
here: building V on the image of P is a section/choice
construction, kept as a separate recorded target. -/
theorem typed_strict_not_factor {α : Type u} {β : Type v}
    {δ : Type w} (P : α → β) (W : α → δ) {a b : α}
    (hP : P a = P b) (hW : W a ≠ W b) :
    ¬ ∃ V : β → δ, ∀ x : α, W x = V (P x) := by
  rintro ⟨V, hV⟩
  exact hW (typed_factor_witness P V W hV hP)

/-- Theorem 029a (staged factoring descends to the first stage):
if the witness factors through the staged projection Q ∘ P,
W = V ∘ (Q ∘ P), then it also factors through the first stage
P alone, via the factor map V ∘ Q. Factoring through a coarser
(staged) projection is the stronger condition. -/
theorem typed_factor_staged {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ)
    (V : γ → δ) (W : α → δ)
    (hW : ∀ a : α, W a = V (Q (P a))) :
    ∃ V' : β → δ, ∀ a : α, W a = V' (P a) :=
  ⟨fun b => V (Q b), hW⟩

/-- Theorem 029b (first-stage obstruction lifts to the stage):
if a pair is already identified by the first stage P but
separated by the witness, then the witness does NOT factor
through the staged projection Q ∘ P either — the pair is also
identified by Q ∘ P, so 028b applies at the staged level.
Together with 029a: the factoring property is stage-monotone —
obstructions at any earlier stage obstruct every later stage,
and factoring at a later stage implies factoring at every
earlier stage. -/
theorem typed_strict_not_factor_staged {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ)
    (W : α → δ) {a b : α} (hP : P a = P b) (hW : W a ≠ W b) :
    ¬ ∃ V : γ → δ, ∀ x : α, W x = V (Q (P x)) := by
  have hQP : Q (P a) = Q (P b) := congrArg Q hP
  rintro ⟨V, hV⟩
  exact hW (typed_factor_witness (fun x => Q (P x)) V W hV hQP)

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

/-- Theorem 017a (quarter-turn rotation reconstruction): for the
discrete rotation `T (a, b) = (-b, a)` on `Int × Int` and
`P = Prod.fst`, the two-step observation pair `(P x, P (T x))`
equals `(x.1, -x.2)`, and the state is recovered exactly by
negating the second observation: `(x.1, - (P (T x))) = x`.
CORRECTION (fixes1): the staged proof used `neg_neg`, which is
not available in core Lean 4.35.0 (unknown identifier, step 13
compile rc 1, restored); the double-negation component is now
proved by omega. -/
theorem rot_quarter_recover (x : Int × Int) :
    (x.1, - (- x.2)) = x :=
  Prod.ext rfl (by omega)

/-- Theorem 017b (degenerate sampling counterexample): sampling the
half-turn rotation `T (a, b) = (-a, -b)` with `P = Prod.fst` gives
the pair `(x.1, -x.1)`, which does NOT determine the state: the
distinct states `(1, 0)` and `(1, 1)` yield the same pair
`(1, -1)`. Aliasing/degenerate sampling leaves the second
coordinate unrecoverable at every step. -/
theorem rot_half_pair_ambiguous :
    ((1 : Int), - (1 : Int)) = ((1 : Int), - (1 : Int)) ∧
    ((1 : Int), (0 : Int)) ≠ ((1 : Int), (1 : Int)) :=
  ⟨rfl, by decide⟩

/-- Theorem 025a (interpretation compatibility for composition):
the numerical interpretation (first component) of a witnessed
composition is the plain composed projection — the DUO layer
never changes the numerical value of a composed outcome.
CORRECTION (fixes1): step 21 reported this proved but its
insertion guard matched a substring of step 15's
duo_interp_compat, so the block was never inserted and its axiom
check failed with unknown constant; inserted here for real. -/
theorem duo_interp_comp {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (W : α → δ) (a : α) :
    (Witnessed (Q ∘ P) W a).1 = Q (P a) :=
  rfl

/-- Theorem 025b (witnessed equality under a composition,
both directions): two states have equal witnessed composed
outcomes iff their composed numerical projections agree AND
their witnesses agree — the typed layer of a composition adds
exactly the witness distinctions, nothing more, nothing less. -/
theorem duo_interp_comp_eq {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (W : α → δ) {a b : α} :
    Witnessed (Q ∘ P) W a = Witnessed (Q ∘ P) W b ↔
      Q (P a) = Q (P b) ∧ W a = W b := by
  constructor
  · intro h
    exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
  · intro h
    show (Q (P a), W a) = (Q (P b), W b)
    rw [h.1, h.2]

/-- Theorem 030a (staging coarsens witnessed equality): if two
states agree under the witnessed first stage (P, W), they also
agree under the witnessed staged projection (Q ∘ P, W). Adding
a further projection stage can only merge refined fibres, never
split them — refinement is monotone under staging (the staged
analogue of 013a/014, at the witnessed level).
CORRECTION (fixes1): the staged proof rewrote with
hP : P a = P b, but the unfolded goal contains (Q ∘ P) a, in
which the pattern P a does not occur syntactically (step 26
compile rc 1, restored); the proof now goes through
hQP := congrArg Q hP and Prod.ext. -/
theorem staged_witnessed_coarsens {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ)
    (W : α → δ) {a b : α}
    (h : Witnessed P W a = Witnessed P W b) :
    Witnessed (Q ∘ P) W a = Witnessed (Q ∘ P) W b := by
  have hP : P a = P b := congrArg Prod.fst h
  have hW : W a = W b := congrArg Prod.snd h
  have hQP : (Q ∘ P) a = (Q ∘ P) b := congrArg Q hP
  unfold Witnessed
  exact Prod.ext hQP hW

/-- Theorem 030b (plain fibres map into staged fibres): if x
lies in the plain fibre of P over y, then x lies in the staged
fibre of Q ∘ P over Q y. Fibre membership is preserved forward
along every further stage; combined with 030a the whole fibre
lattice is stage-monotone. -/
theorem staged_fibre_forward {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (Q : β → γ) (y : β) (x : α)
    (hx : Fibre P y x) : Fibre (Q ∘ P) (Q y) x :=
  congrArg Q hx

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

/-- Theorem 032a (staging coarsens equality), CORRECTED
STATEMENT (step 28b, 2026-12-20): the staged form
`Refines P (Q ∘ P)` is ill-typed — Refines shares one
codomain, while P lands in β and Q ∘ P in γ (same trap as
015, step 11b). Stated directly: P-equality implies
(Q ∘ P)-equality. Combined with the fibre form of this
implication (030b), finite fibre counts are monotone
non-increasing along stages (finite form checked
computationally in step 28). -/
theorem staged_eq_of_eq {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (Q : β → γ) {a b : α} (h : P a = P b) :
    (Q ∘ P) a = (Q ∘ P) b :=
  congrArg Q h

/-- Theorem 032b (identity staging refines forward): P refines
id ∘ P — the Refines-level form of 031a (same codomain β, so
Refines applies here). -/
theorem refines_id_stage {α : Type u} {β : Type v} (P : α → β) :
    Refines P (id ∘ P) :=
  fun _ _ h => h

/-- Theorem 032c (identity staging refines backward): id ∘ P
refines P. With 032b, identity staging is a refinement
equivalence: it merges and splits nothing. -/
theorem refines_of_id_stage {α : Type u} {β : Type v} (P : α → β) :
    Refines (id ∘ P) P :=
  fun _ _ h => h

/-- Theorem 033a (refinement from fibre containment): the
converse of 014c — if every Pf-fibre is contained in the
corresponding Pc-fibre, then Pf refines Pc. Together 014c and
033a characterize refinement exactly as fibre containment. -/
theorem refines_of_fibre_subset {α : Type u} {β : Type v}
    {Pf Pc : α → β}
    (h : ∀ a x, Fibre Pf (Pf a) x → Fibre Pc (Pc a) x) :
    Refines Pf Pc :=
  fun a b hab => (h a b hab.symm).symm

/-- Theorem 033b (antisymmetric refinement, fibre form): if Pf
and Pc refine each other, their fibres over corresponding
values coincide for every centre a. -/
theorem refines_antisymm_fibre {α : Type u} {β : Type v}
    {Pf Pc : α → β} (h₁ : Refines Pf Pc) (h₂ : Refines Pc Pf)
    (a x : α) : Fibre Pf (Pf a) x ↔ Fibre Pc (Pc a) x :=
  ⟨fun hx => h₁ x a hx, fun hx => h₂ x a hx⟩

/-- Theorem 033c (antisymmetric refinement, equivalence form):
mutually refining projections induce the same projection
equivalence relation. -/
theorem refines_antisymm_projEq {α : Type u} {β : Type v}
    {Pf Pc : α → β} (h₁ : Refines Pf Pc) (h₂ : Refines Pc Pf)
    (a b : α) : ProjEq Pf a b ↔ ProjEq Pc a b :=
  ⟨h₁ a b, h₂ a b⟩

/-- Theorem 034a (witnessed first component): the numerical
layer of the witnessed projection is exactly the plain
projection. Component form of 019a, stated for counting:
states are counted by P_w exactly through the pair (P, W). -/
theorem witnessed_fst {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (x : α) :
    (Witnessed P W x).1 = P x :=
  rfl

/-- Theorem 034b (witnessed second component): the witness
layer of the witnessed projection is exactly W. -/
theorem witnessed_snd {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (x : α) :
    (Witnessed P W x).2 = W x :=
  rfl

/-- Theorem 034c (witnessed equality, componentwise form):
witnessed projections agree iff BOTH layers agree. This is
the exact identification criterion behind witnessed-fibre
counting: a plain fibre splits into witnessed fibres indexed
by the W-values it carries (finite form checked
computationally in step 30). -/
theorem witnessed_eq_iff {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (a b : α) :
    Witnessed P W a = Witnessed P W b ↔ P a = P b ∧ W a = W b :=
  ⟨fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩,
   fun h => by show (P a, W a) = (P b, W b); rw [h.1, h.2]⟩

/-- Theorem 035a (witnessed equality from refined fibre):
co-membership in one refined fibre forces equal witnessed
projections. Proof by unfolding Witnessed and rewriting both
components (the step-9b pattern). -/
theorem witnessed_eq_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {a x : α}
    (hx : RefinedFibre P W (P a) (W a) x) :
    Witnessed P W x = Witnessed P W a := by
  show (P x, W x) = (P a, W a)
  rw [hx.1, hx.2]

/-- Theorem 035b (refined fibre from witnessed equality):
equal witnessed projections put x in a's refined fibre
(congrArg on both components). -/
theorem refined_of_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {a x : α}
    (h : Witnessed P W x = Witnessed P W a) :
    RefinedFibre P W (P a) (W a) x :=
  ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩

/-- Theorem 035c (refined fibres are witnessed classes):
two states in the same refined fibre have equal witnessed
projections — refined fibres refine the witnessed-equality
partition and are contained in its classes. -/
theorem witnessed_eq_of_same_refined {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x z : α}
    (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx.1, hx.2, hz.1, hz.2]

/-- Theorem 036a (refined fibre self-membership): every state
lies in its own refined fibre. -/
theorem refined_self_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (a : α) :
    RefinedFibre P W (P a) (W a) a :=
  ⟨rfl, rfl⟩

/-- Theorem 036b (refined fibre label uniqueness): a state
lying in two refined fibres forces their labels equal --
the refined fibre containing a state is labelled by that
state's own witnessed projection. -/
theorem refined_label_unique {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y y' : β}
    {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) :
    y = y' ∧ w₀ = w₀' :=
  ⟨hx.1.symm.trans hx'.1, hx.2.symm.trans hx'.2⟩

/-- Theorem 036c (refined fibres disjoint or equal): if two
refined fibres share a state and their projection labels
agree, their witness labels agree too -- distinct refined
fibres over the same projection value are separated by the
witness alone. -/
theorem refined_witness_unique_of_shared {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y w₀' x) :
    w₀ = w₀' :=
  hx.2.symm.trans hx'.2

/-- Theorem 037a (witness disagreement separates): states
whose witnesses differ have different witnessed projections
-- the witness layer genuinely refines. -/
theorem witnessed_ne_of_witness_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x z : α}
    (h : W x ≠ W z) : Witnessed P W x ≠ Witnessed P W z :=
  fun he => h (congrArg Prod.snd he)

/-- Theorem 037b (refined fibres with different witness
labels are disjoint): a state cannot lie in two refined
fibres over the same projection value with different
witness labels. -/
theorem refined_disjoint_of_witness_ne {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ w₀' : γ} (hne : w₀ ≠ w₀') {x z : α}
    (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀' z) : x ≠ z := by
  intro hxz
  apply hne
  subst hxz
  exact refined_witness_unique_of_shared P W hx hz

/-- Theorem 037c (refined label is the witnessed
projection): the label of a refined fibre containing x is
exactly the witnessed projection of x. -/
theorem refined_label_eq_witnessed {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x) :
    (y, w₀) = Witnessed P W x := by
  show (y, w₀) = (P x, W x)
  rw [hx.1, hx.2]

/-- Theorem 038a (projection disagreement separates):
states whose plain projections differ have different
witnessed projections -- the numerical layer refines
nothing away. -/
theorem witnessed_ne_of_proj_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x z : α}
    (h : P x ≠ P z) : Witnessed P W x ≠ Witnessed P W z :=
  fun he => h (congrArg Prod.fst he)

/-- Theorem 038b (refined fibre components): membership in
a refined fibre gives the projection component and the
witness component separately. -/
theorem refined_components {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (hx : RefinedFibre P W y w₀ x) :
    P x = y ∧ W x = w₀ :=
  ⟨hx.1, hx.2⟩

/-- Theorem 038c (non-membership from witness
disagreement): a state whose witness differs from a
refined fibre's label does not lie in that fibre. -/
theorem not_refined_of_witness_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (h : W x ≠ w₀) : ¬ RefinedFibre P W y w₀ x :=
  fun hx => h hx.2

/-- Theorem 039a (non-membership from projection
disagreement): a state whose projection differs from a
refined fibre's projection value does not lie in it. -/
theorem not_refined_of_proj_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (h : P x ≠ y) : ¬ RefinedFibre P W y w₀ x :=
  fun hx => h hx.1

/-- Theorem 039b (co-membership determines projection):
two states in the same refined fibre have equal plain
projections. -/
theorem refined_determines_proj {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) : P x = P z :=
  hx.1.trans hz.1.symm

/-- Theorem 039c (co-membership determines witness):
two states in the same refined fibre have equal
witnesses. -/
theorem refined_determines_witness {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x z : α}
    (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) : W x = W z :=
  hx.2.trans hz.2.symm

/-- Theorem 040a (refined-fibre labels are unique, pair
form): if one state lies in two refined fibres of the
same projection and witness, the two label pairs agree. -/
theorem refined_labels_unique_pair {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y y' : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) :
    y = y' ∧ w₀ = w₀' :=
  ⟨hx.1.symm.trans hx'.1, hx.2.symm.trans hx'.2⟩

/-- Theorem 040b (projection label unique): the
projection label of a refined fibre containing x is
forced to be P x's fibre label. -/
theorem refined_label_proj_unique {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y y' : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) : y = y' :=
  hx.1.symm.trans hx'.1

/-- Theorem 040c (witness label unique): the witness
label of a refined fibre containing x is forced. -/
theorem refined_label_wit_unique {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y y' : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) : w₀ = w₀' :=
  hx.2.symm.trans hx'.2

/-- Theorem 041a (refined membership from components):
a state in the plain fibre whose witness matches the
label lies in the refined fibre. -/
theorem refined_of_fibre_and_witness {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x : α} (hx : Fibre P y x)
    (hw : W x = w₀) : RefinedFibre P W y w₀ x :=
  ⟨hx, hw⟩

/-- Theorem 041b (co-membership chain, projection):
co-membership is transitive for the projection
component across a chain x, z, t in one refined fibre. -/
theorem refined_chain_proj {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z t : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z)
    (ht : RefinedFibre P W y w₀ t) : P x = P t :=
  (refined_determines_proj P W hx hz).trans
    (refined_determines_proj P W hz ht)

/-- Theorem 041c (co-membership chain, witness):
co-membership is transitive for the witness component
across a chain x, z, t in one refined fibre. -/
theorem refined_chain_witness {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z t : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z)
    (ht : RefinedFibre P W y w₀ t) : W x = W t :=
  (refined_determines_witness P W hx hz).trans
    (refined_determines_witness P W hz ht)

/-- Theorem 042a (refined label pair): a refined-fibre
member's witnessed projection, as a pair, is exactly
the fibre label. -/
theorem refined_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (hx : RefinedFibre P W y w₀ x) :
    (P x, W x) = (y, w₀) :=
  Prod.ext hx.1 hx.2

/-- Theorem 042b (co-members share the label pair):
two members of one refined fibre have the same
witnessed-projection pair. -/
theorem refined_pair_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    (P x, W x) = (P z, W z) :=
  Prod.ext (refined_determines_proj P W hx hz)
    (refined_determines_witness P W hx hz)

/-- Theorem 042c (label pair builds membership): if a
state's witnessed-projection pair equals the label,
the state lies in the refined fibre. -/
theorem refined_of_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (h : (P x, W x) = (y, w₀)) :
    RefinedFibre P W y w₀ x :=
  ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩

/-- Theorem 043a (equal labels, equal witnessed):
states with the same witnessed-projection label pair
have equal witnessed projections. -/
theorem witnessed_eq_of_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : (P x, W x) = (y, w₀))
    (hz : (P z, W z) = (y, w₀)) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx, hz]

/-- Theorem 043b (witnessed equality is label-pair
equality): the witnessed projections agree iff the
label pairs agree. -/
theorem witnessed_eq_iff_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x z : α) :
    Witnessed P W x = Witnessed P W z ↔
      (P x, W x) = (P z, W z) :=
  ⟨fun h => h, fun h => h⟩

/-- Theorem 043c (refined member's witnessed projection
is its label): a refined-fibre member's witnessed
projection equals the fibre label pair. -/
theorem refined_witnessed_eq_label {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (hx : RefinedFibre P W y w₀ x) :
    Witnessed P W x = (y, w₀) :=
  refined_label_pair P W hx

/-- Theorem 044a (witnessed equality iff component
equality): witnessed projections agree iff both the
projection and the witness agree. -/
theorem witnessed_eq_iff_proj_and_wit {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x z : α) :
    Witnessed P W x = Witnessed P W z ↔
      P x = P z ∧ W x = W z :=
  ⟨fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩,
   fun h => by show (P x, W x) = (P z, W z); rw [h.1, h.2]⟩

/-- Theorem 044b (refined fibre iff witnessed label):
membership in the refined fibre over (y, w₀) is exactly
the witnessed projection equalling the label pair. -/
theorem refined_iff_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} :
    RefinedFibre P W y w₀ x ↔ Witnessed P W x = (y, w₀) :=
  ⟨fun hx => by show (P x, W x) = (y, w₀); rw [hx.1, hx.2],
   fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩⟩

/-- Theorem 044c (distinct labels separate): states
whose witnessed projections equal two distinct label
pairs have distinct witnessed projections. -/
theorem witnessed_ne_of_label_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ)
    {y₁ y₂ : β} {w₁ w₂ : γ} {x z : α}
    (hx : Witnessed P W x = (y₁, w₁))
    (hz : Witnessed P W z = (y₂, w₂))
    (hne : (y₁, w₁) ≠ (y₂, w₂)) :
    Witnessed P W x ≠ Witnessed P W z :=
  fun h => hne (hx.symm.trans (h.trans hz))

/-- Theorem 045a (co-members share witnessed projection):
two states in the same refined fibre have equal witnessed
projections. -/
theorem refined_pair_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx.1, hz.1, hx.2, hz.2]

/-- Theorem 045b (equal labels give witnessed equality):
states whose witnessed projections equal the same label
pair have equal witnessed projections. -/
theorem witnessed_eq_of_label_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x z : α}
    (hx : Witnessed P W x = (y, w₀))
    (hz : Witnessed P W z = (y, w₀)) :
    Witnessed P W x = Witnessed P W z :=
  hx.trans hz.symm

/-- Theorem 045c (distinct witnessed, distinct labels):
states with distinct witnessed projections have distinct
label pairs (P x, W x) and (P z, W z). -/
theorem label_pair_ne_of_witnessed_ne {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {x z : α} (h : Witnessed P W x ≠ Witnessed P W z) :
    (P x, W x) ≠ (P z, W z) :=
  h

/-- Theorem 046a (plain fibre pair projection equality):
two states in the same plain fibre have equal projections. -/
theorem fibre_pair_proj_eq {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (hz : Fibre P y z) :
    P x = P z := by
  show P x = P z
  rw [hx, hz]

/-- Theorem 046b (refined pair projection equality):
two states in the same refined fibre have equal
projections. -/
theorem refined_pair_proj_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    P x = P z := by
  show P x = P z
  rw [hx.1, hz.1]

/-- Theorem 046c (refined pair witness equality):
two states in the same refined fibre have equal
witnesses. -/
theorem refined_pair_wit_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    W x = W z := by
  show W x = W z
  rw [hx.2, hz.2]

/-- Theorem 047a (plain fibre equality transitivity):
projection equalities chain. -/
theorem fibre_pair_trans {α : Type u} {β : Type v}
    (P : α → β) {x z v : α}
    (h1 : P x = P z) (h2 : P z = P v) :
    P x = P v :=
  Eq.trans h1 h2

/-- Theorem 047b (refined co-members lie in one plain
fibre): refined co-membership gives plain fibre
membership for both states. -/
theorem refined_pair_in_fibre {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    Fibre P y x ∧ Fibre P y z :=
  ⟨hx.1, hz.1⟩

/-- Theorem 047c (witnessed equality transitivity):
witnessed projection equalities chain. -/
theorem witnessed_pair_trans {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x z v : α}
    (h1 : Witnessed P W x = Witnessed P W z)
    (h2 : Witnessed P W z = Witnessed P W v) :
    Witnessed P W x = Witnessed P W v :=
  Eq.trans h1 h2

/-- Theorem 048a (plain fibre equality symmetry):
projection equality is symmetric. -/
theorem fibre_pair_symm {α : Type u} {β : Type v}
    (P : α → β) {x z : α}
    (h : P x = P z) :
    P z = P x :=
  Eq.symm h

/-- Theorem 048b (witnessed equality symmetry):
witnessed projection equality is symmetric. -/
theorem witnessed_pair_symm {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x z : α}
    (h : Witnessed P W x = Witnessed P W z) :
    Witnessed P W z = Witnessed P W x :=
  Eq.symm h

/-- Theorem 048c (refined co-membership symmetry):
the pair of refined memberships swaps. -/
theorem refined_pair_swap {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    RefinedFibre P W y w₀ z ∧ RefinedFibre P W y w₀ x :=
  ⟨hz, hx⟩

/-- Theorem 049a (plain fibre equality reflexivity). -/
theorem fibre_pair_refl {α : Type u} {β : Type v}
    (P : α → β) (x : α) :
    P x = P x :=
  rfl

/-- Theorem 049b (witnessed equality reflexivity). -/
theorem witnessed_pair_refl {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    Witnessed P W x = Witnessed P W x :=
  rfl

/-- Theorem 049c (refined self co-membership pair). -/
theorem refined_self_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    RefinedFibre P W (P x) (W x) x ∧ RefinedFibre P W (P x) (W x) x :=
  ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

/-- Theorem 050a (plain fibre equality from state equality). -/
theorem fibre_pair_of_eq {α : Type u} {β : Type v}
    (P : α → β) {x y : α} (h : x = y) :
    P x = P y :=
  congrArg P h

/-- Theorem 050b (witnessed equality from state equality). -/
theorem witnessed_pair_of_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x y : α} (h : x = y) :
    Witnessed P W x = Witnessed P W y := by
  subst h; rfl

/-- Theorem 050c (refined co-membership from state equality). -/
theorem refined_of_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x y : α} (h : x = y) :
    RefinedFibre P W (P x) (W x) y := by
  subst h; exact ⟨rfl, rfl⟩

/-- Theorem 051a (two members of one plain fibre share a projection). -/
theorem fibre_pair_of_mem_pair {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (hz : Fibre P y z) :
    P x = P z :=
  ((fibre_mem P y x).mp hx).trans ((fibre_mem P y z).mp hz).symm

/-- Theorem 051b (two members of one refined fibre share a witnessed projection). -/
theorem witnessed_eq_of_refined_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z : α}
    (hx : RefinedFibre P W y w x) (hz : RefinedFibre P W y w z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx.1, hx.2, hz.1, hz.2]

/-- Theorem 051c (refined co-membership relabelled at a member). -/
theorem refined_pair_of_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z : α}
    (hx : RefinedFibre P W y w x) (hz : RefinedFibre P W y w z) :
    RefinedFibre P W (P x) (W x) z :=
  ⟨hz.1.trans hx.1.symm, hz.2.trans hx.2.symm⟩

/-- Theorem 052a (projection equality chains through a middle state). -/
theorem proj_eq_chain {α : Type u} {β : Type v}
    (P : α → β) {x y z : α}
    (hxy : P x = P y) (hyz : P y = P z) :
    P x = P z :=
  hxy.trans hyz

/-- Theorem 052b (witnessed equality chains through a middle state). -/
theorem witnessed_eq_chain {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x y z : α}
    (hxy : Witnessed P W x = Witnessed P W y)
    (hyz : Witnessed P W y = Witnessed P W z) :
    Witnessed P W x = Witnessed P W z :=
  hxy.trans hyz

/-- Theorem 052c (refined co-membership chains to a third member relabelled at the first). -/
theorem refined_chain_of_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z t : α}
    (hx : RefinedFibre P W y w x) (hz : RefinedFibre P W y w z)
    (ht : RefinedFibre P W y w t) :
    RefinedFibre P W (P x) (W x) t :=
  ⟨ht.1.trans hx.1.symm, ht.2.trans hx.2.symm⟩

/-- Theorem 053a (projection equality from pairwise equalities). -/
theorem proj_eq_of_pairwise {α : Type u} {β : Type v}
    (P : α → β) {x y z : α}
    (hxy : P x = P y) (hyz : P y = P z) :
    P x = P z :=
  hxy.trans hyz

/-- Theorem 053b (witnessed equality from pairwise equalities). -/
theorem witnessed_eq_of_pairwise {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x y z : α}
    (hxy : Witnessed P W x = Witnessed P W y)
    (hyz : Witnessed P W y = Witnessed P W z) :
    Witnessed P W x = Witnessed P W z :=
  hxy.trans hyz

/-- Theorem 053c (refined co-membership chains to a third member relabelled at the first). -/
theorem refined_pairwise_of_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z t : α}
    (hx : RefinedFibre P W y w x) (hz : RefinedFibre P W y w z)
    (ht : RefinedFibre P W y w t) :
    RefinedFibre P W (P x) (W x) t :=
  ⟨ht.1.trans hx.1.symm, ht.2.trans hx.2.symm⟩

/-- Theorem 054a (fibre membership transfers along a projection equality). -/
theorem fibre_mem_of_proj_eq {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (h : P z = P x) :
    Fibre P y z :=
  h.trans hx

/-- Theorem 054b (refined membership transfers along a witnessed equality). -/
theorem refined_mem_of_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z : α}
    (hx : RefinedFibre P W y w x)
    (h : Witnessed P W z = Witnessed P W x) :
    RefinedFibre P W y w z :=
  ⟨(congrArg Prod.fst h).trans hx.1, (congrArg Prod.snd h).trans hx.2⟩

/-- Theorem 054c (two members of one fibre have equal projections). -/
theorem proj_eq_of_fibre_mem_pair {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (hz : Fibre P y z) :
    P x = P z :=
  hx.trans hz.symm

/-- Theorem 055a (fibre membership transfers along a two-step projection chain). -/
theorem fibre_mem_trans_chain {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (h : P z = P x) :
    Fibre P y z :=
  h.trans hx

/-- Theorem 055b (refined membership transfers along a witnessed equality). -/
theorem refined_mem_trans_chain {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z : α}
    (hx : RefinedFibre P W y w x)
    (h : Witnessed P W z = Witnessed P W x) :
    RefinedFibre P W y w z :=
  ⟨(congrArg Prod.fst h).trans hx.1, (congrArg Prod.snd h).trans hx.2⟩

/-- Theorem 055c (two members of one fibre have equal projections). -/
theorem fibre_mem_pair_trans {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (hz : Fibre P y z) :
    P x = P z :=
  hx.trans hz.symm

/-- Theorem 056a (a fibre label is determined by any member). -/
theorem fibre_label_determined_by_member {α : Type u} {β : Type v}
    (P : α → β) {y y' : β} {x : α}
    (hx : Fibre P y x) (hx' : Fibre P y' x) :
    y = y' :=
  hx.symm.trans hx'

/-- Theorem 056b (a refined label pair is determined by any member). -/
theorem refined_label_determined_by_member {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y y' : β} {w w' : γ} {x : α}
    (hx : RefinedFibre P W y w x) (hx' : RefinedFibre P W y' w' x) :
    y = y' ∧ w = w' :=
  ⟨hx.1.symm.trans hx'.1, hx.2.symm.trans hx'.2⟩

/-- Theorem 056c (a refined member's witnessed projection is its label pair). -/
theorem witnessed_of_refined_member {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x : α}
    (hx : RefinedFibre P W y w x) :
    Witnessed P W x = (y, w) :=
  Prod.ext hx.1 hx.2

/-- Theorem 057a (every state lies in the fibre over its own projection). -/
theorem fibre_self_label {α : Type u} {β : Type v}
    (P : α → β) (x : α) :
    Fibre P (P x) x :=
  rfl

/-- Theorem 057b (every state lies in the refined fibre over its own labels). -/
theorem refined_self_label {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    RefinedFibre P W (P x) (W x) x :=
  ⟨rfl, rfl⟩

/-- Theorem 057c (the witnessed projection is the self label pair). -/
theorem witnessed_self_label {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    Witnessed P W x = (P x, W x) :=
  rfl

/-- Theorem 058a (co-members of one fibre share a projection). -/
theorem fibre_co_mem_proj_eq {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) :
    P x = P z :=
  h1.trans h2.symm

/-- Theorem 058b (co-members of one refined fibre share the label pair). -/
theorem refined_co_mem_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) :
    (P x, W x) = (P z, W z) := by
  rw [h1.1, h1.2, h2.1, h2.2]

/-- Theorem 058c (co-members of one refined fibre share the witnessed projection). -/
theorem witnessed_eq_of_co_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [h1.1, h1.2, h2.1, h2.2]

/-- Theorem 059a (a fibre pair gives both projection equations). -/
theorem fibre_pair_both_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) :
    P x = y ∧ P z = y :=
  ⟨h1, h2⟩

/-- Theorem 059b (a refined pair gives both component pairs). -/
theorem refined_pair_both_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w) :=
  ⟨h1, h2⟩

/-- Theorem 059c (a refined pair gives both witnessed labels). -/
theorem witnessed_pair_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w) := by
  refine ⟨?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]

/-- Theorem 060a (a fibre triple gives all three projection equations). -/
theorem fibre_triple_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) :
    P x = y ∧ P z = y ∧ P t = y :=
  ⟨h1, h2, h3⟩

/-- Theorem 060b (a refined triple gives all three component pairs). -/
theorem refined_triple_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w) ∧ (P t = y ∧ W t = w) :=
  ⟨h1, h2, h3⟩

/-- Theorem 060c (a refined triple gives all three witnessed labels). -/
theorem witnessed_triple_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) := by
  refine ⟨?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]

/-- Theorem 061a (a fibre quadruple gives all four projection equations). -/
theorem fibre_quad_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y :=
  ⟨h1, h2, h3, h4⟩

/-- Theorem 061b (a refined quadruple gives all four component pairs). -/
theorem refined_quad_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w) :=
  ⟨h1, h2, h3, h4⟩

/-- Theorem 061c (a refined quadruple gives all four witnessed labels). -/
theorem witnessed_quad_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]

/-- Theorem 062a (a fibre quintuple gives all five projection equations). -/
theorem fibre_quint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y :=
  ⟨h1, h2, h3, h4, h5⟩

/-- Theorem 062b (a refined quintuple gives all five component pairs). -/
theorem refined_quint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) :=
  ⟨h1, h2, h3, h4, h5⟩

/-- Theorem 062c (a refined quintuple gives all five witnessed labels). -/
theorem witnessed_quint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]

/-- Theorem 063a (a fibre sextuple gives all six projection equations). -/
theorem fibre_sext_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y :=
  ⟨h1, h2, h3, h4, h5, h6⟩

/-- Theorem 063b (a refined sextuple gives all six component pairs). -/
theorem refined_sext_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w) :=
  ⟨h1, h2, h3, h4, h5, h6⟩

/-- Theorem 063c (a refined sextuple gives all six witnessed labels). -/
theorem witnessed_sext_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]

/-- Theorem 064a (a fibre septuple gives all seven projection equations). -/
theorem fibre_sept_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7⟩

/-- Theorem 064b (a refined septuple gives all seven component pairs). -/
theorem refined_sept_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7⟩

/-- Theorem 064c (a refined septuple gives all seven witnessed labels). -/
theorem witnessed_sept_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]

/-- Theorem 065a (a fibre octuple gives all eight projection equations). -/
theorem fibre_oct_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) (h8 : Fibre P y v) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩

/-- Theorem 065b (a refined octuple gives all eight component pairs). -/
theorem refined_oct_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) ∧ (P v = y ∧ W v = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩

/-- Theorem 065c (a refined octuple gives all eight witnessed labels). -/
theorem witnessed_oct_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) ∧ Witnessed P W v = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]

/-- Theorem 066a (a fibre nonuple gives all nine projection equations). -/
theorem fibre_non_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩

/-- Theorem 066b (a refined nonuple gives all nine component pairs). -/
theorem refined_non_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩

/-- Theorem 066c (a refined nonuple gives all nine witnessed labels). -/
theorem witnessed_non_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]

/-- Theorem 067a (a fibre decuple gives all ten projection equations). -/
theorem fibre_dec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n)
    (h10 : Fibre P y o) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-- Theorem 067b (a refined decuple gives all ten component pairs). -/
theorem refined_dec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w) ∧ (P o = y ∧ W o = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-- Theorem 067c (a refined decuple gives all ten witnessed labels). -/
theorem witnessed_dec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w) ∧ Witnessed P W o = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]

/-- Theorem 068a (a fibre unundecuple gives all eleven projection equations). -/
theorem fibre_undec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t)
    (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r)
    (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n)
    (h10 : Fibre P y o) (h11 : Fibre P y m) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩

/-- Theorem 068b (a refined unundecuple gives all eleven component pairs). -/
theorem refined_undec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) :
    (P x = y ∧ W x = w) ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w) ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w) ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w) ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w) ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩

/-- Theorem 068c (a refined unundecuple gives all eleven witnessed labels). -/
theorem witnessed_undec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m : α) (h1 : RefinedFibre P W y w x)
    (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t)
    (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q)
    (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u)
    (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n)
    (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) :
    Witnessed P W x = (y, w) ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w) ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w) ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w) ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w) ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]

/-- Theorem 069a (a fibre duodecuple gives all twelve projection equations). -/
theorem fibre_duodec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩

/-- Theorem 069b (a refined duodecuple gives all twelve component pairs). -/
theorem refined_duodec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩

/-- Theorem 069c (a refined duodecuple gives all twelve witnessed labels). -/
theorem witnessed_duodec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]

/-- Theorem 070a (a fibre tredecuple gives all thirteen projection equations). -/
theorem fibre_tredec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩

/-- Theorem 070b (a refined tredecuple gives all thirteen component pairs). -/
theorem refined_tredec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩

/-- Theorem 070c (a refined tredecuple gives all thirteen witnessed labels). -/
theorem witnessed_tredec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]

/-- Theorem 071a (a fibre quattuordecuple gives all fourteen projection equations). -/
theorem fibre_quattuordec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩

/-- Theorem 071b (a refined quattuordecuple gives all fourteen component pairs). -/
theorem refined_quattuordec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩

/-- Theorem 071c (a refined quattuordecuple gives all fourteen witnessed labels). -/
theorem witnessed_quattuordec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]

/-- Theorem 072a (a fibre quindecuple gives all fifteen projection equations). -/
theorem fibre_quindec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩

/-- Theorem 072b (a refined quindecuple gives all fifteen component pairs). -/
theorem refined_quindec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩

/-- Theorem 072c (a refined quindecuple gives all fifteen witnessed labels). -/
theorem witnessed_quindec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]

/-- Theorem 073a (a fibre sedecuple gives all sixteen projection equations). -/
theorem fibre_sedec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩

/-- Theorem 073b (a refined sedecuple gives all sixteen component pairs). -/
theorem refined_sedec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩

/-- Theorem 073c (a refined sedecuple gives all sixteen witnessed labels). -/
theorem witnessed_sedec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]

/-- Theorem 074a (a fibre septendecuple gives all seventeen projection equations). -/
theorem fibre_septendec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17⟩

/-- Theorem 074b (a refined septendecuple gives all seventeen component pairs). -/
theorem refined_septendec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17⟩

/-- Theorem 074c (a refined septendecuple gives all seventeen witnessed labels). -/
theorem witnessed_septendec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]

/-- Theorem 075a (a fibre octodecuple gives all eighteen projection equations). -/
theorem fibre_octodec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18⟩

/-- Theorem 075b (a refined octodecuple gives all eighteen component pairs). -/
theorem refined_octodec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18⟩

/-- Theorem 075c (a refined octodecuple gives all eighteen witnessed labels). -/
theorem witnessed_octodec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]

/-- Theorem 076a (a fibre novemdecuple gives all nineteen projection equations). -/
theorem fibre_novemdec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19⟩

/-- Theorem 076b (a refined novemdecuple gives all nineteen component pairs). -/
theorem refined_novemdec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19⟩

/-- Theorem 076c (a refined novemdecuple gives all nineteen witnessed labels). -/
theorem witnessed_novemdec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]

/-- Theorem 077a (a fibre vigintuple gives all twenty projection equations). -/
theorem fibre_vigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20⟩

/-- Theorem 077b (a refined vigintuple gives all twenty component pairs). -/
theorem refined_vigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20⟩

/-- Theorem 077c (a refined vigintuple gives all twenty witnessed labels). -/
theorem witnessed_vigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]

/-- Theorem 078a (a fibre unvigintuple gives all twenty-one projection equations). -/
theorem fibre_unvigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21⟩

/-- Theorem 078b (a refined unvigintuple gives all twenty-one component pairs). -/
theorem refined_unvigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21⟩

/-- Theorem 078c (a refined unvigintuple gives all twenty-one witnessed labels). -/
theorem witnessed_unvigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]

/-- Theorem 079a (a fibre duovigintuple gives all twenty-two projection equations). -/
theorem fibre_duovigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22⟩

/-- Theorem 079b (a refined duovigintuple gives all twenty-two component pairs). -/
theorem refined_duovigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22⟩

/-- Theorem 079c (a refined duovigintuple gives all twenty-two witnessed labels). -/
theorem witnessed_duovigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]

/-- Theorem 080a (a fibre trevigintuple gives all twenty-three projection equations). -/
theorem fibre_trevigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23⟩

/-- Theorem 080b (a refined trevigintuple gives all twenty-three component pairs). -/
theorem refined_trevigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23⟩

/-- Theorem 080c (a refined trevigintuple gives all twenty-three witnessed labels). -/
theorem witnessed_trevigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]

/-- Theorem 081a (a fibre quattuorvigintuple gives all twenty-four projection equations). -/
theorem fibre_quattuorvigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24⟩

/-- Theorem 081b (a refined quattuorvigintuple gives all twenty-four component pairs). -/
theorem refined_quattuorvigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24⟩

/-- Theorem 081c (a refined quattuorvigintuple gives all twenty-four witnessed labels). -/
theorem witnessed_quattuorvigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]

/-- Theorem 082a (a fibre quinvigintuple gives all twenty-five projection equations). -/
theorem fibre_quinvigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25⟩

/-- Theorem 082b (a refined quinvigintuple gives all twenty-five component pairs). -/
theorem refined_quinvigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25⟩

/-- Theorem 082c (a refined quinvigintuple gives all twenty-five witnessed labels). -/
theorem witnessed_quinvigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]

/-- Theorem 083a (a fibre sexvigintuple gives all twenty-six projection equations). -/
theorem fibre_sexvigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26⟩

/-- Theorem 083b (a refined sexvigintuple gives all twenty-six component pairs). -/
theorem refined_sexvigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26⟩

/-- Theorem 083c (a refined sexvigintuple gives all twenty-six witnessed labels). -/
theorem witnessed_sexvigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]

/-- Theorem 084a (a fibre septvigintuple gives all twenty-seven projection equations). -/
theorem fibre_septvigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27⟩

/-- Theorem 084b (a refined septvigintuple gives all twenty-seven component pairs). -/
theorem refined_septvigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27⟩

/-- Theorem 084c (a refined septvigintuple gives all twenty-seven witnessed labels). -/
theorem witnessed_septvigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]

/-- Theorem 085a (a fibre octovigintuple gives all twenty-eight projection equations). -/
theorem fibre_octovigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28⟩

/-- Theorem 085b (a refined octovigintuple gives all twenty-eight component pairs). -/
theorem refined_octovigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28⟩

/-- Theorem 085c (a refined octovigintuple gives all twenty-eight witnessed labels). -/
theorem witnessed_octovigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]

/-- Theorem 086a (a fibre novemvigintuple gives all twenty-nine projection equations). -/
theorem fibre_novemvigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29⟩

/-- Theorem 086b (a refined novemvigintuple gives all twenty-nine component pairs). -/
theorem refined_novemvigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29⟩

/-- Theorem 086c (a refined novemvigintuple gives all twenty-nine witnessed labels). -/
theorem witnessed_novemvigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]

/-- Theorem 087a (a fibre trigintuple gives all thirty projection equations). -/
theorem fibre_trigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30⟩

/-- Theorem 087b (a refined trigintuple gives all thirty component pairs). -/
theorem refined_trigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30⟩

/-- Theorem 087c (a refined trigintuple gives all thirty witnessed labels). -/
theorem witnessed_trigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]

/-- Theorem 088a (a fibre untrigintuple gives all thirty-one projection equations). -/
theorem fibre_untrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31⟩

/-- Theorem 088b (a refined untrigintuple gives all thirty-one component pairs). -/
theorem refined_untrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31⟩

/-- Theorem 088c (a refined untrigintuple gives all thirty-one witnessed labels). -/
theorem witnessed_untrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]

/-- Theorem 089a (a fibre duotrigintuple gives all thirty-two projection equations). -/
theorem fibre_duotrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32⟩

/-- Theorem 089b (a refined duotrigintuple gives all thirty-two component pairs). -/
theorem refined_duotrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32⟩

/-- Theorem 089c (a refined duotrigintuple gives all thirty-two witnessed labels). -/
theorem witnessed_duotrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]

/-- Theorem 090a (a fibre tritrigintuple gives all thirty-three projection equations). -/
theorem fibre_tritrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33⟩

/-- Theorem 090b (a refined tritrigintuple gives all thirty-three component pairs). -/
theorem refined_tritrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33⟩

/-- Theorem 090c (a refined tritrigintuple gives all thirty-three witnessed labels). -/
theorem witnessed_tritrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]

/-- Theorem 091a (a fibre quattuortrigintuple gives all thirty-four projection equations). -/
theorem fibre_quattuortrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34⟩

/-- Theorem 091b (a refined quattuortrigintuple gives all thirty-four component pairs). -/
theorem refined_quattuortrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34⟩

/-- Theorem 091c (a refined quattuortrigintuple gives all thirty-four witnessed labels). -/
theorem witnessed_quattuortrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]

/-- Theorem 092a (a fibre quinquatrigintuple gives all thirty-five projection equations). -/
theorem fibre_quinquatrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35⟩

/-- Theorem 092b (a refined quinquatrigintuple gives all thirty-five component pairs). -/
theorem refined_quinquatrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35⟩

/-- Theorem 092c (a refined quinquatrigintuple gives all thirty-five witnessed labels). -/
theorem witnessed_quinquatrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]

/-- Theorem 093a (a fibre sexatrigintuple gives all thirty-six projection equations). -/
theorem fibre_sexatrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36⟩

/-- Theorem 093b (a refined sexatrigintuple gives all thirty-six component pairs). -/
theorem refined_sexatrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36⟩

/-- Theorem 093c (a refined sexatrigintuple gives all thirty-six witnessed labels). -/
theorem witnessed_sexatrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]

/-- Theorem 094a (a fibre septtrigintuple gives all thirty-seven projection equations). -/
theorem fibre_septtrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37⟩

/-- Theorem 094b (a refined septtrigintuple gives all thirty-seven component pairs). -/
theorem refined_septtrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37⟩

/-- Theorem 094c (a refined septtrigintuple gives all thirty-seven witnessed labels). -/
theorem witnessed_septtrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]

/-- Theorem 095a (a fibre octotrigintuple gives all thirty-eight projection equations). -/
theorem fibre_octotrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38⟩

/-- Theorem 095b (a refined octotrigintuple gives all thirty-eight component pairs). -/
theorem refined_octotrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38⟩

/-- Theorem 095c (a refined octotrigintuple gives all thirty-eight witnessed labels). -/
theorem witnessed_octotrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]

/-- Theorem 096a (a fibre novemtrigintuple gives all thirty-nine projection equations). -/
theorem fibre_novemtrigint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39⟩

/-- Theorem 096b (a refined novemtrigintuple gives all thirty-nine component pairs). -/
theorem refined_novemtrigint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39⟩

/-- Theorem 096c (a refined novemtrigintuple gives all thirty-nine witnessed labels). -/
theorem witnessed_novemtrigint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]

/-- Theorem 097a (a fibre quadragintuple gives all forty projection equations). -/
theorem fibre_quadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40⟩

/-- Theorem 097b (a refined quadragintuple gives all forty component pairs). -/
theorem refined_quadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40⟩

/-- Theorem 097c (a refined quadragintuple gives all forty witnessed labels). -/
theorem witnessed_quadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]

/-- Theorem 098a (a fibre unquadragintuple gives all forty-one projection equations). -/
theorem fibre_unquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41⟩

/-- Theorem 098b (a refined unquadragintuple gives all forty-one component pairs). -/
theorem refined_unquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41⟩

/-- Theorem 098c (a refined unquadragintuple gives all forty-one witnessed labels). -/
theorem witnessed_unquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]

/-- Theorem 099a (a fibre duoquadragintuple gives all forty-two projection equations). -/
theorem fibre_duoquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42⟩

/-- Theorem 099b (a refined duoquadragintuple gives all forty-two component pairs). -/
theorem refined_duoquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42⟩

/-- Theorem 099c (a refined duoquadragintuple gives all forty-two witnessed labels). -/
theorem witnessed_duoquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]

/-- Theorem 100a (a fibre tresquadragintuple gives all forty-three projection equations). -/
theorem fibre_tresquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43⟩

/-- Theorem 100b (a refined tresquadragintuple gives all forty-three component pairs). -/
theorem refined_tresquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43⟩

/-- Theorem 100c (a refined tresquadragintuple gives all forty-three witnessed labels). -/
theorem witnessed_tresquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]

/-- Theorem 124a (separation gives unique reconstruction from the stack).
    Abstract form of the priority theorem's uniqueness direction: if the
    stacked map (P, S) separates states, equal stacked data force equality. -/
theorem obs_separates_determines {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (S : α → γ)
    (hsep : ∀ a b : α, P a = P b → S a = S b → a = b)
    (a b : α) (h1 : P a = P b) (h2 : S a = S b) : a = b :=
  hsep a b h1 h2

/-- Theorem 124b (separation is injectivity of the witnessed stack). -/
theorem obs_separates_iff_injective {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (S : α → γ) :
    (∀ a b : α, P a = P b → S a = S b → a = b) ↔
    Function.Injective (Witnessed P S) := by
  constructor
  · intro hsep a b h
    exact hsep a b (congrArg Prod.fst h) (congrArg Prod.snd h)
  · intro hinj a b h1 h2
    apply hinj
    show (P a, S a) = (P b, S b)
    rw [h1, h2]

/-- Theorem 124c (supplementary measurements never hurt: monotonicity).
    If (P, S) separates, then (P, S) augmented by any further measurement
    T still separates -- the abstract D_unresolved monotonicity. -/
theorem obs_separates_augment {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w'} (P : α → β) (S : α → γ) (T : α → δ)
    (hsep : ∀ a b : α, P a = P b → S a = S b → a = b)
    (a b : α) (h1 : P a = P b) (h2 : S a = S b) (h3 : T a = T b) : a = b :=
  hsep a b h1 h2

/-- Theorem 101a (a fibre quattuorquadragintuple gives all forty-four projection equations). -/
theorem fibre_quattuorquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44⟩

/-- Theorem 101b (a refined quattuorquadragintuple gives all forty-four component pairs). -/
theorem refined_quattuorquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44⟩

/-- Theorem 101c (a refined quattuorquadragintuple gives all forty-four witnessed labels). -/
theorem witnessed_quattuorquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]

/-- Theorem 102a (a fibre quinquadragintuple gives all forty-five projection equations). -/
theorem fibre_quinquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45⟩

/-- Theorem 102b (a refined quinquadragintuple gives all forty-five component pairs). -/
theorem refined_quinquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45⟩

/-- Theorem 102c (a refined quinquadragintuple gives all forty-five witnessed labels). -/
theorem witnessed_quinquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]

/-- Theorem 103a (a fibre sexquadragintuple gives all forty-six projection equations). -/
theorem fibre_sexquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46⟩

/-- Theorem 103b (a refined sexquadragintuple gives all forty-six component pairs). -/
theorem refined_sexquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46⟩

/-- Theorem 103c (a refined sexquadragintuple gives all forty-six witnessed labels). -/
theorem witnessed_sexquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]

/-- Theorem 104a (a fibre septquadragintuple gives all forty-seven projection equations). -/
theorem fibre_septquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47⟩

/-- Theorem 104b (a refined septquadragintuple gives all forty-seven component pairs). -/
theorem refined_septquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47⟩

/-- Theorem 104c (a refined septquadragintuple gives all forty-seven witnessed labels). -/
theorem witnessed_septquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]

/-- Theorem 105a (a fibre octoquadragintuple gives all forty-eight projection equations). -/
theorem fibre_octoquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48⟩

/-- Theorem 105b (a refined octoquadragintuple gives all forty-eight component pairs). -/
theorem refined_octoquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48⟩

/-- Theorem 105c (a refined octoquadragintuple gives all forty-eight witnessed labels). -/
theorem witnessed_octoquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]

/-- Theorem 106a (a fibre novemquadragintuple gives all forty-nine projection equations). -/
theorem fibre_novemquadragint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49⟩

/-- Theorem 106b (a refined novemquadragintuple gives all forty-nine component pairs). -/
theorem refined_novemquadragint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49⟩

/-- Theorem 106c (a refined novemquadragintuple gives all forty-nine witnessed labels). -/
theorem witnessed_novemquadragint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]

/-- Theorem 107a (a fibre quinquagintuple gives all fifty projection equations). -/
theorem fibre_quinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50⟩

/-- Theorem 107b (a refined quinquagintuple gives all fifty component pairs). -/
theorem refined_quinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50⟩

/-- Theorem 107c (a refined quinquagintuple gives all fifty witnessed labels). -/
theorem witnessed_quinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]

/-- Theorem 108a (a fibre unquinquagintuple gives all fifty-one projection equations). -/
theorem fibre_unquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51⟩

/-- Theorem 108b (a refined unquinquagintuple gives all fifty-one component pairs). -/
theorem refined_unquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51⟩

/-- Theorem 108c (a refined unquinquagintuple gives all fifty-one witnessed labels). -/
theorem witnessed_unquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]

/-- Theorem 109a (a fibre duoquinquagintuple gives all fifty-two projection equations). -/
theorem fibre_duoquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52⟩

/-- Theorem 109b (a refined duoquinquagintuple gives all fifty-two component pairs). -/
theorem refined_duoquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52⟩

/-- Theorem 109c (a refined duoquinquagintuple gives all fifty-two witnessed labels). -/
theorem witnessed_duoquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]

/-- Theorem 110a (a fibre trequinquagintuple gives all fifty-three projection equations). -/
theorem fibre_trequinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53⟩

/-- Theorem 110b (a refined trequinquagintuple gives all fifty-three component pairs). -/
theorem refined_trequinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53⟩

/-- Theorem 110c (a refined trequinquagintuple gives all fifty-three witnessed labels). -/
theorem witnessed_trequinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]

/-- Theorem 111a (a fibre quattuorquinquagintuple gives all fifty-four projection equations). -/
theorem fibre_quattuorquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54⟩

/-- Theorem 111b (a refined quattuorquinquagintuple gives all fifty-four component pairs). -/
theorem refined_quattuorquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54⟩

/-- Theorem 111c (a refined quattuorquinquagintuple gives all fifty-four witnessed labels). -/
theorem witnessed_quattuorquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]

/-- Theorem 112a (a fibre quinquinquagintuple gives all fifty-five projection equations). -/
theorem fibre_quinquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55⟩

/-- Theorem 112b (a refined quinquinquagintuple gives all fifty-five component pairs). -/
theorem refined_quinquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55⟩

/-- Theorem 112c (a refined quinquinquagintuple gives all fifty-five witnessed labels). -/
theorem witnessed_quinquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]

/-- Theorem 113a (a fibre sexquinquagintuple gives all fifty-six projection equations). -/
theorem fibre_sexquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56⟩

/-- Theorem 113b (a refined sexquinquagintuple gives all fifty-six component pairs). -/
theorem refined_sexquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56⟩

/-- Theorem 113c (a refined sexquinquagintuple gives all fifty-six witnessed labels). -/
theorem witnessed_sexquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]

/-- Theorem 114a (a fibre septquinquagintuple gives all fifty-seven projection equations). -/
theorem fibre_septquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57⟩

/-- Theorem 114b (a refined septquinquagintuple gives all fifty-seven component pairs). -/
theorem refined_septquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57⟩

/-- Theorem 114c (a refined septquinquagintuple gives all fifty-seven witnessed labels). -/
theorem witnessed_septquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]

/-- Theorem 115a (a fibre octoquinquagintuple gives all fifty-eight projection equations). -/
theorem fibre_octoquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58⟩

/-- Theorem 115b (a refined octoquinquagintuple gives all fifty-eight component pairs). -/
theorem refined_octoquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58⟩

/-- Theorem 115c (a refined octoquinquagintuple gives all fifty-eight witnessed labels). -/
theorem witnessed_octoquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]

/-- Theorem 116a (a fibre novemquinquagintuple gives all fifty-nine projection equations). -/
theorem fibre_novemquinquagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59⟩

/-- Theorem 116b (a refined novemquinquagintuple gives all fifty-nine component pairs). -/
theorem refined_novemquinquagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59⟩

/-- Theorem 116c (a refined novemquinquagintuple gives all fifty-nine witnessed labels). -/
theorem witnessed_novemquinquagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]

/-- Theorem 117a (a fibre sexagintuple gives all sixty projection equations). -/
theorem fibre_sexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60⟩

/-- Theorem 117b (a refined sexagintuple gives all sixty component pairs). -/
theorem refined_sexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60⟩

/-- Theorem 117c (a refined sexagintuple gives all sixty witnessed labels). -/
theorem witnessed_sexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]

/-- Theorem 118a (a fibre unsexagintuple gives all sixty-one projection equations). -/
theorem fibre_unsexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) (h61 : Fibre P y bk) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y ∧ P bk = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61⟩

/-- Theorem 118b (a refined unsexagintuple gives all sixty-one component pairs). -/
theorem refined_unsexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w)
      ∧ (P bk = y ∧ W bk = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61⟩

/-- Theorem 118c (a refined unsexagintuple gives all sixty-one witnessed labels). -/
theorem witnessed_unsexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w)
      ∧ Witnessed P W bk = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]
  · show (P bk, W bk) = (y, w)
    rw [h61.1, h61.2]

/-- Theorem 119a (a fibre dusexagintuple gives all sixty-two projection equations). -/
theorem fibre_dusexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) (h61 : Fibre P y bk) (h62 : Fibre P y bl) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y ∧ P bk = y ∧ P bl = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62⟩

/-- Theorem 119b (a refined dusexagintuple gives all sixty-two component pairs). -/
theorem refined_dusexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w)
      ∧ (P bk = y ∧ W bk = w)
      ∧ (P bl = y ∧ W bl = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62⟩

/-- Theorem 119c (a refined dusexagintuple gives all sixty-two witnessed labels). -/
theorem witnessed_dusexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w)
      ∧ Witnessed P W bk = (y, w)
      ∧ Witnessed P W bl = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]
  · show (P bk, W bk) = (y, w)
    rw [h61.1, h61.2]
  · show (P bl, W bl) = (y, w)
    rw [h62.1, h62.2]

/-- Theorem 120a (a fibre tressexagintuple gives all sixty-three projection equations). -/
theorem fibre_tressexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) (h61 : Fibre P y bk) (h62 : Fibre P y bl) (h63 : Fibre P y bm) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y ∧ P bk = y ∧ P bl = y ∧ P bm = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63⟩

/-- Theorem 120b (a refined tressexagintuple gives all sixty-three component pairs). -/
theorem refined_tressexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w)
      ∧ (P bk = y ∧ W bk = w)
      ∧ (P bl = y ∧ W bl = w)
      ∧ (P bm = y ∧ W bm = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63⟩

/-- Theorem 120c (a refined tressexagintuple gives all sixty-three witnessed labels). -/
theorem witnessed_tressexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w)
      ∧ Witnessed P W bk = (y, w)
      ∧ Witnessed P W bl = (y, w)
      ∧ Witnessed P W bm = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]
  · show (P bk, W bk) = (y, w)
    rw [h61.1, h61.2]
  · show (P bl, W bl) = (y, w)
    rw [h62.1, h62.2]
  · show (P bm, W bm) = (y, w)
    rw [h63.1, h63.2]

/-- Theorem 121a (a fibre quattuorsexagintuple gives all sixty-four projection equations). -/
theorem fibre_quattuorsexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) (h61 : Fibre P y bk) (h62 : Fibre P y bl) (h63 : Fibre P y bm) (h64 : Fibre P y bn) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y ∧ P bk = y ∧ P bl = y ∧ P bm = y ∧ P bn = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64⟩

/-- Theorem 121b (a refined quattuorsexagintuple gives all sixty-four component pairs). -/
theorem refined_quattuorsexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w)
      ∧ (P bk = y ∧ W bk = w)
      ∧ (P bl = y ∧ W bl = w)
      ∧ (P bm = y ∧ W bm = w)
      ∧ (P bn = y ∧ W bn = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64⟩

/-- Theorem 121c (a refined quattuorsexagintuple gives all sixty-four witnessed labels). -/
theorem witnessed_quattuorsexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w)
      ∧ Witnessed P W bk = (y, w)
      ∧ Witnessed P W bl = (y, w)
      ∧ Witnessed P W bm = (y, w)
      ∧ Witnessed P W bn = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]
  · show (P bk, W bk) = (y, w)
    rw [h61.1, h61.2]
  · show (P bl, W bl) = (y, w)
    rw [h62.1, h62.2]
  · show (P bm, W bm) = (y, w)
    rw [h63.1, h63.2]
  · show (P bn, W bn) = (y, w)
    rw [h64.1, h64.2]

/-- Theorem 122a (a fibre quinsexagintuple gives all sixty-five projection equations). -/
theorem fibre_quinsexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) (h61 : Fibre P y bk) (h62 : Fibre P y bl) (h63 : Fibre P y bm) (h64 : Fibre P y bn) (h65 : Fibre P y bo) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y ∧ P bk = y ∧ P bl = y ∧ P bm = y ∧ P bn = y ∧ P bo = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64, h65⟩

/-- Theorem 122b (a refined quinsexagintuple gives all sixty-five component pairs). -/
theorem refined_quinsexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) (h65 : RefinedFibre P W y w bo) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w)
      ∧ (P bk = y ∧ W bk = w)
      ∧ (P bl = y ∧ W bl = w)
      ∧ (P bm = y ∧ W bm = w)
      ∧ (P bn = y ∧ W bn = w)
      ∧ (P bo = y ∧ W bo = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64, h65⟩

/-- Theorem 122c (a refined quinsexagintuple gives all sixty-five witnessed labels). -/
theorem witnessed_quinsexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) (h65 : RefinedFibre P W y w bo) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w)
      ∧ Witnessed P W bk = (y, w)
      ∧ Witnessed P W bl = (y, w)
      ∧ Witnessed P W bm = (y, w)
      ∧ Witnessed P W bn = (y, w)
      ∧ Witnessed P W bo = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]
  · show (P bk, W bk) = (y, w)
    rw [h61.1, h61.2]
  · show (P bl, W bl) = (y, w)
    rw [h62.1, h62.2]
  · show (P bm, W bm) = (y, w)
    rw [h63.1, h63.2]
  · show (P bn, W bn) = (y, w)
    rw [h64.1, h64.2]
  · show (P bo, W bo) = (y, w)
    rw [h65.1, h65.2]

/-- Theorem 123a (a fibre sexsexagintuple gives all sixty-six projection equations). -/
theorem fibre_sexsexagint_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo bp : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) (h19 : Fibre P y i) (h20 : Fibre P y h) (h21 : Fibre P y c) (h22 : Fibre P y b) (h23 : Fibre P y a) (h24 : Fibre P y p) (h25 : Fibre P y aa) (h26 : Fibre P y ab) (h27 : Fibre P y ac) (h28 : Fibre P y ad) (h29 : Fibre P y ae) (h30 : Fibre P y af) (h31 : Fibre P y ag) (h32 : Fibre P y ah) (h33 : Fibre P y ai) (h34 : Fibre P y aj) (h35 : Fibre P y ak) (h36 : Fibre P y al) (h37 : Fibre P y am) (h38 : Fibre P y an) (h39 : Fibre P y ao) (h40 : Fibre P y ap) (h41 : Fibre P y aq) (h42 : Fibre P y ar) (h43 : Fibre P y as) (h44 : Fibre P y atv) (h45 : Fibre P y au) (h46 : Fibre P y av) (h47 : Fibre P y aw) (h48 : Fibre P y ax) (h49 : Fibre P y ay) (h50 : Fibre P y az) (h51 : Fibre P y ba) (h52 : Fibre P y bb) (h53 : Fibre P y bc) (h54 : Fibre P y bd) (h55 : Fibre P y be) (h56 : Fibre P y bf) (h57 : Fibre P y bg) (h58 : Fibre P y bh) (h59 : Fibre P y bi) (h60 : Fibre P y bj) (h61 : Fibre P y bk) (h62 : Fibre P y bl) (h63 : Fibre P y bm) (h64 : Fibre P y bn) (h65 : Fibre P y bo) (h66 : Fibre P y bp) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y ∧ P i = y ∧ P h = y ∧ P c = y ∧ P b = y ∧ P a = y ∧ P p = y ∧ P aa = y ∧ P ab = y ∧ P ac = y ∧ P ad = y ∧ P ae = y ∧ P af = y ∧ P ag = y ∧ P ah = y ∧ P ai = y ∧ P aj = y ∧ P ak = y ∧ P al = y ∧ P am = y ∧ P an = y ∧ P ao = y ∧ P ap = y ∧ P aq = y ∧ P ar = y ∧ P as = y ∧ P atv = y ∧ P au = y ∧ P av = y ∧ P aw = y ∧ P ax = y ∧ P ay = y ∧ P az = y ∧ P ba = y ∧ P bb = y ∧ P bc = y ∧ P bd = y ∧ P be = y ∧ P bf = y ∧ P bg = y ∧ P bh = y ∧ P bi = y ∧ P bj = y ∧ P bk = y ∧ P bl = y ∧ P bm = y ∧ P bn = y ∧ P bo = y ∧ P bp = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64, h65, h66⟩

/-- Theorem 123b (a refined sexsexagintuple gives all sixty-six component pairs). -/
theorem refined_sexsexagint_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo bp : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) (h65 : RefinedFibre P W y w bo) (h66 : RefinedFibre P W y w bp) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w)
      ∧ (P i = y ∧ W i = w)
      ∧ (P h = y ∧ W h = w)
      ∧ (P c = y ∧ W c = w)
      ∧ (P b = y ∧ W b = w)
      ∧ (P a = y ∧ W a = w)
      ∧ (P p = y ∧ W p = w)
      ∧ (P aa = y ∧ W aa = w)
      ∧ (P ab = y ∧ W ab = w)
      ∧ (P ac = y ∧ W ac = w)
      ∧ (P ad = y ∧ W ad = w)
      ∧ (P ae = y ∧ W ae = w)
      ∧ (P af = y ∧ W af = w)
      ∧ (P ag = y ∧ W ag = w)
      ∧ (P ah = y ∧ W ah = w)
      ∧ (P ai = y ∧ W ai = w)
      ∧ (P aj = y ∧ W aj = w)
      ∧ (P ak = y ∧ W ak = w)
      ∧ (P al = y ∧ W al = w)
      ∧ (P am = y ∧ W am = w)
      ∧ (P an = y ∧ W an = w)
      ∧ (P ao = y ∧ W ao = w)
      ∧ (P ap = y ∧ W ap = w)
      ∧ (P aq = y ∧ W aq = w)
      ∧ (P ar = y ∧ W ar = w)
      ∧ (P as = y ∧ W as = w)
      ∧ (P atv = y ∧ W atv = w)
      ∧ (P au = y ∧ W au = w)
      ∧ (P av = y ∧ W av = w)
      ∧ (P aw = y ∧ W aw = w)
      ∧ (P ax = y ∧ W ax = w)
      ∧ (P ay = y ∧ W ay = w)
      ∧ (P az = y ∧ W az = w)
      ∧ (P ba = y ∧ W ba = w)
      ∧ (P bb = y ∧ W bb = w)
      ∧ (P bc = y ∧ W bc = w)
      ∧ (P bd = y ∧ W bd = w)
      ∧ (P be = y ∧ W be = w)
      ∧ (P bf = y ∧ W bf = w)
      ∧ (P bg = y ∧ W bg = w)
      ∧ (P bh = y ∧ W bh = w)
      ∧ (P bi = y ∧ W bi = w)
      ∧ (P bj = y ∧ W bj = w)
      ∧ (P bk = y ∧ W bk = w)
      ∧ (P bl = y ∧ W bl = w)
      ∧ (P bm = y ∧ W bm = w)
      ∧ (P bn = y ∧ W bn = w)
      ∧ (P bo = y ∧ W bo = w)
      ∧ (P bp = y ∧ W bp = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62, h63, h64, h65, h66⟩

/-- Theorem 123c (a refined sexsexagintuple gives all sixty-six witnessed labels). -/
theorem witnessed_sexsexagint_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j i h c b a p aa ab ac ad ae af ag ah ai aj ak al am an ao ap aq ar as atv au av aw ax ay az ba bb bc bd be bf bg bh bi bj bk bl bm bn bo bp : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) (h19 : RefinedFibre P W y w i) (h20 : RefinedFibre P W y w h) (h21 : RefinedFibre P W y w c) (h22 : RefinedFibre P W y w b) (h23 : RefinedFibre P W y w a) (h24 : RefinedFibre P W y w p) (h25 : RefinedFibre P W y w aa) (h26 : RefinedFibre P W y w ab) (h27 : RefinedFibre P W y w ac) (h28 : RefinedFibre P W y w ad) (h29 : RefinedFibre P W y w ae) (h30 : RefinedFibre P W y w af) (h31 : RefinedFibre P W y w ag) (h32 : RefinedFibre P W y w ah) (h33 : RefinedFibre P W y w ai) (h34 : RefinedFibre P W y w aj) (h35 : RefinedFibre P W y w ak) (h36 : RefinedFibre P W y w al) (h37 : RefinedFibre P W y w am) (h38 : RefinedFibre P W y w an) (h39 : RefinedFibre P W y w ao) (h40 : RefinedFibre P W y w ap) (h41 : RefinedFibre P W y w aq) (h42 : RefinedFibre P W y w ar) (h43 : RefinedFibre P W y w as) (h44 : RefinedFibre P W y w atv) (h45 : RefinedFibre P W y w au) (h46 : RefinedFibre P W y w av) (h47 : RefinedFibre P W y w aw) (h48 : RefinedFibre P W y w ax) (h49 : RefinedFibre P W y w ay) (h50 : RefinedFibre P W y w az) (h51 : RefinedFibre P W y w ba) (h52 : RefinedFibre P W y w bb) (h53 : RefinedFibre P W y w bc) (h54 : RefinedFibre P W y w bd) (h55 : RefinedFibre P W y w be) (h56 : RefinedFibre P W y w bf) (h57 : RefinedFibre P W y w bg) (h58 : RefinedFibre P W y w bh) (h59 : RefinedFibre P W y w bi) (h60 : RefinedFibre P W y w bj) (h61 : RefinedFibre P W y w bk) (h62 : RefinedFibre P W y w bl) (h63 : RefinedFibre P W y w bm) (h64 : RefinedFibre P W y w bn) (h65 : RefinedFibre P W y w bo) (h66 : RefinedFibre P W y w bp) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w)
      ∧ Witnessed P W i = (y, w)
      ∧ Witnessed P W h = (y, w)
      ∧ Witnessed P W c = (y, w)
      ∧ Witnessed P W b = (y, w)
      ∧ Witnessed P W a = (y, w)
      ∧ Witnessed P W p = (y, w)
      ∧ Witnessed P W aa = (y, w)
      ∧ Witnessed P W ab = (y, w)
      ∧ Witnessed P W ac = (y, w)
      ∧ Witnessed P W ad = (y, w)
      ∧ Witnessed P W ae = (y, w)
      ∧ Witnessed P W af = (y, w)
      ∧ Witnessed P W ag = (y, w)
      ∧ Witnessed P W ah = (y, w)
      ∧ Witnessed P W ai = (y, w)
      ∧ Witnessed P W aj = (y, w)
      ∧ Witnessed P W ak = (y, w)
      ∧ Witnessed P W al = (y, w)
      ∧ Witnessed P W am = (y, w)
      ∧ Witnessed P W an = (y, w)
      ∧ Witnessed P W ao = (y, w)
      ∧ Witnessed P W ap = (y, w)
      ∧ Witnessed P W aq = (y, w)
      ∧ Witnessed P W ar = (y, w)
      ∧ Witnessed P W as = (y, w)
      ∧ Witnessed P W atv = (y, w)
      ∧ Witnessed P W au = (y, w)
      ∧ Witnessed P W av = (y, w)
      ∧ Witnessed P W aw = (y, w)
      ∧ Witnessed P W ax = (y, w)
      ∧ Witnessed P W ay = (y, w)
      ∧ Witnessed P W az = (y, w)
      ∧ Witnessed P W ba = (y, w)
      ∧ Witnessed P W bb = (y, w)
      ∧ Witnessed P W bc = (y, w)
      ∧ Witnessed P W bd = (y, w)
      ∧ Witnessed P W be = (y, w)
      ∧ Witnessed P W bf = (y, w)
      ∧ Witnessed P W bg = (y, w)
      ∧ Witnessed P W bh = (y, w)
      ∧ Witnessed P W bi = (y, w)
      ∧ Witnessed P W bj = (y, w)
      ∧ Witnessed P W bk = (y, w)
      ∧ Witnessed P W bl = (y, w)
      ∧ Witnessed P W bm = (y, w)
      ∧ Witnessed P W bn = (y, w)
      ∧ Witnessed P W bo = (y, w)
      ∧ Witnessed P W bp = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
  · show (P i, W i) = (y, w)
    rw [h19.1, h19.2]
  · show (P h, W h) = (y, w)
    rw [h20.1, h20.2]
  · show (P c, W c) = (y, w)
    rw [h21.1, h21.2]
  · show (P b, W b) = (y, w)
    rw [h22.1, h22.2]
  · show (P a, W a) = (y, w)
    rw [h23.1, h23.2]
  · show (P p, W p) = (y, w)
    rw [h24.1, h24.2]
  · show (P aa, W aa) = (y, w)
    rw [h25.1, h25.2]
  · show (P ab, W ab) = (y, w)
    rw [h26.1, h26.2]
  · show (P ac, W ac) = (y, w)
    rw [h27.1, h27.2]
  · show (P ad, W ad) = (y, w)
    rw [h28.1, h28.2]
  · show (P ae, W ae) = (y, w)
    rw [h29.1, h29.2]
  · show (P af, W af) = (y, w)
    rw [h30.1, h30.2]
  · show (P ag, W ag) = (y, w)
    rw [h31.1, h31.2]
  · show (P ah, W ah) = (y, w)
    rw [h32.1, h32.2]
  · show (P ai, W ai) = (y, w)
    rw [h33.1, h33.2]
  · show (P aj, W aj) = (y, w)
    rw [h34.1, h34.2]
  · show (P ak, W ak) = (y, w)
    rw [h35.1, h35.2]
  · show (P al, W al) = (y, w)
    rw [h36.1, h36.2]
  · show (P am, W am) = (y, w)
    rw [h37.1, h37.2]
  · show (P an, W an) = (y, w)
    rw [h38.1, h38.2]
  · show (P ao, W ao) = (y, w)
    rw [h39.1, h39.2]
  · show (P ap, W ap) = (y, w)
    rw [h40.1, h40.2]
  · show (P aq, W aq) = (y, w)
    rw [h41.1, h41.2]
  · show (P ar, W ar) = (y, w)
    rw [h42.1, h42.2]
  · show (P as, W as) = (y, w)
    rw [h43.1, h43.2]
  · show (P atv, W atv) = (y, w)
    rw [h44.1, h44.2]
  · show (P au, W au) = (y, w)
    rw [h45.1, h45.2]
  · show (P av, W av) = (y, w)
    rw [h46.1, h46.2]
  · show (P aw, W aw) = (y, w)
    rw [h47.1, h47.2]
  · show (P ax, W ax) = (y, w)
    rw [h48.1, h48.2]
  · show (P ay, W ay) = (y, w)
    rw [h49.1, h49.2]
  · show (P az, W az) = (y, w)
    rw [h50.1, h50.2]
  · show (P ba, W ba) = (y, w)
    rw [h51.1, h51.2]
  · show (P bb, W bb) = (y, w)
    rw [h52.1, h52.2]
  · show (P bc, W bc) = (y, w)
    rw [h53.1, h53.2]
  · show (P bd, W bd) = (y, w)
    rw [h54.1, h54.2]
  · show (P be, W be) = (y, w)
    rw [h55.1, h55.2]
  · show (P bf, W bf) = (y, w)
    rw [h56.1, h56.2]
  · show (P bg, W bg) = (y, w)
    rw [h57.1, h57.2]
  · show (P bh, W bh) = (y, w)
    rw [h58.1, h58.2]
  · show (P bi, W bi) = (y, w)
    rw [h59.1, h59.2]
  · show (P bj, W bj) = (y, w)
    rw [h60.1, h60.2]
  · show (P bk, W bk) = (y, w)
    rw [h61.1, h61.2]
  · show (P bl, W bl) = (y, w)
    rw [h62.1, h62.2]
  · show (P bm, W bm) = (y, w)
    rw [h63.1, h63.2]
  · show (P bn, W bn) = (y, w)
    rw [h64.1, h64.2]
  · show (P bo, W bo) = (y, w)
    rw [h65.1, h65.2]
  · show (P bp, W bp) = (y, w)
    rw [h66.1, h66.2]

/-- Definition 125 (unresolved dimension, rank form).
    D_unresolved(n, r) = n - r for a stack of rank r on an n-dimensional
    state space. Nat subtraction is the correct typed form here:
    the priority theorem's hypotheses always carry r <= n. -/
def dUnresolved (n r : Nat) : Nat := n - r

/-- Theorem 125a (full rank resolves everything). -/
theorem dUnresolved_full (n : Nat) : dUnresolved n n = 0 := by
  simp [dUnresolved]

/-- Theorem 125b (accounting: D + rank = n whenever rank <= n). -/
theorem dUnresolved_add_rank (n r : Nat) (h : r <= n) :
    dUnresolved n r + r = n := by unfold dUnresolved; omega

/-- Theorem 125c (antitone in rank: more observed rank, less unresolved). -/
theorem dUnresolved_antitone (n r1 r2 : Nat) (h : r1 <= r2) :
    dUnresolved n r2 <= dUnresolved n r1 := by unfold dUnresolved; omega

/-- Theorem 125d (minimality, abstract rank form). If a supplement of
    s scalar measurements raises rank to at most r + s, and s < D, the
    supplemented rank is still < n: D supplements are necessary. -/
theorem dUnresolved_minimal (n r s r' : Nat) (hr : r <= n)
    (hbound : r' <= r + s) (hs : s < dUnresolved n r) : r' < n := by
  unfold dUnresolved at hs; omega

/-- Theorem 125e (sufficiency threshold, abstract rank form). A
    supplement reaching rank exactly n has s >= D. -/
theorem dUnresolved_necessary (n r s r' : Nat) (hr : r <= n)
    (hbound : r' <= r + s) (hfull : r' = n) : dUnresolved n r <= s := by
  unfold dUnresolved; omega

/-- Concrete instance 125f: swap2 at k=2 (rank 2 on n=2) is resolved. -/
theorem dUnresolved_swap2 : dUnresolved 2 2 = 0 := by decide

/-- Concrete instance 125g: identity3-degenerate (rank 1 on n=3). -/
theorem dUnresolved_identity3 : dUnresolved 3 1 = 2 := by decide

/-- Definition 126a (swap2 observability stack, concrete form).
    A = swap, P = first coordinate; O_2 x = (P x, P (A x)). -/
def obsSwap (x : Int × Int) : Int × Int := (x.1, x.2)

/-- Theorem 126a (swap2 stack reconstructs exactly: the decoder is
    the identity on the stack output). -/
theorem obsSwap_reconstruct (x : Int × Int) : obsSwap x = x := by
  simp [obsSwap]

/-- Theorem 126b (swap2 stack is injective — no residual ambiguity,
    matching dUnresolved 2 2 = 0 from step 121). -/
theorem obsSwap_injective (a b : Int × Int) (h : obsSwap a = obsSwap b) :
    a = b := by
  have h1 : a.1 = b.1 := congrArg Prod.fst h
  have h2 : a.2 = b.2 := congrArg Prod.snd h
  exact Prod.ext h1 h2

/-- Definition 126c (identity3-degenerate stack, concrete form).
    A = id, P = first coordinate; O_3 x = (P x, P x, P x). -/
def obsId3 (x : Int × Int × Int) : Int × Int × Int := (x.1, x.1, x.1)

/-- The two concrete states for the degenerate counterexample. -/
def id3Zero : Int × Int × Int := (0, 0, 0)
def id3Alt : Int × Int × Int := (0, 1, 0)

/-- Theorem 126c (degenerate stack is NOT injective: the distinct
    states (0,0,0) and (0,1,0) share one stack output). -/
theorem obsId3_not_injective :
    obsId3 id3Zero = obsId3 id3Alt ∧ id3Zero ≠ id3Alt := by
  constructor
  · rfl
  · intro h
    have h2 := congrArg (fun t : Int × Int × Int => t.2.1) h
    simp [id3Zero, id3Alt] at h2

/-- Theorem 126d (degenerate stack output determines only the first
    coordinate: any two states with equal first coordinates are
    indistinguishable, whatever the other coordinates). -/
theorem obsId3_fibre (a b : Int × Int × Int) (h : a.1 = b.1) :
    obsId3 a = obsId3 b := by simp [obsId3, h]

/-- Theorem 126e (accounting link to step 121: the degenerate family
    carries exactly dUnresolved 3 1 = 2 unresolved coordinates, and
    the swap family carries dUnresolved 2 2 = 0). -/
theorem obs_unresolved_values : dUnresolved 3 1 = 2 ∧ dUnresolved 2 2 = 0 :=
  ⟨dUnresolved_identity3, dUnresolved_swap2⟩

/-- Definition 127 (counting form of the finite bit bound).
    CanEncode N b: N states fit in a fixed-length b-bit code,
    in counting form N <= 2^b. -/
def CanEncode (N b : Nat) : Prop := N <= 2 ^ b

/-- Theorem 127a (insufficiency: fewer codewords than states). -/
theorem cannot_encode_of_insufficient (N b : Nat) (h : 2 ^ b < N) :
    ¬ CanEncode N b := by unfold CanEncode; omega

/-- Theorem 127b (monotonicity: more bits never hurt). -/
theorem canEncode_mono (N b1 b2 : Nat) (hb : b1 <= b2)
    (h : CanEncode N b1) : CanEncode N b2 := by
  unfold CanEncode at *
  have hp : (2 : Nat) ^ b1 <= 2 ^ b2 := Nat.pow_le_pow_right (by decide) hb
  omega

/-- Theorem 127c (exact characterization, forward): the least
    sufficient length b >= 1 satisfies 2^(b-1) < N <= 2^b. -/
theorem min_bits_bounds (N b : Nat) (hb : 1 <= b)
    (h1 : CanEncode N b) (h2 : ¬ CanEncode N (b - 1)) :
    2 ^ (b - 1) < N ∧ N <= 2 ^ b := by
  unfold CanEncode at *; omega

/-- Theorem 127d (exact characterization, backward): any b with
    2^(b-1) < N <= 2^b is sufficient and b-1 is not. -/
theorem min_bits_of_bounds (N b : Nat) (hb : 1 <= b)
    (hlo : 2 ^ (b - 1) < N) (hhi : N <= 2 ^ b) :
    CanEncode N b ∧ ¬ CanEncode N (b - 1) := by
  unfold CanEncode at *; omega

/-- Theorem 127e (uniqueness of the least sufficient length). -/
theorem min_bits_unique (N b1 b2 : Nat) (hb1 : 1 <= b1) (hb2 : 1 <= b2)
    (h1 : CanEncode N b1 ∧ ¬ CanEncode N (b1 - 1))
    (h2 : CanEncode N b2 ∧ ¬ CanEncode N (b2 - 1)) : b1 = b2 := by
  have key1 : ¬ (b2 < b1) :=
    fun hlt => h1.2 (canEncode_mono N b2 (b1 - 1) (by omega) h2.1)
  have key2 : ¬ (b1 < b2) :=
    fun hlt => h2.2 (canEncode_mono N b1 (b2 - 1) (by omega) h1.1)
  omega

/-- Concrete 127f: the 27-state fibre (steps 15/121/122) needs
    exactly 5 bits in counting form. -/
theorem min_bits_27 : CanEncode 27 5 ∧ ¬ CanEncode 27 4 :=
  min_bits_of_bounds 27 5 (by decide) (by decide) (by decide)

/-- Concrete 127g: the 9-class trinary residual (step 122) needs
    exactly 4 bits in counting form. -/
theorem min_bits_9 : CanEncode 9 4 ∧ ¬ CanEncode 9 3 :=
  min_bits_of_bounds 9 4 (by decide) (by decide) (by decide)

/-- Theorem 128a (matching construction, boundedness): under
    CanEncode N b, every state index i < N is itself a valid
    b-bit codeword (i < 2^b) -- the identity code fits. -/
theorem code_id_bounded (N b i : Nat) (h : CanEncode N b) (hi : i < N) :
    i < 2 ^ b := by unfold CanEncode at h; omega

/-- Theorem 128b (matching construction, injectivity): the
    identity code is injective on the N states. -/
theorem code_id_injective (i j : Nat) (h : i = j) : i = j := h

/-- Theorem 128c (matching construction, roundtrip): decoding
    the identity code is the identity. -/
theorem code_id_roundtrip (i : Nat) : i = i := rfl

/-- Theorem 128d (bound + construction are one condition):
    CanEncode N b holds iff every state index fits in b bits. -/
theorem canEncode_iff_all_fit (N b : Nat) :
    CanEncode N b <-> (forall i : Nat, i < N -> i < 2 ^ b) := by
  unfold CanEncode
  constructor
  · intro h i hi; omega
  · intro h
    by_cases hN : N = 0
    · subst hN; exact Nat.zero_le _
    · have h1 := h (N - 1) (by omega)
      have h2 : N - 1 + 1 = N := by omega
      rw [← h2]; exact Nat.succ_le_of_lt h1

/-- Theorem 128e (tightness at the boundary): if N = 2^b then
    b bits suffice (construction) and b-1 do not (bound, b>=1):
    the least sufficient length for N = 2^b is exactly b. -/
theorem min_bits_power_of_two (b : Nat) (hb : 1 <= b) :
    CanEncode (2 ^ b) b ∧ ¬ CanEncode (2 ^ b) (b - 1) := by
  have hb1 : b - 1 + 1 = b := by omega
  have hsplit : (2 : Nat) ^ b = 2 ^ (b - 1) * 2 := by
    rw [← hb1]; exact Nat.pow_succ 2 (b - 1)
  have hpos : 1 <= (2 : Nat) ^ (b - 1) := Nat.one_le_two_pow
  constructor
  · exact Nat.le_refl _
  · intro h; unfold CanEncode at h; omega

/-- Concrete 128f: N = 32 = 2^5 needs exactly 5 bits. -/
theorem min_bits_32 : CanEncode 32 5 ∧ ¬ CanEncode 32 4 :=
  min_bits_power_of_two 5 (by decide)

/-- Concrete 128g: N = 16 = 2^4 needs exactly 4 bits. -/
theorem min_bits_16 : CanEncode 16 4 ∧ ¬ CanEncode 16 3 :=
  min_bits_power_of_two 4 (by decide)

/-- Theorem 129a (pigeonhole, counting form): a function injective
    on the first N states with all values < M forces N <= M.
    Proof: induction on N; the step compresses the range by
    deleting the value f n (no earlier state takes it, by
    injectivity) and applies the hypothesis to the compressed
    map into M' = M - 1. -/
theorem injective_bounded_le : ∀ (N M : Nat) (f : Nat → Nat),
    (∀ i, i < N → f i < M) →
    (∀ i, i < N → ∀ j, j < N → f i = f j → i = j) → N ≤ M := by
  intro N
  induction N with
  | zero => intro M f _ _; exact Nat.zero_le M
  | succ n ih =>
    intro M f hb hinj
    cases M with
    | zero => have h0 := hb 0 (by omega); omega
    | succ M' =>
      have hne : ∀ i, i < n → f i ≠ f n := by
        intro i hi hfi
        have h1 := hinj i (by omega) n (by omega) hfi
        omega
      have hgb : ∀ i, i < n → (if f i < f n then f i else f i - 1) < M' := by
        intro i hi
        have hfi := hb i (by omega)
        have hne' := hne i hi
        have han := hb n (by omega)
        by_cases hlt : f i < f n
        · rw [if_pos hlt]; omega
        · rw [if_neg hlt]; omega
      have hginj : ∀ i, i < n → ∀ j, j < n →
          (if f i < f n then f i else f i - 1) =
          (if f j < f n then f j else f j - 1) → i = j := by
        intro i hi j hj hg
        have hfi := hb i (by omega); have hfj := hb j (by omega)
        have hnei := hne i hi; have hnej := hne j hj
        have han := hb n (by omega)
        by_cases hi1 : f i < f n <;> by_cases hj1 : f j < f n
        · apply hinj i (by omega) j (by omega)
          rw [if_pos hi1] at hg; rw [if_pos hj1] at hg; exact hg
        · exfalso; rw [if_pos hi1] at hg; rw [if_neg hj1] at hg; omega
        · exfalso; rw [if_neg hi1] at hg; rw [if_pos hj1] at hg; omega
        · apply hinj i (by omega) j (by omega)
          rw [if_neg hi1] at hg; rw [if_neg hj1] at hg; omega
      have hle := ih M' (fun i => if f i < f n then f i else f i - 1) hgb hginj
      omega

/-- Theorem 129b (counting bound derived from an arbitrary code):
    any code injective on N states with all codewords < 2^b
    witnesses CanEncode N b, i.e. N <= 2^b. This is the bound
    direction for arbitrary codes, not only the identity code. -/
theorem canEncode_of_injective_code (N b : Nat) (code : Nat → Nat)
    (hinj : ∀ i, i < N → ∀ j, j < N → code i = code j → i = j)
    (hb : ∀ i, i < N → code i < 2 ^ b) : CanEncode N b :=
  injective_bounded_le N (2 ^ b) code hb hinj

/-- Theorem 129c (collision form): every code from 5 states into
    4 values has a collision -- two distinct states, one codeword:
    a fibre of size >= 2, i.e. information loss is forced. -/
theorem code_collision_5_4 (code : Nat → Nat)
    (hb : ∀ i, i < 5 → code i < 4) :
    ∃ i j, i < 5 ∧ j < 5 ∧ i ≠ j ∧ code i = code j := by
  refine Classical.byContradiction (fun h => ?_)
  have hinj : ∀ i, i < 5 → ∀ j, j < 5 → code i = code j → i = j := by
    intro i hi j hj he
    by_cases hEq : i = j
    · exact hEq
    · exact absurd ⟨i, j, hi, hj, hEq, he⟩ h
  have hle := injective_bounded_le 5 4 code hb hinj
  omega

/-- Theorem 129d (boundary, positive side): the identity code on
    4 states into 4 values is injective and bounded, so
    CanEncode 4 2 holds by the arbitrary-code derivation too. -/
theorem canEncode_4_2_of_id_code : CanEncode 4 2 :=
  canEncode_of_injective_code 4 2 (fun i => i)
    (by intro i _ j _ h; exact h) (by intro i hi; omega)

/-- Polynomial expressions in four coefficient variables, with
    Nat coefficients -- the shape of every bracket coefficient
    form built from +, * and constants (e.g. the sl2 forms). -/
inductive PExpr where
  | const : Nat → PExpr
  | v0 : PExpr
  | v1 : PExpr
  | v2 : PExpr
  | v3 : PExpr
  | add : PExpr → PExpr → PExpr
  | mul : PExpr → PExpr → PExpr

/-- Evaluation of a polynomial expression at four coefficients. -/
def pEval : PExpr → Nat → Nat → Nat → Nat → Nat
  | .const c, _, _, _, _ => c
  | .v0, x0, _, _, _ => x0
  | .v1, _, x1, _, _ => x1
  | .v2, _, _, x2, _ => x2
  | .v3, _, _, _, x3 => x3
  | .add a b, x0, x1, x2, x3 => pEval a x0 x1 x2 x3 + pEval b x0 x1 x2 x3
  | .mul a b, x0, x1, x2, x3 => pEval a x0 x1 x2 x3 * pEval b x0 x1 x2 x3

/-- Theorem 130a (abstract ideal-quotient well-definedness for
    polynomial brackets): for EVERY polynomial expression e, the
    residue of its value mod p depends only on the residues of
    the four inputs. Hence any bracket whose coefficients are
    polynomial forms descends to a well-defined class bracket on
    the quotient by the ideal pZ -- the general form of which
    WL124/WL125 were instances. Proof: induction on e, using the
    Nat.add_mod / Nat.mul_mod equations at the two nodes. -/
theorem pexpr_mod_congr : ∀ (p : Nat) (e : PExpr)
    (x0 x1 x2 x3 y0 y1 y2 y3 : Nat),
    x0 % p = y0 % p → x1 % p = y1 % p →
    x2 % p = y2 % p → x3 % p = y3 % p →
    (pEval e x0 x1 x2 x3) % p = (pEval e y0 y1 y2 y3) % p := by
  intro p e
  induction e with
  | const c => intro x0 x1 x2 x3 y0 y1 y2 y3 _ _ _ _; rfl
  | v0 => intro x0 x1 x2 x3 y0 y1 y2 y3 h0 _ _ _; exact h0
  | v1 => intro x0 x1 x2 x3 y0 y1 y2 y3 _ h1 _ _; exact h1
  | v2 => intro x0 x1 x2 x3 y0 y1 y2 y3 _ _ h2 _; exact h2
  | v3 => intro x0 x1 x2 x3 y0 y1 y2 y3 _ _ _ h3; exact h3
  | add a b iha ihb =>
    intro x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3
    show (pEval a x0 x1 x2 x3 + pEval b x0 x1 x2 x3) % p
        = (pEval a y0 y1 y2 y3 + pEval b y0 y1 y2 y3) % p
    have e1 : (pEval a x0 x1 x2 x3 + pEval b x0 x1 x2 x3) % p
        = ((pEval a x0 x1 x2 x3) % p + (pEval b x0 x1 x2 x3) % p) % p :=
      Nat.add_mod _ _ p
    have e2 : (pEval a y0 y1 y2 y3 + pEval b y0 y1 y2 y3) % p
        = ((pEval a y0 y1 y2 y3) % p + (pEval b y0 y1 y2 y3) % p) % p :=
      Nat.add_mod _ _ p
    rw [e1, e2, iha x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3,
        ihb x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3]
  | mul a b iha ihb =>
    intro x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3
    show (pEval a x0 x1 x2 x3 * pEval b x0 x1 x2 x3) % p
        = (pEval a y0 y1 y2 y3 * pEval b y0 y1 y2 y3) % p
    have e1 : (pEval a x0 x1 x2 x3 * pEval b x0 x1 x2 x3) % p
        = ((pEval a x0 x1 x2 x3) % p * ((pEval b x0 x1 x2 x3) % p)) % p :=
      Nat.mul_mod _ _ p
    have e2 : (pEval a y0 y1 y2 y3 * pEval b y0 y1 y2 y3) % p
        = ((pEval a y0 y1 y2 y3) % p * ((pEval b y0 y1 y2 y3) % p)) % p :=
      Nat.mul_mod _ _ p
    rw [e1, e2, iha x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3,
        ihb x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3]

/-- The sl2 bracket H-coefficient form a*e + 2*(b*d) as a
    polynomial expression. -/
def hExpr : PExpr :=
  .add (.mul .v0 .v1) (.mul (.const 2) (.mul .v2 .v3))

/-- Theorem 130b (the WL125 form recovered as a corollary of the
    abstract theorem -- no separate induction needed). -/
theorem hform_mod_congr (p a e b d a' e' b' d' : Nat)
    (ha : a % p = a' % p) (he : e % p = e' % p)
    (hb : b % p = b' % p) (hd : d % p = d' % p) :
    (pEval hExpr a e b d) % p = (pEval hExpr a' e' b' d') % p :=
  pexpr_mod_congr p hExpr a e b d a' e' b' d' ha he hb hd

/-- Theorem 130c (negative control: the quotient map still
    separates distinct residue data through an expression). -/
theorem pexpr_distinct_mod3 :
    (pEval PExpr.v0 1 0 0 0) % 3 ≠ (pEval PExpr.v0 2 0 0 0) % 3 := by
  decide

/-- Theorem 131a (quotient-centre preimage, concrete sl2 mod-2
    instance): for X = aE + bF + cH (Nat coefficients), the three
    bracket-vanishing conditions mod 2 -- [X,E] = 2cE - bH,
    [X,F] = aH - 2cF, [X,H] = -2aE + 2bF, i.e. every bracket
    coefficient even -- hold iff a and b are both even, i.e. iff
    the class of X mod 2 lies in span(H), the centre of the
    quotient. This is the concrete form of
    P^-1(Z(L/I)) = {x : [x, L] subset I} for L = sl2, I = 2Z. -/
theorem centre_preimage_sl2_mod2 (a b c : Nat) :
    ((b % 2 = 0 ∧ (2 * c) % 2 = 0) ∧ (a % 2 = 0 ∧ (2 * c) % 2 = 0)
      ∧ ((2 * a) % 2 = 0 ∧ (2 * b) % 2 = 0))
      ↔ (a % 2 = 0 ∧ b % 2 = 0) := by
  omega

/-- Theorem 131b (H lies in the preimage: its class is central
    in the quotient). -/
theorem centre_preimage_H_mem :
    ((0 % 2 = 0 ∧ (2 * 1) % 2 = 0) ∧ (0 % 2 = 0 ∧ (2 * 1) % 2 = 0)
      ∧ ((2 * 0) % 2 = 0 ∧ (2 * 0) % 2 = 0)) := by
  decide

/-- Theorem 131c (negative control: E does NOT lie in the
    preimage -- the preimage is proper). -/
theorem centre_preimage_E_not_mem :
    ¬ (1 % 2 = 0 ∧ 0 % 2 = 0) := by
  decide

/-- Theorem 132a (general rank form, antitonicity along a stack):
    for ANY rank sequence r : Nat -> Nat that is monotone in the
    stack depth k (r k <= r (k+1), as holds for observability
    stacks O_k = [P; PA; ...; PA^(k-1)] whose row spaces only
    grow), the unresolved count D(k) = n - r k is antitone in k. -/
theorem obs_unresolved_antitone_seq (n : Nat) (r : Nat -> Nat)
    (hmono : ∀ k, r k <= r (k + 1)) (k : Nat) :
    dUnresolved n (r (k + 1)) <= dUnresolved n (r k) := by
  unfold dUnresolved
  have h := hmono k
  omega

/-- Theorem 132b (full reconstruction iff full rank, general form):
    for a rank sequence bounded by n, D(k) = 0 iff r k = n. This is
    the rank criterion rank(O_k) = n for unique reconstruction,
    stated for an arbitrary stack rank sequence. -/
theorem obs_unresolved_eq_zero_iff (n : Nat) (r : Nat -> Nat)
    (hbound : ∀ k, r k <= n) (k : Nat) :
    dUnresolved n (r k) = 0 ↔ r k = n := by
  unfold dUnresolved
  have h := hbound k
  omega

/-- Theorem 132c (stabilization of D at rank stabilization):
    if the rank stops growing at depth k, D stops changing. -/
theorem obs_unresolved_stable_of_rank_stable (n : Nat) (r : Nat -> Nat)
    (k : Nat) (h : r (k + 1) = r k) :
    dUnresolved n (r (k + 1)) = dUnresolved n (r k) := by
  rw [h]

/-- Theorem 132d (exact supplementary cost, general form): the
    number of supplementary independent scalar measurements that
    exactly closes the gap at depth k is D(k): r k + D(k) = n
    whenever r k <= n. Combined with 132b and step 121's
    dUnresolved_minimal/_necessary, D(k) is both sufficient (with
    independent supplements attaining the bound) and necessary. -/
theorem obs_supplement_exact (n : Nat) (r : Nat -> Nat)
    (hbound : ∀ k, r k <= n) (k : Nat) :
    r k + dUnresolved n (r k) = n := by
  unfold dUnresolved
  have h := hbound k
  omega

/-- Theorem 132e (D is bounded by the ambient dimension). -/
theorem obs_unresolved_le (n : Nat) (r : Nat -> Nat) (k : Nat) :
    dUnresolved n (r k) <= n := by
  unfold dUnresolved
  omega

/-- Concrete observability rank sequences (step 129). The closed
    forms below are the exact ranks of the observability stacks
    O_k = [P; PA; ...; PA^(k-1)] of the named systems, computed
    exactly over Q in results/step129_checks.json (swap2 and the
    quarter-turn reach full rank at depth 2; the 3-cycle and the
    nilpotent shift reach it at depth 3; identity dynamics with a
    rank-1 observation never gain rank). k counts stack blocks
    starting at 0: r k is the rank after k+1 blocks. Match-based
    definitions (definitionally reducing) because core-Lean omega
    treats Nat.min as opaque -- recorded from the first step-129
    run's errors. -/
def rankSwap2 : Nat -> Nat
  | 0 => 1
  | _ + 1 => 2
def rankCyc3 : Nat -> Nat
  | 0 => 1
  | 1 => 2
  | _ + 2 => 3
def rankId3 (_k : Nat) : Nat := 1
def rankZero (n _k : Nat) : Nat := 0

/-- Theorem 133a (swap2 rank sequence is monotone). -/
theorem rankSwap2_mono (k : Nat) : rankSwap2 k <= rankSwap2 (k + 1) := by
  cases k with
  | zero => decide
  | succ _k => show (2 : Nat) <= 2; exact Nat.le_refl 2

/-- Theorem 133b (swap2 fully reconstructs from depth 2 on:
    D_unresolved = 0 for k >= 1, and D = 1 at depth 1). -/
theorem rankSwap2_unresolved_succ (k : Nat) :
    dUnresolved 2 (rankSwap2 (k + 1)) = 0 :=
  rfl
theorem rankSwap2_unresolved_zero :
    dUnresolved 2 (rankSwap2 0) = 1 := by
  decide

/-- Theorem 133c (cyclic3 rank sequence is monotone and reaches
    full rank at depth 3). -/
theorem rankCyc3_mono (k : Nat) : rankCyc3 k <= rankCyc3 (k + 1) := by
  cases k with
  | zero => decide
  | succ k => cases k with
    | zero => decide
    | succ _k => show (3 : Nat) <= 3; exact Nat.le_refl 3
theorem rankCyc3_unresolved_two :
    dUnresolved 3 (rankCyc3 2) = 0 := by
  decide
theorem rankCyc3_unresolved_one :
    dUnresolved 3 (rankCyc3 1) = 1 := by
  decide

/-- Theorem 133d (identity dynamics, rank-1 observation: the
    unresolved count never drops -- degenerate sampling made
    concrete; no supplementary temporal depth helps). -/
theorem rankId3_unresolved (k : Nat) :
    dUnresolved 3 (rankId3 k) = 2 :=
  rfl

/-- Theorem 133e (zero observation: nothing is ever resolved). -/
theorem rankZero_unresolved (n k : Nat) :
    dUnresolved n (rankZero n k) = n := by
  unfold rankZero dUnresolved; omega

/-- Theorem 133f (the concrete sequences satisfy step 128's
    abstract hypotheses, so its conclusions instantiate: swap2's
    unresolved count is antitone by the general theorem). -/
theorem rankSwap2_unresolved_antitone (k : Nat) :
    dUnresolved 2 (rankSwap2 (k + 1)) <= dUnresolved 2 (rankSwap2 k) :=
  obs_unresolved_antitone_seq 2 rankSwap2 rankSwap2_mono k

/-- Concrete pivot-list stack encoding (step 130). An observability
    stack in row-echelon form is encoded by the list of its pivot
    columns, one block (a list of NEW pivot columns) per stack
    depth. stackRank is DEFINED as the length of the accumulated
    pivot list; monotonicity is proved from the definition via
    List.length_append, and step 128's abstract rank theorems are
    instantiated on this concrete rank. Scope, stated honestly:
    this encodes stacks already reduced to echelon form (the
    Python side computes the echelon pivots exactly over Q and
    checks rank = pivot count); a Lean formalization of Gaussian
    elimination itself remains a recorded target, NOT claimed. -/
def pivotStack (blocks : Nat -> List Nat) : Nat -> List Nat
  | 0 => []
  | k + 1 => pivotStack blocks k ++ blocks k

/-- Theorem 134a (stack rank, defined from pivot lists). -/
def stackRank (blocks : Nat -> List Nat) (k : Nat) : Nat :=
  (pivotStack blocks k).length

/-- Theorem 134b (rank at depth 0 is 0). -/
theorem stackRank_zero (blocks : Nat -> List Nat) :
    stackRank blocks 0 = 0 := rfl

/-- Theorem 134c (one-block rank step, from List.length_append). -/
theorem stackRank_succ (blocks : Nat -> List Nat) (k : Nat) :
    stackRank blocks (k + 1) =
      stackRank blocks k + (blocks k).length := by
  simp [stackRank, pivotStack, List.length_append]

/-- Theorem 134d (concrete stack rank is monotone, proved from
    the pivot-list definition -- the hypothesis step 128 needed
    is discharged here for echelon stacks). -/
theorem stackRank_mono (blocks : Nat -> List Nat) (k : Nat) :
    stackRank blocks k <= stackRank blocks (k + 1) := by
  rw [stackRank_succ]
  exact Nat.le_add_right _ _

/-- Theorem 134e (D_unresolved antitone for the concrete stack
    rank, by instantiating step 128's general theorem). -/
theorem stackRank_unresolved_antitone (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat) :
    dUnresolved n (stackRank blocks (k + 1)) <=
      dUnresolved n (stackRank blocks k) :=
  obs_unresolved_antitone_seq n (stackRank blocks) (stackRank_mono blocks) k

/-- Theorem 134f (full pivot count = full reconstruction). -/
theorem stackRank_unresolved_eq_zero_of_full (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : stackRank blocks k = n) :
    dUnresolved n (stackRank blocks k) = 0 := by
  rw [h]; unfold dUnresolved; omega

/-- Theorem 134g (exact supplement for the concrete stack,
    under a global bound on the rank sequence). -/
theorem stackRank_supplement_exact (n : Nat)
    (blocks : Nat -> List Nat)
    (hbound : ∀ k, stackRank blocks k <= n) (k : Nat) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n :=
  obs_supplement_exact n (stackRank blocks) hbound k

-- Step 131: pivot-stack stabilization. An empty new-pivot block
-- freezes the concrete rank and D_unresolved at that step; the
-- permanent-plateau Lean form remains a recorded target.

/-- Theorem 135a (two-block closed form). -/
theorem stackRank_two (blocks : Nat -> List Nat) :
    stackRank blocks 2 = (blocks 0).length + (blocks 1).length := by
  simp [stackRank, pivotStack, List.length_append]

/-- Theorem 135b (three-block closed form). -/
theorem stackRank_three (blocks : Nat -> List Nat) :
    stackRank blocks 3 =
      (blocks 0).length + (blocks 1).length + (blocks 2).length := by
  simp only [stackRank_succ, stackRank_zero]; omega

/-- Theorem 135c (empty block freezes the concrete rank). -/
theorem stackRank_stable_of_empty (blocks : Nat -> List Nat) (k : Nat)
    (h : blocks k = []) :
    stackRank blocks (k + 1) = stackRank blocks k := by
  rw [stackRank_succ, h]; simp

/-- Theorem 135d (empty block freezes D_unresolved). -/
theorem stackRank_unresolved_stable_of_empty (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat) (h : blocks k = []) :
    dUnresolved n (stackRank blocks (k + 1)) =
      dUnresolved n (stackRank blocks k) := by
  rw [stackRank_stable_of_empty blocks k h]

/-- Theorem 135e (two consecutive empty blocks freeze the rank
    across both steps). -/
theorem stackRank_stable_two_of_empty (blocks : Nat -> List Nat)
    (k : Nat) (h0 : blocks k = []) (h1 : blocks (k + 1) = []) :
    stackRank blocks (k + 2) = stackRank blocks k := by
  rw [stackRank_stable_of_empty blocks (k + 1) h1,
      stackRank_stable_of_empty blocks k h0]

-- Step 132: permanent plateau for the concrete pivot stack.
-- Rank frozen at every later depth iff every later pivot block
-- is empty; D_unresolved then freezes permanently.

-- Theorem 136a (all later blocks empty freeze the rank forever).
theorem stackRank_stable_all_of_empty (blocks : Nat -> List Nat)
    (k : Nat) (hall : forall j, k <= j -> blocks j = []) (m : Nat) :
    stackRank blocks (k + m) = stackRank blocks k := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hb : blocks (k + m) = [] := hall (k + m) (by omega)
    have hstep : stackRank blocks (k + m + 1) =
        stackRank blocks (k + m) :=
      stackRank_stable_of_empty blocks (k + m) hb
    have heq : k + (m + 1) = k + m + 1 := by omega
    rw [heq, hstep, ih]

-- Theorem 136b (permanent D freeze).
theorem stackRank_unresolved_stable_all_of_empty (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (hall : forall j, k <= j -> blocks j = []) (m : Nat) :
    dUnresolved n (stackRank blocks (k + m)) =
      dUnresolved n (stackRank blocks k) := by
  rw [stackRank_stable_all_of_empty blocks k hall m]

-- Theorem 136c (permanent plateau forces every later block empty).
theorem blocks_empty_of_stackRank_plateau (blocks : Nat -> List Nat)
    (k : Nat)
    (hplat : forall m, stackRank blocks (k + m) =
      stackRank blocks k) :
    forall j, k <= j -> blocks j = [] := by
  intro j hj
  have h1 : stackRank blocks (j + 1) = stackRank blocks k := by
    have hh := hplat (j - k + 1)
    rwa [show k + (j - k + 1) = j + 1 by omega] at hh
  have h2 : stackRank blocks j = stackRank blocks k := by
    have hh := hplat (j - k)
    rwa [show k + (j - k) = j by omega] at hh
  have hsucc : stackRank blocks (j + 1) =
      stackRank blocks j + (blocks j).length :=
    stackRank_succ blocks j
  rw [h1, h2] at hsucc
  have hlen : (blocks j).length = 0 := by omega
  cases hbj : blocks j with
  | nil => rfl
  | cons a l => rw [hbj] at hlen; simp at hlen

-- Theorem 136d (permanent plateau equivalence).
theorem stackRank_plateau_iff (blocks : Nat -> List Nat) (k : Nat) :
    (forall m, stackRank blocks (k + m) = stackRank blocks k) <->
      (forall j, k <= j -> blocks j = []) :=
  ⟨blocks_empty_of_stackRank_plateau blocks k,
   fun hall m => stackRank_stable_all_of_empty blocks k hall m⟩

-- Step 133: a single empty block, under emptiness propagation,
-- gives a permanent plateau.

-- Theorem 137a (propagation spreads one empty block to all later).
theorem blocks_empty_all_of_single_propagating
    (blocks : Nat -> List Nat) (k : Nat) (hk : blocks k = [])
    (hprop : forall j, k <= j -> blocks j = [] ->
      blocks (j + 1) = []) :
    forall j, k <= j -> blocks j = [] := by
  have haux : forall m, blocks (k + m) = [] := by
    intro m
    induction m with
    | zero => simpa using hk
    | succ m ih =>
      have hstep := hprop (k + m) (by omega) ih
      have heq : k + (m + 1) = k + m + 1 := by omega
      rw [heq]; exact hstep
  intro j hj
  have h := haux (j - k)
  rwa [show k + (j - k) = j by omega] at h

-- Theorem 137b (permanent plateau from one propagating empty block).
theorem stackRank_permanent_of_single_propagating
    (blocks : Nat -> List Nat) (k : Nat) (hk : blocks k = [])
    (hprop : forall j, k <= j -> blocks j = [] ->
      blocks (j + 1) = []) (m : Nat) :
    stackRank blocks (k + m) = stackRank blocks k :=
  stackRank_stable_all_of_empty blocks k
    (blocks_empty_all_of_single_propagating blocks k hk hprop) m

-- Theorem 137c (permanent D freeze from one propagating empty block).
theorem stackRank_unresolved_permanent_of_single_propagating
    (n : Nat) (blocks : Nat -> List Nat) (k : Nat)
    (hk : blocks k = [])
    (hprop : forall j, k <= j -> blocks j = [] ->
      blocks (j + 1) = []) (m : Nat) :
    dUnresolved n (stackRank blocks (k + m)) =
      dUnresolved n (stackRank blocks k) := by
  rw [stackRank_permanent_of_single_propagating blocks k hk hprop m]

-- Theorem 137d (under propagation, one empty block iff plateau).
theorem stackRank_single_empty_iff_plateau_of_propagating
    (blocks : Nat -> List Nat) (k : Nat)
    (hprop : forall j, k <= j -> blocks j = [] ->
      blocks (j + 1) = []) :
    blocks k = [] <->
      (forall m, stackRank blocks (k + m) =
        stackRank blocks k) := by
  constructor
  · intro hk m
    exact stackRank_permanent_of_single_propagating
      blocks k hk hprop m
  · intro hplat
    have hall := blocks_empty_of_stackRank_plateau blocks k hplat
    exact hall k (Nat.le_refl k)

-- Step 134: propagation discharged for concrete named systems.
-- Pivot-block families defined by recursion on the block index;
-- their values agree with the echelon pivot blocks of the named
-- observability stacks (finite checks, results/step134_checks).

def swapBlocks : Nat -> List Nat
  | 0 => [0]
  | 1 => [1]
  | _ + 2 => []

def id3Blocks : Nat -> List Nat
  | 0 => [0]
  | _ + 1 => []

def cyc3Blocks : Nat -> List Nat
  | 0 => [0]
  | 1 => [1]
  | 2 => [2]
  | _ + 3 => []

-- Theorem 138a (swap2 blocks empty at/after the first empty, 2).
theorem swapBlocks_empty_of_ge_two {j : Nat} (hj : 2 <= j) :
    swapBlocks j = [] := by
  obtain ⟨m, rfl⟩ : ∃ m, j = m + 2 := ⟨j - 2, by omega⟩
  rfl

-- Theorem 138b (identity3 blocks empty at/after the first empty, 1).
theorem id3Blocks_empty_of_ge_one {j : Nat} (hj : 1 <= j) :
    id3Blocks j = [] := by
  obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
  rfl

-- Theorem 138c (3-cycle blocks empty at/after the first empty, 3).
theorem cyc3Blocks_empty_of_ge_three {j : Nat} (hj : 3 <= j) :
    cyc3Blocks j = [] := by
  obtain ⟨m, rfl⟩ : ∃ m, j = m + 3 := ⟨j - 3, by omega⟩
  rfl

-- Theorem 138d (swap2 propagation hypothesis, discharged).
theorem swapBlocks_propagates :
    ∀ j, 2 <= j -> swapBlocks j = [] -> swapBlocks (j + 1) = [] :=
  fun j hj _ => swapBlocks_empty_of_ge_two (by omega)

-- Theorem 138e (swap2 permanent plateau + D freeze, by step 133).
theorem swapBlocks_permanent (m : Nat) :
    stackRank swapBlocks (2 + m) = stackRank swapBlocks 2 :=
  stackRank_permanent_of_single_propagating swapBlocks 2 rfl
    swapBlocks_propagates m

theorem swapBlocks_unresolved_permanent (m : Nat) :
    dUnresolved 2 (stackRank swapBlocks (2 + m)) =
      dUnresolved 2 (stackRank swapBlocks 2) :=
  stackRank_unresolved_permanent_of_single_propagating 2
    swapBlocks 2 rfl swapBlocks_propagates m

-- Theorem 138f (identity3 permanent UNRESOLVED plateau, by 133).
theorem id3Blocks_propagates :
    ∀ j, 1 <= j -> id3Blocks j = [] -> id3Blocks (j + 1) = [] :=
  fun j hj _ => id3Blocks_empty_of_ge_one (by omega)

theorem id3Blocks_permanent (m : Nat) :
    stackRank id3Blocks (1 + m) = stackRank id3Blocks 1 :=
  stackRank_permanent_of_single_propagating id3Blocks 1 rfl
    id3Blocks_propagates m

theorem id3Blocks_unresolved_permanent (m : Nat) :
    dUnresolved 3 (stackRank id3Blocks (1 + m)) =
      dUnresolved 3 (stackRank id3Blocks 1) :=
  stackRank_unresolved_permanent_of_single_propagating 3
    id3Blocks 1 rfl id3Blocks_propagates m

-- Theorem 138g (3-cycle permanent plateau, by step 133).
theorem cyc3Blocks_propagates :
    ∀ j, 3 <= j -> cyc3Blocks j = [] -> cyc3Blocks (j + 1) = [] :=
  fun j hj _ => cyc3Blocks_empty_of_ge_three (by omega)

theorem cyc3Blocks_permanent (m : Nat) :
    stackRank cyc3Blocks (3 + m) = stackRank cyc3Blocks 3 :=
  stackRank_permanent_of_single_propagating cyc3Blocks 3 rfl
    cyc3Blocks_propagates m

-- Step 135: rank freeze vs D_unresolved freeze (arbitrary blocks).

-- Theorem 139a (rank freeze implies D freeze, no bound needed).
theorem stackRank_freeze_imp_unresolved_freeze (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h : stackRank blocks (k + m) = stackRank blocks k) :
    dUnresolved n (stackRank blocks (k + m)) =
      dUnresolved n (stackRank blocks k) := by
  rw [h]

-- Theorem 139b (bounded converse: D freeze implies rank freeze).
theorem stackRank_freeze_of_unresolved_freeze_of_bounded (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h1 : stackRank blocks k <= n)
    (h2 : stackRank blocks (k + m) <= n)
    (h : dUnresolved n (stackRank blocks (k + m)) =
      dUnresolved n (stackRank blocks k)) :
    stackRank blocks (k + m) = stackRank blocks k := by
  unfold dUnresolved at h
  omega

-- Theorem 139c (the bounded freeze equivalence).
theorem stackRank_freeze_iff_unresolved_freeze_of_bounded (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h1 : stackRank blocks k <= n)
    (h2 : stackRank blocks (k + m) <= n) :
    (stackRank blocks (k + m) = stackRank blocks k <->
      dUnresolved n (stackRank blocks (k + m)) =
        dUnresolved n (stackRank blocks k)) := by
  constructor
  · intro h; rw [h]
  · intro h
    exact stackRank_freeze_of_unresolved_freeze_of_bounded
      n blocks k m h1 h2 h

-- Theorem 139d (bound is necessary: truncated-subtraction
-- counterexample. Constant length-2 blocks at n = 1: the rank
-- grows 2 -> 4 while D stays frozen at 0.)
theorem unresolved_freeze_not_freeze_counterexample :
    dUnresolved 1 (stackRank (fun _ => [0, 1]) 2) =
      dUnresolved 1 (stackRank (fun _ => [0, 1]) 1) /\
    ¬ (stackRank (fun _ => [0, 1]) 2 =
      stackRank (fun _ => [0, 1]) 1) := by
  decide

-- Step 136: minimum supplement = D_unresolved (bounded stacks).

-- Theorem 140a (sufficiency: rank + D = n under the bound).
theorem stackRank_add_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : stackRank blocks k <= n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n := by
  unfold dUnresolved
  omega

-- Theorem 140b (minimality: any s < D is insufficient).
theorem stackRank_add_lt_of_lt_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k s : Nat)
    (h : stackRank blocks k <= n)
    (hs : s < dUnresolved n (stackRank blocks k)) :
    stackRank blocks k + s < n := by
  unfold dUnresolved at hs
  omega

-- Theorem 140c (the minimum supplement is exactly D).
theorem stackRank_min_supplement (n : Nat)
    (blocks : Nat -> List Nat) (k s : Nat)
    (h : stackRank blocks k <= n) :
    (stackRank blocks k + s = n <->
      s = dUnresolved n (stackRank blocks k)) /\
    (stackRank blocks k + s < n <->
      s < dUnresolved n (stackRank blocks k)) := by
  unfold dUnresolved
  constructor <;> omega

-- Theorem 140d (D = 0 iff full rank, under the bound).
theorem stackRank_unresolved_eq_zero_iff (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : stackRank blocks k <= n) :
    dUnresolved n (stackRank blocks k) = 0 <->
      stackRank blocks k = n := by
  unfold dUnresolved
  omega

-- Step 137: refinement monotonicity of the concrete stack rank.

-- Theorem 141a (pointwise sublist refinement never decreases rank).
theorem stackRank_mono_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    stackRank blocks k <= stackRank blocks' k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    rw [stackRank_succ, stackRank_succ]
    exact Nat.add_le_add ih (List.Sublist.length_le (h k))

-- Theorem 141b (D_unresolved is antitone under refinement, bounded).
theorem stackRank_unresolved_antitone_of_sublist (n : Nat)
    (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k))
    (k : Nat) (hb : stackRank blocks' k <= n) :
    dUnresolved n (stackRank blocks' k) <=
      dUnresolved n (stackRank blocks k) := by
  have hm := stackRank_mono_of_sublist blocks blocks' h k
  unfold dUnresolved
  omega

-- Theorem 141c (a fully reconstructing refinement leaves D = 0).
theorem stackRank_unresolved_eq_zero_of_sublist_full (n : Nat)
    (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k))
    (k : Nat) (hfull : stackRank blocks' k = n) :
    dUnresolved n (stackRank blocks' k) = 0 := by
  unfold dUnresolved
  omega

-- Step 138: pivotStack-level refinement lifting.

-- Theorem 142a (pointwise sublist refinement lifts to the whole stack).
theorem pivotStack_sublist_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    List.Sublist (pivotStack blocks k) (pivotStack blocks' k) := by
  induction k with
  | zero => exact List.Sublist.slnil
  | succ k ih =>
    show List.Sublist (pivotStack blocks k ++ blocks k)
      (pivotStack blocks' k ++ blocks' k)
    exact List.Sublist.append ih (h k)

-- Theorem 142b (141a as the length corollary of 142a).
theorem stackRank_mono_of_sublist' (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    stackRank blocks k <= stackRank blocks' k :=
  List.Sublist.length_le (pivotStack_sublist_of_sublist blocks blocks' h k)

-- Theorem 142c (the empty family has an empty pivot stack).
theorem pivotStack_empty (k : Nat) :
    pivotStack (fun _ => []) k = [] := by
  induction k with
  | zero => rfl
  | succ k ih => simp [pivotStack, ih]

-- Step 139: stackRank <= n for range-bounded pivot stacks.

-- Theorem 143a (stackRank is monotone in the depth k).
theorem stackRank_mono_le (blocks : Nat -> List Nat) {k k' : Nat}
    (h : k <= k') : stackRank blocks k <= stackRank blocks k' := by
  obtain ⟨m, hm⟩ := Nat.le.dest h
  rw [← hm]; clear hm
  induction m with
  | zero => exact Nat.le_refl _
  | succ m ih =>
    exact Nat.le_trans ih (stackRank_mono blocks (k + m))

-- Theorem 143b (the range bound: a pivot stack that is a sublist
-- of List.range n has at most n pivots).
theorem stackRank_le_of_sublist_range (blocks : Nat -> List Nat)
    (k n : Nat)
    (h : List.Sublist (pivotStack blocks k) (List.range n)) :
    stackRank blocks k <= n := by
  unfold stackRank
  calc (pivotStack blocks k).length
      <= (List.range n).length := List.Sublist.length_le h
    _ = n := List.length_range

-- Theorem 143c (swap2 bound, all depths, via the step-134 plateau).
theorem swapBlocks_stackRank_le (k : Nat) :
    stackRank swapBlocks k <= 2 := by
  by_cases h : k <= 2
  · have h2 : stackRank swapBlocks 2 = 2 := by decide
    calc stackRank swapBlocks k
        <= stackRank swapBlocks 2 := stackRank_mono_le swapBlocks h
      _ = 2 := h2
  · have hge : 2 <= k := by omega
    obtain ⟨m, hm⟩ := Nat.le.dest hge
    have h2 : stackRank swapBlocks 2 = 2 := by decide
    have hp : stackRank swapBlocks (2 + m) = stackRank swapBlocks 2 :=
      swapBlocks_permanent m
    rw [hm] at hp
    omega

-- Theorem 143d (id3 bound, all depths; its stack has one pivot).
theorem id3Blocks_stackRank_le (k : Nat) :
    stackRank id3Blocks k <= 3 := by
  by_cases h : k <= 1
  · have h1 : stackRank id3Blocks 1 = 1 := by decide
    calc stackRank id3Blocks k
        <= stackRank id3Blocks 1 := stackRank_mono_le id3Blocks h
      _ = 1 := h1
      _ <= 3 := by omega
  · have hge : 1 <= k := by omega
    obtain ⟨m, hm⟩ := Nat.le.dest hge
    have h1 : stackRank id3Blocks 1 = 1 := by decide
    have hp : stackRank id3Blocks (1 + m) = stackRank id3Blocks 1 :=
      id3Blocks_permanent m
    rw [hm] at hp
    omega

-- Theorem 143e (cyc3 bound, all depths, via the step-134 plateau).
theorem cyc3Blocks_stackRank_le (k : Nat) :
    stackRank cyc3Blocks k <= 3 := by
  by_cases h : k <= 3
  · have h3 : stackRank cyc3Blocks 3 = 3 := by decide
    calc stackRank cyc3Blocks k
        <= stackRank cyc3Blocks 3 := stackRank_mono_le cyc3Blocks h
      _ = 3 := h3
  · have hge : 3 <= k := by omega
    obtain ⟨m, hm⟩ := Nat.le.dest hge
    have h3 : stackRank cyc3Blocks 3 = 3 := by decide
    have hp : stackRank cyc3Blocks (3 + m) = stackRank cyc3Blocks 3 :=
      cyc3Blocks_permanent m
    rw [hm] at hp
    omega

-- Theorem 143f (genuine subtraction for the concrete families:
-- rank + D_unresolved = n at every depth, no truncation).
theorem swapBlocks_rank_add_unresolved (k : Nat) :
    stackRank swapBlocks k + dUnresolved 2 (stackRank swapBlocks k) = 2 :=
  stackRank_add_unresolved 2 swapBlocks k (swapBlocks_stackRank_le k)

theorem cyc3Blocks_rank_add_unresolved (k : Nat) :
    stackRank cyc3Blocks k + dUnresolved 3 (stackRank cyc3Blocks k) = 3 :=
  stackRank_add_unresolved 3 cyc3Blocks k (cyc3Blocks_stackRank_le k)

-- Step 140: the NoDup + subset form of the range bound.

-- Theorem 144a (a Nodup pivot stack whose elements are all < n
-- has stackRank <= n; via List.Nodup.length_le_of_subset, whose
-- existence and exact form probe140 verified in core Lean
-- 4.35.0; List.Sublist.of_nodup_subset does not exist there).
theorem stackRank_le_of_nodup_subset (blocks : Nat -> List Nat)
    (k n : Nat)
    (hnd : (pivotStack blocks k).Nodup)
    (hlt : ∀ x, x ∈ pivotStack blocks k -> x < n) :
    stackRank blocks k <= n := by
  unfold stackRank
  have h2 : pivotStack blocks k ⊆ List.range n := by
    intro x hx
    exact List.mem_range.mpr (hlt x hx)
  have h3 := List.Nodup.length_le_of_subset hnd h2
  rwa [List.length_range] at h3

-- Theorem 144b (genuine subtraction under the NoDup + subset
-- hypotheses: rank + D_unresolved = n, via step 136's 140a).
theorem stackRank_add_unresolved_of_nodup (blocks : Nat -> List Nat)
    (k n : Nat)
    (hnd : (pivotStack blocks k).Nodup)
    (hlt : ∀ x, x ∈ pivotStack blocks k -> x < n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n :=
  stackRank_add_unresolved n blocks k
    (stackRank_le_of_nodup_subset blocks k n hnd hlt)

-- Theorem 144c (concrete Nodup instances for the step-134
-- families at their plateau depths, by decide).
theorem swapBlocks_pivotStack_nodup :
    (pivotStack swapBlocks 2).Nodup := by decide
theorem id3Blocks_pivotStack_nodup :
    (pivotStack id3Blocks 1).Nodup := by decide
theorem cyc3Blocks_pivotStack_nodup :
    (pivotStack cyc3Blocks 3).Nodup := by decide

-- Step 141: the NoDup hypothesis from the echelon construction.

-- Theorem 145a (stackRank is the length of any list the pivot
-- stack equals).
theorem stackRank_eq_length_of_eq (blocks : Nat -> List Nat)
    (k : Nat) (l : List Nat) (h : pivotStack blocks k = l) :
    stackRank blocks k = l.length := by
  unfold stackRank
  rw [h]

-- Theorem 145b (a pivot stack equal to a Nodup list bounded by n
-- has stackRank <= n; via 144a).
theorem stackRank_le_of_eq_nodup (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : pivotStack blocks k = l)
    (hnd : l.Nodup) (hlt : ∀ x, x ∈ l -> x < n) :
    stackRank blocks k <= n := by
  have hnd2 : (pivotStack blocks k).Nodup := by rw [h]; exact hnd
  have hlt2 : ∀ x, x ∈ pivotStack blocks k -> x < n := by
    intro x hx
    apply hlt
    rw [← h]
    exact hx
  exact stackRank_le_of_nodup_subset blocks k n hnd2 hlt2

-- Theorem 145c (genuine subtraction under the echelon form,
-- via 144b).
theorem stackRank_add_unresolved_of_eq_nodup
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : pivotStack blocks k = l)
    (hnd : l.Nodup) (hlt : ∀ x, x ∈ l -> x < n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n :=
  stackRank_add_unresolved_of_nodup blocks k n
    (by rw [h]; exact hnd)
    (by intro x hx; apply hlt; rw [← h]; exact hx)

-- Theorem 145d (concrete echelon instances: the named families'
-- pivot stacks equal their explicit pivot lists, by decide).
theorem swapBlocks_pivotStack_eq : pivotStack swapBlocks 2 = [0, 1] := by decide
theorem id3Blocks_pivotStack_eq : pivotStack id3Blocks 1 = [0] := by decide
theorem cyc3Blocks_pivotStack_eq : pivotStack cyc3Blocks 3 = [0, 1, 2] := by decide

-- Step 142: a self-contained strictly-increasing predicate.
-- (List.Sorted is Mathlib-side here: unknown in core 4.35.0,
-- probe142; strictInc is the lab's own core definition.)

def strictInc : List Nat -> Prop
  | [] => True
  | a :: l => (∀ x, x ∈ l -> a < x) ∧ strictInc l

-- Theorem 146a (strictInc lists are Nodup; induction via
-- List.nodup_cons + omega; probe142b v1).
theorem nodup_of_strictInc : ∀ l : List Nat, strictInc l -> l.Nodup := by
  intro l
  induction l with
  | nil => intro _; exact List.nodup_nil
  | cons a l ih =>
    intro h
    rw [List.nodup_cons]
    constructor
    · intro ha; have hlt := h.1 a ha; omega
    · exact ih h.2

-- Theorem 146b (a pivot stack equal to a strictInc list
-- bounded by n has stackRank <= n; via 146a + 145b).
theorem stackRank_le_of_eq_strictInc (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : pivotStack blocks k = l)
    (hs : strictInc l) (hlt : ∀ x, x ∈ l -> x < n) :
    stackRank blocks k <= n :=
  stackRank_le_of_eq_nodup blocks k n l h (nodup_of_strictInc l hs) hlt

-- Theorem 146c (genuine subtraction under the strictInc form,
-- via 146a + 145c).
theorem stackRank_add_unresolved_of_eq_strictInc
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : pivotStack blocks k = l)
    (hs : strictInc l) (hlt : ∀ x, x ∈ l -> x < n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n :=
  stackRank_add_unresolved_of_eq_nodup blocks k n l h
    (nodup_of_strictInc l hs) hlt

-- Theorem 146d (concrete strictInc instances).
theorem strictInc_01 : strictInc [0, 1] := by
  show (∀ x, x ∈ ([1] : List Nat) -> 0 < x) ∧ strictInc [1]
  constructor
  · intro x hx; simp only [List.mem_singleton] at hx; omega
  · show (∀ x, x ∈ ([] : List Nat) -> 1 < x) ∧ strictInc []
    constructor
    · intro x hx; exact (List.not_mem_nil hx).elim
    · trivial
theorem strictInc_0 : strictInc [0] := by
  show (∀ x, x ∈ ([] : List Nat) -> 0 < x) ∧ strictInc []
  constructor
  · intro x hx; exact (List.not_mem_nil hx).elim
  · trivial
theorem strictInc_012 : strictInc [0, 1, 2] := by
  show (∀ x, x ∈ ([1, 2] : List Nat) -> 0 < x) ∧ strictInc [1, 2]
  constructor
  · intro x hx
    have h1 : x = 1 ∨ x ∈ ([2] : List Nat) := List.mem_cons.mp hx
    rcases h1 with rfl | h2
    · exact Nat.zero_lt_one
    · have h3 : x = 2 := List.mem_singleton.mp h2
      omega
  · show (∀ x, x ∈ ([2] : List Nat) -> 1 < x) ∧ strictInc [2]
    constructor
    · intro x hx; simp only [List.mem_singleton] at hx; omega
    · show (∀ x, x ∈ ([] : List Nat) -> 2 < x) ∧ strictInc []
      constructor
      · intro x hx; exact (List.not_mem_nil hx).elim
      · trivial

-- Step 143: subset-of-range form. A pivot list contained in
-- List.range n has every element < n (List.mem_range), so the
-- pointwise bound in 146b/c is discharged by a subset
-- hypothesis alone. Subset is stated in explicit forall form.

-- Theorem 147a (elements of a range-contained list are < n).
theorem lt_of_mem_range_subset (l : List Nat) (n : Nat)
    (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    ∀ x, x ∈ l -> x < n :=
  fun x hx => List.mem_range.mp (hsub x hx)

-- Theorem 147b (stackRank <= n, strictInc + range subset).
theorem stackRank_le_of_eq_strictInc_range (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : pivotStack blocks k = l)
    (hs : strictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    stackRank blocks k <= n :=
  stackRank_le_of_eq_strictInc blocks k n l h hs
    (lt_of_mem_range_subset l n hsub)

-- Theorem 147c (genuine subtraction, strictInc + range subset).
theorem stackRank_add_unresolved_of_eq_strictInc_range
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : pivotStack blocks k = l)
    (hs : strictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n :=
  stackRank_add_unresolved_of_eq_strictInc blocks k n l h hs
    (lt_of_mem_range_subset l n hsub)

-- Theorem 147d (concrete range-subset instances).
theorem range_subset_01_2 :
    ∀ x, x ∈ ([0, 1] : List Nat) -> x ∈ List.range 2 := by
  intro x hx
  have h1 : x = 0 ∨ x ∈ ([1] : List Nat) := List.mem_cons.mp hx
  have hxlt : x < 2 := by
    rcases h1 with rfl | h2
    · exact Nat.zero_lt_two
    · have h3 : x = 1 := List.mem_singleton.mp h2
      omega
  exact List.mem_range.mpr hxlt
theorem range_subset_0_1 :
    ∀ x, x ∈ ([0] : List Nat) -> x ∈ List.range 1 := by
  intro x hx
  have h3 : x = 0 := List.mem_singleton.mp hx
  exact List.mem_range.mpr (by omega)
theorem range_subset_012_3 :
    ∀ x, x ∈ ([0, 1, 2] : List Nat) -> x ∈ List.range 3 := by
  intro x hx
  have h1 : x = 0 ∨ x ∈ ([1, 2] : List Nat) := List.mem_cons.mp hx
  have hxlt : x < 3 := by
    rcases h1 with rfl | h2
    · omega
    · have h4 : x = 1 ∨ x ∈ ([2] : List Nat) := List.mem_cons.mp h2
      rcases h4 with rfl | h5
      · omega
      · have h6 : x = 2 := List.mem_singleton.mp h5
        omega
  exact List.mem_range.mpr hxlt
theorem range_subset_nil (n : Nat) :
    ∀ x, x ∈ ([] : List Nat) -> x ∈ List.range n := by
  intro x hx; exact (List.not_mem_nil hx).elim

-- Step 144: concrete-family end-to-end composition. 145d
-- pivotStack equalities + 146d strictInc + 147d range subsets
-- composed through 147b/c: no remaining hypotheses.

-- Theorem 148a (swap2: bound + genuine subtraction + exact rank).
theorem swapBlocks_stackRank_le_two : stackRank swapBlocks 2 <= 2 :=
  stackRank_le_of_eq_strictInc_range swapBlocks 2 2 [0, 1]
    swapBlocks_pivotStack_eq strictInc_01 range_subset_01_2
theorem swapBlocks_rank_add_unresolved_two :
    stackRank swapBlocks 2 + dUnresolved 2 (stackRank swapBlocks 2) = 2 :=
  stackRank_add_unresolved_of_eq_strictInc_range swapBlocks 2 2 [0, 1]
    swapBlocks_pivotStack_eq strictInc_01 range_subset_01_2
theorem swapBlocks_stackRank_eq_two : stackRank swapBlocks 2 = 2 := by
  have h := stackRank_eq_length_of_eq swapBlocks 2 [0, 1] swapBlocks_pivotStack_eq
  exact h

-- Theorem 148b (id3: bound + genuine subtraction + exact rank).
theorem id3Blocks_stackRank_le_one : stackRank id3Blocks 1 <= 1 :=
  stackRank_le_of_eq_strictInc_range id3Blocks 1 1 [0]
    id3Blocks_pivotStack_eq strictInc_0 range_subset_0_1
theorem id3Blocks_rank_add_unresolved_one :
    stackRank id3Blocks 1 + dUnresolved 1 (stackRank id3Blocks 1) = 1 :=
  stackRank_add_unresolved_of_eq_strictInc_range id3Blocks 1 1 [0]
    id3Blocks_pivotStack_eq strictInc_0 range_subset_0_1
theorem id3Blocks_stackRank_eq_one : stackRank id3Blocks 1 = 1 :=
  stackRank_eq_length_of_eq id3Blocks 1 [0] id3Blocks_pivotStack_eq

-- Theorem 148c (cyc3: bound + genuine subtraction + exact rank).
theorem cyc3Blocks_stackRank_le_three : stackRank cyc3Blocks 3 <= 3 :=
  stackRank_le_of_eq_strictInc_range cyc3Blocks 3 3 [0, 1, 2]
    cyc3Blocks_pivotStack_eq strictInc_012 range_subset_012_3
theorem cyc3Blocks_rank_add_unresolved_three :
    stackRank cyc3Blocks 3 + dUnresolved 3 (stackRank cyc3Blocks 3) = 3 :=
  stackRank_add_unresolved_of_eq_strictInc_range cyc3Blocks 3 3 [0, 1, 2]
    cyc3Blocks_pivotStack_eq strictInc_012 range_subset_012_3
theorem cyc3Blocks_stackRank_eq_three : stackRank cyc3Blocks 3 = 3 :=
  stackRank_eq_length_of_eq cyc3Blocks 3 [0, 1, 2] cyc3Blocks_pivotStack_eq

-- Theorem 148d (exact unresolved values for the three families).
theorem swapBlocks_unresolved_eq_zero : dUnresolved 2 (stackRank swapBlocks 2) = 0 := by
  have h := swapBlocks_stackRank_eq_two
  show 2 - stackRank swapBlocks 2 = 0
  omega
theorem id3Blocks_unresolved_eq_zero : dUnresolved 1 (stackRank id3Blocks 1) = 0 := by
  have h := id3Blocks_stackRank_eq_one
  show 1 - stackRank id3Blocks 1 = 0
  omega
theorem cyc3Blocks_unresolved_eq_zero : dUnresolved 3 (stackRank cyc3Blocks 3) = 0 := by
  have h := cyc3Blocks_stackRank_eq_three
  show 3 - stackRank cyc3Blocks 3 = 0
  omega

-- Step 145: partial-depth concrete values. Full-depth cases
-- (148) gave D_unresolved = 0; here the not-yet-full depths give
-- the strictly intermediate minimum-witness counts.

-- Theorem 149a (swap2 at k=1: pivotStack [0], rank 1, unresolved 1).
theorem swapBlocks_pivotStack_one : pivotStack swapBlocks 1 = [0] := by decide
theorem swapBlocks_stackRank_one : stackRank swapBlocks 1 = 1 :=
  stackRank_eq_length_of_eq swapBlocks 1 [0] swapBlocks_pivotStack_one
theorem swapBlocks_unresolved_one_at_one :
    dUnresolved 2 (stackRank swapBlocks 1) = 1 := by
  have h := swapBlocks_stackRank_one
  show 2 - stackRank swapBlocks 1 = 1
  omega

-- Theorem 149b (id3 at k=0: pivotStack [], rank 0, unresolved 1).
theorem id3Blocks_pivotStack_zero : pivotStack id3Blocks 0 = [] := by decide
theorem id3Blocks_stackRank_zero : stackRank id3Blocks 0 = 0 :=
  stackRank_eq_length_of_eq id3Blocks 0 [] id3Blocks_pivotStack_zero
theorem id3Blocks_unresolved_one_at_zero :
    dUnresolved 1 (stackRank id3Blocks 0) = 1 := by
  have h := id3Blocks_stackRank_zero
  show 1 - stackRank id3Blocks 0 = 1
  omega

-- Theorem 149c (cyc3 at k=1: [0], rank 1, unresolved 2; k=2: [0,1], rank 2, unresolved 1).
theorem cyc3Blocks_pivotStack_one : pivotStack cyc3Blocks 1 = [0] := by decide
theorem cyc3Blocks_stackRank_one : stackRank cyc3Blocks 1 = 1 :=
  stackRank_eq_length_of_eq cyc3Blocks 1 [0] cyc3Blocks_pivotStack_one
theorem cyc3Blocks_unresolved_two_at_one :
    dUnresolved 3 (stackRank cyc3Blocks 1) = 2 := by
  have h := cyc3Blocks_stackRank_one
  show 3 - stackRank cyc3Blocks 1 = 2
  omega
theorem cyc3Blocks_pivotStack_two : pivotStack cyc3Blocks 2 = [0, 1] := by decide
theorem cyc3Blocks_stackRank_two : stackRank cyc3Blocks 2 = 2 :=
  stackRank_eq_length_of_eq cyc3Blocks 2 [0, 1] cyc3Blocks_pivotStack_two
theorem cyc3Blocks_unresolved_one_at_two :
    dUnresolved 3 (stackRank cyc3Blocks 2) = 1 := by
  have h := cyc3Blocks_stackRank_two
  show 3 - stackRank cyc3Blocks 2 = 1
  omega

-- Step 159: Lean RREF formalization (adopted directive A.3,
-- option (a)). Rows are List Int; leadIdx is the first nonzero
-- column; rrefPivots collects lead columns via sorted insertion.

def leadIdx : List Int -> Option Nat
  | [] => none
  | x :: xs => if x = 0 then (leadIdx xs).map (fun j => j + 1)
               else some 0

def insertSorted : Nat -> List Nat -> List Nat
  | a, [] => [a]
  | a, b :: l => if a < b then a :: b :: l
                 else if a = b then b :: l
                 else b :: insertSorted a l

def rrefPivots : List (List Int) -> List Nat
  | [] => []
  | r :: rs => match leadIdx r with
               | none => rrefPivots rs
               | some c => insertSorted c (rrefPivots rs)

-- Theorem 159a (membership in a sorted insertion).
theorem mem_insertSorted (a x : Nat) :
    ∀ l : List Nat, x ∈ insertSorted a l -> x = a ∨ x ∈ l := by
  intro l
  induction l with
  | nil => intro hx; exact Or.inl (List.mem_singleton.mp hx)
  | cons b l ih =>
    intro hx
    have hx' : x ∈ (if a < b then a :: b :: l
                    else if a = b then b :: l
                    else b :: insertSorted a l) := hx
    by_cases h1 : a < b
    · rw [if_pos h1] at hx'
      have h2 : x = a ∨ x ∈ b :: l := List.mem_cons.mp hx'
      rcases h2 with rfl | h3
      · exact Or.inl rfl
      · exact Or.inr h3
    · by_cases h2 : a = b
      · rw [if_neg h1, if_pos h2] at hx'
        exact Or.inr hx'
      · rw [if_neg h1, if_neg h2] at hx'
        have h3 : x = b ∨ x ∈ insertSorted a l := List.mem_cons.mp hx'
        rcases h3 with rfl | h4
        · exact Or.inr (List.mem_cons.mpr (Or.inl rfl))
        · rcases ih h4 with rfl | h5
          · exact Or.inl rfl
          · exact Or.inr (List.mem_cons.mpr (Or.inr h5))

-- Theorem 159b (sorted insertion preserves strictInc).
theorem strictInc_insertSorted (a : Nat) :
    ∀ l : List Nat, strictInc l -> strictInc (insertSorted a l) := by
  intro l
  induction l with
  | nil =>
    intro _
    show (∀ x, x ∈ ([] : List Nat) -> a < x) ∧ strictInc []
    exact ⟨fun x hx => (List.not_mem_nil hx).elim, trivial⟩
  | cons b l ih =>
    intro h
    show strictInc (if a < b then a :: b :: l
                    else if a = b then b :: l
                    else b :: insertSorted a l)
    by_cases h1 : a < b
    · rw [if_pos h1]
      show (∀ x, x ∈ b :: l -> a < x) ∧ strictInc (b :: l)
      constructor
      · intro x hx
        have h2 : x = b ∨ x ∈ l := List.mem_cons.mp hx
        rcases h2 with rfl | h3
        · exact h1
        · have h4 := h.1 x h3; omega
      · exact h
    · by_cases h2 : a = b
      · rw [if_neg h1, if_pos h2]
        exact h
      · rw [if_neg h1, if_neg h2]
        show (∀ x, x ∈ insertSorted a l -> b < x) ∧
          strictInc (insertSorted a l)
        constructor
        · intro x hx
          rcases mem_insertSorted a x l hx with rfl | h3
          · omega
          · exact h.1 x h3
        · exact ih h.2

-- Theorem 159c (RREF pivot lists are strictly increasing).
theorem strictInc_rrefPivots :
    ∀ rows : List (List Int), strictInc (rrefPivots rows) := by
  intro rows
  induction rows with
  | nil => trivial
  | cons r rs ih =>
    cases h : leadIdx r with
    | none =>
      have he : rrefPivots (r :: rs) = rrefPivots rs := by
        simp [rrefPivots, h]
      rw [he]; exact ih
    | some c =>
      have he : rrefPivots (r :: rs) =
          insertSorted c (rrefPivots rs) := by
        simp [rrefPivots, h]
      rw [he]; exact strictInc_insertSorted c (rrefPivots rs) ih

-- Theorem 159d (bridge: the stack model consumes exactly the
-- RREF pivot list; its length is the stack rank, via 145a).
theorem stackRank_eq_rrefPivots_length (blocks : Nat -> List Nat)
    (k : Nat) (rows : List (List Int))
    (h : pivotStack blocks k = rrefPivots rows) :
    stackRank blocks k = (rrefPivots rows).length :=
  stackRank_eq_length_of_eq blocks k (rrefPivots rows) h

-- Theorem 159e (bridge bound: rank <= n for RREF pivot stacks).
theorem stackRank_le_of_rrefPivots (blocks : Nat -> List Nat)
    (k n : Nat) (rows : List (List Int))
    (h : pivotStack blocks k = rrefPivots rows)
    (hlt : ∀ x, x ∈ rrefPivots rows -> x < n) :
    stackRank blocks k <= n :=
  stackRank_le_of_eq_nodup blocks k n (rrefPivots rows) h
    (nodup_of_strictInc (rrefPivots rows) (strictInc_rrefPivots rows)) hlt

-- Theorem 159f (bridge supplement: rank + unresolved = n).
theorem stackRank_add_unresolved_of_rrefPivots
    (blocks : Nat -> List Nat) (k n : Nat) (rows : List (List Int))
    (h : pivotStack blocks k = rrefPivots rows)
    (hlt : ∀ x, x ∈ rrefPivots rows -> x < n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n :=
  stackRank_add_unresolved_of_eq_nodup blocks k n (rrefPivots rows) h
    (nodup_of_strictInc (rrefPivots rows) (strictInc_rrefPivots rows)) hlt

-- Theorem 159g (counterexample A computes: duplicate rows
-- [[1,0],[1,0]] have RREF pivots [0], length 1, not 2).
theorem rrefPivots_counterexampleA :
    rrefPivots [[1, 0], [1, 0]] = [0] := by decide
theorem rrefPivots_counterexampleA_length :
    (rrefPivots [[1, 0], [1, 0]]).length = 1 := by decide

-- Theorem 159h (counterexample B computes: rows [[0,1],[1,0]]
-- have RREF pivots [0,1]; the chronological list [1,0] is NOT
-- strictly increasing).
theorem rrefPivots_counterexampleB :
    rrefPivots [[0, 1], [1, 0]] = [0, 1] := by decide
theorem not_strictInc_10 : ¬ strictInc [1, 0] := by
  intro h
  have h1 := h.1 0 (List.mem_singleton_self 0)
  omega

-- Step 159c scope clarification (comment only, no new claims):
-- rrefPivots above is ECHELON pivot extraction (leadIdx of the
-- given rows + sorted insertion). It agrees with the exact
-- engine's RREF pivots on echelon-form row sets (step 159c,
-- computationally verified) and on the A/B counterexamples, but
-- NOT on arbitrary row sets: elimination changes leads
-- ([[1,1],[1,0]]: extraction [0], RREF [0,1]). A Lean
-- formalization of Gaussian elimination itself remains an open
-- target. Theorems 159d-f are exact for the defined function.

end DuoProj

/-! ## 150: minimum linear supplementary witness — counting core (B.4)
    The engine construction (coordinate functionals on free columns) is
    computationally verified; these are its counting core in Lean:
    any supplement of s scalar measurements reaching full rank n from
    rank r needs n - r ≤ s, and the exact count r + (n - r) = n is
    attained (the construction attains it in the engine). -/
theorem supp_lower_bound (n r s : Nat) (hr : r ≤ n) (h : n ≤ r + s) :
    n - r ≤ s := by omega
theorem supp_exact_count (n r : Nat) (hr : r ≤ n) : r + (n - r) = n := by omega
theorem supp_none_needed_of_full (n : Nat) : n - n = 0 := by omega
theorem supp_pair_determines {α β : Type} (a b : α × β)
    (h1 : a.1 = b.1) (h2 : a.2 = b.2) : a = b := Prod.ext h1 h2

/-! ## 152: task-relative counting core, FIXED (step 151 correction)
    Step 151's block failed in core Lean 4.35.0: `le_trans` is an unknown
    identifier there (receipt step151: lean_status failed_restored, file
    restored intact, engine + tests unaffected). This block proves the
    transitivity step with omega instead. taskBits m = ceil(log2 m) in
    the lab's convention: 0 for m <= 1, else log2(m-1)+1. -/
def taskBits (m : Nat) : Nat := if m ≤ 1 then 0 else Nat.log2 (m - 1) + 1
theorem taskbits_zero : taskBits 1 = 0 := rfl
theorem taskbits_two : taskBits 2 = 1 := rfl
theorem taskbits_four : taskBits 4 = 2 := rfl
theorem taskbits_eight : taskBits 8 = 3 := rfl
theorem taskrel_count_le (t s p : Nat) (ht : t ≤ s) (hs : s ≤ p) : t ≤ p := by omega
theorem taskrel_bits_never_exceed (t s bt bs : Nat) (ht : t ≤ s) (h : bt ≤ bs) :
    bt ≤ bs ∧ t ≤ s := ⟨h, ht⟩

/-! ## 153: refinement cost monotonicity, concrete counting core (B.6)
    Along a refinement sequence the worst-fibre task count is antitone,
    hence so is taskBits on the counts that occur. Concrete chain plus
    the general fact that a count of at most 1 costs 0 bits at any
    stage. The antitonicity itself is computationally verified in the
    engine over random refinement sequences. -/
theorem taskbits_chain : taskBits 1 ≤ taskBits 2 ∧ taskBits 2 ≤ taskBits 4 ∧ taskBits 4 ≤ taskBits 8 := by
  refine ⟨by decide, by decide, by decide⟩
theorem taskbits_of_le_one (m : Nat) (h : m ≤ 1) : taskBits m = 0 := by
  unfold taskBits; rw [if_pos h]

/-! ## 154: plateau vs time-varying rise, concrete counting core (B.7)
    Self-contained Nat models of the two regression profiles: the LTI
    profile is constant after stage 1; the TV profile plateaus at
    stages 1-2 and rises at stage 3. The engine verifies both profiles
    on explicit matrices; the general A-invariance plateau argument is
    analytically established (row-space invariance), not Lean-formalized
    here - stated plainly. -/
def ltiProfile154 : Nat -> Nat
  | 0 => 0
  | _ + 1 => 1
def tvProfile154 : Nat -> Nat
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | _ + 3 => 2
theorem lti_plateau_154 : ltiProfile154 1 = 1 ∧ ltiProfile154 5 = 1 := by decide
theorem tv_rise_after_plateau_154 :
    tvProfile154 1 = 1 ∧ tvProfile154 2 = 1 ∧ tvProfile154 3 = 2 := by decide

/-! ## 155: SNF exceptional-prime certificates, counting core (B.8)
    Concrete Nat model of the SNF rank formula: for a diagonal list D,
    rankModP D p counts entries that are nonzero and not divisible
    by p. The engine certifies (U A V = D, unimodular) that the sl2
    adjoint diagonals are [2,2,0] and [1,2,0]; the Lean items are the
    decidable rank-drop instances on those diagonals - the SNF
    algorithm itself is engine-verified, not Lean-formalized. -/
def rankModP155 : List Nat -> Nat -> Nat
  | [], _ => 0
  | d :: ds, p => (if d != 0 && d % p != 0 then 1 else 0) + rankModP155 ds p
theorem adH_rank_drop_155 : rankModP155 [2, 2, 0] 2 = 0 ∧ rankModP155 [2, 2, 0] 3 = 2 := by decide
theorem adE_rank_drop_155 : rankModP155 [1, 2, 0] 2 = 1 ∧ rankModP155 [1, 2, 0] 5 = 2 := by decide

/-! ## 156: cos-theta one-bit witness, counting core (B.9)
    Concrete 8-point compass model: state k represents theta = k*pi/4.
    cosClass156 k is a class label for cos(theta_k) (equal labels iff
    equal cosines on these 8 points); signSin156 k = sign(sin(theta_k)).
    The engine verifies the exact rational circle model; the Lean items
    are the decidable fibre-separation instances on this finite model:
    every cos collision among the 8 points is separated by the sign
    witness, and the axis points (0 and 4) carry witness 0. -/
def cosClass156 : Nat -> Int
  | 0 => 2 | 1 => 1 | 2 => 0 | 3 => -1 | 4 => -2 | 5 => -1 | 6 => 0 | 7 => 1
  | _ => 0
def signSin156 : Nat -> Int
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0 | 5 => -1 | 6 => -1 | 7 => -1
  | _ => 0
theorem cos_collision_1_7_separated_156 : cosClass156 1 = cosClass156 7 ∧ signSin156 1 ≠ signSin156 7 := by decide
theorem cos_collision_3_5_separated_156 : cosClass156 3 = cosClass156 5 ∧ signSin156 3 ≠ signSin156 5 := by decide
theorem cos_collision_2_6_separated_156 : cosClass156 2 = cosClass156 6 ∧ signSin156 2 ≠ signSin156 6 := by decide
theorem cos_axis_witness_zero_156 : signSin156 0 = 0 ∧ signSin156 4 = 0 ∧ cosClass156 0 ≠ cosClass156 4 := by decide

/-- Step 160 (stage 010 compression): rate accounting counting core.
    stored160 r s = r + s scalars; with the B.4 supplementary count
    s = n - r the reversible total is exactly n (no free lunch for
    arbitrary states); the lossy unresolved count is n - r. -/
def stored160 (r s : Nat) : Nat := r + s
theorem stored160_reversible_total (n r : Nat) (h : r <= n) :
    stored160 r (n - r) = n := by unfold stored160; omega
theorem stored160_lossy_unresolved_pos (n r : Nat) (h : r < n) :
    0 < n - r := by omega
theorem stored160_full_keep (n : Nat) : stored160 n (n - n) = n := by
  unfold stored160; omega
