import HodgeFermatParameterRemainder

/-! Actual normalized Fréchet-type remainder limit of the Fermat root
parameter function, derived from the finite polynomial estimate and
the factor reciprocal limit. No Mathlib calculus typeclass, chart
transition differentiability or orientation theorem asserted. -/
namespace WST.Hodge.FermatRootRemainder
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRootSlope WST.Hodge.FermatParameterRemainder
open Set Filter Function Topology
noncomputable section

def linearBound {j k : Fin 6} (hjk : j ≠ k) (v : Fin 4 → ℂ) : ℝ :=
  ∑ i : Fin 6, 6 * ‖(extendFour hjk v).val i‖ ^ 5

theorem linearTerm_norm_bound {j k : Fin 6} (hjk : j ≠ k) (v h : Fin 4 → ℂ) :
    ‖linearTerm hjk v h‖ ≤ linearBound hjk v * ‖h‖ := by
  unfold linearTerm
  rw [norm_neg]
  calc
    _ ≤ ∑ i : Fin 6, ‖6 * ((extendFour hjk v).val i)^5 *
        (extendFour hjk h).val i‖ := norm_sum_le _ _
    _ ≤ ∑ i : Fin 6, (6 * ‖(extendFour hjk v).val i‖ ^ 5) * ‖h‖ := by
      apply Finset.sum_le_sum
      intro i _
      simp only [norm_mul, norm_pow]
      norm_num
      exact mul_le_mul_of_nonneg_left (extendFour_coord_bound hjk h i)
        (mul_nonneg (by norm_num) (pow_nonneg (norm_nonneg _) _))
    _ = _ := by rw [linearBound, Finset.sum_mul]

theorem linearTerm_ratio_bound {j k : Fin 6} (hjk : j ≠ k) (v h : Fin 4 → ℂ)
    (h0 : h ≠ 0) : ‖linearTerm hjk v h‖ / ‖h‖ ≤ linearBound hjk v := by
  calc
    _ ≤ (linearBound hjk v * ‖h‖) / ‖h‖ :=
      div_le_div_of_nonneg_right (linearTerm_norm_bound hjk v h) (norm_nonneg _)
    _ = _ := by
      have hn : ‖h‖ ≠ 0 := norm_ne_zero_iff.mpr h0
      field_simp [hn]

def rootLinear {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : Fin 4 → ℂ) : ℂ :=
  linearTerm hjk v h / (6 * rootFour hjk a v ^ 5)

theorem rootLinear_add {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h q : Fin 4 → ℂ) :
    rootLinear hjk a v (h+q) = rootLinear hjk a v h + rootLinear hjk a v q := by
  unfold rootLinear
  rw [linearTerm_add, add_div]

theorem rootLinear_smul {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : Fin 4 → ℂ) (c : ℂ) :
    rootLinear hjk a v (c • h) = c * rootLinear hjk a v h := by
  unfold rootLinear
  rw [linearTerm_smul, mul_div_assoc]

def rootResidual {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : Fin 4 → ℂ) : ℂ :=
  rootFour hjk a (v+h) - rootFour hjk a v - rootLinear hjk a v h

def rootDen {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : Fin 4 → ℂ) : ℂ :=
  6 * rootFour hjk a v ^ 5

theorem rootDen_ne {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0) (v : Fin 4 → ℂ) :
    rootDen hjk a v ≠ 0 :=
  mul_ne_zero (by norm_num) (pow_ne_zero _ (scaledRoot_ne ha _))

theorem rootResidual_ratio_bound {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0)
    {v h : Fin 4 → ℂ} (hv : v ∈ parameterOpenFour hjk a)
    (hvh : v+h ∈ parameterOpenFour hjk a) (h0 : h ≠ 0)
    (hF : factorFour hjk a v h ≠ 0) :
    ‖rootResidual hjk a v h‖ / ‖h‖ ≤
      (‖gRemainder hjk v h‖ / ‖h‖) * ‖(factorFour hjk a v h)⁻¹‖ +
      linearBound hjk v * ‖(factorFour hjk a v h)⁻¹ - (rootDen hjk a v)⁻¹‖ := by
  unfold rootResidual rootLinear
  rw [rootRemainder_identity hjk ha hv hvh hF]
  calc
    _ ≤ (‖gRemainder hjk v h / factorFour hjk a v h‖ +
          ‖linearTerm hjk v h * ((factorFour hjk a v h)⁻¹ - (rootDen hjk a v)⁻¹)‖) / ‖h‖ :=
      div_le_div_of_nonneg_right (norm_add_le _ _) (norm_nonneg _)
    _ = (‖gRemainder hjk v h‖ / ‖h‖) * ‖(factorFour hjk a v h)⁻¹‖ +
        (‖linearTerm hjk v h‖ / ‖h‖) *
          ‖(factorFour hjk a v h)⁻¹ - (rootDen hjk a v)⁻¹‖ := by
      simp only [norm_div,norm_mul,norm_inv,div_eq_mul_inv]
      ring
    _ ≤ _ := add_le_add le_rfl
      (mul_le_mul_of_nonneg_right (linearTerm_ratio_bound hjk v h h0) (norm_nonneg _))

theorem rootResidual_ratio_limit {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0)
    {v : Fin 4 → ℂ} (hv : v ∈ parameterOpenFour hjk a) :
    Tendsto (fun h => ‖rootResidual hjk a v h‖ / ‖h‖)
      (𝓝[{h : Fin 4 → ℂ | h ≠ 0}] 0) (𝓝 0) := by
  let d := rootDen hjk a v
  let l := 𝓝[{h : Fin 4 → ℂ | h ≠ 0}] 0
  let F := factorFour hjk a v
  have hFinv : Tendsto (fun h => (F h)⁻¹) (𝓝 0) (𝓝 d⁻¹) :=
    factorFour_inv_limit hjk ha hv
  have hFinv' : Tendsto (fun h => (F h)⁻¹) l (𝓝 d⁻¹) :=
    hFinv.mono_left nhdsWithin_le_nhds
  have hnF : Tendsto (fun h => ‖(F h)⁻¹‖) l (𝓝 ‖d⁻¹‖) :=
    continuous_norm.continuousAt.tendsto.comp hFinv'
  have hconst : Tendsto (fun _ : Fin 4 → ℂ => d⁻¹) l (𝓝 d⁻¹) := tendsto_const_nhds
  have hdiff0 : Tendsto (fun h => (F h)⁻¹ - d⁻¹) l (𝓝 (0 : ℂ)) := by
    simpa using hFinv'.sub hconst
  have hdiff : Tendsto (fun h => ‖(F h)⁻¹ - d⁻¹‖) l (𝓝 0) := by
    simpa [Function.comp_def] using continuous_norm.continuousAt.tendsto.comp hdiff0
  have hg := gRemainder_ratio_limit hjk v
  have hl : Tendsto (fun _ : Fin 4 → ℂ => linearBound hjk v) l
      (𝓝 (linearBound hjk v)) := tendsto_const_nhds
  have hlim : Tendsto (fun h => (‖gRemainder hjk v h‖ / ‖h‖) * ‖(F h)⁻¹‖ +
      linearBound hjk v * ‖(F h)⁻¹ - d⁻¹‖) l (𝓝 0) := by
    simpa using (hg.mul hnF).add (hl.mul hdiff)
  have hmem0 : ∀ᶠ h in 𝓝 (0 : Fin 4 → ℂ), v+h ∈ parameterOpenFour hjk a := by
    have hc : Continuous (fun h : Fin 4 → ℂ => v+h) := continuous_const.add continuous_id
    have hp : parameterOpenFour hjk a ∈ 𝓝 (v+0) := by
      simpa using (parameterOpenFour_isOpen hjk a).mem_nhds hv
    exact (hc.continuousAt (x := 0)).preimage_mem_nhds hp
  have hd : d ≠ 0 := rootDen_ne hjk ha v
  have hset : {z : ℂ | z ≠ 0} ∈ 𝓝 d⁻¹ :=
    (isOpen_ne_fun continuous_id continuous_const).mem_nhds (inv_ne_zero hd)
  have hn0 : ∀ᶠ h in 𝓝 (0 : Fin 4 → ℂ), F h ≠ 0 := by
    have hinv : ∀ᶠ h in 𝓝 (0 : Fin 4 → ℂ), (F h)⁻¹ ≠ 0 := hFinv hset
    filter_upwards [hinv] with h hh
    intro hz
    exact hh (by rw [hz, inv_zero])
  have hmem : ∀ᶠ h in l, v+h ∈ parameterOpenFour hjk a :=
    Filter.Eventually.filter_mono nhdsWithin_le_nhds hmem0
  have hn : ∀ᶠ h in l, F h ≠ 0 :=
    Filter.Eventually.filter_mono nhdsWithin_le_nhds hn0
  have hne : ∀ᶠ h in l, h ≠ 0 := self_mem_nhdsWithin
  have hb : ∀ᶠ h in l, ‖rootResidual hjk a v h‖ / ‖h‖ ≤
      (‖gRemainder hjk v h‖ / ‖h‖) * ‖(F h)⁻¹‖ +
      linearBound hjk v * ‖(F h)⁻¹ - d⁻¹‖ := by
    filter_upwards [hmem, hn, hne] with h hh hF h0
    exact rootResidual_ratio_bound hjk ha hv hh h0 hF
  exact squeeze_zero' (Eventually.of_forall fun h =>
    div_nonneg (norm_nonneg _) (norm_nonneg _)) hb hlim

#print axioms linearTerm_norm_bound
#print axioms linearTerm_ratio_bound
#print axioms rootLinear_add
#print axioms rootLinear_smul
#print axioms rootResidual_ratio_bound
#print axioms rootResidual_ratio_limit
end
end WST.Hodge.FermatRootRemainder
