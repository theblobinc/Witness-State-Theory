import HodgeFermatRatioRemainder

/-! Identify the actual overlapping four-coordinate homeomorphisms with the
qualified nonzero-coordinate ratios, and transport componentwise first-order
remainders into a finite vector. No calculus class or orientation theorem. -/
namespace WST.Hodge.FermatChartTransition
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatLocalGraph
open WST.Hodge.FermatFourCharts WST.Hodge.FermatParameterRemainder
open WST.Hodge.FermatRootRemainder WST.Hodge.FermatRatioRemainder
open Set Filter Function Topology
noncomputable section

def sourceSlice {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : FourParam hjk a) : Slice j :=
  graphPoint hjk ha ((localParamFour hjk a).symm v)

theorem sourceSlice_coord {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : FourParam hjk a) (i : Fin 6) :
    (sourceSlice hjk ha v).val.val i = graphCoord hjk a v.val i := rfl

theorem sourceSlice_projection {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : FourParam hjk a) :
    q (sourceSlice hjk ha v).val = ((fermatOpenFourHomeomorph hjk ha).symm v).val := rfl

def overlapPoint {j k l m : Fin 6} {a b : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    FermatLocal l m b := ⟨_, hv⟩

theorem overlap_denom_ne {j k l m : Fin 6} {a b : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    graphCoord hjk a v.val l ≠ 0 := by
  let x := sourceSlice hjk ha v
  have hp : q x.val ∈ coordinateOpen l := by
    rw [sourceSlice_projection]
    exact fermatLocalOpen_subset l m b hv
  let r : RepChart l := ⟨x.val, hp⟩
  rw [← sourceSlice_coord hjk ha v l]
  exact rep_ne l r

def ratioVector {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v : V) : V :=
  fun t => coordRatio hjk a v ((fourIndices hlm) t).val l

def transitionLinear {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m) (a : ℂ) (v h : V) : V :=
  fun t => ratioLinear hjk a v h ((fourIndices hlm) t).val l

theorem transitionLinear_add {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m)
    (a : ℂ) (v h z : V) :
    transitionLinear hjk hlm a v (h+z) = transitionLinear hjk hlm a v h + transitionLinear hjk hlm a v z := by
  funext t
  exact ratioLinear_add hjk a v h z _ _

theorem transitionLinear_smul {j k l m : Fin 6} (hjk : j ≠ k) (hlm : l ≠ m)
    (a : ℂ) (v h : V) (c : ℂ) :
    transitionLinear hjk hlm a v (c • h) = c • transitionLinear hjk hlm a v h := by
  funext t
  exact ratioLinear_smul hjk a v h _ _ c

theorem actualOverlap_ratio {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    ((fermatOpenFourHomeomorph hlm hb) (overlapPoint hjk ha v hv)).val =
      ratioVector hjk hlm a v.val := by
  let x := sourceSlice hjk ha v
  let p := overlapPoint hjk ha v hv
  have hp : q x.val ∈ coordinateOpen l := by
    rw [sourceSlice_projection]
    exact fermatLocalOpen_subset l m b hv
  let r : RepChart l := ⟨x.val, hp⟩
  have he : qChart l r = liftChart l m b p := by
    apply Subtype.ext
    exact sourceSlice_projection hjk ha v
  have hn : coordinateHomeomorph l (liftChart l m b p) = normalRep l r := by
    rw [← he]
    exact chartNormalize_comp l r
  funext t
  let i := ((fourIndices hlm) t).val
  have hi : ¬ (i=l ∨ i=m) := fun h => h.elim ((fourIndices hlm) t).property.1 ((fourIndices hlm) t).property.2
  change (drop l m (coordinateHomeomorph l (liftChart l m b p))).val i =
    coordRatio hjk a v.val i l
  rw [hn]
  simp only [drop, if_neg hi, coordRatio]
  change (x.val.val l)⁻¹ * x.val.val i = graphCoord hjk a v.val i / graphCoord hjk a v.val l
  rw [sourceSlice_coord hjk ha v l, sourceSlice_coord hjk ha v i, div_eq_mul_inv, mul_comm]

theorem overlap_inverse_point {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    ((fermatOpenFourHomeomorph hlm hb).symm
      ((fermatOpenFourHomeomorph hlm hb) (overlapPoint hjk ha v hv))).val =
      ((fermatOpenFourHomeomorph hjk ha).symm v).val := by
  rw [Homeomorph.symm_apply_apply]
  rfl

theorem transition_remainder_vector_limit {j k l m : Fin 6} {a : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
    {v : V} (hv : v ∈ parameterOpenFour hjk a) (hb : graphCoord hjk a v l ≠ 0) :
    Tendsto (fun h : V => fun t : Fin 4 =>
      ‖(ratioVector hjk hlm a (v+h) - ratioVector hjk hlm a v -
        transitionLinear hjk hlm a v h) t‖ / ‖h‖)
      (𝓝[{h : V | h ≠ 0}] 0) (𝓝 (0 : Fin 4 → ℝ)) := by
  apply tendsto_pi_nhds.mpr
  intro t
  exact ratioResidual_ratio_limit hjk ha hv ((fourIndices hlm) t).val l hb

#print axioms sourceSlice_coord
#print axioms sourceSlice_projection
#print axioms overlap_denom_ne
#print axioms actualOverlap_ratio
#print axioms overlap_inverse_point
#print axioms transitionLinear_add
#print axioms transitionLinear_smul
#print axioms transition_remainder_vector_limit
end
end WST.Hodge.FermatChartTransition
