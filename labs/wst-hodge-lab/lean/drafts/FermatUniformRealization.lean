import Mathlib

/-! Abstract linear-algebraic interface for geometric witnesses.
A concrete cycle-class model must supply the submodules, maps, and hypotheses.
This file does not assert that any abstract model is the cohomology of a variety. -/
namespace WST.FermatUniformRealization

variable {V W : Type*} [AddCommGroup V] [Module ℚ V]
  [AddCommGroup W] [Module ℚ W]

/-- An eigenspace projector detects a class actually in the algebraic submodule. -/
def Detects (A : Submodule ℚ V) (p : V →ₗ[ℚ] V) : Prop :=
  ∃ x : V, x ∈ A ∧ p x ≠ 0

/-- A trace identity gives injectivity on the relevant image, not just numerical agreement. -/
theorem trace_nonzero (T : V →ₗ[ℚ] W) (S : W →ₗ[ℚ] V)
    (d : ℚ) (hd : d ≠ 0) (htrace : ∀ x, S (T x) = d • x)
    {x : V} (hx : x ≠ 0) : T x ≠ 0 := by
  intro h
  have h0 := htrace x
  rw [h, map_zero] at h0
  exact hx ((smul_eq_zero.mp h0.symm).resolve_left hd)

/-- Algebraic transfer with a compatible eigenspace projection and trace. -/
theorem transfer_detects (A : Submodule ℚ V) (B : Submodule ℚ W)
    (p : V →ₗ[ℚ] V) (q : W →ₗ[ℚ] W)
    (F T : V →ₗ[ℚ] W) (S : W →ₗ[ℚ] V)
    (d : ℚ) (hd : d ≠ 0)
    (preserves : ∀ x ∈ A, F x ∈ B)
    (commutes : ∀ x, q (F x) = T (p x))
    (trace : ∀ x, S (T x) = d • x)
    (h : Detects A p) : Detects B q := by
  obtain ⟨x, hx, hpx⟩ := h
  refine ⟨F x, preserves x hx, ?_⟩
  rw [commutes]
  exact trace_nonzero T S d hd trace hpx

/-- An observer vanishing on the algebraic submodule cannot detect a known cycle. -/
theorem observer_excluded (A : Submodule ℚ V) (p : V →ₗ[ℚ] V)
    (closed : ∀ x ∈ A, p x ∈ A)
    (o : V →ₗ[ℚ] ℚ) (vanishes : ∀ x ∈ A, o x = 0)
    {x : V} (hx : x ∈ A) : o (p x) = 0 :=
  vanishes (p x) (closed x hx)

/-- For a sign-reversing involution, invariant vectors have zero odd observation.
This does not assert that every vector with zero observations is invariant. -/
theorem invariant_odd_zero (J : V →ₗ[ℚ] V) (o : V →ₗ[ℚ] ℚ)
    (odd : ∀ x, o (J x) = -o x) {x : V} (fixed : J x = x) :
    o x = 0 := by
  have h := odd x
  rw [fixed] at h
  linarith

/-- The missing uniform condition is separation of vectors in the odd subspace. -/
theorem zero_test_implies_fixed {I : Type*} (J : V →ₗ[ℚ] V)
    (test : I → (V →ₗ[ℚ] ℚ)) (involutive : ∀ x, J (J x) = x)
    (odd : ∀ i x, test i (J x) = -test i x)
    (separates : ∀ y : V, J y = -y → (∀ i, test i y = 0) → y = 0)
    {x : V} (balanced : ∀ i, test i x = 0) : J x = x := by
  have hodd : J (x - J x) = -(x - J x) := by
    rw [map_sub, involutive]
    abel
  have htests : ∀ i, test i (x - J x) = 0 := by
    intro i
    rw [map_sub, odd, balanced]
    simp
  have hzero := separates (x - J x) hodd htests
  exact (sub_eq_zero.mp hzero).symm

#print axioms trace_nonzero
#print axioms transfer_detects
#print axioms observer_excluded
#print axioms invariant_odd_zero
#print axioms zero_test_implies_fixed
end WST.FermatUniformRealization
