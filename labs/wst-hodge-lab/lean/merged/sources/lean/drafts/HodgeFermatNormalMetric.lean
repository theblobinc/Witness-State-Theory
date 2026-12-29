import HodgeFermatNormalTransition

/-! Exact positive real determinant and uniform radial bounds for the
actual ordered normal block. These concern the pointwise normal
comparison and do not constitute a supported Thom-class comparison. -/
namespace WST.Hodge.FermatNormalMetric
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRatioRemainder WST.Hodge.FermatChartTransition
open WST.Hodge.FermatNormalTransition WST.Hodge.FermatHyperplaneSquare
open WST.Hodge.ComplexRealification
open Set Matrix
noncomputable section

def normalScalarMatrix (c : ℂ) : Matrix (Fin 2) (Fin 2) ℂ := c • 1

def normalCoordinates (z : ℂ × ℂ) : Fin 2 → ℂ :=
  fun i => if i=0 then z.1 else z.2

theorem normalCoordinates_smul (c : ℂ) (z : ℂ × ℂ) (i : Fin 2) :
    normalCoordinates (c • z) i = c * normalCoordinates z i := by
  by_cases hi : i=0 <;> simp [normalCoordinates, hi, smul_eq_mul]

theorem normalScalarMatrix_action (c : ℂ) (z : ℂ × ℂ) (i : Fin 2) :
    (∑ t : Fin 2, normalScalarMatrix c i t * normalCoordinates z t) =
      normalCoordinates (c • z) i := by
  rw [normalCoordinates_smul]
  simp [normalScalarMatrix, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, mul_ite, ite_mul]

theorem normalScalarMatrix_det (c : ℂ) : (normalScalarMatrix c).det = c^2 := by
  simp [normalScalarMatrix, Matrix.det_smul]

theorem normalScalarMatrix_realify_det (c : ℂ) :
    (realify (normalScalarMatrix c)).det = ‖c‖^4 := by
  rw [realify_det_norm_sq, normalScalarMatrix_det, norm_pow]
  ring

theorem actualCommonZero_normal_matrix {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
    (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
    (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)
    (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero)
    (h : V) (i : Fin 2) :
    (∑ t : Fin 2, normalScalarMatrix ((graphCoord hjk a v.val l)⁻¹) i t *
        normalCoordinates (orderedNormal hjk h0 h1 h) t) =
      normalCoordinates (orderedNormal hlm h0' h1' (transitionLinear hjk hlm a v.val h)) i := by
  rw [actualCommonZero_normal_coefficient hjk hlm ha v hv h0 h1 h0' h1' hsurf h]
  exact normalScalarMatrix_action _ _ _

theorem actualNormal_realify_det_pos {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    0 < (realify (normalScalarMatrix ((graphCoord hjk a v.val l)⁻¹))).det := by
  rw [normalScalarMatrix_realify_det]
  exact pow_pos (norm_pos_iff.mpr (inv_ne_zero (overlap_denom_ne hjk ha v hv))) _

theorem scalarPath_norm (c : ℂ) (t : ℝ) :
    ‖scalarPath c t‖ = Real.exp (t * (Complex.log c).re) := by
  simp [scalarPath, Complex.norm_exp, Complex.mul_re]

theorem scalarPath_norm_bounds {c : ℂ} (hc : c ≠ 0) {t : ℝ}
    (ht : t ∈ Icc (0:ℝ) 1) :
    min 1 ‖c‖ ≤ ‖scalarPath c t‖ ∧ ‖scalarPath c t‖ ≤ max 1 ‖c‖ := by
  let r := (Complex.log c).re
  have hE : Real.exp r = ‖c‖ := by
    have he := scalarPath_norm c 1
    rw [scalarPath_finish hc, one_mul] at he
    exact he.symm
  rw [scalarPath_norm]
  change min 1 ‖c‖ ≤ Real.exp (t*r) ∧ Real.exp (t*r) ≤ max 1 ‖c‖
  by_cases hr : 0 ≤ r
  · have h0 : 0 ≤ t*r := mul_nonneg ht.1 hr
    have h1 : t*r ≤ r := mul_le_of_le_one_left hr ht.2
    have hlow : 1 ≤ Real.exp (t*r) := by
      rw [← Real.exp_zero]
      exact Real.exp_le_exp.mpr h0
    have hhigh : Real.exp (t*r) ≤ ‖c‖ := hE ▸ Real.exp_le_exp.mpr h1
    exact ⟨(min_le_left _ _).trans hlow,hhigh.trans (le_max_right _ _)⟩
  · have hr' : r ≤ 0 := le_of_lt (lt_of_not_ge hr)
    have h0 : t*r ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ht.1 hr'
    have h1 : r ≤ t*r := by
      have he : 0 ≤ (1-t)*(-r) := mul_nonneg (sub_nonneg.mpr ht.2) (neg_nonneg.mpr hr')
      nlinarith
    have hlow : ‖c‖ ≤ Real.exp (t*r) := hE ▸ Real.exp_le_exp.mpr h1
    have hhigh : Real.exp (t*r) ≤ 1 := by
      rw [← Real.exp_zero]
      exact Real.exp_le_exp.mpr h0
    exact ⟨(min_le_right _ _).trans hlow,hhigh.trans (le_max_left _ _)⟩

theorem normalPath_uniform_radial {c : ℂ} (hc : c ≠ 0) {t : ℝ}
    (ht : t ∈ Icc (0:ℝ) 1) (z : ℂ × ℂ) :
    min 1 ‖c‖ * ‖z‖ ≤ ‖normalPath c (t,z)‖ ∧
      ‖normalPath c (t,z)‖ ≤ max 1 ‖c‖ * ‖z‖ := by
  rw [normalPath,norm_smul]
  exact ⟨mul_le_mul_of_nonneg_right (scalarPath_norm_bounds hc ht).1 (norm_nonneg _),
    mul_le_mul_of_nonneg_right (scalarPath_norm_bounds hc ht).2 (norm_nonneg _)⟩

#print axioms normalScalarMatrix_det
#print axioms normalScalarMatrix_realify_det
#print axioms actualCommonZero_normal_matrix
#print axioms actualNormal_realify_det_pos
#print axioms scalarPath_norm_bounds
#print axioms normalPath_uniform_radial
end
end WST.Hodge.FermatNormalMetric
