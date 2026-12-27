import HodgeFermatSingularBetti
import Mathlib.LinearAlgebra.Basis.Basic

/-! Once the integral Pham generators plus a plane are proved to form a
basis of the actual singular middle homology, evaluations give its dual
coordinates. This is not the theorem that they form that basis. -/
namespace WST.Hodge.FermatBettiBasis
open CategoryTheory
open WST.Hodge.FermatSingularBetti

variable {J : Type*}

noncomputable def evaluationCoordinates
    (b : Module.Basis J ℤ (integralHomology 4)) :
    MiddleEvaluationDual ≃ (J → ℤ) where
  toFun f j := f (b j)
  invFun v := ModuleCat.ofHom (b.constr ℤ v)
  left_inv f := by
    apply ModuleCat.hom_ext
    apply b.ext
    intro j
    change (b.constr ℤ (fun i => f (b i))) (b j) = f (b j)
    simp
  right_inv v := by
    funext j
    change (b.constr ℤ v) (b j) = v j
    simp

theorem evaluationCoordinates_apply (b : Module.Basis J ℤ (integralHomology 4))
    (f : MiddleEvaluationDual) (j : J) :
    evaluationCoordinates b f j = f (b j) := rfl

theorem actual_dual_evaluations_injective (b : Module.Basis J ℤ (integralHomology 4)) :
    Function.Injective (fun f : MiddleEvaluationDual => fun j => f (b j)) :=
  (evaluationCoordinates b).injective

#print axioms evaluationCoordinates
#print axioms evaluationCoordinates_apply
#print axioms actual_dual_evaluations_injective
end WST.Hodge.FermatBettiBasis
