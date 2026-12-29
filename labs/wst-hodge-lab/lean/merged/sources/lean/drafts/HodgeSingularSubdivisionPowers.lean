import HodgeSingularSubdivisionMap
import HodgeAffineSubdivisionMesh

/-! Literal finite expansion of powers of the actual singular-chain
subdivision map, with the already-qualified coordinate mesh bound
attached to every resulting affine tuple. Compactness/Lebesgue,
finite support of arbitrary chains, smallness and excision are separate. -/

namespace WST.Hodge.SingularSubdivisionPowers
open CategoryTheory AlgebraicTopology
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.AffineSubdivision WST.Hodge.SingularSubdivisionMap
open WST.Hodge.AffineSubdivisionMesh
noncomputable section

/-- Finite index for a sequence of N literal piece choices. -/
def PathIndex (n : ℕ) : ℕ → Type
  | 0 => Unit
  | N+1 => PathIndex n N × PieceIndex n

instance pathIndexFintype (n : ℕ) : (N : ℕ) → Fintype (PathIndex n N)
  | 0 => inferInstanceAs (Fintype Unit)
  | N+1 =>
    letI := pathIndexFintype n N
    inferInstanceAs (Fintype (PathIndex n N × PieceIndex n))

/-- Coefficient of the literal path, the product of its signed piece weights. -/
def pathWeight (n : ℕ) : (N : ℕ) → PathIndex n N → ℤ
  | 0, _ => 1
  | N+1, p => pathWeight n N p.1 * pieceWeight n p.2

/-- Exact affine vertex tuple after a finite path of piece refinements. -/
def pathTuple (m n : ℕ) : (N : ℕ) → (Fin (n+1) → Δ m) →
    PathIndex n N → (Fin (n+1) → Δ m)
  | 0, v, _ => v
  | N+1, v, p => piece m n (pathTuple m n N v p.1) p.2

/-- Global actual subdivision power as repeated composition of the
qualified singular-chain endomorphism. -/
def subdivisionPower (X : TopCat) : ℕ → (chains X ⟶ chains X)
  | 0 => 𝟙 (chains X)
  | N+1 => subdivisionPower X N ≫ singularSubdivision X

lemma subdivisionPower_zero_f (X : TopCat) (n : ℕ) :
    (subdivisionPower X 0).f n = 𝟙 (Ch X n) := rfl

lemma subdivisionPower_succ_f (X : TopCat) (n N : ℕ) :
    (subdivisionPower X (N+1)).f n =
      (subdivisionPower X N).f n ≫ subdivisionAt X n := rfl

/-- Actual subdivision of an affine singular representative is precisely
the literal recursive subdivision of its ordered vertex tuple. -/
lemma globalGenerator_realize {m n : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (v : Fin (n+1) → Δ m) :
    globalGenerator n (realizeSingular σ v) = subdividedChain σ n v := by
  unfold globalGenerator
  rw [realizeSingular_rep]
  unfold realized
  rw [subdivision_substitution]
  have h : (fun i => affineMap v (canonicalVertices n i)) = v := by
    funext i
    exact affine_vertex v i
  rw [h]

/-- Exact equality in the actual singular chain object, expressed as
morphisms out of Z, for every iteration count and arbitrary actual
continuous postcomposition. The right side is a finite sum with each
literal path's exact signed product coefficient. -/
theorem power_expansion {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+1) → Δ m) :
    ∀ N : ℕ,
      gen (realizeSingular σ v) ≫ (subdivisionPower X N).f n =
        ∑ p : PathIndex n N, pathWeight n N p •
          gen (realizeSingular σ (pathTuple m n N v p)) := by
  intro N
  induction N with
  | zero =>
    rw [subdivisionPower_zero_f, Category.comp_id]
    change _ = ∑ _ : Unit, (1 : ℤ) • gen (realizeSingular σ v)
    simp
  | succ N ih =>
    rw [subdivisionPower_succ_f, ← Category.assoc, ih, Preadditive.sum_comp]
    simp_rw [Preadditive.zsmul_comp, gen_subdivisionAt, globalGenerator_realize,
      subdividedChain, Finset.smul_sum, ← mul_smul]
    change (∑ p : PathIndex n N, ∑ q : PieceIndex n,
      (pathWeight n N p * pieceWeight n q) •
        gen (realizeSingular σ (piece m n (pathTuple m n N v p) q))) =
      ∑ r : PathIndex n N × PieceIndex n,
        (pathWeight n N r.1 * pieceWeight n r.2) •
          gen (realizeSingular σ (piece m n (pathTuple m n N v r.1) r.2))
    rw [Fintype.sum_prod_type]

/-- The true singular generator is the realization of its own actual
continuous representative on canonical ordered vertices. -/
lemma singular_canonical_realize {X : TopCat} {n : ℕ} (s : SingularSimplex X n) :
    realizeSingular (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
      (canonicalVertices n) = s := by
  apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).injective
  rw [realizeSingular_rep]
  unfold realized
  rw [canonical_affine]
  ext w : 1
  rfl

/-- Exact actual S^N expansion for every singular generator. -/
theorem singular_power_expansion {X : TopCat} {n : ℕ}
    (s : SingularSimplex X n) (N : ℕ) :
    gen s ≫ (subdivisionPower X N).f n =
      ∑ p : PathIndex n N, pathWeight n N p •
        gen (realizeSingular
          (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
          (pathTuple n n N (canonicalVertices n) p)) := by
  have h := power_expansion
    (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
      (canonicalVertices n) N
  rw [singular_canonical_realize] at h
  exact h

/-- Attach the geometric contraction to the very same finite tuple
index used by the actual chain expansion, not an unrelated path model. -/
theorem pathTuple_mesh {m n : ℕ} (v : Fin (n+1) → Δ m) (D : ℝ)
    (hD : 0 ≤ D) (h : diamBound v D) :
    ∀ (N : ℕ) (p : PathIndex n N),
      diamBound (pathTuple m n N v p) (meshFactor n ^ N * D) := by
  intro N
  induction N with
  | zero =>
    intro p
    simpa [pathTuple] using h
  | succ N ih =>
    intro p
    have hD' : 0 ≤ meshFactor n ^ N * D :=
      mul_nonneg (pow_nonneg (meshFactor_nonneg n) N) hD
    have hp := piece_mesh n (pathTuple m n N v p.1) _ hD' (ih p.1) p.2
    simpa [pathTuple, pow_succ, mul_assoc, mul_left_comm, mul_comm] using hp

/-- Whole coordinate diameter of every actual canonical path image. -/
theorem canonical_path_image_mesh (n N : ℕ) (p : PathIndex n N)
    (w w' : Δ n) (k : Fin (n+1)) :
    |(affineMap (pathTuple n n N (canonicalVertices n) p) w).weights k -
        (affineMap (pathTuple n n N (canonicalVertices n) p) w').weights k| ≤
      meshFactor n ^ N := by
  have h := pathTuple_mesh (canonicalVertices n) 1 zero_le_one
    (initial_diamBound (canonicalVertices n)) N p
  simpa using affine_diameter (pathTuple n n N (canonicalVertices n) p)
    (meshFactor n ^ N * 1) h w w' k

#print axioms pathIndexFintype
#print axioms pathWeight
#print axioms pathTuple
#print axioms subdivisionPower_zero_f
#print axioms subdivisionPower_succ_f
#print axioms globalGenerator_realize
#print axioms power_expansion
#print axioms singular_canonical_realize
#print axioms singular_power_expansion
#print axioms pathTuple_mesh
#print axioms canonical_path_image_mesh

end
end WST.Hodge.SingularSubdivisionPowers
