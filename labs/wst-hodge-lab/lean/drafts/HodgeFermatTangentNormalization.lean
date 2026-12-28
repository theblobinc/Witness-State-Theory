import HodgeFermatChartTransition

/-! Exact linearized Fermat tangent equations and normalization inverse.
The proof is algebraic and uses no imported differentiability/chain-rule
axiom. It applies to the actual first-order coordinate terms. -/
namespace WST.Hodge.FermatTangentNormalization
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatLocalGraph
open WST.Hodge.FermatFourCharts WST.Hodge.FermatParameterRemainder
open WST.Hodge.FermatRootSlope WST.Hodge.FermatRootRemainder WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition
open Set Function
noncomputable section

abbrev E := Fin 6 → ℂ

def tangentForm (x z : E) : ℂ := ∑ i, 6*x i^5*z i

theorem graphCoord_j {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) :
    graphCoord hjk a v j = 1 := by simp [graphCoord,insertVector]

theorem graphCoord_k {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V) :
    graphCoord hjk a v k = rootFour hjk a v := by simp [graphCoord,insertVector,Ne.symm hjk]

theorem graphLinear_j {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) :
    graphLinear hjk a v h j = 0 := by simp [graphLinear]

theorem graphLinear_free {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V) (t : Fin 4) :
    graphLinear hjk a v h ((fourIndices hjk) t).val = h t := by
  have h1 := ((fourIndices hjk) t).property.1
  have h2 := ((fourIndices hjk) t).property.2
  rw [graphLinear, if_neg h1, if_neg h2]
  exact congrFun (restrict_extend hjk h) t

theorem graphLinear_tangent {j k : Fin 6} (hjk : j ≠ k) {a : ℂ} (ha : a ≠ 0) (v h : V) :
    tangentForm (graphCoord hjk a v) (graphLinear hjk a v h) = 0 := by
  unfold tangentForm
  have he : (∑ i : Fin 6, 6*(graphCoord hjk a v i)^5*graphLinear hjk a v h i) =
      ∑ i : Fin 6, (6*((extendFour hjk v).val i)^5*(extendFour hjk h).val i +
         if i=k then 6*(rootFour hjk a v)^5*rootLinear hjk a v h else 0) := by
    apply Finset.sum_congr rfl
    intro i _
    by_cases hi : i=j
    · subst i
      simp [graphCoord,graphLinear,insertVector,hjk,(extendFour hjk v).property.1]
    · by_cases hk : i=k
      · subst i
        simp [graphCoord,graphLinear,insertVector,Ne.symm hjk,(extendFour hjk v).property.2]
      · simp [graphCoord,graphLinear,insertVector,hi,hk]
  rw [he, Finset.sum_add_distrib]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have hr : rootFour hjk a v ≠ 0 := scaledRoot_ne ha _
  have h6 : (6 : ℂ) * rootFour hjk a v ^ 5 ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hr)
  have hc : 6*(rootFour hjk a v)^5*rootLinear hjk a v h = linearTerm hjk v h := by
    unfold rootLinear
    field_simp [h6] <;> ring
  rw [hc, linearTerm, add_neg_cancel]

def normalizeVector (x : E) (l : Fin 6) : E := fun i => x i / x l

def normalizeTangent (x z : E) (l : Fin 6) : E :=
  fun i => (x l*z i - x i*z l)/(x l)^2

theorem normalizedTangent_zero (x z : E) (l : Fin 6) :
    normalizeTangent x z l l = 0 := by simp [normalizeTangent]

theorem normalizedTangent_tangent (x z : E) (l : Fin 6) (hl : x l ≠ 0)
    (hx : fermatForm x = 0) (hz : tangentForm x z = 0) :
    tangentForm (normalizeVector x l) (normalizeTangent x z l) = 0 := by
  unfold tangentForm normalizeVector normalizeTangent
  have he : (∑ i : Fin 6, 6*(x i/x l)^5*((x l*z i-x i*z l)/(x l)^2)) =
      ∑ i : Fin 6, (((x l)⁻¹)^6*(6*x i^5*z i) -
        (6*z l*((x l)⁻¹)^7)*(x i^6)) := by
    apply Finset.sum_congr rfl
    intro i _
    field_simp [hl] <;> ring
  rw [he, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
  change ((x l)⁻¹)^6 * tangentForm x z - (6*z l*((x l)⁻¹)^7)*fermatForm x = 0
  rw [hx,hz]
  ring

theorem normalizedTangent_inverse (x z : E) (j l : Fin 6) (hl : x l ≠ 0)
    (hj : x j = 1) (hz : z j = 0) :
    normalizeTangent (normalizeVector x l) (normalizeTangent x z l) j = z := by
  funext i
  simp only [normalizeTangent, normalizeVector, hj, hz, mul_zero, sub_zero, one_mul]
  field_simp [hl] <;> ring

theorem tangent_unique {x z w : E} {k : Fin 6} (hk : x k ≠ 0)
    (hz : tangentForm x z = 0) (hw : tangentForm x w = 0)
    (he : ∀ i : Fin 6, i ≠ k → z i = w i) : z = w := by
  have hsum : (∑ i ∈ (Finset.univ.erase k), 6*x i^5*z i) =
      ∑ i ∈ (Finset.univ.erase k), 6*x i^5*w i := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [he i (Finset.mem_erase.mp hi).1]
  have hza := Finset.sum_erase_add (s := (Finset.univ : Finset (Fin 6)))
    (f := fun i => 6*x i^5*z i) (Finset.mem_univ k)
  have hwa := Finset.sum_erase_add (s := (Finset.univ : Finset (Fin 6)))
    (f := fun i => 6*x i^5*w i) (Finset.mem_univ k)
  change (∑ i ∈ (Finset.univ.erase k), 6*x i^5*z i) + 6*x k^5*z k = tangentForm x z at hza
  change (∑ i ∈ (Finset.univ.erase k), 6*x i^5*w i) + 6*x k^5*w k = tangentForm x w at hwa
  rw [hz, hsum] at hza
  rw [hw] at hwa
  have hh := add_left_cancel (hza.trans hwa.symm)
  have hc : 6*x k^5 ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hk)
  funext i
  by_cases hi : i=k
  · subst i
    exact mul_left_cancel₀ hc hh
  · exact he i hi

#print axioms graphLinear_tangent
#print axioms graphLinear_free
#print axioms normalizedTangent_tangent
#print axioms normalizedTangent_inverse
#print axioms tangent_unique
end
end WST.Hodge.FermatTangentNormalization
