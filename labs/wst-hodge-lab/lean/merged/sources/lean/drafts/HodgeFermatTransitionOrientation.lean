import HodgeFermatTransitionInverse
import HodgeComplexRealification

/-! Actual overlap coefficient matrices have nonzero complex determinant
and strictly positive realification determinant. This is orientation
algebra, not a local homology or geometric fundamental-class theorem. -/
namespace WST.Hodge.FermatTransitionOrientation
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionInverse
open WST.Hodge.ComplexRealification
open Matrix Set
noncomputable section

def unitVector (t : Fin 4) : V := fun i => if i=t then 1 else 0

theorem vector_decomposition (h : V) :
    (∑ t : Fin 4, h t • unitVector t) = h := by
  funext i
  simp [Finset.sum_apply, unitVector, Pi.smul_apply, smul_eq_mul, mul_ite]

def coefficientMap {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v : V) :
    V →ₗ[ℂ] V where
  toFun := transitionLinear hjk hlm a v
  map_add' := transitionLinear_add hjk hlm a v
  map_smul' c h := transitionLinear_smul hjk hlm a v h c

def coefficientMatrix {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v : V) :
    Matrix (Fin 4) (Fin 4) ℂ :=
  fun i t => transitionLinear hjk hlm a v (unitVector t) i

theorem coefficientMatrix_action {j k l m : Fin 6}
    (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v h : V) (i : Fin 4) :
    (∑ t : Fin 4, coefficientMatrix hjk hlm a v i t * h t) =
      transitionLinear hjk hlm a v h i := by
  let L := coefficientMap hjk hlm a v
  have he : L h = ∑ t : Fin 4, h t • L (unitVector t) := by
    calc
      L h = L (∑ t : Fin 4, h t • unitVector t) := congrArg L (vector_decomposition h).symm
      _ = _ := by simp only [map_sum, map_smul]
  have hc := congrFun he i
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hc
  change transitionLinear hjk hlm a v h i =
      ∑ t : Fin 4, h t * coefficientMatrix hjk hlm a v i t at hc
  rw [hc]
  apply Finset.sum_congr rfl
  intro t _
  exact mul_comm _ _

theorem actualCoefficientMatrix_inverse {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    coefficientMatrix hlm hjk b (targetParam hjk hlm ha hb v hv).val *
      coefficientMatrix hjk hlm a v.val = 1 := by
  ext i t
  let w := targetParam hjk hlm ha hb v hv
  change (∑ u : Fin 4, coefficientMatrix hlm hjk b w.val i u *
        coefficientMatrix hjk hlm a v.val u t) = (1 : Matrix (Fin 4) (Fin 4) ℂ) i t
  change (∑ u : Fin 4, coefficientMatrix hlm hjk b w.val i u *
        transitionLinear hjk hlm a v.val (unitVector t) u) = _
  rw [coefficientMatrix_action]
  change transitionLinear hlm hjk b w.val (transitionLinear hjk hlm a v.val (unitVector t)) i = _
  rw [actualTransition_linear_leftInverse hjk hlm ha hb v hv (unitVector t)]
  simp [unitVector, Matrix.one_apply]

theorem actualCoefficientMatrix_det_ne_zero {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    (coefficientMatrix hjk hlm a v.val).det ≠ 0 := by
  have he := congrArg Matrix.det (actualCoefficientMatrix_inverse hjk hlm ha hb v hv)
  rw [Matrix.det_mul, Matrix.det_one] at he
  intro hz
  rw [hz,mul_zero] at he
  exact zero_ne_one he

theorem actualCoefficientMatrix_realify_pos {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    0 < (realify (coefficientMatrix hjk hlm a v.val)).det :=
  realify_det_pos _ (actualCoefficientMatrix_det_ne_zero hjk hlm ha hb v hv)

#print axioms vector_decomposition
#print axioms coefficientMatrix_action
#print axioms actualCoefficientMatrix_inverse
#print axioms actualCoefficientMatrix_det_ne_zero
#print axioms actualCoefficientMatrix_realify_pos
end
end WST.Hodge.FermatTransitionOrientation
