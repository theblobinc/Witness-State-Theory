import HodgeFermatNormalSliceHomology

/-! Genuine local overlap for the whole product normal box, not
only its linear coefficient or centered slice. The actual source
box contracts tangentially onto its normal slice. The nonlinear
ordered target normal projection therefore induces the same relative
homology map as source normal projection followed by canonical ball
inclusion. No global Thom-class gluing is asserted. -/
namespace WST.Hodge.FermatNormalBoxOverlap
open CategoryTheory Limits AlgebraicTopology Set Metric
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.FermatNormalHomology WST.Hodge.FermatNormalRadius
open WST.Hodge.FermatNormalSliceHomology WST.Hodge.FermatNormalLocalRankOne
open WST.Hodge.FermatNormalRelativeData WST.Hodge.FermatNormalRelativeIso
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalDeformation
open WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRatioRemainder WST.Hodge.FermatChartTransition
open WST.Hodge.FermatTransitionPair WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatNormalTransition WST.Hodge.FermatHyperplaneSquare
noncomputable section

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
variable (v : FourParam hjk a)
abbrev tangentCenter := (split (sepIndex hjk h0 h1) v.val).1

variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
variable (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero)

include hv hsurf in
theorem overlapBox_radius : ∃ r : ℝ, 0 < r ∧ ∀ w : BoxSpace,
    w ∈ Metric.ball (tangentCenter hjk h0 h1 v) r ×ˢ Metric.ball (0 : Normal) r →
      join (sepIndex hjk h0 h1) w ∈ sourceOverlap hjk ha l m b := by
  let U := (join (sepIndex hjk h0 h1)) ⁻¹' sourceOverlap hjk ha l m b
  have hU : IsOpen U := (sourceOverlap_isOpen hjk ha l m b).preimage
    (join_continuous (sepIndex hjk h0 h1))
  have hbase : (tangentCenter hjk h0 h1 v, (0 : Normal)) ∈ U := by
    change normalSlice hjk h0 h1 v 0 ∈ sourceOverlap hjk ha l m b
    rw [normalSlice_center hjk ha h0 h1 v hsurf]
    exact ⟨v,hv,rfl⟩
  obtain ⟨r,hr,hs⟩ := Metric.isOpen_iff.mp hU _ hbase
  refine ⟨r,hr,?_⟩
  intro w hw
  apply hs
  rw [Metric.mem_ball,Prod.dist_eq,max_lt_iff]
  exact ⟨hw.1,hw.2⟩

variable (r : ℝ) (hr : 0 < r)
variable (hop : ∀ w : BoxSpace,
    w ∈ Metric.ball (tangentCenter hjk h0 h1 v) r ×ˢ Metric.ball (0 : Normal) r →
      join (sepIndex hjk h0 h1) w ∈ sourceOverlap hjk ha l m b)

include ha hop in
theorem boxSubset :
    Metric.ball (tangentCenter hjk h0 h1 v) r ×ˢ Metric.ball (0 : Normal) r ⊆
      splitOpen hjk a (sepIndex hjk h0 h1) :=
  fun _ hw => (sourceOverlap_domain hjk ha (hop _ hw)).1

abbrev srcBox := BoxT hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
abbrev srcMarked := markedBox hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r

def srcParam (p : srcBox hjk ha h0 h1 v r) : FourParam hjk a :=
  fermatOpenFourHomeomorph hjk ha p.val

include hop in
theorem srcParam_overlap (p : srcBox hjk ha h0 h1 v r) :
    (srcParam hjk ha h0 h1 v r p).val ∈ sourceOverlap hjk ha l m b := by
  have hmem := hop (split (sepIndex hjk h0 h1) (srcParam hjk ha h0 h1 v r p).val) p.property
  rw [join_split] at hmem
  exact hmem

include hop in
theorem boxPoint_target (p : srcBox hjk ha h0 h1 v r) :
    p.val.val ∈ fermatLocalOpen l m b := by
  obtain ⟨z,hz,he⟩ := srcParam_overlap hjk ha h0 h1 v r hop p
  have hEq : z = srcParam hjk ha h0 h1 v r p := Subtype.ext he
  rw [hEq] at hz
  change ((fermatOpenFourHomeomorph hjk ha).symm
    ((fermatOpenFourHomeomorph hjk ha) p.val)).val ∈ fermatLocalOpen l m b at hz
  rw [Homeomorph.symm_apply_apply] at hz
  exact hz

variable (hlm : l ≠ m) (hb : b ≠ 0)
variable (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
variable (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)

include hop in
def boxTargetPoint (p : srcBox hjk ha h0 h1 v r) : FermatLocal l m b :=
  ⟨p.val.val,boxPoint_target hjk ha h0 h1 v r hop p⟩

def boxTargetNormal (p : srcBox hjk ha h0 h1 v r) : Normal :=
  orderedNormal hlm h0' h1' (fermatOpenFourHomeomorph hlm hb
    (boxTargetPoint hjk ha h0 h1 v r hop p)).val

theorem boxTargetNormal_continuous :
    Continuous (boxTargetNormal hjk ha h0 h1 v r hop hlm hb h0' h1') := by
  have hp : Continuous (boxTargetPoint hjk ha h0 h1 v r hop) :=
    (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
  have hcoord : Continuous (fun p : srcBox hjk ha h0 h1 v r =>
      (fermatOpenFourHomeomorph hlm hb (boxTargetPoint hjk ha h0 h1 v r hop p)).val) :=
    continuous_subtype_val.comp ((fermatOpenFourHomeomorph hlm hb).continuous.comp hp)
  exact ((continuous_apply _).comp hcoord).prodMk ((continuous_apply _).comp hcoord)

def boxTargetPair :
    PairMap (srcBox hjk ha h0 h1 v r) (srcMarked hjk ha h0 h1 v r) normalTop puncture :=
  ⟨TopCat.ofHom ⟨boxTargetNormal hjk ha h0 h1 v r hop hlm hb h0' h1',
    boxTargetNormal_continuous hjk ha h0 h1 v r hop hlm hb h0' h1'⟩,by
    intro p hp hz
    change orderedNormal hlm h0' h1' (fermatOpenFourHomeomorph hlm hb
      (boxTargetPoint hjk ha h0 h1 v r hop p)).val = 0 at hz
    exact hp ((chart_commonZero_iff hlm hb
      (boxTargetPoint hjk ha h0 h1 v r hop p) h0' h1').mpr
      ⟨congrArg Prod.fst hz,congrArg Prod.snd hz⟩)⟩

include hr hop in
theorem overlapBox_slice (z : Normal) (hz : ‖z‖ < r) :
    normalSlice hjk h0 h1 v z ∈ sourceOverlap hjk ha l m b :=
  hop (tangentCenter hjk h0 h1 v,z)
    ⟨Metric.mem_ball_self hr,by simpa only [Metric.mem_ball,dist_zero_right] using hz⟩

include hr in
theorem include_srcParam (z : NormalT r) :
    srcParam hjk ha h0 h1 v r
      (actualInclude hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
        (boxSubset hjk ha h0 h1 v r hop) hr z) =
      sliceParam hjk ha h0 h1 v r (overlapBox_slice hjk ha h0 h1 v r hr hop) z := by
  apply Subtype.ext
  let c := tangentCenter hjk h0 h1 v
  let hs := boxSubset hjk ha h0 h1 v r hop
  have he := congrArg Subtype.val
    ((boxHomeomorph hjk ha h0 h1 c r hs).apply_symm_apply (includeNormal c r hr z))
  change split (sepIndex hjk h0 h1) (srcParam hjk ha h0 h1 v r
      (actualInclude hjk ha h0 h1 c r hs hr z)).val = (c,z.val) at he
  have hh := congrArg (join (sepIndex hjk h0 h1)) he
  rw [join_split] at hh
  exact hh

include hr in
theorem include_targetPair :
    PairMap.comp (includePair hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
      (boxSubset hjk ha h0 h1 v r hop) hr) (boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1') =
    endpointPair (normalSliceH hjk ha h0 h1 v r (overlapBox_slice hjk ha h0 h1 v r hr hop))
      (normalSliceH_support hjk ha h0 h1 v r (overlapBox_slice hjk ha h0 h1 v r hr hop)) time1 := by
  apply PairMap.ext_hom
  ext z : 1
  let p := actualInclude hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
    (boxSubset hjk ha h0 h1 v r hop) hr z
  let w := sliceParam hjk ha h0 h1 v r (overlapBox_slice hjk ha h0 h1 v r hr hop) z
  have he : srcParam hjk ha h0 h1 v r p = w :=
    include_srcParam hjk ha h0 h1 v r hr hop z
  have hp : (fermatOpenFourHomeomorph hjk ha).symm w = p.val := by
    rw [← he]
    exact (fermatOpenFourHomeomorph hjk ha).symm_apply_apply p.val
  have htgt : boxTargetPoint hjk ha h0 h1 v r hop p =
      overlapPoint hjk ha w (sliceParam_target hjk ha h0 h1 v r
        (overlapBox_slice hjk ha h0 h1 v r hr hop) z) := by
    apply Subtype.ext
    exact (congrArg Subtype.val hp).symm
  change orderedNormal hlm h0' h1' (fermatOpenFourHomeomorph hlm hb
    (boxTargetPoint hjk ha h0 h1 v r hop p)).val = _
  rw [htgt]
  exact (normalSliceH_finish hjk ha h0 h1 v r (overlapBox_slice hjk ha h0 h1 v r hr hop)
    hlm hb h0' h1' z).symm

include hr hv hsurf in
theorem actualBox_target_normal_homology (n : ℕ) :
    relativeHomologyMap (boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1') n =
    relativeHomologyMap (projectPair hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
      (boxSubset hjk ha h0 h1 v r hop)) n ≫ relativeHomologyMap (ballInclusion r) n := by
  let c := tangentCenter hjk h0 h1 v
  let hs := boxSubset hjk ha h0 h1 v r hop
  let F := projectPair hjk ha h0 h1 c r hs
  let G := includePair hjk ha h0 h1 c r hs hr
  let T := boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1'
  have hret := actualEndpointHomology_eq (normalPairH hjk ha h0 h1 c r hs)
    (normalPairH_support hjk ha h0 h1 c r hs) n
  rw [normalPairH_bottom, normalPairH_top hjk ha h0 h1 c r hs hr,
    relativeHomologyMap_comp,relativeHomologyMap_id] at hret
  have hcomp : relativeHomologyMap G n ≫ relativeHomologyMap T n =
      relativeHomologyMap (ballInclusion r) n := by
    rw [← relativeHomologyMap_comp, include_targetPair hjk ha h0 h1 v r hr hop hlm hb h0' h1']
    exact actualNormalSlice_homology hjk ha h0 h1 v hv hsurf r
      (overlapBox_slice hjk ha h0 h1 v r hr hop) n
  change relativeHomologyMap T n = relativeHomologyMap F n ≫ relativeHomologyMap (ballInclusion r) n
  calc
    _ = (𝟙 _) ≫ relativeHomologyMap T n := (Category.id_comp _).symm
    _ = (relativeHomologyMap F n ≫ relativeHomologyMap G n) ≫ relativeHomologyMap T n :=
      congrArg (fun m => m ≫ relativeHomologyMap T n) hret.symm
    _ = _ := by rw [Category.assoc,hcomp]

include hr hv hsurf in
theorem actualBox_target_normal_class (f : ℝ) (hf : 0 < f)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1') 4
      (boxOrientedClass hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
        (boxSubset hjk ha h0 h1 v r hop) hr ε hp hε) = fullNormalClass f hf ε hp hε := by
  rw [actualBox_target_normal_homology hjk ha h0 h1 v hv hsurf r hr hop hlm hb h0' h1' 4]
  change relativeHomologyMap (ballInclusion r) 4
    ((normalRelativeHomologyIso hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
      (boxSubset hjk ha h0 h1 v r hop) hr 4).hom
        (boxOrientedClass hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
          (boxSubset hjk ha h0 h1 v r hop) hr ε hp hε)) = _
  rw [boxOrientedClass_normal,← normalBallExcisionIso_hom r hr 4]
  exact fullNormalClass_radius r f hr hf ε hp hε

#print axioms actualBox_target_normal_class

#print axioms overlapBox_radius
#print axioms boxPoint_target
#print axioms boxTargetPair
#print axioms include_srcParam
#print axioms include_targetPair
#print axioms actualBox_target_normal_homology
end
end WST.Hodge.FermatNormalBoxOverlap
