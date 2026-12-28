import HodgeFermatChartLinearizationHomology
import HodgeOpenNeighborhoodExcision

/-! The actual ambient point-neighborhood excision identifies the common
small source ball of a centered Fermat transition with the full puncture
pair. After precisely this canonical transport, its induced relative
homology map equals the full invertible first-order coefficient map.
This does not yet identify the full coefficient map with identity or
establish an integral global orientation. -/
namespace WST.Hodge.FermatChartLocalHomology
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.OpenNeighborhoodExcision WST.Hodge.SmallCoverIntersection
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatTransitionOrientation WST.Hodge.FermatTransitionPair
open Set
noncomputable section

def chartBall (r : ℝ) : Set ambientTop := {x : W | ‖x‖ < r}
theorem chartBall_open (r : ℝ) : IsOpen (chartBall r) :=
  isOpen_lt continuous_norm continuous_const
theorem ambientPuncture_open : IsOpen ambientPuncture :=
  isOpen_ne_fun continuous_id continuous_const
theorem chartBall_cover (r : ℝ) (hr : 0 < r) :
    chartBall r ∪ ambientPuncture = Set.univ :=
  neighborhood_point_cover ambientTop (chartBall r) 0 (by simpa [chartBall] using hr)

def chartBallIncl (r : ℝ) :
    PairMap (ballTop r) (ballPuncture r) ambientTop ambientPuncture :=
  neighborhoodPair ambientTop (chartBall r) ambientPuncture

def chartBallIso (r : ℝ) (hr : 0 < r) (n : ℕ) :
    relativeHomology (ballTop r) (ballPuncture r) n ≅
      relativeHomology ambientTop ambientPuncture n :=
  neighborhoodHomologyIso ambientTop (chartBall r) ambientPuncture
    (chartBall_open r) ambientPuncture_open (chartBall_cover r hr) n

theorem chartBallIso_hom (r : ℝ) (hr : 0 < r) (n : ℕ) :
    (chartBallIso r hr n).hom = relativeHomologyMap (chartBallIncl r) n := by
  change HomologicalComplex.homologyMap
    (neighborhoodEquiv ambientTop (chartBall r) ambientPuncture
      (chartBall_open r) ambientPuncture_open (chartBall_cover r hr)).hom n = _
  rw [neighborhoodEquiv_hom]
  rfl

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
variable (v : FourParam hjk a)
variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)

include ha hb hv in
def fullCoefficientPair : PairMap ambientTop ambientPuncture ambientTop ambientPuncture :=
  ⟨TopCat.ofHom ⟨transitionLinear hjk hlm a v.val,
    transitionLinear_continuous hjk hlm a v.val⟩,by
    intro h hn hz
    have he := actualTransition_linear_leftInverse hjk hlm ha hb v hv h
    change transitionLinear hjk hlm a v.val h = 0 at hz
    rw [hz] at he
    have h0 : transitionLinear hlm hjk b (targetParam hjk hlm ha hb v hv).val 0 = 0 :=
      (coefficientMap hlm hjk b (targetParam hjk hlm ha hb v hv).val).map_zero
    rw [h0] at he
    exact hn he.symm⟩

theorem actualChart_local_coefficient :
    ∃ r : ℝ, ∃ hr : 0 < r,
      ∃ g : PairMap (ballTop r) (ballPuncture r) ambientTop ambientPuncture,
      (∀ h : ballTop r, g.hom h =
        ratioVector hjk hlm a (v.val+h.val) - ratioVector hjk hlm a v.val) ∧
      (∀ n : ℕ, (chartBallIso r hr n).inv ≫ relativeHomologyMap g n =
        relativeHomologyMap (fullCoefficientPair hjk hlm ha hb v hv) n) := by
  obtain ⟨r,hr,f,g,hf,hg,he⟩ := actualOverlap_chart_homology hjk hlm ha v hb hv
  have hcomp : f = PairMap.comp (chartBallIncl r) (fullCoefficientPair hjk hlm ha hb v hv) := by
    apply PairMap.ext_hom
    ext h : 1
    exact hf h
  refine ⟨r,hr,g,hg,?_⟩
  intro n
  rw [he n,hcomp,relativeHomologyMap_comp,← chartBallIso_hom r hr n,
    ← Category.assoc,Iso.inv_hom_id,Category.id_comp]

#print axioms chartBall_open
#print axioms ambientPuncture_open
#print axioms chartBall_cover
#print axioms chartBallIso_hom
#print axioms fullCoefficientPair
#print axioms actualChart_local_coefficient
end
end WST.Hodge.FermatChartLocalHomology
