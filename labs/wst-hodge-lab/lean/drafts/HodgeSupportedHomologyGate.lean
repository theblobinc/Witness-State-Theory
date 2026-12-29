import Mathlib

/-! Exact linear certificate checks for support homology.
Geometry and its identification with singular chains are separate inputs. -/
namespace WST.HodgeSupportedHomologyGate

variable {Y X Ylow Xlow Xup : Type*}
variable [AddCommGroup Y] [Module ℚ Y] [AddCommGroup X] [Module ℚ X]
variable [AddCommGroup Ylow] [Module ℚ Ylow]
variable [AddCommGroup Xlow] [Module ℚ Xlow]
variable [AddCommGroup Xup] [Module ℚ Xup]

theorem mapped_cycle
    (dy : Y →ₗ[ℚ] Ylow) (dx : X →ₗ[ℚ] Xlow)
    (f : Y →ₗ[ℚ] X) (g : Ylow →ₗ[ℚ] Xlow)
    (comm : ∀ z, dx (f z) = g (dy z))
    {z : Y} (cycle : dy z = 0) : dx (f z) = 0 := by
  rw [comm, cycle, map_zero]

theorem detector_not_boundary
    (f : Y →ₗ[ℚ] X) (bx : Xup →ₗ[ℚ] X)
    (L : X →ₗ[ℚ] ℚ) (closed : ∀ b, L (bx b) = 0)
    {z : Y} (detect : L (f z) ≠ 0) :
    ¬ ∃ b, bx b = f z := by
  rintro ⟨b, hb⟩
  exact detect (by rw [← hb]; exact closed b)

theorem reconstructed_pairing
    (f : Y →ₗ[ℚ] X) (bx : Xup →ₗ[ℚ] X)
    (L : X →ₗ[ℚ] ℚ) (closed : ∀ b, L (bx b) = 0)
    {c : X} {z : Y} {b : Xup}
    (reconstruction : c = f z + bx b) : L c = L (f z) := by
  rw [reconstruction, map_add, closed, add_zero]

/-- A row-factor certificate proves annihilation of all supported cycles. -/
theorem zero_of_row_factor
    (dy : Y →ₗ[ℚ] Ylow) (f : Y →ₗ[ℚ] X)
    (L : X →ₗ[ℚ] ℚ) (row : Ylow →ₗ[ℚ] ℚ)
    (factor : ∀ z, L (f z) = row (dy z))
    {z : Y} (cycle : dy z = 0) :
    L (f z) = 0 := by
  rw [factor, cycle, map_zero]

/-- The converse supplies the exact dual certificate without a finite dimension
    hypothesis: extend a functional on the range of the boundary map. -/
theorem row_factor_of_zero
    (dy : Y →ₗ[ℚ] Ylow) (f : Y →ₗ[ℚ] X)
    (L : X →ₗ[ℚ] ℚ) (kill : ∀ z, dy z = 0 → L (f z) = 0) :
    ∃ row : Ylow →ₗ[ℚ] ℚ, ∀ z, L (f z) = row (dy z) := by
  obtain ⟨s, hs⟩ := dy.rangeRestrict.exists_rightInverse_of_surjective dy.range_rangeRestrict
  let h : LinearMap.range dy →ₗ[ℚ] ℚ := L.comp (f.comp s)
  obtain ⟨row, he⟩ := h.exists_extend
  refine ⟨row, fun z => ?_⟩
  have hdz : dy (s (dy.rangeRestrict z)) = dy z :=
    congrArg Subtype.val (LinearMap.congr_fun hs (dy.rangeRestrict z))
  have hz : dy (s (dy.rangeRestrict z) - z) = 0 := by
    rw [map_sub, hdz, sub_self]
  have hv := kill (s (dy.rangeRestrict z) - z) hz
  rw [map_sub, map_sub, sub_eq_zero] at hv
  have hr : row (dy z) = h (dy.rangeRestrict z) :=
    LinearMap.congr_fun he (dy.rangeRestrict z)
  exact hv.symm.trans hr.symm

end WST.HodgeSupportedHomologyGate

#print axioms WST.HodgeSupportedHomologyGate.mapped_cycle
#print axioms WST.HodgeSupportedHomologyGate.detector_not_boundary
#print axioms WST.HodgeSupportedHomologyGate.reconstructed_pairing
#print axioms WST.HodgeSupportedHomologyGate.zero_of_row_factor
#print axioms WST.HodgeSupportedHomologyGate.row_factor_of_zero
