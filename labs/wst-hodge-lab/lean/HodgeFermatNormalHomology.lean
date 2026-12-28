import HodgeFermatNormalTransition
import HodgeRelativeHomotopyNaturality

/-! Actual relative homology of the ordered complex normal puncture pair.
The scalar transition at a fixed chart basepoint is homotopic to identity.
This does not assert equal ball radii or global chart orientation. -/
namespace WST.Hodge.FermatNormalHomology
open CategoryTheory Convexity AlgebraicTopology
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.RelativeHomotopyNaturality WST.Hodge.FermatNormalTransition
noncomputable section

abbrev N := ℂ × ℂ
abbrev normalTop := TopCat.of N
def puncture : Set normalTop := {z : N | z ≠ 0}

def normalHomotopy (c : ℂ) : C(Δ 1 × normalTop, normalTop) :=
  ⟨fun p => normalPath c (p.1.weights 1,p.2),
    (normalPath_continuous c).comp
      ((show Continuous (fun t : Δ 1 => t.weights 1) by fun_prop).comp
        continuous_fst |>.prodMk continuous_snd)⟩

theorem normalHomotopy_support (c : ℂ) (t : Δ 1) (z : normalTop)
    (hz : z ∈ puncture) : normalHomotopy c (t,z) ∈ puncture :=
  normalPath_ne_zero c (t.weights 1) hz

def scalarPair (c : ℂ) (hc : c ≠ 0) :
    PairMap normalTop puncture normalTop puncture :=
  ⟨TopCat.ofHom ⟨fun z => c • z, (by fun_prop)⟩,
    fun _ hz => smul_ne_zero hc hz⟩

theorem scalarPair_start (c : ℂ) :
    endpointPair (normalHomotopy c) (normalHomotopy_support c) time0 =
      PairMap.id normalTop puncture := by
  apply PairMap.ext_hom
  ext z : 1
  change normalPath c (time0.weights 1,z) = z
  rw [show time0.weights 1 = 0 by simp [time0, StdSimplex.single]]
  exact normalPath_start c z

theorem scalarPair_finish (c : ℂ) (hc : c ≠ 0) :
    endpointPair (normalHomotopy c) (normalHomotopy_support c) time1 =
      scalarPair c hc := by
  apply PairMap.ext_hom
  ext z : 1
  change normalPath c (time1.weights 1,z) = c • z
  rw [show time1.weights 1 = 1 by simp [time1, StdSimplex.single]]
  exact normalPath_finish hc z

theorem scalarPair_homology_id (c : ℂ) (hc : c ≠ 0) (n : ℕ) :
    relativeHomologyMap (scalarPair c hc) n = 𝟙 _ := by
  rw [← relativeHomologyMap_id normalTop puncture n]
  exact relativeEndpointMap_eq (normalHomotopy c) (normalHomotopy_support c)
    (PairMap.id normalTop puncture) (scalarPair c hc)
    (scalarPair_start c) (scalarPair_finish c hc) n

theorem scalarPair_orderedClass_eval (c : ℂ) (hc : c ≠ 0) (n : ℕ)
    (z : Coeff ⟶ relativeHomology normalTop puncture n)
    (φ : relativeHomology normalTop puncture n ⟶ Coeff) :
    z ≫ relativeHomologyMap (scalarPair c hc) n ≫ φ = z ≫ φ := by
  rw [scalarPair_homology_id c hc n,Category.id_comp]

open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatChartTransition
open WST.Hodge.FermatTransitionInverse WST.Hodge.FermatHyperplaneSquare
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatRatioRemainder WST.Hodge.FermatTangentNormalization

theorem overlapScalar_homology_id {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (ha : a ≠ 0) (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (n : ℕ) :
    relativeHomologyMap
      (scalarPair (graphCoord hjk a v.val l)⁻¹
        (inv_ne_zero (overlap_denom_ne hjk ha v hv))) n = 𝟙 _ :=
  scalarPair_homology_id _ _ n

theorem overlapScalar_actual_coefficient {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
    (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
    (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)
    (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero) (h : WST.Hodge.FermatRatioRemainder.V) :
    orderedNormal hlm h0' h1' (transitionLinear hjk hlm a v.val h) =
      (scalarPair (graphCoord hjk a v.val l)⁻¹
        (inv_ne_zero (overlap_denom_ne hjk ha v hv))).hom (orderedNormal hjk h0 h1 h) :=
  actualCommonZero_normal_coefficient hjk hlm ha v hv h0 h1 h0' h1' hsurf h

#print axioms overlapScalar_homology_id
#print axioms overlapScalar_actual_coefficient

#print axioms normalHomotopy_support
#print axioms scalarPair_start
#print axioms scalarPair_finish
#print axioms scalarPair_homology_id
#print axioms scalarPair_orderedClass_eval
end
end WST.Hodge.FermatNormalHomology
