import HodgeAffineSubdivisionChainMap

/-! Canonical affine substitution and actual global integral
singular-chain subdivision endomorphism. The homotopy, mesh and
small-chain/excision comparison are separate gates. -/

namespace WST.Hodge.SingularSubdivisionMap
open CategoryTheory CategoryTheory.Limits AlgebraicTopology Convexity
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.AffineSubdivision WST.Hodge.AffineSubdivisionChainMap
noncomputable section

/-- Standard simplex vertices as actual point masses. -/
def canonicalVertices (n : ℕ) : Fin (n+1) → Δ n :=
  StdSimplex.single (R := ℝ)

lemma canonical_affine (n : ℕ) :
    affineMap (canonicalVertices n) = ContinuousMap.id (Δ n) := by
  ext w : 1
  exact StdSimplex.iConvexComb_single w

lemma canonical_face_affine {n : ℕ} (j : Fin (n+2)) :
    affineMap (deleteVertex (canonicalVertices (n+1)) j) = faceEmbedding j := by
  rw [← affine_face, canonical_affine]
  ext w : 1
  rfl

/-- Substitution of affine coordinates uses actual convex-combination
associativity, for arbitrary (including degenerate) vertex tuples. -/
lemma affine_comp_value {l m n : ℕ}
    (a : Fin (m+1) → Δ l) (v : Fin (n+1) → Δ m) (w : Δ n) :
    affineMap a (affineMap v w) =
      affineMap (fun i => affineMap a (v i)) w :=
  (iConvexComb_assoc w v a).symm

lemma affine_comp {l m n : ℕ}
    (a : Fin (m+1) → Δ l) (v : Fin (n+1) → Δ m) :
    (affineMap a).comp (affineMap v) =
      affineMap (fun i => affineMap a (v i)) := by
  ext w : 1
  exact affine_comp_value a v w

lemma center_substitution {l m n : ℕ}
    (a : Fin (m+1) → Δ l) (v : Fin (n+1) → Δ m) :
    affineMap a (center v) = center (fun i => affineMap a (v i)) :=
  affine_comp_value a v (uniformWeights n)

/-- Each recursively constructed signed subdivision piece commutes
with affine substitution; its coefficient is independent of the tuple. -/
theorem piece_substitution {l m : ℕ} (a : Fin (m+1) → Δ l) :
    ∀ (n : ℕ) (v : Fin (n+1) → Δ m) (p : PieceIndex n),
      (fun i => affineMap a (piece m n v p i)) =
        piece l n (fun i => affineMap a (v i)) p := by
  intro n
  induction n with
  | zero =>
    intro v p
    rfl
  | succ n ih =>
    intro v p
    funext i
    refine Fin.cases ?_ (fun k => ?_) i
    · change affineMap a (coneVertices (center v)
          (piece m n (deleteVertex v p.1) p.2) 0) =
        coneVertices (center (fun i => affineMap a (v i)))
          (piece l n (deleteVertex (fun i => affineMap a (v i)) p.1) p.2) 0
      simp [coneVertices, center_substitution]
    · change affineMap a (coneVertices (center v)
          (piece m n (deleteVertex v p.1) p.2) k.succ) =
        coneVertices (center (fun i => affineMap a (v i)))
          (piece l n (deleteVertex (fun i => affineMap a (v i)) p.1) p.2) k.succ
      simp only [coneVertices, Fin.cons_succ]
      exact congrFun (ih (deleteVertex v p.1) p.2) k

/-- Subdivision of an actual continuous representative commutes with
affine precomposition. This is the missing face-natural substitution
needed to extend the generator identity to all singular chains. -/
theorem subdivision_substitution {l m n : ℕ} {X : TopCat}
    (σ : C(Δ l, X)) (a : Fin (m+1) → Δ l) (v : Fin (n+1) → Δ m) :
    subdividedChain (σ.comp (affineMap a)) n v =
      subdividedChain σ n (fun i => affineMap a (v i)) := by
  unfold subdividedChain
  apply Finset.sum_congr rfl
  intro p _
  have h :
      realizeSingular (σ.comp (affineMap a)) (piece m n v p) =
      realizeSingular σ (piece l n (fun i => affineMap a (v i)) p) := by
    apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).injective
    simp only [realizeSingular_rep]
    ext w : 1
    change σ (affineMap a (affineMap (piece m n v p) w)) =
      σ (affineMap (piece l n (fun i => affineMap a (v i)) p) w)
    rw [affine_comp_value, piece_substitution]
  rw [h]

/-- The actual continuous representative of a singular-set face. -/
lemma representative_delta {n : ℕ} {X : TopCat}
    (s : SingularSimplex X (n+1)) (j : Fin (n+2)) :
    TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))
        ((singularSet X).δ j s) =
      (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk (n+1))) s).comp
        (faceEmbedding j) := by
  rw [← representativeFace_eq_delta]
  exact Equiv.apply_symm_apply _ _

/-- Image of an actual singular generator under barycentric subdivision. -/
def globalGenerator {X : TopCat} (n : ℕ) (s : SingularSimplex X n) :
    Coeff ⟶ Ch X n :=
  subdividedChain (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
    n (canonicalVertices n)

lemma globalGenerator_zero {X : TopCat} (s : SingularSimplex X 0) :
    globalGenerator 0 s = gen s := by
  unfold globalGenerator
  rw [subdivision_zero]
  congr 1
  apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk 0))).injective
  rw [realizeSingular_rep]
  unfold realized
  rw [canonical_affine]
  ext w : 1
  rfl

/-- The canonical-generator boundary formula, with the right side now
literally the subdivision of the actual singular faces. -/
theorem globalGenerator_boundary {X : TopCat} {n : ℕ}
    (s : SingularSimplex X (n+1)) :
    globalGenerator (n+1) s ≫ (chains X).d (n+1) n =
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val • globalGenerator n ((singularSet X).δ j s) := by
  unfold globalGenerator
  rw [subdivision_boundary_all]
  apply Finset.sum_congr rfl
  intro j _
  let σ := TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk (n+1))) s
  let a := deleteVertex (canonicalVertices (n+1)) j
  have ht : (fun i => affineMap a (canonicalVertices n i)) = a := by
    funext i
    exact affine_vertex a i
  have h := subdivision_substitution σ a (canonicalVertices n)
  rw [ht] at h
  have hf : affineMap a = faceEmbedding j := canonical_face_affine j
  rw [hf] at h
  rw [representative_delta]
  exact congrArg (fun t : Coeff ⟶ Ch X n => (-1 : ℤ)^j.val • t) h.symm

/-- Actual coproduct linear extension; no choice of a decomposition of
arbitrary singular chains is required. -/
def subdivisionAt (X : TopCat) (n : ℕ) : Ch X n ⟶ Ch X n :=
  Sigma.desc (fun s => globalGenerator n s)

lemma gen_subdivisionAt {X : TopCat} (n : ℕ) (s : SingularSimplex X n) :
    gen s ≫ subdivisionAt X n = globalGenerator n s := by
  unfold subdivisionAt gen
  exact Sigma.ι_comp_desc _ _

/-- The linear extension commutes with the actual differential. -/
theorem subdivisionAt_comm (X : TopCat) (n : ℕ) :
    subdivisionAt X (n+1) ≫ (chains X).d (n+1) n =
      (chains X).d (n+1) n ≫ subdivisionAt X n := by
  apply SSet.chainComplex_hom_ext
  intro s
  change gen s ≫ (subdivisionAt X (n+1) ≫ (chains X).d (n+1) n) =
    gen s ≫ ((chains X).d (n+1) n ≫ subdivisionAt X n)
  rw [← Category.assoc, gen_subdivisionAt, globalGenerator_boundary]
  rw [← Category.assoc]
  unfold gen
  rw [SSet.ιChainComplex_d, Preadditive.sum_comp]
  simp_rw [Preadditive.zsmul_comp]
  apply Finset.sum_congr rfl
  intro j _
  exact congrArg (fun t : Coeff ⟶ Ch X n => (-1 : ℤ)^j.val • t)
    (gen_subdivisionAt n ((singularSet X).δ j s)).symm

theorem subdivisionAt_zero (X : TopCat) :
    subdivisionAt X 0 = 𝟙 (Ch X 0) := by
  apply SSet.chainComplex_hom_ext
  intro s
  change gen s ≫ subdivisionAt X 0 = gen s ≫ 𝟙 (Ch X 0)
  rw [gen_subdivisionAt, globalGenerator_zero, Category.comp_id]

/-- Barycentric subdivision as a genuine endomorphism of the actual
integral singular chain complex of an arbitrary topological space. -/
def singularSubdivision (X : TopCat) : chains X ⟶ chains X :=
  ChainComplex.ofHom (subdivisionAt X) (subdivisionAt_comm X)

#print axioms canonical_affine
#print axioms canonical_face_affine
#print axioms affine_comp_value
#print axioms affine_comp
#print axioms center_substitution
#print axioms piece_substitution
#print axioms subdivision_substitution
#print axioms representative_delta
#print axioms globalGenerator_zero
#print axioms globalGenerator_boundary
#print axioms gen_subdivisionAt
#print axioms subdivisionAt_comm
#print axioms subdivisionAt_zero
#print axioms singularSubdivision

end
end WST.Hodge.SingularSubdivisionMap
