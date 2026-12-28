import HodgeFermatRootRemainder

/-! Actual graph-coordinate first-order limits and normalized ratio
first-order estimate, without Mathlib calculus imports. The formula is a
complex-linear first-order term on the nonzero denominator domain. No
transition derivative inverse, smooth structure or orientation claim. -/
namespace WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatLocalGraph
open WST.Hodge.FermatFourCharts WST.Hodge.FermatParameterRemainder
open WST.Hodge.FermatRootRemainder
open Set Filter Function Topology
noncomputable section

abbrev V := Fin 4 → ℂ

def graphCoord {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) (i : Fin 6) : ℂ :=
  insertVector j k (extendFour hjk v) (rootFour hjk a v) i

def graphLinear {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i : Fin 6) : ℂ :=
  if i=j then 0 else if i=k then rootLinear hjk a v h else (extendFour hjk h).val i

def graphResidual {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i : Fin 6) : ℂ :=
  graphCoord hjk a (v+h) i - graphCoord hjk a v i - graphLinear hjk a v h i

theorem graphResidual_eq {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i : Fin 6) :
    graphResidual hjk a v h i = if i=k then rootResidual hjk a v h else 0 := by
  by_cases hij : i=j
  · subst i
    simp [graphResidual,graphCoord,insertVector,graphLinear,hjk]
  · by_cases hik : i=k
    · subst i
      simp [graphResidual,graphCoord,insertVector,graphLinear,Ne.symm hjk,rootResidual]
    · have he := congrFun (extendFour_add hjk v h) i
      simp [graphResidual,graphCoord,insertVector,graphLinear,hij,hik,he,Pi.add_apply]

theorem graphResidual_ratio_limit {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0)
    {v : V} (hv : v ∈ parameterOpenFour hjk a) (i : Fin 6) :
    Tendsto (fun h => ‖graphResidual hjk a v h i‖ / ‖h‖) (𝓝[{h : V | h ≠ 0}] 0) (𝓝 0) := by
  by_cases hi : i=k
  · simpa [graphResidual_eq, hi] using rootResidual_ratio_limit hjk ha hv
  · have he : (fun h => ‖graphResidual hjk a v h i‖ / ‖h‖) = (fun _ : V => (0 : ℝ)) := by
      funext h
      simp [graphResidual_eq, hi]
    rw [he]
    exact tendsto_const_nhds

theorem graphCoord_continuousAt {j k : Fin 6} (hjk : j ≠ k) {a : ℂ}
    {v : V} (hv : v ∈ parameterOpenFour hjk a) (i : Fin 6) :
    ContinuousAt (fun w => graphCoord hjk a w i) v := by
  by_cases hij : i=j
  · simp only [graphCoord,insertVector,if_pos hij]
    exact continuousAt_const
  · by_cases hik : i=k
    · simp only [graphCoord,insertVector,if_neg hij,if_pos hik]
      exact ((rootFour_continuousOn hjk a) v hv).continuousAt
        ((parameterOpenFour_isOpen hjk a).mem_nhds hv)
    · simp only [graphCoord,insertVector,if_neg hij,if_neg hik]
      have hc : Continuous (fun w : V => (extendFour hjk w).val) :=
        continuous_subtype_val.comp (extendFour_continuous hjk)
      exact ((continuous_apply i).comp hc).continuousAt

theorem graphLinear_add {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h q : V) (i : Fin 6) :
    graphLinear hjk a v (h+q) i = graphLinear hjk a v h i + graphLinear hjk a v q i := by
  by_cases hij : i=j
  · simp [graphLinear,hij]
  · by_cases hik : i=k
    · simp [graphLinear,hik,Ne.symm hjk,rootLinear_add]
    · simp [graphLinear,hij,hik,extendFour_add,Pi.add_apply]

theorem graphLinear_smul {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i : Fin 6) (c : ℂ) :
    graphLinear hjk a v (c • h) i = c * graphLinear hjk a v h i := by
  by_cases hij : i=j
  · simp [graphLinear,hij]
  · by_cases hik : i=k
    · simp [graphLinear,hij,hik,rootLinear_smul]
    · simp [graphLinear,hij,hik,extendFour_smul,Pi.smul_apply,smul_eq_mul]

def graphBound {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) : ℝ :=
  1 + linearBound hjk v / ‖rootDen hjk a v‖

theorem graphBound_ge_one {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) :
    1 ≤ graphBound hjk a v := by
  unfold graphBound
  exact le_add_of_nonneg_right (div_nonneg
    (Finset.sum_nonneg (fun i _ => mul_nonneg (by norm_num) (pow_nonneg (norm_nonneg _) _)))
    (norm_nonneg _))

theorem graphLinear_norm_bound {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i : Fin 6) :
    ‖graphLinear hjk a v h i‖ ≤ graphBound hjk a v * ‖h‖ := by
  have hB := graphBound_ge_one hjk a v
  by_cases hij : i=j
  · simp only [graphLinear,if_pos hij,norm_zero]
    exact mul_nonneg (zero_le_one.trans hB) (norm_nonneg _)
  · by_cases hik : i=k
    · simp only [graphLinear,if_neg hij,if_pos hik,rootLinear,norm_div]
      calc
        _ ≤ (linearBound hjk v * ‖h‖) / ‖rootDen hjk a v‖ :=
          div_le_div_of_nonneg_right (linearTerm_norm_bound hjk v h) (norm_nonneg _)
        _ = (linearBound hjk v / ‖rootDen hjk a v‖) * ‖h‖ := by
          simp only [div_eq_mul_inv]
          ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (by unfold graphBound; exact le_add_of_nonneg_left zero_le_one) (norm_nonneg _)
    · simp only [graphLinear,if_neg hij,if_neg hik]
      exact (extendFour_coord_bound hjk h i).trans
        (by simpa using mul_le_mul_of_nonneg_right hB (norm_nonneg h))

def coordRatio {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) (i l : Fin 6) : ℂ :=
  graphCoord hjk a v i / graphCoord hjk a v l

def ratioLinear {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i l : Fin 6) : ℂ :=
  (graphCoord hjk a v l * graphLinear hjk a v h i -
    graphCoord hjk a v i * graphLinear hjk a v h l) / graphCoord hjk a v l ^ 2

def ratioResidual {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i l : Fin 6) : ℂ :=
  coordRatio hjk a (v+h) i l - coordRatio hjk a v i l - ratioLinear hjk a v h i l

theorem quotient_remainder_identity (u b u' b' Lu Lb : ℂ) (hb : b ≠ 0) (hb' : b' ≠ 0) :
    u'/b' - u/b - (b*Lu-u*Lb)/b^2 =
      (b*(u'-u-Lu)-u*(b'-b-Lb))/(b*b') +
      (b*Lu-u*Lb)*((b*b')⁻¹-(b*b)⁻¹) := by
  field_simp [hb,hb'] <;> ring

theorem ratioResidual_identity {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V)
    (i l : Fin 6) (hb : graphCoord hjk a v l ≠ 0) (hb' : graphCoord hjk a (v+h) l ≠ 0) :
    ratioResidual hjk a v h i l =
      (graphCoord hjk a v l * graphResidual hjk a v h i -
        graphCoord hjk a v i * graphResidual hjk a v h l) /
        (graphCoord hjk a v l * graphCoord hjk a (v+h) l) +
      (graphCoord hjk a v l * graphLinear hjk a v h i -
        graphCoord hjk a v i * graphLinear hjk a v h l) *
      ((graphCoord hjk a v l * graphCoord hjk a (v+h) l)⁻¹ -
        (graphCoord hjk a v l * graphCoord hjk a v l)⁻¹) := by
  unfold ratioResidual coordRatio ratioLinear graphResidual
  exact quotient_remainder_identity _ _ _ _ _ _ hb hb'

theorem ratioLinear_add {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h q : V) (i l : Fin 6) :
    ratioLinear hjk a v (h+q) i l = ratioLinear hjk a v h i l + ratioLinear hjk a v q i l := by
  unfold ratioLinear
  rw [graphLinear_add,graphLinear_add]
  simp only [div_eq_mul_inv]
  ring

theorem ratioLinear_smul {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (i l : Fin 6) (c : ℂ) :
    ratioLinear hjk a v (c • h) i l = c * ratioLinear hjk a v h i l := by
  unfold ratioLinear
  rw [graphLinear_smul,graphLinear_smul]
  simp only [div_eq_mul_inv]
  ring

def ratioFactor {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (l : Fin 6) : ℂ :=
  graphCoord hjk a v l * graphCoord hjk a (v+h) l

def ratioDen {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) (l : Fin 6) : ℂ :=
  graphCoord hjk a v l * graphCoord hjk a v l

def ratioBound {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) (i l : Fin 6) : ℝ :=
  ‖graphCoord hjk a v l‖ * graphBound hjk a v + ‖graphCoord hjk a v i‖ * graphBound hjk a v

theorem ratioResidual_ratio_bound {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V)
    (i l : Fin 6) (h0 : h ≠ 0) (hb : graphCoord hjk a v l ≠ 0)
    (hb' : graphCoord hjk a (v+h) l ≠ 0) :
    ‖ratioResidual hjk a v h i l‖ / ‖h‖ ≤
      (‖graphCoord hjk a v l‖*(‖graphResidual hjk a v h i‖/‖h‖) +
        ‖graphCoord hjk a v i‖*(‖graphResidual hjk a v h l‖/‖h‖)) *
          ‖(ratioFactor hjk a v h l)⁻¹‖ +
      ratioBound hjk a v i l * ‖(ratioFactor hjk a v h l)⁻¹-(ratioDen hjk a v l)⁻¹‖ := by
  let b := graphCoord hjk a v l
  let u := graphCoord hjk a v i
  let Ru := graphResidual hjk a v h i
  let Rb := graphResidual hjk a v h l
  let Lu := graphLinear hjk a v h i
  let Lb := graphLinear hjk a v h l
  let F := ratioFactor hjk a v h l
  let d := ratioDen hjk a v l
  have hR : ‖b*Ru-u*Rb‖ / ‖h‖ ≤ ‖b‖*(‖Ru‖/‖h‖)+‖u‖*(‖Rb‖/‖h‖) := by
    calc
      _ ≤ (‖b*Ru‖ + ‖u*Rb‖) / ‖h‖ :=
        div_le_div_of_nonneg_right (norm_sub_le _ _) (norm_nonneg _)
      _ = _ := by simp only [norm_mul,div_eq_mul_inv]; ring
  have hLu : ‖Lu‖ / ‖h‖ ≤ graphBound hjk a v := by
    calc
      _ ≤ (graphBound hjk a v * ‖h‖) / ‖h‖ :=
        div_le_div_of_nonneg_right (graphLinear_norm_bound hjk a v h i) (norm_nonneg _)
      _ = _ := by field_simp [norm_ne_zero_iff.mpr h0]
  have hLb : ‖Lb‖ / ‖h‖ ≤ graphBound hjk a v := by
    calc
      _ ≤ (graphBound hjk a v * ‖h‖) / ‖h‖ :=
        div_le_div_of_nonneg_right (graphLinear_norm_bound hjk a v h l) (norm_nonneg _)
      _ = _ := by field_simp [norm_ne_zero_iff.mpr h0]
  have hL : ‖b*Lu-u*Lb‖ / ‖h‖ ≤ ratioBound hjk a v i l := by
    calc
      _ ≤ (‖b*Lu‖+‖u*Lb‖)/‖h‖ :=
        div_le_div_of_nonneg_right (norm_sub_le _ _) (norm_nonneg _)
      _ = ‖b‖*(‖Lu‖/‖h‖)+‖u‖*(‖Lb‖/‖h‖) := by simp only [norm_mul,div_eq_mul_inv]; ring
      _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left hLu (norm_nonneg _))
        (mul_le_mul_of_nonneg_left hLb (norm_nonneg _))
  have he : ratioResidual hjk a v h i l =
      (b*Ru-u*Rb)/F + (b*Lu-u*Lb)*(F⁻¹-d⁻¹) :=
    ratioResidual_identity hjk a v h i l hb hb'
  rw [he]
  calc
    _ ≤ (‖(b*Ru-u*Rb)/F‖+‖(b*Lu-u*Lb)*(F⁻¹-d⁻¹)‖)/‖h‖ :=
      div_le_div_of_nonneg_right (norm_add_le _ _) (norm_nonneg _)
    _ = (‖b*Ru-u*Rb‖/‖h‖)*‖F⁻¹‖ + (‖b*Lu-u*Lb‖/‖h‖)*‖F⁻¹-d⁻¹‖ := by
      simp only [norm_mul,norm_div,norm_inv,div_eq_mul_inv]
      ring
    _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_right hR (norm_nonneg _))
      (mul_le_mul_of_nonneg_right hL (norm_nonneg _))

set_option maxHeartbeats 800000 in
theorem ratioResidual_ratio_limit {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0)
    {v : V} (hv : v ∈ parameterOpenFour hjk a) (i l : Fin 6)
    (hb : graphCoord hjk a v l ≠ 0) :
    Tendsto (fun h => ‖ratioResidual hjk a v h i l‖/‖h‖)
      (𝓝[{h : V | h ≠ 0}] 0) (𝓝 0) := by
  let b := graphCoord hjk a v l
  let u := graphCoord hjk a v i
  let F := ratioFactor hjk a v
  let d := ratioDen hjk a v l
  let L := 𝓝[{h : V | h ≠ 0}] 0
  have hb0 : ContinuousAt (fun w => graphCoord hjk a w l) (v+0) := by
    simpa using graphCoord_continuousAt hjk hv l
  have hshift : ContinuousAt (fun h : V => v+h) 0 :=
    (continuous_const.add continuous_id).continuousAt
  have hb1 : ContinuousAt (fun h => graphCoord hjk a (v+h) l) 0 :=
    ContinuousAt.comp (f := fun h : V => v+h) (g := fun w => graphCoord hjk a w l) hb0 hshift
  have hFcont : ContinuousAt (fun h => F h l) 0 :=
    continuousAt_const.mul hb1
  have hF0 : F 0 l ≠ 0 := by
    change b * graphCoord hjk a (v+0) l ≠ 0
    rw [add_zero]
    exact mul_ne_zero hb hb
  have hFinv : Tendsto (fun h => (F h l)⁻¹) (𝓝 0) (𝓝 d⁻¹) := by
    have hc := hFcont.inv₀ hF0
    have he : F 0 l = d := by
      change graphCoord hjk a v l * graphCoord hjk a (v+0) l = graphCoord hjk a v l * graphCoord hjk a v l
      rw [add_zero]
    rw [← he]
    exact hc.tendsto
  have hFinv' : Tendsto (fun h => (F h l)⁻¹) L (𝓝 d⁻¹) :=
    hFinv.mono_left nhdsWithin_le_nhds
  have hnF : Tendsto (fun h => ‖(F h l)⁻¹‖) L (𝓝 ‖d⁻¹‖) :=
    continuous_norm.continuousAt.tendsto.comp hFinv'
  have hconst : Tendsto (fun _ : V => d⁻¹) L (𝓝 d⁻¹) := tendsto_const_nhds
  have hdiff0 : Tendsto (fun h => (F h l)⁻¹-d⁻¹) L (𝓝 (0:ℂ)) := by
    simpa using hFinv'.sub hconst
  have hdiff : Tendsto (fun h => ‖(F h l)⁻¹-d⁻¹‖) L (𝓝 0) := by
    simpa [Function.comp_def] using continuous_norm.continuousAt.tendsto.comp hdiff0
  have hu := graphResidual_ratio_limit hjk ha hv i
  have hbr := graphResidual_ratio_limit hjk ha hv l
  have hcu : Tendsto (fun _ : V => ‖u‖) L (𝓝 ‖u‖) := tendsto_const_nhds
  have hcb : Tendsto (fun _ : V => ‖b‖) L (𝓝 ‖b‖) := tendsto_const_nhds
  have hCL : Tendsto (fun _ : V => ratioBound hjk a v i l) L (𝓝 (ratioBound hjk a v i l)) :=
    tendsto_const_nhds
  have hlim : Tendsto (fun h =>
      (‖b‖*(‖graphResidual hjk a v h i‖/‖h‖)+‖u‖*(‖graphResidual hjk a v h l‖/‖h‖)) *
      ‖(F h l)⁻¹‖ + ratioBound hjk a v i l * ‖(F h l)⁻¹-d⁻¹‖) L (𝓝 0) := by
    simpa using (((hcb.mul hu).add (hcu.mul hbr)).mul hnF).add (hCL.mul hdiff)
  have hbn0 : ∀ᶠ h in 𝓝 (0 : V), graphCoord hjk a (v+h) l ≠ 0 := by
    have hs0 : {z : ℂ | z ≠ 0} ∈ 𝓝 (graphCoord hjk a (v+0) l) := by
      have hs : IsOpen {z : ℂ | z ≠ 0} := isOpen_ne_fun continuous_id continuous_const
      rw [add_zero]
      exact hs.mem_nhds hb
    exact hb1.preimage_mem_nhds hs0
  have hbn : ∀ᶠ h in L, graphCoord hjk a (v+h) l ≠ 0 :=
    Filter.Eventually.filter_mono nhdsWithin_le_nhds hbn0
  have hne : ∀ᶠ h in L, h ≠ 0 := self_mem_nhdsWithin
  have hbound : ∀ᶠ h in L, ‖ratioResidual hjk a v h i l‖/‖h‖ ≤
      (‖b‖*(‖graphResidual hjk a v h i‖/‖h‖)+‖u‖*(‖graphResidual hjk a v h l‖/‖h‖)) *
      ‖(F h l)⁻¹‖ + ratioBound hjk a v i l * ‖(F h l)⁻¹-d⁻¹‖ := by
    filter_upwards [hbn,hne] with h hh h0
    exact ratioResidual_ratio_bound hjk a v h i l h0 hb hh
  exact squeeze_zero' (Eventually.of_forall (fun h => div_nonneg (norm_nonneg _) (norm_nonneg _))) hbound hlim

#print axioms graphResidual_ratio_limit
#print axioms graphCoord_continuousAt
#print axioms graphLinear_add
#print axioms graphLinear_smul
#print axioms graphLinear_norm_bound
#print axioms quotient_remainder_identity
#print axioms ratioLinear_add
#print axioms ratioLinear_smul
#print axioms ratioResidual_ratio_bound
#print axioms ratioResidual_ratio_limit
end
end WST.Hodge.FermatRatioRemainder
