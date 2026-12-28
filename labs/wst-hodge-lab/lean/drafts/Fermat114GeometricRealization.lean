import Mathlib

/-! Rational cycle transfer interface; not a formalization of varieties.
Geometric applications must supply actual cycle correspondences, their class
compatibility, support-cycle lifting and trace identities independently. -/
namespace WST.Fermat114GeometricRealization

section Transport

variable {C D E H J K : Type*}
  [AddCommGroup C] [Module ℚ C] [AddCommGroup D] [Module ℚ D]
  [AddCommGroup E] [Module ℚ E]
  [AddCommGroup H] [Module ℚ H] [AddCommGroup J] [Module ℚ J]
  [AddCommGroup K] [Module ℚ K]

/-- A cycle correspondence and its cycle-class square. -/
structure Transfer (cl : C →ₗ[ℚ] H) (cl' : D →ₗ[ℚ] J) where
  cycles : C →ₗ[ℚ] D
  classes : H →ₗ[ℚ] J
  commutes : ∀ c, cl' (cycles c) = classes (cl c)

/-- Actual cycle correspondences compose without another realization axiom. -/
def Transfer.comp {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    {cl'' : E →ₗ[ℚ] K} (V : Transfer cl' cl'') (T : Transfer cl cl') :
    Transfer cl cl'' where
  cycles := V.cycles.comp T.cycles
  classes := V.classes.comp T.classes
  commutes c := by simp [V.commutes, T.commutes]

theorem transfer_range {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    (T : Transfer cl cl') {h : H} (hc : h ∈ LinearMap.range cl) :
    T.classes h ∈ LinearMap.range cl' := by
  obtain ⟨c, hc⟩ := hc
  exact ⟨T.cycles c, by rw [T.commutes, hc]⟩

/-- Actual cycles for generators suffice to realize the whole rational span. -/
theorem span_realized (cl : C →ₗ[ℚ] H) (G : Set H)
    (hG : ∀ g ∈ G, g ∈ LinearMap.range cl) :
    Submodule.span ℚ G ≤ LinearMap.range cl :=
  Submodule.span_le.mpr hG

/-- Nonzero trace degree lets us descend the support lift, without assuming
a target cycle or a cycle-level lift of arbitrary target cohomology. -/
theorem trace_descent {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    (T : Transfer cl cl') (lift : J →ₗ[ℚ] H) (d : ℚ) (hd : d ≠ 0)
    (h : J) (hSource : lift h ∈ LinearMap.range cl)
    (hTrace : T.classes (lift h) = d • h) :
    h ∈ LinearMap.range cl' := by
  obtain ⟨c, hc⟩ := hSource
  refine ⟨d⁻¹ • T.cycles c, ?_⟩
  rw [map_smul, T.commutes, hc, hTrace, smul_smul, inv_mul_cancel₀ hd, one_smul]

/-- All classes of the target subspace descend from a realized support. -/
theorem trace_descent_subspace {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    (T : Transfer cl cl') (lift : J →ₗ[ℚ] H) (d : ℚ) (hd : d ≠ 0)
    (target : Submodule ℚ J) (support : Submodule ℚ H)
    (hSupport : support ≤ LinearMap.range cl)
    (hLift : ∀ h ∈ target, lift h ∈ support)
    (hTrace : ∀ h ∈ target, T.classes (lift h) = d • h) :
    target ≤ LinearMap.range cl' := by
  intro h hh
  exact trace_descent T lift d hd h (hSupport (hLift h hh)) (hTrace h hh)

/-- Alternate support-surjectivity route without degree normalization. -/
theorem supported_surjection {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    (T : Transfer cl cl') (source : Submodule ℚ H) (target : Submodule ℚ J)
    (hSource : source ≤ LinearMap.range cl)
    (hSurj : ∀ h ∈ target, ∃ x ∈ source, T.classes x = h) :
    target ≤ LinearMap.range cl' := by
  intro h hh
  obtain ⟨x, hx, hxeq⟩ := hSurj h hh
  have ht := transfer_range T (hSource hx)
  rwa [hxeq] at ht

/-- An actual rational cycle realizes the projected nonzero class. -/
theorem projected_trace_descent {cl : C →ₗ[ℚ] H} {cl' : D →ₗ[ℚ] J}
    (T : Transfer cl cl') (P : Transfer cl' cl') (lift : J →ₗ[ℚ] H)
    (d : ℚ) (hd : d ≠ 0) (h : J)
    (hSource : lift h ∈ LinearMap.range cl)
    (hTrace : T.classes (lift h) = d • h)
    (hNonzero : P.classes h ≠ 0) :
    ∃ c : D, cl' c = P.classes h ∧ cl' c ≠ 0 := by
  obtain ⟨c, hc⟩ := trace_descent T lift d hd h hSource hTrace
  refine ⟨P.cycles c, ?_, ?_⟩
  · rw [P.commutes, hc]
  · simpa [P.commutes, hc] using hNonzero

end Transport

section ProductTrace

open TensorProduct
open scoped TensorProduct

variable {A B U V C D : Type*}
    [AddCommGroup A] [Module ℚ A] [AddCommGroup B] [Module ℚ B]
    [AddCommGroup U] [Module ℚ U] [AddCommGroup V] [Module ℚ V]
    [AddCommGroup C] [Module ℚ C] [AddCommGroup D] [Module ℚ D]

/-- Product push-pull scales every tensor by the product of degrees. -/
theorem product_trace
    (pullA : A →ₗ[ℚ] U) (pushA : U →ₗ[ℚ] A)
    (pullB : B →ₗ[ℚ] V) (pushB : V →ₗ[ℚ] B)
    (a b : ℚ)
    (traceA : ∀ x, pushA (pullA x) = a • x)
    (traceB : ∀ y, pushB (pullB y) = b • y)
    (t : A ⊗[ℚ] B) :
    TensorProduct.map pushA pushB (TensorProduct.map pullA pullB t) = (a*b) • t := by
  induction t using TensorProduct.inductionOn with
  | tmul x y =>
    rw [TensorProduct.map_tmul, TensorProduct.map_tmul, traceA, traceB]
    rw [TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul, mul_comm b a]
  | add x y hx hy => simp [hx, hy, smul_add]

/-- The product support pullback cannot kill the chosen nonzero tensor. -/
theorem product_pull_nonzero
    (pullA : A →ₗ[ℚ] U) (pushA : U →ₗ[ℚ] A)
    (pullB : B →ₗ[ℚ] V) (pushB : V →ₗ[ℚ] B)
    (a b : ℚ) (ha : a ≠ 0) (hb : b ≠ 0)
    (traceA : ∀ x, pushA (pullA x) = a • x)
    (traceB : ∀ y, pushB (pullB y) = b • y)
    (t : A ⊗[ℚ] B) (ht : t ≠ 0) :
    TensorProduct.map pullA pullB t ≠ 0 := by
  intro h
  have hp := product_trace pullA pushA pullB pushB a b traceA traceB t
  rw [h, map_zero] at hp
  exact ht ((smul_eq_zero.mp hp.symm).resolve_left (mul_ne_zero ha hb))

/-- Product-support divisor transfer: the only cycle-lifting assumption is
for the pulled source support class (e.g. via Lefschetz (1,1)).
Quotient/graph maps and support geometry still need to instantiate this. -/
theorem product_divisor_transfer
    (cl : C →ₗ[ℚ] (U ⊗[ℚ] V)) (cl' : D →ₗ[ℚ] (A ⊗[ℚ] B))
    (T : Transfer cl cl') (P : Transfer cl' cl')
    (pullA : A →ₗ[ℚ] U) (pushA : U →ₗ[ℚ] A)
    (pullB : B →ₗ[ℚ] V) (pushB : V →ₗ[ℚ] B)
    (a b : ℚ) (ha : a ≠ 0) (hb : b ≠ 0)
    (traceA : ∀ x, pushA (pullA x) = a • x)
    (traceB : ∀ y, pushB (pullB y) = b • y)
    (hTensor : T.classes = TensorProduct.map pushA pushB)
    (t : A ⊗[ℚ] B)
    (hDivisor : TensorProduct.map pullA pullB t ∈ LinearMap.range cl)
    (hProject : P.classes t ≠ 0) :
    ∃ c : D, cl' c = P.classes t ∧ cl' c ≠ 0 := by
  apply projected_trace_descent T P (TensorProduct.map pullA pullB) (a*b)
    (mul_ne_zero ha hb) t hDivisor _ hProject
  rw [hTensor]
  exact product_trace pullA pushA pullB pushB a b traceA traceB t

end ProductTrace

#print axioms Transfer.comp
#print axioms transfer_range
#print axioms span_realized
#print axioms trace_descent
#print axioms trace_descent_subspace
#print axioms supported_surjection
#print axioms projected_trace_descent
#print axioms product_trace
#print axioms product_pull_nonzero
#print axioms product_divisor_transfer

end WST.Fermat114GeometricRealization
