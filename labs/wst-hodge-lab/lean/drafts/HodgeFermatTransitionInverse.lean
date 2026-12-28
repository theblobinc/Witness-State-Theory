import HodgeFermatTangentNormalization

/-! Actual first-order coefficient inverse across overlapping Fermat charts.
The already-qualified normalized residual coefficient is used; the
inverse equality follows from exact ambient tangent normalization rather
than an assumed chain rule. -/
namespace WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatLocalGraph
open WST.Hodge.FermatFourCharts WST.Hodge.FermatParameterRemainder
open WST.Hodge.FermatRootSlope WST.Hodge.FermatRootRemainder WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTangentNormalization
open Set Function
noncomputable section

def targetParam {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    FourParam hlm b :=
  (fermatOpenFourHomeomorph hlm hb) (overlapPoint hjk ha v hv)

theorem targetGraph_normalized {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    graphCoord hlm b (targetParam hjk hlm ha hb v hv).val =
      normalizeVector (graphCoord hjk a v.val) l := by
  let x := sourceSlice hjk ha v
  let p := overlapPoint hjk ha v hv
  let w := targetParam hjk hlm ha hb v hv
  let y := sourceSlice hlm hb w
  have hp : q x.val ∈ coordinateOpen l := by
    rw [sourceSlice_projection]
    exact fermatLocalOpen_subset l m b hv
  let r : RepChart l := ⟨x.val, hp⟩
  have he : qChart l r = liftChart l m b p := by
    apply Subtype.ext
    exact sourceSlice_projection hjk ha v
  have hq : q y.val = p.val := by
    rw [sourceSlice_projection]
    change ((fermatOpenFourHomeomorph hlm hb).symm ((fermatOpenFourHomeomorph hlm hb) p)).val = p.val
    rw [Homeomorph.symm_apply_apply]
  have hy : sliceToChart l y = qChart l r := by
    apply Subtype.ext
    exact hq.trans (sourceSlice_projection hjk ha v).symm
  have hn : y = normalRep l r := by
    rw [← chartNormalize_comp, ← hy, slice_chart_left]
  funext i
  change graphCoord hlm b w.val i = graphCoord hjk a v.val i / graphCoord hjk a v.val l
  rw [← sourceSlice_coord hlm hb w i]
  change y.val.val i = _
  rw [hn]
  change (x.val.val l)⁻¹ * x.val.val i = _
  rw [sourceSlice_coord hjk ha v l, sourceSlice_coord hjk ha v i, div_eq_mul_inv, mul_comm]

theorem sourceGraph_eq_zero {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : FourParam hjk a) : fermatForm (graphCoord hjk a v.val) = 0 := by
  have he : (sourceSlice hjk ha v).val.val = graphCoord hjk a v.val := funext (sourceSlice_coord hjk ha v)
  rw [← he]
  exact (sourceSlice hjk ha v).val.property.2

theorem targetGraphLinear_normalized {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h : V) :
    graphLinear hlm b (targetParam hjk hlm ha hb v hv).val
        (transitionLinear hjk hlm a v.val h) =
      normalizeTangent (graphCoord hjk a v.val) (graphLinear hjk a v.val h) l := by
  let x := graphCoord hjk a v.val
  let z := graphLinear hjk a v.val h
  let w := targetParam hjk hlm ha hb v hv
  let y := graphCoord hlm b w.val
  have hY : y = normalizeVector x l := targetGraph_normalized hjk hlm ha hb v hv
  have hl : x l ≠ 0 := overlap_denom_ne hjk ha v hv
  have hx : fermatForm x = 0 := sourceGraph_eq_zero hjk ha v
  have hz : tangentForm x z = 0 := graphLinear_tangent hjk ha v.val h
  have hm : y m ≠ 0 := by
    change graphCoord hlm b w.val m ≠ 0
    rw [graphCoord_k]
    exact scaledRoot_ne hb _
  have hN : tangentForm y (normalizeTangent x z l) = 0 := by
    rw [hY]
    exact normalizedTangent_tangent x z l hl hx hz
  apply tangent_unique hm (graphLinear_tangent hlm hb w.val _) hN
  intro i hi
  by_cases hil : i=l
  · subst i
    rw [graphLinear_j, normalizedTangent_zero]
  · let t := (fourIndices hlm).symm ⟨i, hil, hi⟩
    have ht : ((fourIndices hlm) t).val = i := congrArg Subtype.val ((fourIndices hlm).apply_symm_apply ⟨i, hil, hi⟩)
    rw [← ht, graphLinear_free]
    rfl

theorem actualTransition_linear_leftInverse {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h : V) :
    transitionLinear hlm hjk b (targetParam hjk hlm ha hb v hv).val
        (transitionLinear hjk hlm a v.val h) = h := by
  let x := graphCoord hjk a v.val
  let z := graphLinear hjk a v.val h
  let w := targetParam hjk hlm ha hb v hv
  let y := graphCoord hlm b w.val
  have hY : y = normalizeVector x l := targetGraph_normalized hjk hlm ha hb v hv
  have hZ : graphLinear hlm b w.val (transitionLinear hjk hlm a v.val h) =
      normalizeTangent x z l := targetGraphLinear_normalized hjk hlm ha hb v hv h
  have hl : x l ≠ 0 := overlap_denom_ne hjk ha v hv
  have hi := normalizedTangent_inverse x z j l hl (graphCoord_j hjk a v.val) (graphLinear_j hjk a v.val h)
  funext t
  change normalizeTangent y (graphLinear hlm b w.val (transitionLinear hjk hlm a v.val h))
      j ((fourIndices hjk) t).val = h t
  rw [hZ, hY, hi]
  exact graphLinear_free hjk a v.val h t

#print axioms targetGraph_normalized
#print axioms sourceGraph_eq_zero
#print axioms targetGraphLinear_normalized
#print axioms actualTransition_linear_leftInverse
end
end WST.Hodge.FermatTransitionInverse
