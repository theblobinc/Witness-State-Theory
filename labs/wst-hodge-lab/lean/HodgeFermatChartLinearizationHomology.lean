import HodgeFermatNormalHomology
import HodgeFermatTransitionPair

/-! Actual chart-transition linearization on a common small open source ball,
with ambient punctured target. Relative homology compares the literal
centered chart transition with its invertible complex-linear coefficient.
There is no assumption that source and target radii agree; this is not
yet the global chart orientation theorem. -/
namespace WST.Hodge.FermatChartLinearizationHomology
open CategoryTheory Convexity AlgebraicTopology
open WST.Hodge.AffineSimplex WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatTransitionPair
open Set
noncomputable section

abbrev W := WST.Hodge.FermatRatioRemainder.V
abbrev ambientTop := TopCat.of W
def ambientPuncture : Set ambientTop := {h : W | h ≠ 0}
abbrev ballTop (δ : ℝ) := TopCat.of {h : W // ‖h‖ < δ}
def ballPuncture (δ : ℝ) : Set (ballTop δ) := {h | h.val ≠ 0}

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
variable (v : FourParam hjk a) (δ : ℝ)

def chartHomotopy
    (hop : ∀ h : W, ‖h‖ < δ → v.val+h ∈ sourceOverlap hjk ha l m b) :
    C(Δ 1 × ballTop δ,ambientTop) := by
  refine ⟨fun p => interpolation hjk hlm a v.val (p.1.weights 1) p.2.val,?_⟩
  rw [continuous_iff_continuousAt]
  intro p
  have hc : Continuous (fun q : Δ 1 × ballTop δ => (q.1.weights 1,q.2.val)) :=
    ((show Continuous (fun t : Δ 1 => t.weights 1) by fun_prop).comp
      continuous_fst).prodMk (continuous_subtype_val.comp continuous_snd)
  have hAt : ContinuousAt (fun q : ℝ × W => interpolation hjk hlm a v.val q.1 q.2)
      (p.1.weights 1,p.2.val) :=
    interpolation_continuousAt hjk hlm ha (hop p.2.val p.2.property)
  exact ContinuousAt.comp (f := fun q : Δ 1 × ballTop δ => (q.1.weights 1,q.2.val))
    (g := fun q : ℝ × W => interpolation hjk hlm a v.val q.1 q.2) hAt hc.continuousAt

theorem chartHomotopy_support
    (hop : ∀ h : W, ‖h‖ < δ → v.val+h ∈ sourceOverlap hjk ha l m b)
    (hp : ∀ h : W, h ≠ 0 → ‖h‖ < δ → ∀ t ∈ Icc (0:ℝ) 1,
        interpolation hjk hlm a v.val t h ≠ 0)
    (t : Δ 1) (h : ballTop δ) (hn : h ∈ ballPuncture δ) :
    chartHomotopy hjk hlm ha v δ hop (t,h) ∈ ambientPuncture := by
  exact hp h.val hn h.property _ ⟨t.weights_nonneg _,t.weights_apply_le_one _⟩

theorem chartHomotopy_endpoints
    (hop : ∀ h : W, ‖h‖ < δ → v.val+h ∈ sourceOverlap hjk ha l m b)
    (hp : ∀ h : W, h ≠ 0 → ‖h‖ < δ → ∀ t ∈ Icc (0:ℝ) 1,
        interpolation hjk hlm a v.val t h ≠ 0)
    (h : ballTop δ) :
    (endpointPair (chartHomotopy hjk hlm ha v δ hop)
        (chartHomotopy_support hjk hlm ha v δ hop hp) time0).hom h =
        transitionLinear hjk hlm a v.val h.val ∧
    (endpointPair (chartHomotopy hjk hlm ha v δ hop)
        (chartHomotopy_support hjk hlm ha v δ hop hp) time1).hom h =
        ratioVector hjk hlm a (v.val+h.val) - ratioVector hjk hlm a v.val := by
  constructor
  · change interpolation hjk hlm a v.val (time0.weights 1) h.val = _
    rw [show time0.weights 1 = 0 by simp [time0,StdSimplex.single]]
    exact interpolation_zero_time hjk hlm a v.val h.val
  · change interpolation hjk hlm a v.val (time1.weights 1) h.val = _
    rw [show time1.weights 1 = 1 by simp [time1,StdSimplex.single]]
    exact interpolation_one_time hjk hlm a v.val h.val

theorem actualOverlap_chart_homology (hb : b ≠ 0)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    ∃ r : ℝ, 0 < r ∧
      ∃ f g : PairMap (ballTop r) (ballPuncture r) ambientTop ambientPuncture,
      (∀ h : ballTop r, f.hom h = transitionLinear hjk hlm a v.val h.val) ∧
      (∀ h : ballTop r, g.hom h =
        ratioVector hjk hlm a (v.val+h.val) - ratioVector hjk hlm a v.val) ∧
      (∀ n : ℕ, relativeHomologyMap g n = relativeHomologyMap f n) := by
  obtain ⟨r,hr,hop,hp⟩ := actualOverlap_pair_radius hjk hlm ha hb v hv
  let H := chartHomotopy hjk hlm ha v r hop
  let hs := chartHomotopy_support hjk hlm ha v r hop hp
  refine ⟨r,hr,endpointPair H hs time0,endpointPair H hs time1,?_,?_,?_⟩
  · intro h
    exact (chartHomotopy_endpoints hjk hlm ha v r hop hp h).1
  · intro h
    exact (chartHomotopy_endpoints hjk hlm ha v r hop hp h).2
  · exact actualEndpointHomology_eq H hs

#print axioms chartHomotopy_support
#print axioms chartHomotopy_endpoints
#print axioms actualOverlap_chart_homology
end
end WST.Hodge.FermatChartLinearizationHomology
