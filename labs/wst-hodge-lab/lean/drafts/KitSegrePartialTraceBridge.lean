import Mathlib

/-!
# Partial-trace maps for the Segre factor projections

OMA's `HSpace n` is the full matrix space `(Fin (n+1) × Fin (n+1)) → ℂ`,
not projective space itself.  The projective points `projPt z` are special
rank-one trace-one matrices inside that ambient vector space.

For a tensor-indexed matrix, partial trace over either factor is defined on
*all* matrices.  On a tensor product of trace-one projectors, these maps
recover the two factors.  This is the correct global construction for the
`F` and `P` maps in `R2.H3.R3.H1`.
-/

noncomputable section

namespace SegrePartialTraceBridge

abbrev HSpace (n : ℕ) := (Fin (n + 1) × Fin (n + 1)) → ℂ
abbrev TensorSpace (n : ℕ) :=
  ((Fin (n + 1) × Fin 2) × (Fin (n + 1) × Fin 2)) → ℂ

abbrev TensorCoord (n : ℕ) := Fin (n + 1) × Fin 2

/-- The trace of a square matrix. -/
def matrixTrace {n : ℕ} (A : HSpace n) : ℂ :=
  ∑ i : Fin (n + 1), A (i, i)

/-- The trace-one rank-one projector associated to a nonzero vector. -/
def normSqSum {n : ℕ} (z : Fin (n + 1) → ℂ) : ℂ :=
  ∑ i, z i * star (z i)

def projPt {n : ℕ} (z : Fin (n + 1) → ℂ) : HSpace n :=
  fun ij => z ij.1 * star (z ij.2) / normSqSum z

/-- Tensor vector in the unflattened product index set. -/
def tensorVector {n : ℕ} (z : Fin (n + 1) → ℂ) (w : Fin 2 → ℂ) :
    TensorCoord n → ℂ :=
  fun p => z p.1 * w p.2

def tensorNormSq {n : ℕ} (q : TensorCoord n → ℂ) : ℂ :=
  ∑ p, q p * star (q p)

/-- The projective matrix of a vector in the tensor-coordinate space. -/
def tensorProjector {n : ℕ} (q : TensorCoord n → ℂ) : TensorSpace n :=
  fun ij => q ij.1 * star (q ij.2) / tensorNormSq q

/-- Tensor product of two ambient matrices, in unflattened tensor indices. -/
def tensorProduct {n : ℕ} (A : HSpace n) (B : HSpace 1) : TensorSpace n :=
  fun ij => A (ij.1.1, ij.2.1) * B (ij.1.2, ij.2.2)

/-- Exact factorization of the norm denominator under tensor products. -/
lemma tensorNormSq_tensorVector {n : ℕ}
    (z : Fin (n + 1) → ℂ) (w : Fin 2 → ℂ) :
    tensorNormSq (tensorVector z w) = normSqSum z * normSqSum w := by
  classical
  simp only [tensorNormSq, tensorVector, Fintype.sum_prod_type]
  have hinner (i : Fin (n + 1)) :
      (∑ a : Fin 2, (z i * w a) * star (z i * w a)) =
        (z i * star (z i)) * normSqSum w := by
    calc
      (∑ a : Fin 2, (z i * w a) * star (z i * w a)) =
          ∑ a : Fin 2, (z i * star (z i)) * (w a * star (w a)) := by
            apply Finset.sum_congr rfl
            intro a ha
            simp only [star_mul]
            ring
      _ = (z i * star (z i)) * normSqSum w := by
            rw [← Finset.mul_sum]
            rfl
  calc
    (∑ i : Fin (n + 1), ∑ a : Fin 2,
        (z i * w a) * star (z i * w a)) =
      ∑ i : Fin (n + 1), (z i * star (z i)) * normSqSum w := by
        apply Finset.sum_congr rfl
        intro i hi
        exact hinner i
    _ = (∑ i : Fin (n + 1), z i * star (z i)) * normSqSum w := by
        rw [← Finset.sum_mul]
    _ = normSqSum z * normSqSum w := rfl

/-- The projective matrix of a tensor vector is the tensor product of its
factor projectors. -/
lemma tensorProjector_factor {n : ℕ}
    (z : Fin (n + 1) → ℂ) (w : Fin 2 → ℂ)
    (hz : normSqSum z ≠ 0) (hw : normSqSum w ≠ 0) :
    tensorProjector (tensorVector z w) = tensorProduct (projPt z) (projPt w) := by
  funext ij
  simp only [tensorProjector, tensorVector, tensorNormSq_tensorVector,
    tensorProduct, projPt, star_mul]
  field_simp [hz, hw]
  <;> ring

/-- Trace out the second factor. -/
def partialTraceLeft {n : ℕ} (M : TensorSpace n) : HSpace n :=
  fun ij => ∑ a : Fin 2, M ((ij.1, a), (ij.2, a))

/-- Trace out the first factor. -/
def partialTraceRight {n : ℕ} (M : TensorSpace n) : HSpace 1 :=
  fun ab => ∑ i : Fin (n + 1), M ((i, ab.1), (i, ab.2))

/-- The trace of a normalized projective-point matrix is one. -/
lemma matrixTrace_projPt {n : ℕ} (z : Fin (n + 1) → ℂ)
    (hz : normSqSum z ≠ 0) :
    matrixTrace (projPt z) = 1 := by
  classical
  change (∑ i : Fin (n + 1),
    z i * star (z i) / normSqSum z) = 1
  rw [← Finset.sum_div]
  simp [normSqSum, hz]

/-- Partial trace over the second factor recovers the first matrix whenever
the second factor has trace one. -/
theorem partialTraceLeft_tensorProduct {n : ℕ}
    (A : HSpace n) (B : HSpace 1)
    (hB : matrixTrace B = 1) :
    partialTraceLeft (tensorProduct A B) = A := by
  funext ij
  simp only [partialTraceLeft, tensorProduct]
  calc
    (∑ a : Fin 2, A (ij.1, ij.2) * B (a, a)) =
        A (ij.1, ij.2) * ∑ a : Fin 2, B (a, a) := by
          rw [← Finset.mul_sum]
    _ = A (ij.1, ij.2) := by rw [hB]; simp

/-- Partial trace over the first factor recovers the second matrix whenever
the first factor has trace one. -/
theorem partialTraceRight_tensorProduct {n : ℕ}
    (A : HSpace n) (B : HSpace 1)
    (hA : matrixTrace A = 1) :
    partialTraceRight (tensorProduct A B) = B := by
  funext ab
  simp only [partialTraceRight, tensorProduct]
  calc
    (∑ i : Fin (n + 1), A (i, i) * B (ab.1, ab.2)) =
        (∑ i : Fin (n + 1), A (i, i)) * B (ab.1, ab.2) := by
          rw [← Finset.sum_mul]
    _ = B (ab.1, ab.2) := by rw [hA]; simp

/-- The two OMA factor maps on pure Segre projectors are just partial traces.
This theorem packages both factor-recovery identities. -/
theorem partialTraces_recover_projectors {n : ℕ}
    (z : Fin (n + 1) → ℂ) (w : Fin 2 → ℂ)
    (hz : normSqSum z ≠ 0) (hw : normSqSum w ≠ 0) :
    partialTraceLeft (tensorProduct (projPt z) (projPt w)) = projPt z ∧
    partialTraceRight (tensorProduct (projPt z) (projPt w)) = projPt w := by
  constructor
  · exact partialTraceLeft_tensorProduct _ _ (matrixTrace_projPt w hw)
  · exact partialTraceRight_tensorProduct _ _ (matrixTrace_projPt z hz)

/-- Flatten a tensor vector using the same equivalence as OMA's `e`. -/
def flattenVector {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (q : TensorCoord n → ℂ) : Fin (N + 1) → ℂ :=
  fun h => q (e.symm h)

lemma normSqSum_flattenVector {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (q : TensorCoord n → ℂ) :
    normSqSum (flattenVector e q) = tensorNormSq q := by
  unfold normSqSum tensorNormSq flattenVector
  exact Equiv.sum_comp e.symm (fun p : TensorCoord n => q p * star (q p))

/-- Flatten the tensor indices using the same equivalence as OMA's `e`.
This turns an unflattened tensor matrix into an element of `HSpace N`. -/
def flattenTensor {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (M : TensorSpace n) : HSpace N :=
  fun ij => M (e.symm ij.1, e.symm ij.2)

/-- Flattening the tensor-coordinate projector is the OMA projective point
of the flattened tensor vector. -/
lemma flattenTensor_tensorProjector {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (q : TensorCoord n → ℂ) :
    flattenTensor e (tensorProjector q) = projPt (flattenVector e q) := by
  funext ij
  simp only [flattenTensor, tensorProjector, projPt, flattenVector]
  rw [normSqSum_flattenVector]

/-- OMA-shaped first-factor partial trace, defined on every ambient matrix. -/
def omaFactorMap {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (A : HSpace N) : HSpace n :=
  fun ij => ∑ a : Fin 2, A (e (ij.1, a), e (ij.2, a))

/-- OMA-shaped second-factor partial trace, defined on every ambient matrix. -/
def omaParameterMap {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (A : HSpace N) : HSpace 1 :=
  fun ab => ∑ i : Fin (n + 1), A (e (i, ab.1), e (i, ab.2))

/-- Flattening commutes definitionally with the OMA-shaped partial traces. -/
lemma omaFactorMap_flattenTensor {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1)) (M : TensorSpace n) :
    omaFactorMap e (flattenTensor e M) = partialTraceLeft M := by
  funext ij
  simp [omaFactorMap, flattenTensor, partialTraceLeft]

lemma omaParameterMap_flattenTensor {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1)) (M : TensorSpace n) :
    omaParameterMap e (flattenTensor e M) = partialTraceRight M := by
  funext ab
  simp [omaParameterMap, flattenTensor, partialTraceRight]


/-- The factor maps demanded by OMA, written as ordinary continuous maps. -/
lemma continuous_omaFactorMap {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1)) :
    Continuous (omaFactorMap e) := by
  refine continuous_pi fun ij => ?_
  exact continuous_finsetSum _ (fun a _ =>
    continuous_apply (e (ij.1, a), e (ij.2, a)))

def omaFactorMapContinuous {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1)) :
    ContinuousMap (HSpace N) (HSpace n) :=
  ⟨omaFactorMap e, continuous_omaFactorMap e⟩

lemma continuous_omaParameterMap {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1)) :
    Continuous (omaParameterMap e) := by
  refine continuous_pi fun ab => ?_
  exact continuous_finsetSum _ (fun i _ =>
    continuous_apply (e (i, ab.1), e (i, ab.2)))

def omaParameterMapContinuous {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1)) :
    ContinuousMap (HSpace N) (HSpace 1) :=
  ⟨omaParameterMap e, continuous_omaParameterMap e⟩

/-- On a flattened tensor product of trace-one projectors, these are exactly
the two factor maps required by the OMA statement. -/
theorem oma_maps_on_tensor_projectors {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (z : Fin (n + 1) → ℂ) (w : Fin 2 → ℂ)
    (hz : normSqSum z ≠ 0) (hw : normSqSum w ≠ 0) :
    omaFactorMap e (flattenTensor e (tensorProduct (projPt z) (projPt w))) = projPt z ∧
    omaParameterMap e (flattenTensor e (tensorProduct (projPt z) (projPt w))) = projPt w := by
  constructor
  · rw [omaFactorMap_flattenTensor]
    exact (partialTraces_recover_projectors z w hz hw).1
  · rw [omaParameterMap_flattenTensor]
    exact (partialTraces_recover_projectors z w hz hw).2

/-- Exact H1 factor-map identities for OMA's flattened Segre vector. -/
theorem oma_maps_on_segre_projector {n N : ℕ}
    (e : Fin (n + 1) × Fin 2 ≃ Fin (N + 1))
    (z : Fin (n + 1) → ℂ) (w : Fin 2 → ℂ)
    (hz : normSqSum z ≠ 0) (hw : normSqSum w ≠ 0) :
    omaFactorMap e (projPt (fun h => z (e.symm h).1 * w (e.symm h).2)) = projPt z ∧
    omaParameterMap e (projPt (fun h => z (e.symm h).1 * w (e.symm h).2)) = projPt w := by
  have hvec : flattenVector e (tensorVector z w) =
      (fun h => z (e.symm h).1 * w (e.symm h).2) := rfl
  have hflat : flattenTensor e (tensorProduct (projPt z) (projPt w)) =
      projPt (fun h => z (e.symm h).1 * w (e.symm h).2) := by
    calc
      _ = flattenTensor e (tensorProjector (tensorVector z w)) := by
        rw [tensorProjector_factor z w hz hw]
      _ = projPt (flattenVector e (tensorVector z w)) :=
        flattenTensor_tensorProjector e (tensorVector z w)
      _ = _ := by rw [hvec]
  rw [← hflat]
  exact oma_maps_on_tensor_projectors e z w hz hw

end SegrePartialTraceBridge
