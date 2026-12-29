import Mathlib

/-! Pointwise chart gluing interface for P(O(-1) ⊕ O).
The transition maps on fibre units are actual equivalences, satisfy
identity/inverse/cocycle laws, and commute with fibre inversion.
Not scheme gluing or a construction of relative Proj.
-/
namespace WST.Hodge.ProjectiveOverlap
variable {R : Type*} [CommRing R]

def transition (u : Rˣ) : R ≃ R where
  toFun x := (u : R) * x
  invFun x := (↑u⁻¹ : R) * x
  left_inv x := by simp [← mul_assoc]
  right_inv x := by simp [← mul_assoc]

theorem transition_one (x : R) : transition (1 : Rˣ) x = x := by
  simp [transition]

theorem transition_comp (u v : Rˣ) (x : R) :
    transition v (transition u x) = transition (v*u) x := by
  simp [transition,mul_assoc]

theorem transition_inverse (u : Rˣ) (x : R) :
    transition u⁻¹ (transition u x) = x := by
  simp [transition,← mul_assoc]

theorem fibre_inversion (u x : Rˣ) :
    (u*x)⁻¹ = u⁻¹*x⁻¹ := by rw [mul_inv_rev,mul_comm]

theorem normalized_join (u : Rˣ) (w a : R) :
    transition u w * transition u⁻¹ a = w*a := by
  change ((u:R)*w)*((↑u⁻¹:R)*a) = w*a
  calc
    _ = ((u:R)*(↑u⁻¹:R))*(w*a) := by ring
    _ = w*a := by simp

#print axioms transition
#print axioms transition_one
#print axioms transition_comp
#print axioms transition_inverse
#print axioms fibre_inversion
#print axioms normalized_join
end WST.Hodge.ProjectiveOverlap
