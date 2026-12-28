import HodgeFermatNormalBoxOverlap
import HodgeSmallRelativeIntegralCochains

/-! Actual dual integral cochain compatibility of normal overlaps.
We reverse the genuine chain homotopies with the already-qualified
dualHomotopy construction. This proves equality of actual cohomology
pullbacks, rather than inferring cohomological equality merely from
homology or an unproved universal coefficient comparison. -/
namespace WST.Hodge.FermatNormalBoxCohomology
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.SmallRelativeIntegralCochains
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.FermatNormalHomology WST.Hodge.FermatNormalOverlapClass
open WST.Hodge.FermatNormalRadius WST.Hodge.FermatNormalSliceHomology
open WST.Hodge.FermatNormalBoxOverlap
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalRelativeData
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRatioRemainder WST.Hodge.FermatChartTransition
open WST.Hodge.FermatTransitionPair WST.Hodge.FermatNormalTransition
open WST.Hodge.FermatHyperplaneSquare
open Set Metric
noncomputable section

abbrev PairCohomology (X : TopCat.{0}) (A : Set X) (n : ℕ) :=
  (dualComplex (relativeComplex X A)).homology n

def pairCohomologyMap {X Y : TopCat.{0}} {A : Set X} {B : Set Y}
    (f : PairMap X A Y B) (n : ℕ) :
    PairCohomology Y B n ⟶ PairCohomology X A n :=
  HomologicalComplex.homologyMap (dualMap (relativeChainMap f)) n

theorem pairCohomologyMap_id (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    pairCohomologyMap (PairMap.id X A) n = 𝟙 _ := by
  unfold pairCohomologyMap
  rw [relativeChainMap_id,dualMap_id,HomologicalComplex.homologyMap_id]

theorem pairCohomologyMap_comp {X Y Z : TopCat.{0}} {A : Set X} {B : Set Y} {C : Set Z}
    (f : PairMap X A Y B) (g : PairMap Y B Z C) (n : ℕ) :
    pairCohomologyMap (PairMap.comp f g) n =
      pairCohomologyMap g n ≫ pairCohomologyMap f n := by
  unfold pairCohomologyMap
  rw [relativeChainMap_comp,dualMap_comp,HomologicalComplex.homologyMap_comp]

theorem pairCohomologyMap_homotopy {X Y : TopCat.{0}} {A : Set X} {B : Set Y}
    {f g : PairMap X A Y B} (h : Homotopy (relativeChainMap f) (relativeChainMap g)) (n : ℕ) :
    pairCohomologyMap f n = pairCohomologyMap g n :=
  (dualHomotopy h).homologyMap_eq n

theorem scalarPair_cohomology_id (c : ℂ) (hc : c ≠ 0) (n : ℕ) :
    pairCohomologyMap (scalarPair c hc) n = 𝟙 _ := by
  have h := actualRelativeHomotopy (normalHomotopy c) (normalHomotopy_support c)
  rw [scalarPair_start,scalarPair_finish c hc] at h
  rw [pairCohomologyMap_homotopy h n,pairCohomologyMap_id]

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
variable (v : FourParam hjk a)
variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
variable (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero)
variable (r : ℝ) (hr : 0 < r)
variable (hopSlice : ∀ z : Normal, ‖z‖ < r → normalSlice hjk h0 h1 v z ∈ sourceOverlap hjk ha l m b)

include hv hsurf in
theorem actualNormalSlice_cohomology (n : ℕ) :
    pairCohomologyMap (endpointPair (normalSliceH hjk ha h0 h1 v r hopSlice)
      (normalSliceH_support hjk ha h0 h1 v r hopSlice) time1) n =
      pairCohomologyMap (ballInclusion r) n := by
  have h := actualRelativeHomotopy (normalSliceH hjk ha h0 h1 v r hopSlice)
    (normalSliceH_support hjk ha h0 h1 v r hopSlice)
  rw [normalSliceH_start hjk ha h0 h1 v hv hsurf r hopSlice] at h
  rw [pairCohomologyMap_homotopy h n,pairCohomologyMap_comp]
  unfold overlapNormalPair
  rw [scalarPair_cohomology_id,Category.id_comp]

variable (hop : ∀ w : BoxSpace,
    w ∈ Metric.ball (tangentCenter hjk h0 h1 v) r ×ˢ Metric.ball (0 : Normal) r →
      join (sepIndex hjk h0 h1) w ∈ sourceOverlap hjk ha l m b)
variable (hlm : l ≠ m) (hb : b ≠ 0)
variable (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
variable (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)

include hr hv hsurf in
theorem actualBox_target_normal_cohomology (n : ℕ) :
    pairCohomologyMap (boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1') n =
    pairCohomologyMap (ballInclusion r) n ≫
      pairCohomologyMap (projectPair hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r
        (boxSubset hjk ha h0 h1 v r hop)) n := by
  let c := tangentCenter hjk h0 h1 v
  let hs := boxSubset hjk ha h0 h1 v r hop
  let F := projectPair hjk ha h0 h1 c r hs
  let G := includePair hjk ha h0 h1 c r hs hr
  let T := boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1'
  have hret : pairCohomologyMap G n ≫ pairCohomologyMap F n = 𝟙 _ := by
    rw [← pairCohomologyMap_comp,
      pairCohomologyMap_homotopy (normalPairChainHomotopy hjk ha h0 h1 c r hs hr) n,
      pairCohomologyMap_id]
  have hcomp : pairCohomologyMap T n ≫ pairCohomologyMap G n =
      pairCohomologyMap (ballInclusion r) n := by
    rw [← pairCohomologyMap_comp,
      include_targetPair hjk ha h0 h1 v r hr hop hlm hb h0' h1']
    exact actualNormalSlice_cohomology hjk ha h0 h1 v hv hsurf r
      (overlapBox_slice hjk ha h0 h1 v r hr hop) n
  change pairCohomologyMap T n = pairCohomologyMap (ballInclusion r) n ≫ pairCohomologyMap F n
  calc
    _ = pairCohomologyMap T n ≫ 𝟙 _ := (Category.comp_id _).symm
    _ = pairCohomologyMap T n ≫ (pairCohomologyMap G n ≫ pairCohomologyMap F n) :=
      congrArg (fun f => pairCohomologyMap T n ≫ f) hret.symm
    _ = _ := by rw [← Category.assoc,hcomp]

#print axioms pairCohomologyMap_id
#print axioms pairCohomologyMap_comp
#print axioms pairCohomologyMap_homotopy
#print axioms scalarPair_cohomology_id
#print axioms actualNormalSlice_cohomology
#print axioms actualBox_target_normal_cohomology
end
end WST.Hodge.FermatNormalBoxCohomology
