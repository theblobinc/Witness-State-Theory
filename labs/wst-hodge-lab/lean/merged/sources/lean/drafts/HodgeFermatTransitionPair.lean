import HodgeFermatTransitionNorm

/-! Actual small-ball puncture interpolation from an overlapping Fermat
four-chart transition to its invertible first-order coefficient. The
interpolation is continuous and avoids the puncture. This is not a
singular-chain prism, local-degree or orientation-transport theorem. -/
namespace WST.Hodge.FermatTransitionPair
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatTransitionOrientation WST.Hodge.FermatTransitionNorm
open Set Filter Function Topology
noncomputable section

def sourceOverlap {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (l m : Fin 6) (b : ℂ) : Set V :=
  ((↑) : FourParam hjk a → V) ''
    ((fun z : FourParam hjk a => ((fermatOpenFourHomeomorph hjk ha).symm z).val) ⁻¹'
      fermatLocalOpen l m b)

theorem sourceOverlap_isOpen {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (l m : Fin 6) (b : ℂ) : IsOpen (sourceOverlap hjk ha l m b) :=
  (parameterOpenFour_isOpen hjk a).isOpenMap_subtype_val _
    ((fermatLocalOpen_isOpen l m b).preimage
      (continuous_subtype_val.comp (fermatOpenFourHomeomorph hjk ha).symm.continuous))

theorem sourceOverlap_domain {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    {l m : Fin 6} {b : ℂ} {w : V} (hw : w ∈ sourceOverlap hjk ha l m b) :
    w ∈ parameterOpenFour hjk a ∧ graphCoord hjk a w l ≠ 0 := by
  obtain ⟨z, hz, rfl⟩ := hw
  exact ⟨z.property, overlap_denom_ne hjk ha z hz⟩

def interpolation {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ)
    (v : V) (t : ℝ) (h : V) : V :=
  transitionLinear hjk hlm a v h + (t : ℂ) • transitionResidual hjk hlm a v h

theorem interpolation_zero_time {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m)
    (a : ℂ) (v h : V) :
    interpolation hjk hlm a v 0 h = transitionLinear hjk hlm a v h := by
  simp [interpolation]

theorem interpolation_one_time {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m)
    (a : ℂ) (v h : V) :
    interpolation hjk hlm a v 1 h = ratioVector hjk hlm a (v+h) - ratioVector hjk hlm a v := by
  simp only [interpolation, Complex.ofReal_one, one_smul, transitionResidual]
  abel

theorem interpolation_center {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m)
    (a : ℂ) (v : V) (t : ℝ) : interpolation hjk hlm a v t 0 = 0 := by
  have hz : transitionLinear hjk hlm a v 0 = 0 := (coefficientMap hjk hlm a v).map_zero
  simp [interpolation,transitionResidual,hz]

theorem linear_interpolation_ne_zero (L R : V) {t : ℝ}
    (ht : t ∈ Icc (0:ℝ) 1) (hsmall : ‖R‖ < ‖L‖) :
    L + (t : ℂ) • R ≠ 0 := by
  intro hz
  have he : L = -((t : ℂ) • R) := eq_neg_of_add_eq_zero_left hz
  have hn : ‖L‖ = t*‖R‖ := by
    rw [he,norm_neg,norm_smul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ht.1]
  have hle : t*‖R‖ ≤ ‖R‖ := mul_le_of_le_one_left (norm_nonneg _) ht.2
  exact (not_lt_of_ge (hn.trans_le hle)) hsmall

theorem transitionLinear_continuous {j k l m : Fin 6}
    (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v : V) :
    Continuous (transitionLinear hjk hlm a v) := by
  apply continuous_pi
  intro i
  have he : (fun h => transitionLinear hjk hlm a v h i) =
      fun h => ∑ t : Fin 4, coefficientMatrix hjk hlm a v i t * h t :=
    funext (fun h => (coefficientMatrix_action hjk hlm a v h i).symm)
  rw [he]
  exact continuous_finsetSum _ (fun t _ => continuous_const.mul (continuous_apply t))

theorem ratioVector_continuousAt {j k l m : Fin 6}
    (hjk : j ≠ k) (hlm : l ≠ m) {a : ℂ} {v : V}
    (hv : v ∈ parameterOpenFour hjk a) (hb : graphCoord hjk a v l ≠ 0) :
    ContinuousAt (ratioVector hjk hlm a) v := by
  apply continuousAt_pi.mpr
  intro t
  exact (graphCoord_continuousAt hjk hv ((fourIndices hlm) t).val).div
    (graphCoord_continuousAt hjk hv l) hb

theorem interpolation_continuousAt {j k l m : Fin 6}
    (hjk : j ≠ k) (hlm : l ≠ m) {a : ℂ} (ha : a ≠ 0)
    {v h : V} {b : ℂ} {t : ℝ}
    (hh : v+h ∈ sourceOverlap hjk ha l m b) :
    ContinuousAt (fun p : ℝ × V => interpolation hjk hlm a v p.1 p.2) (t,h) := by
  have hdom := sourceOverlap_domain hjk ha hh
  have hs : ContinuousAt (fun p : ℝ × V => v+p.2) (t,h) :=
    (continuous_const.add continuous_snd).continuousAt
  have hr : ContinuousAt (fun p : ℝ × V => ratioVector hjk hlm a (v+p.2)) (t,h) :=
    ContinuousAt.comp (f := fun p : ℝ × V => v+p.2) (g := ratioVector hjk hlm a)
      (ratioVector_continuousAt hjk hlm hdom.1 hdom.2) hs
  have hl : ContinuousAt (fun p : ℝ × V => transitionLinear hjk hlm a v p.2) (t,h) :=
    ((transitionLinear_continuous hjk hlm a v).comp continuous_snd).continuousAt
  have hR : ContinuousAt (fun p : ℝ × V => transitionResidual hjk hlm a v p.2) (t,h) :=
    (hr.sub continuousAt_const).sub hl
  have ht : ContinuousAt (fun p : ℝ × V => (p.1 : ℂ)) (t,h) :=
    (Complex.continuous_ofReal.comp continuous_fst).continuousAt
  exact hl.add (ht.smul hR)

theorem actualOverlap_pair_radius {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    ∃ δ : ℝ, 0 < δ ∧
      (∀ h : V, ‖h‖ < δ → v.val+h ∈ sourceOverlap hjk ha l m b) ∧
      (∀ h : V, h ≠ 0 → ‖h‖ < δ → ∀ t ∈ Icc (0:ℝ) 1,
        interpolation hjk hlm a v.val t h ≠ 0) := by
  let C := coefficientBound hlm hjk b (targetParam hjk hlm ha hb v hv).val
  have hC : 0 < C := coefficientBound_pos hlm hjk b _
  have hbase : v.val ∈ sourceOverlap hjk ha l m b := ⟨v,hv,rfl⟩
  have hlim := transition_residual_norm_limit hjk hlm ha v.property (overlap_denom_ne hjk ha v hv)
  have hres : ∀ᶠ h in 𝓝[{h : V | h ≠ 0}] 0,
      ‖transitionResidual hjk hlm a v.val h‖/‖h‖ < C⁻¹ :=
    hlim.eventually (Iio_mem_nhds (inv_pos.mpr hC))
  have hshift : ContinuousAt (fun h : V => v.val+h) 0 :=
    (continuous_const.add continuous_id).continuousAt
  have hop0 : ∀ᶠ h in 𝓝 (0:V), v.val+h ∈ sourceOverlap hjk ha l m b := by
    have hmem : sourceOverlap hjk ha l m b ∈ 𝓝 (v.val+0) := by
      rw [add_zero]
      exact (sourceOverlap_isOpen hjk ha l m b).mem_nhds hbase
    exact hshift.preimage_mem_nhds hmem
  have hop : ∀ᶠ h in 𝓝[{h : V | h ≠ 0}] 0, v.val+h ∈ sourceOverlap hjk ha l m b :=
    hop0.filter_mono nhdsWithin_le_nhds
  have hboth : {h : V | ‖transitionResidual hjk hlm a v.val h‖/‖h‖ < C⁻¹ ∧
      v.val+h ∈ sourceOverlap hjk ha l m b} ∈ 𝓝[{h : V | h ≠ 0}] 0 := hres.and hop
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhdsWithin_iff.mp hboth
  have hnear : ∀ h : V, h ≠ 0 → ‖h‖ < δ →
      ‖transitionResidual hjk hlm a v.val h‖/‖h‖ < C⁻¹ ∧
      v.val+h ∈ sourceOverlap hjk ha l m b := by
    intro h hn hh
    exact hsub ⟨by simpa [Metric.mem_ball, dist_zero_right] using hh, hn⟩
  refine ⟨δ,hδ,?_,?_⟩
  · intro h hh
    by_cases hn : h=0
    · subst h
      rwa [add_zero]
    · exact (hnear h hn hh).2
  · intro h hn hh t ht
    have hR := (div_lt_iff₀ (norm_pos_iff.mpr hn)).mp (hnear h hn hh).1
    have hL := actualTransition_linear_lower hjk hlm ha hb v hv h
    have hbound : ‖h‖/C ≤ ‖transitionLinear hjk hlm a v.val h‖ :=
      (div_le_iff₀ hC).mpr (by simpa [C,mul_comm] using hL)
    have hsmall : ‖transitionResidual hjk hlm a v.val h‖ < ‖transitionLinear hjk hlm a v.val h‖ := by
      apply lt_of_lt_of_le _ hbound
      simpa only [div_eq_mul_inv,mul_comm] using hR
    exact linear_interpolation_ne_zero _ _ ht hsmall

#print axioms sourceOverlap_isOpen
#print axioms sourceOverlap_domain
#print axioms interpolation_zero_time
#print axioms interpolation_one_time
#print axioms interpolation_center
#print axioms interpolation_continuousAt
#print axioms actualOverlap_pair_radius
end
end WST.Hodge.FermatTransitionPair
