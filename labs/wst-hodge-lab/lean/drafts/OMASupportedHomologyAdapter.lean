import OMAStatements.S_wp_hodge_conjecture
import Mathlib

/-!
Finite support certificates interpreted in the actual OMA singular-chain model.

The checker accepts actual continuous simplexes and validates the boundary and
inclusion columns before interpreting rational matrix reconstruction. It never
infers that arbitrary matrices come from projective geometry. The universal
producer below is the still-open mathematical obligation, not an axiom.
-/

open OMA.S_wp_hodge_conjecture
open scoped BigOperators
noncomputable section

namespace WST.OMASupportedHomologyAdapter

variable {E : Type*} [TopologicalSpace E]

/-- Realize finite coordinates as sums of genuine continuous OMA simplexes. -/
def realize {I : Type*} {q : ℕ} (g : I → Simplex q E) :
    (I →₀ ℚ) →ₗ[ℚ] Chain q E :=
  Finsupp.linearCombination ℚ (fun i => Finsupp.single (g i) 1)

@[simp] theorem realize_single {I : Type*} {q : ℕ}
    (g : I → Simplex q E) (i : I) (r : ℚ) :
    realize g (Finsupp.single i r) = r • Finsupp.single (g i) 1 := by
  rw [realize, Finsupp.linearCombination_single]

theorem chainIn_add {q : ℕ} {X : Set E} {a b : Chain q E}
    (ha : ChainIn X a) (hb : ChainIn X b) : ChainIn X (a+b) := by
  intro s hs t
  by_cases h : a s = 0
  · exact hb s (by simpa [Finsupp.add_apply, h] using hs) t
  · exact ha s h t

theorem realize_supported {I : Type*} {q : ℕ} {X : Set E}
    (g : I → Simplex q E) (hg : ∀ i t, g i t ∈ X) (z : I →₀ ℚ) :
    ChainIn X (realize g z) := by
  classical
  induction z using Finsupp.induction_linear with
  | zero =>
      rw [map_zero]
      intro s hs
      exact (hs rfl).elim
  | add a b ha hb =>
      rw [map_add]
      exact chainIn_add ha hb
  | single i r =>
      rw [realize_single]
      intro s hs t
      have he : s = g i := by
        by_contra h
        exact hs (by simp [Finsupp.smul_apply, Finsupp.single_apply, Ne.symm h])
      simpa only [he] using hg i t

/-- An exact finite column test suffices for every rational coefficient vector. -/
theorem maps_eq_columns {I M : Type*} [AddCommMonoid M] [Module ℚ M]
    (F G : (I →₀ ℚ) →ₗ[ℚ] M)
    (h : ∀ i, F (Finsupp.single i 1) = G (Finsupp.single i 1)) :
    F = G := by
  apply LinearMap.ext
  intro x
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, ha, hb]
  | single i r =>
      have he : Finsupp.single i r = r • Finsupp.single i 1 := by
        rw [Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [he, map_smul, map_smul, h]

theorem realize_inclusion {I J : Type*} {q : ℕ}
    (g : I → Simplex q E) (f : J → Simplex q E)
    (F : (I →₀ ℚ) →ₗ[ℚ] (J →₀ ℚ))
    (h : ∀ i, Finsupp.single (g i) 1 = realize f (F (Finsupp.single i 1)))
    (z : I →₀ ℚ) :
    realize g z = realize f (F z) := by
  have he : realize g = (realize f).comp F := by
    apply maps_eq_columns
    intro i
    simpa only [realize_single, one_smul, LinearMap.comp_apply] using h i
  exact LinearMap.congr_fun he z

/-- The signed-face equation is a test in the actual OMA chain complex. -/
theorem realize_boundary {I J : Type*} {j : ℕ}
    (g : I → Simplex (j+1) E) (f : J → Simplex j E)
    (D : (I →₀ ℚ) →ₗ[ℚ] (J →₀ ℚ))
    (h : ∀ i, boundary j (Finsupp.single (g i) 1) =
      realize f (D (Finsupp.single i 1))) (z : I →₀ ℚ) :
    boundary j (realize g z) = realize f (D z) := by
  have he : (boundary j).comp (realize g) = (realize f).comp D := by
    apply maps_eq_columns
    intro i
    simpa only [realize_single, one_smul, LinearMap.comp_apply] using h i
  exact LinearMap.congr_fun he z

theorem realize_cycle {I J : Type*} {j : ℕ}
    (g : I → Simplex (j+1) E) (f : J → Simplex j E)
    (D : (I →₀ ℚ) →ₗ[ℚ] (J →₀ ℚ))
    (h : ∀ i, boundary j (Finsupp.single (g i) 1) =
      realize f (D (Finsupp.single i 1))) (z : I →₀ ℚ) (hz : D z = 0) :
    IsCycle (realize g z) := by
  change boundary j (realize g z) = 0
  rw [realize_boundary g f D h z, hz, map_zero]

theorem realize_cycle_zero {I : Type*} (g : I → Simplex 0 E) (z : I →₀ ℚ) :
    IsCycle (realize g z) := by trivial

/-- A detector must annihilate boundaries of *X-supported* fillings, not
arbitrary fillings in the ambient matrix space. -/
theorem detector_not_supported_boundary {q : ℕ} {X : Set E} {a : Chain q E}
    (L : Chain q E →ₗ[ℚ] ℚ)
    (closed : ∀ b : Chain (q+1) E, ChainIn X b → L (boundary q b) = 0)
    (detect : L a ≠ 0) :
    ¬ ∃ b : Chain (q+1) E, ChainIn X b ∧ boundary q b = a := by
  rintro ⟨b, hb, he⟩
  apply detect
  rw [← he]
  exact closed b hb

/-- A dual row factor excludes exactly the represented cycle vectors. To
exclude ALL homology of a support one must separately prove span/comparison. -/
theorem row_factor_excludes_realized_cycles {I J : Type*} {q : ℕ}
    (g : I → Simplex q E)
    (D : (I →₀ ℚ) →ₗ[ℚ] (J →₀ ℚ))
    (L : Chain q E →ₗ[ℚ] ℚ) (row : (J →₀ ℚ) →ₗ[ℚ] ℚ)
    (factor : ∀ i, L (Finsupp.single (g i) 1) = row (D (Finsupp.single i 1)))
    (z : I →₀ ℚ) (hz : D z = 0) :
    L (realize g z) = 0 := by
  have he : L.comp (realize g) = row.comp D := by
    apply maps_eq_columns
    intro i
    simpa only [LinearMap.comp_apply, realize_single, one_smul] using factor i
  have h := LinearMap.congr_fun he z
  change L (realize g z) = row (D z) at h
  rw [hz, map_zero] at h
  exact h

/-- A finite certificate carries the actual geometric/algebraic support proof,
genuine simplex maps, and the rational reconstruction. The comparison filling
connects the given (possibly non-simplicial) singular chain to finite coordinates.
The support cycle condition can be discharged by realize_cycle above (or directly
by evaluating the actual boundary). -/
structure Certificate {n k : ℕ} (X : Set (HSpace n))
    (c : Chain (2*k) (HSpace n)) where
  Y : Set (HSpace n)
  subset : Y ⊆ X
  small : SmallSupport n k Y
  na : ℕ
  ny : ℕ
  nu : ℕ
  ambient : Fin na → Simplex (2*k) (HSpace n)
  support : Fin ny → Simplex (2*k) (HSpace n)
  upper : Fin nu → Simplex (2*k+1) (HSpace n)
  inSupport : ∀ i t, support i t ∈ Y
  inUpper : ∀ i t, upper i t ∈ X
  F : (Fin ny →₀ ℚ) →ₗ[ℚ] (Fin na →₀ ℚ)
  U : (Fin nu →₀ ℚ) →ₗ[ℚ] (Fin na →₀ ℚ)
  includeColumn : ∀ i, Finsupp.single (support i) 1 =
    realize ambient (F (Finsupp.single i 1))
  boundaryColumn : ∀ i, boundary (2*k) (Finsupp.single (upper i) 1) =
    realize ambient (U (Finsupp.single i 1))
  target : Fin na →₀ ℚ
  cycle : Fin ny →₀ ℚ
  filling : Fin nu →₀ ℚ
  relation : target = F cycle + U filling
  cycleProof : IsCycle (realize support cycle)
  compare : Chain (2*k+1) (HSpace n)
  compareIn : ChainIn X compare
  compareEq : c = realize ambient target + boundary (2*k) compare

/-- Replay the artifact all the way to the exact OMA existential conclusion,
including support of the actual singular-chain filling. -/
theorem certificate_reconstructs {n k : ℕ} {X : Set (HSpace n)}
    {c : Chain (2*k) (HSpace n)} (C : Certificate X c) :
    ∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n k Y ∧
      ∃ a : Chain (2*k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
        ∃ b : Chain (2*k+1) (HSpace n), ChainIn X b ∧ boundary (2*k) b = c-a := by
  refine ⟨C.Y, C.subset, C.small, realize C.support C.cycle,
    realize_supported C.support C.inSupport C.cycle, C.cycleProof,
    realize C.upper C.filling + C.compare,
    chainIn_add (realize_supported C.upper C.inUpper C.filling) C.compareIn, ?_⟩
  have hF := realize_inclusion C.support C.ambient C.F C.includeColumn C.cycle
  have hU := realize_boundary C.upper C.ambient C.U C.boundaryColumn C.filling
  have hrel := congrArg (realize C.ambient) C.relation
  rw [map_add] at hrel
  have hc : c = (realize C.support C.cycle + realize C.ambient (C.U C.filling)) +
      boundary (2*k) C.compare := by
    calc
      c = realize C.ambient C.target + boundary (2*k) C.compare := C.compareEq
      _ = (realize C.ambient (C.F C.cycle) + realize C.ambient (C.U C.filling)) +
          boundary (2*k) C.compare := congrArg (fun x => x + boundary (2*k) C.compare) hrel
      _ = _ := congrArg (fun x => (x + realize C.ambient (C.U C.filling)) +
          boundary (2*k) C.compare) hF.symm
  calc
    boundary (2*k) (realize C.upper C.filling + C.compare) =
        realize C.ambient (C.U C.filling) + boundary (2*k) C.compare := by
          rw [map_add, hU]
    _ = ((realize C.support C.cycle + realize C.ambient (C.U C.filling)) +
          boundary (2*k) C.compare) - realize C.support C.cycle := by abel
    _ = c - realize C.support C.cycle := congrArg (fun x => x - realize C.support C.cycle) hc.symm

/-- Exactly the universal producer needed from the geometry/search layer.
No assertion of existence is made by the definition. -/
def UniversalProducer : Prop :=
    ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∀ k : ℕ, k ≤ d →
    ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ ω : AmbientForm (HSpace n) (2*k), OffDiagonalTest X d k ω → period ω c = 0) →
    Nonempty (Certificate X c)

/-- The conclusion is the literal upstream theorem type, not a parallel model.
Proving UniversalProducer is still necessary to solve the conjecture. -/
theorem main_of_producer (h : UniversalProducer) :
    type_of% @OMA.S_wp_hodge_conjecture.main := by
  intro n d X hX k hk c hc hs hz hp
  obtain ⟨C⟩ := h n d X hX k hk c hc hs hz hp
  exact certificate_reconstructs C

#print axioms realize_supported
#print axioms maps_eq_columns
#print axioms realize_boundary
#print axioms realize_cycle
#print axioms detector_not_supported_boundary
#print axioms row_factor_excludes_realized_cycles
#print axioms certificate_reconstructs
#print axioms main_of_producer

end WST.OMASupportedHomologyAdapter
