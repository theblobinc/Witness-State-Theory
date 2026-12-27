import HodgeDeterminantAnnihilator
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! Optional equal-dimension projection injectivity bridge. Requires
additional Mathlib lemmas; the determinant closure only requires the
injectivity premise and does not depend on this module. -/
namespace WST.Hodge.DeterminantAnnihilator

-- If e_Q applied to actual selected rational cycle generators is
-- surjective and source/target have the same finite dimension, the
-- selected coordinate evaluation is injective on the whole Hodge space.
-- This is the only rank comparison needed by the determinant route.
theorem rational_projection_injective {V W : Type*}
    [AddCommGroup V] [Module ℚ V] [FiniteDimensional ℚ V]
    [AddCommGroup W] [Module ℚ W] [FiniteDimensional ℚ W]
    (e : V →ₗ[ℚ] W) (h : Function.Surjective e)
    (dim : Module.finrank ℚ V = Module.finrank ℚ W) :
    Function.Injective e :=
  (LinearMap.injective_iff_surjective_of_finrank_eq_finrank dim).mpr h

#print axioms rational_projection_injective
end WST.Hodge.DeterminantAnnihilator
