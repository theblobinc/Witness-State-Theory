import Mathlib

/-! Linear algebra gate for a rational Hodge space with a positive pairing.
The geometric realization of the supplied submodule is not asserted here. -/
namespace WST.HodgePositiveResidual

variable {V : Type*} [AddCommGroup V] [Module ℚ V]
variable (B : V →ₗ[ℚ] V →ₗ[ℚ] ℚ)
variable (A : Submodule ℚ V)

theorem residual_zero_of_mem
    (positive : ∀ x : V, x ≠ 0 → 0 < B x x)
    {c a r : V} (ha : a ∈ A) (hc : c ∈ A)
    (split : c = a + r) (orth : ∀ x ∈ A, B r x = 0) :
    r = 0 := by
  have hr : r ∈ A := by
    have h : c - a = r := by rw [split]; abel
    rw [← h]
    exact A.sub_mem hc ha
  by_contra hne
  exact (ne_of_gt (positive r hne)) (orth r hr)

theorem residual_detects_target
    {c a r : V} (ha : a ∈ A)
    (split : c = a + r) (orth : ∀ x ∈ A, B r x = 0) :
    B r c = B r r := by
  rw [split, map_add, orth a ha, zero_add]

theorem detector_outside_span
    {r z : V} (orth : ∀ x ∈ A, B r x = 0)
    (detect : B r z ≠ 0) :
    z ∉ A := fun hz => detect (orth z hz)

theorem target_mem_iff_residual_zero
    (positive : ∀ x : V, x ≠ 0 → 0 < B x x)
    {c a r : V} (ha : a ∈ A)
    (split : c = a + r) (orth : ∀ x ∈ A, B r x = 0) :
    c ∈ A ↔ r = 0 := by
  constructor
  · intro hc
    exact residual_zero_of_mem B A positive ha hc split orth
  · intro hr
    rw [split, hr, add_zero]
    exact ha

#print axioms residual_zero_of_mem
#print axioms residual_detects_target
#print axioms detector_outside_span
#print axioms target_mem_iff_residual_zero

end WST.HodgePositiveResidual
