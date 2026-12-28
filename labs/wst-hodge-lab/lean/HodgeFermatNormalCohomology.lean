import HodgeFermatNormalBoxCohomology
import HodgeCubeLocalCohomologyConcentration

/-! Actual local integral cohomology of the normal puncture pair and
normal boxes. Canonical open-neighborhood excision and the already
qualified cube/normal-ball and box/normal-ball pair homotopies are
dualized. Every actual normal box cohomology group is concentrated
in real codimension four and is infinite cyclic there. The literal
target normal-coordinate pullback on a common box is the same
isomorphism as the source normal-coordinate pullback. -/
namespace WST.Hodge.FermatNormalCohomology
open CategoryTheory Limits AlgebraicTopology Set Metric
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.SmallRelativeIntegralCochains
open WST.Hodge.OpenNeighborhoodExcision
open WST.Hodge.FermatNormalHomology WST.Hodge.FermatNormalRadius
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalRelativeData
open WST.Hodge.FermatNormalRelativeIso WST.Hodge.FermatNormalBoxCohomology
open WST.Hodge.NormalCubeRelativeIso
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubeLocalCohomologyConcentration WST.Hodge.ModuleCatConnecting
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatNormalSliceHomology WST.Hodge.FermatNormalBoxOverlap
open WST.Hodge.FermatTransitionPair WST.Hodge.FermatHyperplaneSquare
noncomputable section

def pairRetractionCohomologyIso {X Y : TopCat.{0}} {A : Set X} {B : Set Y}
    (f : PairMap X A Y B) (g : PairMap Y B X A)
    (hstrict : PairMap.comp g f = PairMap.id Y B)
    (hhom : Homotopy (relativeChainMap (PairMap.comp f g))
      (relativeChainMap (PairMap.id X A))) (n : ℕ) :
    PairCohomology X A n ≅ PairCohomology Y B n where
  hom := pairCohomologyMap g n
  inv := pairCohomologyMap f n
  hom_inv_id := by
    rw [← pairCohomologyMap_comp,pairCohomologyMap_homotopy hhom n,pairCohomologyMap_id]
  inv_hom_id := by
    rw [← pairCohomologyMap_comp,hstrict,pairCohomologyMap_id]

def normalBallCohomologyIso (r : ℝ) (hr : 0 < r) (n : ℕ) :
    PairCohomology (NormalT r) (markedNormal r) n ≅
      PairCohomology (cubeTop 4) (puncturedSet 3) n :=
  pairRetractionCohomologyIso (normalToCubePair r hr) (cubeToNormalPair r hr)
    (strict_pair_retract r hr) (actualClipChainHomotopy r hr) n

def fullNormalBallCohomologyIso (r : ℝ) (hr : 0 < r) (n : ℕ) :
    PairCohomology normalTop puncture n ≅ PairCohomology (NormalT r) (markedNormal r) n :=
  (dualHomotopyEquiv (neighborhoodEquiv normalTop (Metric.ball (0 : Normal) r)
    ({(0 : normalTop)} : Set normalTop)ᶜ Metric.isOpen_ball isClosed_singleton.isOpen_compl
    (neighborhood_point_cover normalTop _ 0 (Metric.mem_ball_self hr)))).toHomologyIso n

theorem fullNormalBallCohomologyIso_hom (r : ℝ) (hr : 0 < r) (n : ℕ) :
    (fullNormalBallCohomologyIso r hr n).hom = pairCohomologyMap (ballInclusion r) n := by
  change HomologicalComplex.homologyMap (dualMap
    (neighborhoodEquiv normalTop (Metric.ball (0 : Normal) r)
      ({(0 : normalTop)} : Set normalTop)ᶜ Metric.isOpen_ball isClosed_singleton.isOpen_compl
      (neighborhood_point_cover normalTop _ 0 (Metric.mem_ball_self hr))).hom) n = _
  exact congrArg (fun f => HomologicalComplex.homologyMap (dualMap f) n)
    (neighborhoodEquiv_hom normalTop (Metric.ball (0 : Normal) r)
      ({(0 : normalTop)} : Set normalTop)ᶜ Metric.isOpen_ball isClosed_singleton.isOpen_compl
      (neighborhood_point_cover normalTop _ 0 (Metric.mem_ball_self hr)))

def fullNormalCohomologyIso (r : ℝ) (hr : 0 < r) (n : ℕ) :
    PairCohomology normalTop puncture n ≅ PairCohomology (cubeTop 4) (puncturedSet 3) n :=
  (fullNormalBallCohomologyIso r hr n).trans (normalBallCohomologyIso r hr n)

theorem fullNormalCohomology_off_top (n : ℕ) (hn : n ≠ 4) :
    IsZero (PairCohomology normalTop puncture n) :=
  (localCohomology_off_top 3 n hn).of_iso (fullNormalCohomologyIso 1 (by norm_num) n)

def fullNormalCohomology_top_equiv :
    PairCohomology normalTop puncture 4 ≃ₗ[ℤ] ℤ :=
  ((isoAddEquiv (fullNormalCohomologyIso 1 (by norm_num) 4)).toIntLinearEquiv).trans
    (localCohomology_top_equiv 3)

section Box
variable {j k : Fin 6} {a : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
variable (c : Tangent) (r : ℝ) (hr : 0 < r)
variable (hs : Metric.ball c r ×ˢ Metric.ball (0 : Normal) r ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))

def boxBallCohomologyIso (n : ℕ) :
    PairCohomology (BoxT hjk ha h0 h1 c r) (markedBox hjk ha h0 h1 c r) n ≅
      PairCohomology (NormalT r) (markedNormal r) n :=
  pairRetractionCohomologyIso (projectPair hjk ha h0 h1 c r hs)
    (includePair hjk ha h0 h1 c r hs hr) (project_after_include hjk ha h0 h1 c r hs hr)
    (normalPairChainHomotopy hjk ha h0 h1 c r hs hr) n

def fullNormalBoxCohomologyIso (n : ℕ) :
    PairCohomology normalTop puncture n ≅
    PairCohomology (BoxT hjk ha h0 h1 c r) (markedBox hjk ha h0 h1 c r) n :=
  (fullNormalBallCohomologyIso r hr n).trans (boxBallCohomologyIso hjk ha h0 h1 c r hr hs n).symm

theorem fullNormalBoxCohomologyIso_hom (n : ℕ) :
    (fullNormalBoxCohomologyIso hjk ha h0 h1 c r hr hs n).hom =
    pairCohomologyMap (ballInclusion r) n ≫ pairCohomologyMap (projectPair hjk ha h0 h1 c r hs) n := by
  change (fullNormalBallCohomologyIso r hr n).hom ≫
    pairCohomologyMap (projectPair hjk ha h0 h1 c r hs) n = _
  rw [fullNormalBallCohomologyIso_hom]

include hr hs in
theorem actualBoxCohomology_off_top (n : ℕ) (hn : n ≠ 4) :
    IsZero (PairCohomology (BoxT hjk ha h0 h1 c r) (markedBox hjk ha h0 h1 c r) n) :=
  (fullNormalCohomology_off_top n hn).of_iso (fullNormalBoxCohomologyIso hjk ha h0 h1 c r hr hs n).symm

def actualBoxCohomology_top_equiv :
    PairCohomology (BoxT hjk ha h0 h1 c r) (markedBox hjk ha h0 h1 c r) 4 ≃ₗ[ℤ] ℤ :=
  ((isoAddEquiv (fullNormalBoxCohomologyIso hjk ha h0 h1 c r hr hs 4).symm).toIntLinearEquiv).trans
    fullNormalCohomology_top_equiv
end Box

section Overlap
variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
variable (v : FourParam hjk a)
variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
variable (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero)
variable (r : ℝ) (hr : 0 < r)
variable (hop : ∀ w : BoxSpace,
    w ∈ Metric.ball (tangentCenter hjk h0 h1 v) r ×ˢ Metric.ball (0 : Normal) r →
      join (sepIndex hjk h0 h1) w ∈ sourceOverlap hjk ha l m b)
variable (hlm : l ≠ m) (hb : b ≠ 0)
variable (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
variable (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)

include hv hsurf in
theorem actualBox_target_cohomology_iso (n : ℕ) :
    pairCohomologyMap (boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1') n =
    (fullNormalBoxCohomologyIso hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r hr
      (boxSubset hjk ha h0 h1 v r hop) n).hom :=
  (actualBox_target_normal_cohomology hjk ha h0 h1 v hv hsurf r hr hop hlm hb h0' h1' n).trans
    (fullNormalBoxCohomologyIso_hom hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r hr
      (boxSubset hjk ha h0 h1 v r hop) n).symm
end Overlap

#print axioms pairRetractionCohomologyIso
#print axioms normalBallCohomologyIso
#print axioms fullNormalBallCohomologyIso_hom
#print axioms fullNormalCohomology_off_top
#print axioms fullNormalCohomology_top_equiv
#print axioms fullNormalBoxCohomologyIso_hom
#print axioms actualBoxCohomology_off_top
#print axioms actualBoxCohomology_top_equiv
#print axioms actualBox_target_cohomology_iso
end
end WST.Hodge.FermatNormalCohomology
