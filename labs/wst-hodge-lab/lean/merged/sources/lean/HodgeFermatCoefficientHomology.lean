import HodgeComplexGLFactorization
import HodgeFermatChartLocalHomology

/-! The actual full complex-linear overlap coefficient acts as identity
on the integral relative homology of the actual ambient puncture pair
in all degrees. Canonical ball excision then identifies the actual
centered nonlinear transition with that identity. This is still local
and does not construct a globally glued fundamental class. -/
namespace WST.Hodge.FermatCoefficientHomology
open CategoryTheory Convexity AlgebraicTopology
open WST.Hodge.AffineSimplex WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairMap WST.Hodge.GeneralPrismFaces
open WST.Hodge.GeneralPrismRelative WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatChartLocalHomology
open WST.Hodge.ComplexElementaryWord
open Set
noncomputable section

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
variable (v : FourParam hjk a)
variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)

theorem fullCoefficient_homology_id (n : ℕ) :
    relativeHomologyMap (fullCoefficientPair hjk hlm ha hb v hv) n = 𝟙 _ := by
  obtain ⟨H,hc,hstart,hfinish,_,hn⟩ :=
    actualCoefficient_unconditional_word_path hjk hlm ha hb v hv
  let K : C(Δ 1 × ambientTop, ambientTop) :=
    ⟨fun p => H (p.1.weights 1,p.2),
      hc.comp (((show Continuous (fun t : Δ 1 => t.weights 1) by fun_prop).comp
        continuous_fst).prodMk continuous_snd)⟩
  have hs (t : Δ 1) (x : ambientTop) (hx : x ∈ ambientPuncture) :
      K (t,x) ∈ ambientPuncture := hn (t.weights 1) x hx
  have h0 : endpointPair K hs time0 = PairMap.id ambientTop ambientPuncture := by
    apply PairMap.ext_hom
    ext x : 1
    change H (time0.weights 1,x) = x
    rw [show time0.weights 1 = 0 by simp [time0,StdSimplex.single]]
    exact hstart x
  have h1 : endpointPair K hs time1 = fullCoefficientPair hjk hlm ha hb v hv := by
    apply PairMap.ext_hom
    ext x : 1
    change H (time1.weights 1,x) = transitionLinear hjk hlm a v.val x
    rw [show time1.weights 1 = 1 by simp [time1,StdSimplex.single]]
    exact hfinish x
  rw [← relativeHomologyMap_id ambientTop ambientPuncture n]
  exact relativeEndpointMap_eq K hs (PairMap.id ambientTop ambientPuncture)
    (fullCoefficientPair hjk hlm ha hb v hv) h0 h1 n

theorem fullCoefficient_class_eval (n : ℕ)
    (z : Coeff ⟶ relativeHomology ambientTop ambientPuncture n)
    (φ : relativeHomology ambientTop ambientPuncture n ⟶ Coeff) :
    z ≫ relativeHomologyMap (fullCoefficientPair hjk hlm ha hb v hv) n ≫ φ = z ≫ φ := by
  rw [fullCoefficient_homology_id hjk hlm ha hb v hv n, Category.id_comp]

include ha hb hv in
theorem actualChart_local_identity :
    ∃ r : ℝ, ∃ hr : 0 < r,
      ∃ g : PairMap (ballTop r) (ballPuncture r) ambientTop ambientPuncture,
      (∀ h : ballTop r, g.hom h =
        ratioVector hjk hlm a (v.val+h.val) - ratioVector hjk hlm a v.val) ∧
      (∀ n : ℕ, (chartBallIso r hr n).inv ≫ relativeHomologyMap g n = 𝟙 _) := by
  obtain ⟨r,hr,g,hg,he⟩ := actualChart_local_coefficient hjk hlm ha hb v hv
  refine ⟨r,hr,g,hg,?_⟩
  intro n
  rw [he n,fullCoefficient_homology_id hjk hlm ha hb v hv n]

#print axioms fullCoefficient_homology_id
#print axioms fullCoefficient_class_eval
#print axioms actualChart_local_identity
end
end WST.Hodge.FermatCoefficientHomology
