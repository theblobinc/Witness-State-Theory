import HodgeFermatCenteredChartNaturality
import HodgeFermatCoefficientHomology

/-! The genuine centered coordinate isomorphisms of two overlapping
Fermat charts are compared by the actual full linear coefficient map.
All maps are induced by the same small source-ball points in the
actual Fermat quotient, not by an arbitrary coordinate identification.
The coefficient's identity homology theorem is a separate input. -/
namespace WST.Hodge.FermatChartOverlapHomology
open CategoryTheory Limits AlgebraicTopology Convexity
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatChartLocalHomology WST.Hodge.FermatPointChartHomology
open WST.Hodge.FermatCenteredChartNaturality WST.Hodge.FermatCoefficientHomology
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRatioRemainder WST.Hodge.FermatChartTransition
open WST.Hodge.FermatTransitionPair
open Set
noncomputable section

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0) (v : FourParam hjk a)
variable (r : ℝ)
variable (hop : ∀ h : W, ‖h‖ < r → v.val+h ∈ sourceOverlap hjk ha l m b)

def ballParam (h : ballTop r) : FourParam hjk a :=
  ⟨v.val+h.val,(sourceOverlap_domain hjk ha (hop h.val h.property)).1⟩

theorem ballParam_continuous : Continuous (ballParam hjk ha v r hop) :=
  (continuous_const.add continuous_subtype_val).subtype_mk _

theorem ballParam_target (h : ballTop r) :
    ((fermatOpenFourHomeomorph hjk ha).symm (ballParam hjk ha v r hop h)).val ∈
      fermatLocalOpen l m b := by
  obtain ⟨z,hz,he⟩ := hop h.val h.property
  have hEq : z = ballParam hjk ha v r hop h := Subtype.ext he
  rw [← hEq]
  exact hz

def sourceBallMap (h : ballTop r) : FermatLocal j k a :=
  (fermatOpenFourHomeomorph hjk ha).symm (ballParam hjk ha v r hop h)

theorem sourceBallMap_continuous : Continuous (sourceBallMap hjk ha v r hop) :=
  (fermatOpenFourHomeomorph hjk ha).symm.continuous.comp
    (ballParam_continuous hjk ha v r hop)

def targetBallMap (h : ballTop r) : FermatLocal l m b :=
  ⟨(sourceBallMap hjk ha v r hop h).val,ballParam_target hjk ha v r hop h⟩

theorem sourceBallMap_ne (h : ballTop r) (hn : h ∈ ballPuncture r) :
    (sourceBallMap hjk ha v r hop h).val ≠ ((fermatOpenFourHomeomorph hjk ha).symm v).val := by
  intro he
  have he' : sourceBallMap hjk ha v r hop h = (fermatOpenFourHomeomorph hjk ha).symm v :=
    Subtype.ext he
  have he'' := congrArg (fermatOpenFourHomeomorph hjk ha) he'
  change (fermatOpenFourHomeomorph hjk ha) ((fermatOpenFourHomeomorph hjk ha).symm
    (ballParam hjk ha v r hop h)) = _ at he''
  rw [Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at he''
  have hh : v.val+h.val = v.val := congrArg Subtype.val he''
  exact hn (add_left_cancel (show v.val+h.val = v.val+0 by simpa using hh))

def sourceBallPair :
    PairMap (ballTop r) (ballPuncture r) chartTop
      (chartPuncture ((fermatOpenFourHomeomorph hjk ha).symm v)) :=
  ⟨TopCat.ofHom ⟨sourceBallMap hjk ha v r hop,sourceBallMap_continuous hjk ha v r hop⟩,
    sourceBallMap_ne hjk ha v r hop⟩

variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)

def targetBallPair :
    PairMap (ballTop r) (ballPuncture r) chartTop
      (chartPuncture (overlapPoint hjk ha v hv)) :=
  ⟨TopCat.ofHom ⟨targetBallMap hjk ha v r hop,
    (continuous_subtype_val.comp (sourceBallMap_continuous hjk ha v r hop)).subtype_mk _⟩,
    sourceBallMap_ne hjk ha v r hop⟩

theorem ballGlobalPair_eq :
    PairMap.comp (sourceBallPair hjk ha v r hop)
      (chartInclusion ((fermatOpenFourHomeomorph hjk ha).symm v)) =
    PairMap.comp (targetBallPair hjk ha v r hop hv)
      (chartInclusion (overlapPoint hjk ha v hv)) := by
  apply PairMap.ext_hom
  ext x : 1
  rfl

theorem sourceBall_coordinate :
    PairMap.comp (sourceBallPair hjk ha v r hop)
      (chartCoordinatePair hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v)) =
      chartBallIncl r := by
  apply PairMap.ext_hom
  ext h : 1
  change (fermatOpenFourHomeomorph hjk ha ((fermatOpenFourHomeomorph hjk ha).symm
    (ballParam hjk ha v r hop h))).val -
      (fermatOpenFourHomeomorph hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v)).val = h.val
  rw [Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
  change v.val+h.val-v.val = h.val
  abel

variable (hlm : l ≠ m) (hb : b ≠ 0)

theorem targetBall_coordinate (h : ballTop r) :
    (PairMap.comp (targetBallPair hjk ha v r hop hv)
      (chartCoordinatePair hlm hb (overlapPoint hjk ha v hv))).hom h =
      ratioVector hjk hlm a (v.val+h.val) - ratioVector hjk hlm a v.val := by
  change (fermatOpenFourHomeomorph hlm hb
    (overlapPoint hjk ha (ballParam hjk ha v r hop h)
      (ballParam_target hjk ha v r hop h))).val -
        (fermatOpenFourHomeomorph hlm hb (overlapPoint hjk ha v hv)).val = _
  rw [actualOverlap_ratio hjk hlm ha hb, actualOverlap_ratio hjk hlm ha hb]
  rfl

theorem actualChart_overlap_comparison (n : ℕ) :
    (centeredChartIso hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v) n).inv ≫
      (centeredChartIso hlm hb (overlapPoint hjk ha v hv) n).hom =
      relativeHomologyMap (fullCoefficientPair hjk hlm ha hb v hv) n := by
  obtain ⟨r,hr,hop,hp⟩ := actualOverlap_pair_radius hjk hlm ha hb v hv
  let H := chartHomotopy hjk hlm ha v r hop
  let hs := chartHomotopy_support hjk hlm ha v r hop hp
  let f := endpointPair H hs time0
  let g := endpointPair H hs time1
  let J := sourceBallPair hjk ha v r hop
  let K := targetBallPair hjk ha v r hop hv
  let A := chartInclusion ((fermatOpenFourHomeomorph hjk ha).symm v)
  let B : PairMap chartTop (chartPuncture (overlapPoint hjk ha v hv))
      fermatTop (pointComplement fermatTop ((fermatOpenFourHomeomorph hjk ha).symm v).val) :=
    chartInclusion (overlapPoint hjk ha v hv)
  let C := centeredChartIso hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v) n
  let D : relativeHomology fermatTop
      (pointComplement fermatTop ((fermatOpenFourHomeomorph hjk ha).symm v).val) n ≅
      relativeHomology ambientTop ambientPuncture n :=
    centeredChartIso hlm hb (overlapPoint hjk ha v hv) n
  let I := chartBallIso r hr n
  let L := fullCoefficientPair hjk hlm ha hb v hv
  have hI : relativeHomologyMap (PairMap.comp J A) n ≫ C.hom = I.hom := by
    rw [relativeHomologyMap_comp,Category.assoc]
    change relativeHomologyMap J n ≫
      (relativeHomologyMap A n ≫ C.hom) = I.hom
    rw [centeredChartIso_natural]
    exact (relativeHomologyMap_comp J _ n).symm.trans
      ((congrArg (fun f => relativeHomologyMap f n)
        (sourceBall_coordinate hjk ha v r hop)).trans (chartBallIso_hom r hr n).symm)
  have htarget : PairMap.comp K (chartCoordinatePair hlm hb (overlapPoint hjk ha v hv)) = g := by
    apply PairMap.ext_hom
    ext h : 1
    exact (targetBall_coordinate hjk ha v r hop hv hlm hb h).trans
      (chartHomotopy_endpoints hjk hlm ha v r hop hp h).2.symm
  have hG : relativeHomologyMap (PairMap.comp J A) n ≫ D.hom = relativeHomologyMap g n := by
    have hpair : PairMap.comp J A = PairMap.comp K B :=
      ballGlobalPair_eq hjk ha v r hop hv
    rw [hpair,relativeHomologyMap_comp,Category.assoc]
    change relativeHomologyMap K n ≫
      (relativeHomologyMap B n ≫ D.hom) = relativeHomologyMap g n
    have hnat : relativeHomologyMap B n ≫ D.hom =
        relativeHomologyMap (chartCoordinatePair hlm hb (overlapPoint hjk ha v hv)) n :=
      centeredChartIso_natural hlm hb (overlapPoint hjk ha v hv) n
    rw [hnat]
    exact (relativeHomologyMap_comp K _ n).symm.trans
      (congrArg (fun f => relativeHomologyMap f n) htarget)
  have hF : f = PairMap.comp (chartBallIncl r) L := by
    apply PairMap.ext_hom
    ext h : 1
    exact (chartHomotopy_endpoints hjk hlm ha v r hop hp h).1
  have hlin : relativeHomologyMap g n = I.hom ≫ relativeHomologyMap L n := by
    calc
      relativeHomologyMap g n = relativeHomologyMap f n := actualEndpointHomology_eq H hs n
      _ = relativeHomologyMap (PairMap.comp (chartBallIncl r) L) n :=
        congrArg (fun f => relativeHomologyMap f n) hF
      _ = relativeHomologyMap (chartBallIncl r) n ≫ relativeHomologyMap L n :=
        relativeHomologyMap_comp _ _ n
      _ = I.hom ≫ relativeHomologyMap L n := by rw [chartBallIso_hom]
  apply (cancel_epi I.hom).mp
  calc
    I.hom ≫ (C.inv ≫ D.hom) =
        relativeHomologyMap (PairMap.comp J A) n ≫ (C.hom ≫ C.inv ≫ D.hom) := by
      rw [← hI,Category.assoc]
    _ = relativeHomologyMap (PairMap.comp J A) n ≫ D.hom := by rw [Iso.hom_inv_id_assoc]
    _ = relativeHomologyMap g n := hG
    _ = I.hom ≫ relativeHomologyMap L n := hlin

theorem actualChart_overlap_identity (n : ℕ) :
    (centeredChartIso hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v) n).inv ≫
      (centeredChartIso hlm hb (overlapPoint hjk ha v hv) n).hom = 𝟙 _ :=
  (actualChart_overlap_comparison hjk ha v hv hlm hb n).trans
    (fullCoefficient_homology_id hjk hlm ha hb v hv n)

/-- The global point-to-centered-ambient homology isomorphism agrees
on actual chart overlaps. This is pointwise chart independence in each
degree; no moving-center local constancy or global fundamental class. -/
theorem actualChart_centered_hom_eq (n : ℕ) :
    (centeredChartIso hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v) n).hom =
      (centeredChartIso hlm hb (overlapPoint hjk ha v hv) n).hom := by
  let C := centeredChartIso hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v) n
  let D : relativeHomology fermatTop
      (pointComplement fermatTop ((fermatOpenFourHomeomorph hjk ha).symm v).val) n ≅
      relativeHomology ambientTop ambientPuncture n :=
    centeredChartIso hlm hb (overlapPoint hjk ha v hv) n
  have h : C.inv ≫ D.hom = 𝟙 _ := actualChart_overlap_identity hjk ha v hv hlm hb n
  change C.hom = D.hom
  calc
    C.hom = C.hom ≫ 𝟙 _ := (Category.comp_id _).symm
    _ = C.hom ≫ (C.inv ≫ D.hom) := congrArg (fun f => C.hom ≫ f) h.symm
    _ = D.hom := Iso.hom_inv_id_assoc C _

#print axioms actualChart_overlap_identity
#print axioms actualChart_centered_hom_eq

#print axioms ballParam_target
#print axioms sourceBallMap_ne
#print axioms ballGlobalPair_eq
#print axioms sourceBall_coordinate
#print axioms targetBall_coordinate
#print axioms actualChart_overlap_comparison
end
end WST.Hodge.FermatChartOverlapHomology
