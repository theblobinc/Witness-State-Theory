import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Abel
import Mathlib.Algebra.BigOperators.Pi

/-! The concrete coefficient retraction for the coordinate-pair arithmetic
of Z[z]/(z²-z+1). No ring hom to Z is used; multiplication by a scalar
integer and taking the constant coordinate commute. -/
namespace WST.Hodge.FourierPairCoordinates
open scoped BigOperators

def pairMul (a b : ℤ × ℤ) : ℤ × ℤ :=
  (a.1*b.1-a.2*b.2, a.1*b.2+a.2*b.1+a.2*b.2)

def constCoord : (ℤ × ℤ) →+ ℤ where
  toFun := Prod.fst
  map_zero' := rfl
  map_add' _ _ := rfl

theorem pair_const_mul (x : ℤ × ℤ) (n : ℤ) :
    constCoord (pairMul x (n,0)) = constCoord x * n := by
  change x.1*n-x.2*0 = x.1*n
  simp

variable {T G C A : Type*} [Fintype T] [AddCommGroup C] [AddCommGroup A]

noncomputable def lift (z : T → C) (q : T → ℤ × ℤ) : C :=
  ∑ t, constCoord (q t) • z t

theorem lift_eval (z : T → C) (q : T → ℤ × ℤ)
    (cl : C →+ A) (ev : A →+ (G → ℤ)) (g : G) :
    ev (cl (lift z q)) g = ∑ t, constCoord (q t) * ev (cl (z t)) g := by
  unfold lift
  simp [map_sum, map_zsmul, zsmul_eq_mul]

/-- Direct binding for an explicit sum of actual coordinate-pair products;
the second component need not be zero for retraction to recover a class. -/
theorem lift_from_pair_coordinates (z : T → C) (q : T → ℤ × ℤ)
    (cl : C →+ A) (ev : A →+ (G → ℤ)) (a : A) (m : ℤ) (imag : G → ℤ)
    (identity : ∀ g : G,
      (∑ t, pairMul (q t) (ev (cl (z t)) g,0)) = (m * ev a g, imag g)) :
    ev (cl (lift z q)) = m • ev a := by
  funext g
  rw [lift_eval]
  have h := congrArg constCoord (identity g)
  rw [map_sum] at h
  simp only [pair_const_mul] at h
  simpa [constCoord, zsmul_eq_mul] using h

#print axioms pair_const_mul
#print axioms lift_eval
#print axioms lift_from_pair_coordinates
end WST.Hodge.FourierPairCoordinates
