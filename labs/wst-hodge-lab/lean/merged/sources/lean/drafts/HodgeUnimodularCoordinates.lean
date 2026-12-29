import Mathlib

/-! Exact integral pairing interface. One may supply the integral adjugate
as the inverse of the Gram linear map when det = 1. This file isolates
the inverse identities, not a formal geometric Gram comparison. -/
namespace WST.Hodge.UnimodularCoordinates

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

def coordinateEquiv (pair : A →+ B) (adj : B →+ A)
    (left : ∀ x, adj (pair x) = x) (right : ∀ y, pair (adj y) = y) :
    A ≃+ B where
  toFun := pair
  invFun := adj
  left_inv := left
  right_inv := right
  map_add' := pair.map_add

theorem unique_integral_class (pair : A →+ B) (adj : B →+ A)
    (left : ∀ x, adj (pair x) = x) (right : ∀ y, pair (adj y) = y)
    (y : B) : ∃! x : A, pair x = y := by
  refine ⟨adj y,right y,?_⟩
  intro z hz
  rw [← hz,left]

-- If the integral evaluation of actual cycles covers all target
-- evaluations, invertibility of the integral Gram map transfers the
-- statement back to actual classes, without tensoring with Q.
theorem cycle_surjectivity (cl : C →+ A) (pair : A →+ B)
    (adj : B →+ A) (left : ∀ x, adj (pair x) = x)
    (h : Function.Surjective (pair.comp cl)) : Function.Surjective cl := by
  intro x
  obtain ⟨z,hz⟩ := h (pair x)
  change pair (cl z) = pair x at hz
  exact ⟨z,by simpa only [left] using congrArg adj hz⟩


-- Mathlib's actual integral matrix adjugate identities discharge the
-- two inverse identities when a determinant-one certificate is supplied.
section Matrices
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem adjugate_left (G : Matrix I I ℤ) (h : G.det = 1)
    (x : I → ℤ) : G.adjugate.mulVec (G.mulVec x) = x := by
  rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, h, one_smul, Matrix.one_mulVec]

theorem adjugate_right (G : Matrix I I ℤ) (h : G.det = 1)
    (y : I → ℤ) : G.mulVec (G.adjugate.mulVec y) = y := by
  rw [Matrix.mulVec_mulVec, Matrix.mul_adjugate, h, one_smul, Matrix.one_mulVec]

theorem unimodular_bijection (G : Matrix I I ℤ) (h : G.det = 1) :
    Function.Bijective G.mulVec :=
  ⟨Function.LeftInverse.injective (adjugate_left G h),
   Function.RightInverse.surjective (adjugate_right G h)⟩
end Matrices

#print axioms adjugate_left
#print axioms adjugate_right
#print axioms unimodular_bijection
#print axioms coordinateEquiv
#print axioms unique_integral_class
#print axioms cycle_surjectivity
end WST.Hodge.UnimodularCoordinates
