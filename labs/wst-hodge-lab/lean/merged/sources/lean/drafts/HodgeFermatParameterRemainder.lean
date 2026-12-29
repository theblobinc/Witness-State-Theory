import HodgeFermatFourCharts
import HodgeFermatRootSlope
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Explicit finite-coordinate polynomial first-order remainder and root
factor limit for the actual Fermat chart parameters, without importing
Mathlib differential calculus. No smoothness or orientation asserted. -/
namespace WST.Hodge.FermatParameterRemainder
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatLocalRootCore
open WST.Hodge.FermatLocalGraph WST.Hodge.FermatFourCharts WST.Hodge.FermatRootSlope
open Set Filter Function Topology
noncomputable section

def scalarC (z : ℂ) : ℝ :=
  15 * ‖z‖^4 + 20 * ‖z‖^3 + 15 * ‖z‖^2 + 6 * ‖z‖ + 1

theorem scalarC_nonneg (z : ℂ) : 0 ≤ scalarC z := by
  unfold scalarC
  exact add_nonneg (add_nonneg (add_nonneg (add_nonneg
    (mul_nonneg (by norm_num) (pow_nonneg (norm_nonneg z) _))
    (mul_nonneg (by norm_num) (pow_nonneg (norm_nonneg z) _)))
    (mul_nonneg (by norm_num) (pow_nonneg (norm_nonneg z) _)))
    (mul_nonneg (by norm_num) (norm_nonneg z))) (by norm_num)

theorem scalar_remainder_bound (z h : ℂ) (hh : ‖h‖ ≤ 1) :
    ‖(z+h)^6 - z^6 - 6*z^5*h‖ ≤ scalarC z * ‖h‖^2 := by
  have he : (z+h)^6-z^6-6*z^5*h =
      h^2 * (15*z^4+20*z^3*h+15*z^2*h^2+6*z*h^3+h^4) := by ring
  rw [he, norm_mul, norm_pow, mul_comm (scalarC z)]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  let A : ℂ := 15*z^4
  let B : ℂ := 20*z^3*h
  let C : ℂ := 15*z^2*h^2
  let D : ℂ := 6*z*h^3
  let E : ℂ := h^4
  have t2 : ‖A+B‖ ≤ ‖A‖+‖B‖ := norm_add_le _ _
  have t3 : ‖A+B+C‖ ≤ ‖A‖+‖B‖+‖C‖ :=
    (norm_add_le _ _).trans (add_le_add t2 le_rfl)
  have t4 : ‖A+B+C+D‖ ≤ ‖A‖+‖B‖+‖C‖+‖D‖ :=
    (norm_add_le _ _).trans (add_le_add t3 le_rfl)
  have t5 : ‖A+B+C+D+E‖ ≤ ‖A‖+‖B‖+‖C‖+‖D‖+‖E‖ :=
    (norm_add_le _ _).trans (add_le_add t4 le_rfl)
  change ‖A+B+C+D+E‖ ≤ scalarC z
  apply t5.trans
  dsimp [A,B,C,D,E]
  simp only [norm_mul,norm_pow]
  norm_num
  unfold scalarC
  have hb : 20*‖z‖^3*‖h‖ ≤ 20*‖z‖^3 := by
    calc
      _ ≤ (20*‖z‖^3)*1 := mul_le_mul_of_nonneg_left hh
        (mul_nonneg (by norm_num) (pow_nonneg (norm_nonneg z) _))
      _ = _ := mul_one _
  have hc : 15*‖z‖^2*‖h‖^2 ≤ 15*‖z‖^2 := by
    calc
      _ ≤ (15*‖z‖^2)*1 := mul_le_mul_of_nonneg_left
        (pow_le_one₀ (norm_nonneg h) hh)
        (mul_nonneg (by norm_num) (pow_nonneg (norm_nonneg z) _))
      _ = _ := mul_one _
  have hd : 6*‖z‖*‖h‖^3 ≤ 6*‖z‖ := by
    calc
      _ ≤ (6*‖z‖)*1 := mul_le_mul_of_nonneg_left
        (pow_le_one₀ (norm_nonneg h) hh) (mul_nonneg (by norm_num) (norm_nonneg z))
      _ = _ := mul_one _
  exact add_le_add (add_le_add (add_le_add (add_le_add (le_refl _) hb) hc) hd)
    (pow_le_one₀ (norm_nonneg h) hh)

theorem extendFour_add {j k : Fin 6} (hjk : j ≠ k) (v h : Fin 4 → ℂ) :
    (extendFour hjk (v+h)).val = (extendFour hjk v).val + (extendFour hjk h).val := by
  funext i
  by_cases hi : i ≠ j ∧ i ≠ k <;> simp [extendFour, hi]

theorem extendFour_smul {j k : Fin 6} (hjk : j ≠ k) (c : ℂ) (v : Fin 4 → ℂ) :
    (extendFour hjk (c • v)).val = c • (extendFour hjk v).val := by
  funext i
  by_cases hi : i ≠ j ∧ i ≠ k <;> simp [extendFour, hi]

theorem extendFour_coord_bound {j k : Fin 6} (hjk : j ≠ k) (h : Fin 4 → ℂ)
    (i : Fin 6) : ‖(extendFour hjk h).val i‖ ≤ ‖h‖ := by
  by_cases hi : i ≠ j ∧ i ≠ k
  · change ‖(if hp : i ≠ j ∧ i ≠ k then h ((fourIndices hjk).symm ⟨i,hp⟩) else 0)‖ ≤ ‖h‖
    rw [dif_pos hi]
    exact norm_le_pi_norm h _
  · simp [extendFour, hi, norm_nonneg]

def gFour {j k : Fin 6} (hjk : j ≠ k) (v : Fin 4 → ℂ) : ℂ := g (extendFour hjk v)

theorem gFour_continuous {j k : Fin 6} (hjk : j ≠ k) : Continuous (gFour hjk) :=
  (g_continuous j k).comp (extendFour_continuous hjk)

def linearTerm {j k : Fin 6} (hjk : j ≠ k) (v h : Fin 4 → ℂ) : ℂ :=
  -∑ i : Fin 6, 6 * ((extendFour hjk v).val i)^5 * (extendFour hjk h).val i

theorem linearTerm_add {j k : Fin 6} (hjk : j ≠ k) (v h q : Fin 4 → ℂ) :
    linearTerm hjk v (h+q) = linearTerm hjk v h + linearTerm hjk v q := by
  unfold linearTerm
  rw [extendFour_add]
  simp [Pi.add_apply,mul_add,Finset.sum_add_distrib,neg_add] <;> ac_rfl

theorem linearTerm_smul {j k : Fin 6} (hjk : j ≠ k) (v h : Fin 4 → ℂ) (c : ℂ) :
    linearTerm hjk v (c • h) = c * linearTerm hjk v h := by
  unfold linearTerm
  rw [extendFour_smul]
  simp only [Pi.smul_apply,smul_eq_mul,mul_neg]
  congr 1
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

def boundC {j k : Fin 6} (hjk : j ≠ k) (v : Fin 4 → ℂ) : ℝ :=
  ∑ i : Fin 6, scalarC ((extendFour hjk v).val i)

def gRemainder {j k : Fin 6} (hjk : j ≠ k) (v h : Fin 4 → ℂ) : ℂ :=
  gFour hjk (v+h) - gFour hjk v - linearTerm hjk v h

theorem gRemainder_sum {j k : Fin 6} (hjk : j ≠ k) (v h : Fin 4 → ℂ) :
    gRemainder hjk v h =
      -∑ i : Fin 6, (((extendFour hjk v).val i+(extendFour hjk h).val i)^6
        - ((extendFour hjk v).val i)^6
        - 6*((extendFour hjk v).val i)^5*(extendFour hjk h).val i) := by
  unfold gRemainder gFour g linearTerm fermatForm
  rw [extendFour_add]
  simp only [Pi.add_apply,Finset.sum_sub_distrib]
  ring

theorem gRemainder_norm_bound {j k : Fin 6} (hjk : j ≠ k)
    (v h : Fin 4 → ℂ) (hh : ‖h‖ ≤ 1) :
    ‖gRemainder hjk v h‖ ≤ boundC hjk v * ‖h‖^2 := by
  rw [gRemainder_sum, norm_neg]
  calc
    _ ≤ ∑ i : Fin 6, ‖((extendFour hjk v).val i+(extendFour hjk h).val i)^6
        - ((extendFour hjk v).val i)^6
        - 6*((extendFour hjk v).val i)^5*(extendFour hjk h).val i‖ := norm_sum_le _ _
    _ ≤ ∑ i : Fin 6, scalarC ((extendFour hjk v).val i) * ‖h‖^2 := by
      apply Finset.sum_le_sum
      intro i _
      have hi := extendFour_coord_bound hjk h i
      exact (scalar_remainder_bound _ _ (hi.trans hh)).trans
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hi 2)
          (scalarC_nonneg _))
    _ = _ := by rw [boundC, Finset.sum_mul]

theorem gRemainder_ratio_bound {j k : Fin 6} (hjk : j ≠ k)
    (v h : Fin 4 → ℂ) (h0 : h ≠ 0) (hh : ‖h‖ ≤ 1) :
    ‖gRemainder hjk v h‖ / ‖h‖ ≤ boundC hjk v * ‖h‖ := by
  calc
    _ ≤ (boundC hjk v * ‖h‖^2) / ‖h‖ :=
      div_le_div_of_nonneg_right (gRemainder_norm_bound hjk v h hh) (norm_nonneg _)
    _ = _ := by
      have hn : ‖h‖ ≠ 0 := norm_ne_zero_iff.mpr h0
      field_simp [hn] <;> ring

theorem gRemainder_ratio_limit {j k : Fin 6} (hjk : j ≠ k) (v : Fin 4 → ℂ) :
    Tendsto (fun h => ‖gRemainder hjk v h‖ / ‖h‖)
      (𝓝[{h : Fin 4 → ℂ | h ≠ 0}] 0) (𝓝 0) := by
  have hsmall : Metric.ball (0 : Fin 4 → ℂ) 1 ∈ 𝓝[{h : Fin 4 → ℂ | h ≠ 0}] 0 :=
    mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds _ zero_lt_one)
  have hne : ∀ᶠ h in 𝓝[{h : Fin 4 → ℂ | h ≠ 0}] 0, h ≠ 0 := self_mem_nhdsWithin
  have hbound : ∀ᶠ h in 𝓝[{h : Fin 4 → ℂ | h ≠ 0}] 0,
      ‖gRemainder hjk v h‖ / ‖h‖ ≤ boundC hjk v * ‖h‖ := by
    filter_upwards [hsmall,hne] with h hh h0
    have hn : ‖h‖ < 1 := by simpa [Metric.mem_ball,dist_zero_right] using hh
    exact gRemainder_ratio_bound hjk v h h0 hn.le
  have hc : Continuous (fun h : Fin 4 → ℂ => boundC hjk v * ‖h‖) :=
    continuous_const.mul continuous_norm
  have hlim : Tendsto (fun h : Fin 4 → ℂ => boundC hjk v * ‖h‖)
      (𝓝[{h : Fin 4 → ℂ | h ≠ 0}] 0) (𝓝 0) := by
    simpa using (hc.continuousAt (x := (0 : Fin 4 → ℂ))).tendsto.mono_left nhdsWithin_le_nhds
  exact squeeze_zero' (Eventually.of_forall fun h =>
    div_nonneg (norm_nonneg _) (norm_nonneg _)) hbound hlim

def rootFour {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : Fin 4 → ℂ) : ℂ :=
  scaledRoot a (gFour hjk v)

theorem rootFour_pow {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0)
    {v : Fin 4 → ℂ} (hv : v ∈ parameterOpenFour hjk a) :
    rootFour hjk a v ^ 6 = gFour hjk v := scaledRoot_pow ha hv

theorem rootFour_continuousOn {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) :
    ContinuousOn (rootFour hjk a) (parameterOpenFour hjk a) := by
  change ContinuousOn (scaledRoot a ∘ gFour hjk) (parameterOpenFour hjk a)
  exact (scaledRoot_continuousOn a).comp (gFour_continuous hjk).continuousOn (fun _ hv => hv)

def factorFour {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : Fin 4 → ℂ) : ℂ :=
  factor6 (rootFour hjk a (v+h)) (rootFour hjk a v)

theorem factorFour_inv_limit {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0)
    {v : Fin 4 → ℂ} (hv : v ∈ parameterOpenFour hjk a) :
    Tendsto (fun h => (factorFour hjk a v h)⁻¹) (𝓝 0)
      (𝓝 ((6 * rootFour hjk a v ^ 5)⁻¹)) := by
  have hrc : ContinuousAt (rootFour hjk a) (v+0) := by
    simpa using ((rootFour_continuousOn hjk a) v hv).continuousAt
      ((parameterOpenFour_isOpen hjk a).mem_nhds hv)
  have hs : ContinuousAt (fun h : Fin 4 → ℂ => v+h) 0 :=
    (continuous_const.add continuous_id).continuousAt
  have hr : ContinuousAt (fun h : Fin 4 → ℂ => rootFour hjk a (v+h)) 0 :=
    ContinuousAt.comp (f := fun h : Fin 4 → ℂ => v+h) (g := rootFour hjk a) hrc hs
  let F : (Fin 4 → ℂ) → ℂ × ℂ := fun h => (rootFour hjk a (v+h), rootFour hjk a v)
  have hp : ContinuousAt F 0 := hr.prodMk continuousAt_const
  have hc : ContinuousAt (factorFour hjk a v) 0 :=
    ContinuousAt.comp (f := F) (g := factorPair) factorPair_continuous.continuousAt hp
  have hn : factorFour hjk a v 0 ≠ 0 := by
    simp only [factorFour,add_zero,factor6_diag]
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ (scaledRoot_ne ha _))
  have hi : ContinuousAt (fun h => (factorFour hjk a v h)⁻¹) 0 := hc.inv₀ hn
  simpa [factorFour, factor6_diag] using hi.tendsto

theorem rootRemainder_identity {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0)
    {v h : Fin 4 → ℂ} (hv : v ∈ parameterOpenFour hjk a)
    (hvh : v+h ∈ parameterOpenFour hjk a) (hF : factorFour hjk a v h ≠ 0) :
    rootFour hjk a (v+h) - rootFour hjk a v -
      linearTerm hjk v h / (6 * rootFour hjk a v ^ 5) =
      gRemainder hjk v h / factorFour hjk a v h +
        linearTerm hjk v h * ((factorFour hjk a v h)⁻¹ - (6 * rootFour hjk a v ^ 5)⁻¹) := by
  have he : (rootFour hjk a (v+h) - rootFour hjk a v) * factorFour hjk a v h =
      gFour hjk (v+h) - gFour hjk v := by
    unfold factorFour
    rw [factor6_identity, rootFour_pow hjk ha hvh, rootFour_pow hjk ha hv]
  have hdiv : rootFour hjk a (v+h) - rootFour hjk a v =
      (gFour hjk (v+h) - gFour hjk v) / factorFour hjk a v h :=
    (eq_div_iff hF).mpr he
  rw [hdiv]
  unfold gRemainder
  simp only [div_eq_mul_inv]
  ring

#print axioms scalar_remainder_bound
#print axioms extendFour_coord_bound
#print axioms linearTerm_add
#print axioms linearTerm_smul
#print axioms gRemainder_sum
#print axioms gRemainder_norm_bound
#print axioms gRemainder_ratio_limit
#print axioms rootFour_pow
#print axioms factorFour_inv_limit
#print axioms rootRemainder_identity
end
end WST.Hodge.FermatParameterRemainder
