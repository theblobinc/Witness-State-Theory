import HodgeFermatTransitionOrientation

/-! Sup norm first-order estimates for actual Fermat chart transition
coefficients, including an explicit lower bound from the reverse
coefficient matrix. No local degree or orientation transport claim. -/
namespace WST.Hodge.FermatTransitionNorm
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatTransitionOrientation
open Set Filter Topology Matrix
noncomputable section

def transitionResidual {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m)
    (a : ℂ) (v h : V) : V :=
  ratioVector hjk hlm a (v+h) - ratioVector hjk hlm a v -
      transitionLinear hjk hlm a v h

theorem transition_residual_norm_limit {j k l m : Fin 6} {a : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
    {v : V} (hv : v ∈ parameterOpenFour hjk a) (hb : graphCoord hjk a v l ≠ 0) :
    Tendsto (fun h : V => ‖transitionResidual hjk hlm a v h‖/‖h‖)
      (𝓝[{h : V | h ≠ 0}] 0) (𝓝 0) := by
  let F := fun h : V => fun t : Fin 4 => ‖(transitionResidual hjk hlm a v h) t‖/‖h‖
  have hF : Tendsto F (𝓝[{h : V | h ≠ 0}] 0) (𝓝 (0 : Fin 4 → ℝ)) :=
    transition_remainder_vector_limit hjk hlm ha hv hb
  have hFn : Tendsto (fun h => ‖F h‖) (𝓝[{h : V | h ≠ 0}] 0) (𝓝 0) := by
    simpa [Function.comp_def] using continuous_norm.continuousAt.tendsto.comp hF
  have hbound : ∀ᶠ h in 𝓝[{h : V | h ≠ 0}] 0,
      ‖transitionResidual hjk hlm a v h‖/‖h‖ ≤ ‖F h‖ := by
    filter_upwards [self_mem_nhdsWithin] with h hh
    have hh' : h ≠ 0 := hh
    have hn := norm_pos_iff.mpr hh'
    apply (div_le_iff₀ hn).mpr
    apply (pi_norm_le_iff_of_nonneg (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mpr
    intro t
    have he := norm_le_pi_norm (F h) t
    change ‖‖(transitionResidual hjk hlm a v h) t‖/‖h‖‖ ≤ ‖F h‖ at he
    rw [Real.norm_eq_abs, abs_of_nonneg (div_nonneg (norm_nonneg _) (norm_nonneg _))] at he
    exact (div_le_iff₀ hn).mp he
  exact squeeze_zero' (Eventually.of_forall (fun h => div_nonneg (norm_nonneg _) (norm_nonneg _))) hbound hFn

def coefficientBound {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v : V) : ℝ :=
  1 + ∑ i : Fin 4, ∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v i t‖

theorem coefficientBound_pos {j k l m : Fin 6}
    (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v : V) :
    0 < coefficientBound hjk hlm a v := by
  unfold coefficientBound
  have hn : 0 ≤ ∑ i : Fin 4, ∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v i t‖ :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun t _ => norm_nonneg _
  linarith

theorem transitionLinear_norm_bound {j k l m : Fin 6}
    (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v h : V) :
    ‖transitionLinear hjk hlm a v h‖ ≤ coefficientBound hjk hlm a v * ‖h‖ := by
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg (le_of_lt (coefficientBound_pos hjk hlm a v)) (norm_nonneg _))).mpr
  intro i
  rw [← coefficientMatrix_action hjk hlm a v h i]
  calc
    ‖∑ t : Fin 4, coefficientMatrix hjk hlm a v i t * h t‖ ≤
        ∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v i t * h t‖ := norm_sum_le _ _
    _ ≤ ∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v i t‖ * ‖h‖ := by
      apply Finset.sum_le_sum
      intro t _
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_left (norm_le_pi_norm h t) (norm_nonneg _)
    _ = (∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v i t‖) * ‖h‖ := by rw [Finset.sum_mul]
    _ ≤ coefficientBound hjk hlm a v * ‖h‖ := by
      apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
      unfold coefficientBound
      have hi : (∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v i t‖) ≤
          ∑ q : Fin 4, ∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v q t‖ :=
        Finset.single_le_sum (f := fun q => ∑ t : Fin 4, ‖coefficientMatrix hjk hlm a v q t‖)
          (fun q _ => Finset.sum_nonneg fun t _ => norm_nonneg _) (Finset.mem_univ i)
      linarith

theorem actualTransition_linear_lower {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h : V) :
    ‖h‖ ≤ coefficientBound hlm hjk b (targetParam hjk hlm ha hb v hv).val *
      ‖transitionLinear hjk hlm a v.val h‖ := by
  have hc := transitionLinear_norm_bound hlm hjk b (targetParam hjk hlm ha hb v hv).val
    (transitionLinear hjk hlm a v.val h)
  rw [actualTransition_linear_leftInverse hjk hlm ha hb v hv h] at hc
  exact hc

#print axioms transition_residual_norm_limit
#print axioms coefficientBound_pos
#print axioms transitionLinear_norm_bound
#print axioms actualTransition_linear_lower
end
end WST.Hodge.FermatTransitionNorm
