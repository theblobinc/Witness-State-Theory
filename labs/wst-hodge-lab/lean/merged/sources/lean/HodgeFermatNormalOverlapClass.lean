import HodgeFermatNormalRadius

/-! The actual normal coefficient on an overlapping ordered chart
at the common-zero surface preserves the canonical ordered degree-four
normal class, even between independently chosen positive radii.
Transport uses the canonical ambient puncture inclusion/excision maps,
not a claim that the scalar map carries one ball onto another. -/
namespace WST.Hodge.FermatNormalOverlapClass
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairMap WST.Hodge.FermatNormalHomology
open WST.Hodge.FermatNormalRadius WST.Hodge.FermatNormalLocalRankOne
open WST.Hodge.FermatNormalRelativeData WST.Hodge.FermatNormalRelativeIso
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRatioRemainder WST.Hodge.FermatChartTransition
open WST.Hodge.FermatNormalTransition WST.Hodge.FermatHyperplaneSquare
noncomputable section

variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
variable (v : FourParam hjk a)
variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)

def overlapNormalPair : PairMap normalTop puncture normalTop puncture :=
  scalarPair (graphCoord hjk a v.val l)⁻¹
    (inv_ne_zero (overlap_denom_ne hjk ha v hv))

theorem actualNormalFullClass_overlap (e f : ℝ) (he : 0 < e) (hf : 0 < f)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (overlapNormalPair hjk ha v hv) 4
      (fullNormalClass e he ε hp hε) = fullNormalClass f hf ε hp hε := by
  have h : relativeHomologyMap (overlapNormalPair hjk ha v hv) 4 = 𝟙 _ :=
    overlapScalar_homology_id hjk ha v hv 4
  rw [h]
  exact fullNormalClass_radius e f he hf ε hp hε

def orderedNormalBallTransport (e f : ℝ) (he : 0 < e) (hf : 0 < f) :
    relativeHomology (NormalT e) (markedNormal e) 4 ⟶
      relativeHomology (NormalT f) (markedNormal f) 4 :=
  (normalBallExcisionIso e he 4).hom ≫
    relativeHomologyMap (overlapNormalPair hjk ha v hv) 4 ≫
    (normalBallExcisionIso f hf 4).inv

theorem actualNormalBallClass_overlap (e f : ℝ) (he : 0 < e) (hf : 0 < f)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    orderedNormalBallTransport hjk ha v hv e f he hf
      (normalOrientedClass e he ε hp hε) = normalOrientedClass f hf ε hp hε := by
  change (normalBallExcisionIso f hf 4).inv
      (relativeHomologyMap (overlapNormalPair hjk ha v hv) 4
       (fullNormalClass e he ε hp hε)) = _
  rw [actualNormalFullClass_overlap hjk ha v hv e f he hf ε hp hε]
  have h := congrArg (fun g => g (normalOrientedClass f hf ε hp hε))
    (normalBallExcisionIso f hf 4).hom_inv_id
  exact h

theorem actualNormalBallClass_overlap_unit (e f : ℝ) (he : 0 < e) (hf : 0 < f)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (normalOrientedIso f hf ε hp hε).hom
      (orderedNormalBallTransport hjk ha v hv e f he hf
        (normalOrientedClass e he ε hp hε)) = 1 := by
  rw [actualNormalBallClass_overlap hjk ha v hv e f he hf ε hp hε]
  exact normalOrientedClass_unit f hf ε hp hε

theorem overlapNormalPair_actual_coefficient
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
    (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
    (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)
    (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero)
    (h : WST.Hodge.FermatRatioRemainder.V) :
    orderedNormal hlm h0' h1' (transitionLinear hjk hlm a v.val h) =
      (overlapNormalPair hjk ha v hv).hom (orderedNormal hjk h0 h1 h) :=
  overlapScalar_actual_coefficient hjk hlm ha v hv h0 h1 h0' h1' hsurf h

#print axioms actualNormalFullClass_overlap
#print axioms actualNormalBallClass_overlap
#print axioms actualNormalBallClass_overlap_unit
#print axioms overlapNormalPair_actual_coefficient
end
end WST.Hodge.FermatNormalOverlapClass
