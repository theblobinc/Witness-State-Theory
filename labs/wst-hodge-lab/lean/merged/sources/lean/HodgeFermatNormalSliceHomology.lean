import HodgeFermatNormalOverlapClass

/-! Nonlinear actual ordered normal-coordinate transition on a sufficiently
small normal slice at a fixed tangent center in the common-zero surface.
Shrink its normal argument radially to zero inside the actual chart
overlap while retaining the output normal vector. This gives a genuine
puncture-preserving homotopy to the frozen overlap scalar. -/
namespace WST.Hodge.FermatNormalSliceHomology
open CategoryTheory Convexity AlgebraicTopology Set Metric
open WST.Hodge.AffineSimplex WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.FermatNormalHomology WST.Hodge.FermatNormalOverlapClass
open WST.Hodge.FermatNormalRadius WST.Hodge.FermatNormalRelativeData
open WST.Hodge.FermatNormalLocalRankOne WST.Hodge.FermatNormalBox
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRatioRemainder WST.Hodge.FermatChartTransition
open WST.Hodge.FermatTransitionPair WST.Hodge.FermatNormalTransition WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatHyperplaneSquare
noncomputable section

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
variable (v : FourParam hjk a)

abbrev sepIndex := freePosition_ne hjk 0 1 h0 h1 (by decide)

def normalSlice (z : Normal) : WST.Hodge.FermatRatioRemainder.V :=
  join (sepIndex hjk h0 h1) ((split (sepIndex hjk h0 h1) v.val).1,z)

theorem normalSlice_continuous : Continuous (normalSlice hjk h0 h1 v) :=
  (join_continuous (sepIndex hjk h0 h1)).comp (continuous_const.prodMk continuous_id)

theorem normalSlice_normal (z : Normal) :
    orderedNormal hjk h0 h1 (normalSlice hjk h0 h1 v z) = z := by
  exact congrArg Prod.snd (split_join (sepIndex hjk h0 h1)
    ((split (sepIndex hjk h0 h1) v.val).1,z))

theorem normalSlice_center (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero) :
    normalSlice hjk h0 h1 v 0 = v.val := by
  have h := (chart_commonZero_iff hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v) h0 h1).mp hsurf
  rw [Homeomorph.apply_symm_apply] at h
  have hz : (split (sepIndex hjk h0 h1) v.val).2 = 0 := Prod.ext h.1 h.2
  unfold normalSlice
  rw [← hz]
  exact join_split (sepIndex hjk h0 h1) v.val

variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
variable (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero)

include hv hsurf in
theorem normalSlice_radius : ∃ r : ℝ, 0 < r ∧
    ∀ z : Normal, ‖z‖ < r → normalSlice hjk h0 h1 v z ∈ sourceOverlap hjk ha l m b := by
  let U := (normalSlice hjk h0 h1 v) ⁻¹' sourceOverlap hjk ha l m b
  have hU : IsOpen U := (sourceOverlap_isOpen hjk ha l m b).preimage
    (normalSlice_continuous hjk h0 h1 v)
  have hmem : (0 : Normal) ∈ U := by
    change normalSlice hjk h0 h1 v 0 ∈ sourceOverlap hjk ha l m b
    rw [normalSlice_center hjk ha h0 h1 v hsurf]
    exact ⟨v,hv,rfl⟩
  obtain ⟨r,hr,hs⟩ := Metric.isOpen_iff.mp hU 0 hmem
  exact ⟨r,hr,fun z hz => hs (by simpa [Metric.mem_ball,dist_zero_right] using hz)⟩

variable (r : ℝ)
variable (hop : ∀ z : Normal, ‖z‖ < r → normalSlice hjk h0 h1 v z ∈ sourceOverlap hjk ha l m b)

theorem normalBall_norm (z : NormalT r) : ‖z.val‖ < r := by
  have hh : dist z.val (0 : Normal) < r := z.property
  simpa only [dist_zero_right] using hh

def sliceParam (z : NormalT r) : FourParam hjk a :=
  ⟨normalSlice hjk h0 h1 v z.val,(sourceOverlap_domain hjk ha
    (hop z.val (normalBall_norm r z))).1⟩

theorem sliceParam_target (z : NormalT r) :
    ((fermatOpenFourHomeomorph hjk ha).symm (sliceParam hjk ha h0 h1 v r hop z)).val ∈
      fermatLocalOpen l m b := by
  obtain ⟨w,hw,he⟩ := hop z.val (normalBall_norm r z)
  rw [← (Subtype.ext he : w = sliceParam hjk ha h0 h1 v r hop z)]
  exact hw

def scaledNormal (t : Δ 1) (z : NormalT r) : Normal :=
  (t.weights 1 : ℂ) • z.val

theorem scaledNormal_bound (t : Δ 1) (z : NormalT r) :
    ‖scaledNormal r t z‖ < r := by
  unfold scaledNormal
  rw [norm_smul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (t.weights_nonneg 1)]
  apply lt_of_le_of_lt (mul_le_of_le_one_left (norm_nonneg _) (t.weights_apply_le_one 1))
  exact normalBall_norm r z

include ha hop in
def normalSliceH : C(Δ 1 × NormalT r,normalTop) := by
  refine ⟨fun p => (graphCoord hjk a (normalSlice hjk h0 h1 v (scaledNormal r p.1 p.2)) l)⁻¹ • p.2.val,?_⟩
  rw [continuous_iff_continuousAt]
  intro p
  have ht : Continuous (fun q : Δ 1 × NormalT r => (q.1.weights 1 : ℂ)) :=
    Complex.continuous_ofReal.comp ((show Continuous (fun t : Δ 1 => t.weights 1) by fun_prop).comp continuous_fst)
  have hnorm : Continuous (fun q : Δ 1 × NormalT r => q.2.val) :=
    continuous_subtype_val.comp continuous_snd
  have hw : Continuous (fun q : Δ 1 × NormalT r =>
      normalSlice hjk h0 h1 v (scaledNormal r q.1 q.2)) :=
    (normalSlice_continuous hjk h0 h1 v).comp (ht.smul hnorm)
  have hdom := sourceOverlap_domain hjk ha (hop _ (scaledNormal_bound r p.1 p.2))
  have hg : ContinuousAt (fun q : Δ 1 × NormalT r =>
      graphCoord hjk a (normalSlice hjk h0 h1 v (scaledNormal r q.1 q.2)) l) p :=
    ContinuousAt.comp (f := fun q : Δ 1 × NormalT r =>
      normalSlice hjk h0 h1 v (scaledNormal r q.1 q.2)) (g := fun w => graphCoord hjk a w l)
      (graphCoord_continuousAt hjk hdom.1 l) hw.continuousAt
  exact (hg.inv₀ hdom.2).smul hnorm.continuousAt

theorem normalSliceH_support (t : Δ 1) (z : NormalT r) (hz : z ∈ markedNormal r) :
    normalSliceH hjk ha h0 h1 v r hop (t,z) ∈ puncture := by
  have hdom := sourceOverlap_domain hjk ha (hop _ (scaledNormal_bound r t z))
  exact smul_ne_zero (inv_ne_zero hdom.2) hz

include hsurf in
theorem normalSliceH_start :
    endpointPair (normalSliceH hjk ha h0 h1 v r hop)
      (normalSliceH_support hjk ha h0 h1 v r hop) time0 =
      PairMap.comp (ballInclusion r) (overlapNormalPair hjk ha v hv) := by
  apply PairMap.ext_hom
  ext z : 1
  change (graphCoord hjk a (normalSlice hjk h0 h1 v (scaledNormal r time0 z)) l)⁻¹ • z.val =
    (graphCoord hjk a v.val l)⁻¹ • z.val
  unfold scaledNormal
  rw [show time0.weights 1 = 0 by simp [time0,StdSimplex.single],Complex.ofReal_zero,
    zero_smul,normalSlice_center hjk ha h0 h1 v hsurf]

variable (hlm : l ≠ m) (hb : b ≠ 0)
variable (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
variable (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)

theorem normalSliceH_finish (z : NormalT r) :
    (endpointPair (normalSliceH hjk ha h0 h1 v r hop)
      (normalSliceH_support hjk ha h0 h1 v r hop) time1).hom z =
      orderedNormal hlm h0' h1' (targetParam hjk hlm ha hb (sliceParam hjk ha h0 h1 v r hop z)
        (sliceParam_target hjk ha h0 h1 v r hop z)).val := by
  change (graphCoord hjk a (normalSlice hjk h0 h1 v (scaledNormal r time1 z)) l)⁻¹ • z.val = _
  unfold scaledNormal
  rw [show time1.weights 1 = 1 by simp [time1,StdSimplex.single],Complex.ofReal_one,one_smul,
    actualOrderedNormal_coordinate hjk hlm ha hb]
  change _ = (graphCoord hjk a (normalSlice hjk h0 h1 v z.val) l)⁻¹ •
    orderedNormal hjk h0 h1 (normalSlice hjk h0 h1 v z.val)
  rw [normalSlice_normal]

include hv hsurf in
theorem actualNormalSlice_homology (n : ℕ) :
    relativeHomologyMap (endpointPair (normalSliceH hjk ha h0 h1 v r hop)
      (normalSliceH_support hjk ha h0 h1 v r hop) time1) n =
      relativeHomologyMap (ballInclusion r) n := by
  have he := actualEndpointHomology_eq (normalSliceH hjk ha h0 h1 v r hop)
    (normalSliceH_support hjk ha h0 h1 v r hop) n
  rw [normalSliceH_start hjk ha h0 h1 v hv hsurf r hop,relativeHomologyMap_comp] at he
  have hi : relativeHomologyMap (overlapNormalPair hjk ha v hv) n = 𝟙 _ :=
    overlapScalar_homology_id hjk ha v hv n
  rw [hi,Category.comp_id] at he
  exact he

include hv hsurf in
theorem actualNormalSlice_orderedClass (hr : 0 < r) (f : ℝ) (hf : 0 < f)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (endpointPair (normalSliceH hjk ha h0 h1 v r hop)
      (normalSliceH_support hjk ha h0 h1 v r hop) time1) 4
      (normalOrientedClass r hr ε hp hε) = fullNormalClass f hf ε hp hε := by
  rw [actualNormalSlice_homology hjk ha h0 h1 v hv hsurf r hop 4,
    ← normalBallExcisionIso_hom r hr 4]
  exact fullNormalClass_radius r f hr hf ε hp hε

#print axioms actualNormalSlice_orderedClass

#print axioms normalSlice_normal
#print axioms normalSlice_radius
#print axioms sliceParam_target
#print axioms normalSliceH_support
#print axioms normalSliceH_start
#print axioms normalSliceH_finish
#print axioms actualNormalSlice_homology
end
end WST.Hodge.FermatNormalSliceHomology
