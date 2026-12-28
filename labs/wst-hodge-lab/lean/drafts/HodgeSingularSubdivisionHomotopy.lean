import HodgeAffineSubdivisionHomotopy
import Mathlib.Algebra.Homology.Homotopy

/-! Actual global singular subdivision homotopy, from affine
substitution of the recursive finite cone evaluator and its canonical
generator equation. No mesh, small-chain, excision or geometry claim. -/

namespace WST.Hodge.SingularSubdivisionHomotopy
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.AffineSubdivision WST.Hodge.AffineSubdivisionChainMap
open WST.Hodge.SingularSubdivisionMap WST.Hodge.AffineSubdivisionHomotopy
noncomputable section

/-- Apply an actual affine simplex map to every point of a tuple. -/
def mapTuple {l m n : ℕ} (a : Tuple l m) (v : Tuple m n) : Tuple l n :=
  fun i => affineMap a (v i)

lemma mapTuple_delete {l m n : ℕ} (a : Tuple l m) (v : Tuple m (n+1))
    (j : Fin (n+2)) :
    mapTuple a (deleteVertex v j) = deleteVertex (mapTuple a v) j := rfl

lemma mapTuple_cone {l m n : ℕ} (a : Tuple l m) (b : Δ m) (v : Tuple m n) :
    mapTuple a (coneVertices b v) = coneVertices (affineMap a b) (mapTuple a v) := by
  funext i
  refine Fin.cases ?_ (fun k => ?_) i
  · simp [mapTuple, coneVertices]
  · simp [mapTuple, coneVertices]

lemma mapTuple_center {l m n : ℕ} (a : Tuple l m) (v : Tuple m n) :
    affineMap a (center v) = center (mapTuple a v) :=
  center_substitution a v

lemma coneEval_substitution {l m n : ℕ} {M : Type*}
    (a : Tuple l m) (b : Δ m) (F : Evaluator l (n+1) M) :
    coneEval b (F ∘ mapTuple a) =
      coneEval (affineMap a b) F ∘ mapTuple a := by
  funext w
  change F (mapTuple a (coneVertices b w)) =
    F (coneVertices (affineMap a b) (mapTuple a w))
  rw [mapTuple_cone]

lemma evalSubdivision_substitution {l m n : ℕ} {M : Type*} [AddCommGroup M]
    (a : Tuple l m) (v : Tuple m n) (F : Evaluator l n M) :
    evalSubdivision n v (F ∘ mapTuple a) =
      evalSubdivision n (mapTuple a v) F := by
  unfold evalSubdivision
  apply Finset.sum_congr rfl
  intro p _
  change pieceWeight n p • F (mapTuple a (piece m n v p)) =
    pieceWeight n p • F (piece l n (mapTuple a v) p)
  unfold mapTuple
  rw [piece_substitution]

/-- The recursive cone evaluator is affine-substitution natural in
every dimension. This is proved at ordered tuple level before
applying any evaluation into chains. -/
theorem evalT_substitution {l m : ℕ} {M : Type*} [AddCommGroup M]
    (a : Tuple l m) :
    ∀ (n : ℕ) (v : Tuple m n) (F : Evaluator l (n+1) M),
      evalT n v (F ∘ mapTuple a) = evalT n (mapTuple a v) F := by
  intro n
  induction n with
  | zero =>
    intro v F
    simp [evalT_zero]
  | succ n ih =>
    intro v F
    rw [evalT_succ, evalT_succ, coneEval_substitution, mapTuple_center,
      evalSubdivision_substitution]
    have hb :
        boundaryEval (fun w => evalT n w (coneEval (center (mapTuple a v)) F ∘ mapTuple a)) v =
        boundaryEval (fun w => evalT n w (coneEval (center (mapTuple a v)) F)) (mapTuple a v) := by
      unfold boundaryEval
      apply Finset.sum_congr rfl
      intro j _
      exact congrArg (fun c : M => (-1 : ℤ)^j.val • c)
        (ih (deleteVertex v j) (coneEval (center (mapTuple a v)) F))
    rw [hb] <;> rfl

/-- Affine precomposition of the original continuous singular
representative commutes with the actual affine homotopy evaluation. -/
theorem affineHomotopy_substitution {l m n : ℕ} {X : TopCat}
    (σ : C(Δ l, X)) (a : Tuple l m) (v : Tuple m n) :
    affineHomotopy (σ.comp (affineMap a)) n v =
      affineHomotopy σ n (mapTuple a v) := by
  unfold affineHomotopy
  have h : (fun w : Tuple m (n+1) => gen (realizeSingular (σ.comp (affineMap a)) w)) =
      (fun w : Tuple l (n+1) => gen (realizeSingular σ w)) ∘ mapTuple a := by
    funext w
    change gen (realizeSingular (σ.comp (affineMap a)) w) =
      gen (realizeSingular σ (mapTuple a w))
    congr 1
    apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk (n+1)))).injective
    simp only [realizeSingular_rep]
    ext x : 1
    change σ (affineMap a (affineMap w x)) = σ (affineMap (mapTuple a w) x)
    rw [affine_comp_value] <;> rfl
  rw [h, evalT_substitution]

lemma canonical_realize {X : TopCat} (n : ℕ) (s : SingularSimplex X n) :
    realizeSingular (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
      (canonicalVertices n) = s := by
  apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).injective
  rw [realizeSingular_rep]
  unfold realized
  rw [canonical_affine]
  ext w : 1
  rfl

/-- Homotopy on an actual singular generator, obtained by evaluation
on the canonical standard-simplex ordered vertices. -/
def homotopyGenerator {X : TopCat} (n : ℕ) (s : SingularSimplex X n) :
    Coeff ⟶ Ch X (n+1) :=
  affineHomotopy (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
    n (canonicalVertices n)

lemma homotopyGenerator_zero {X : TopCat} (s : SingularSimplex X 0) :
    homotopyGenerator 0 s = 0 := rfl

/-- Canonical face substitution replaces the affine face homotopy
exactly with the homotopy of the actual singular-set face. -/
lemma homotopyGenerator_face {X : TopCat} {n : ℕ}
    (s : SingularSimplex X (n+1)) (j : Fin (n+2)) :
    affineHomotopy
        (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk (n+1))) s)
        n (deleteVertex (canonicalVertices (n+1)) j) =
      homotopyGenerator n ((singularSet X).δ j s) := by
  let σ := TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk (n+1))) s
  let a := deleteVertex (canonicalVertices (n+1)) j
  have ht : mapTuple a (canonicalVertices n) = a := by
    funext i
    exact affine_vertex a i
  have h := affineHomotopy_substitution σ a (canonicalVertices n)
  rw [ht] at h
  have hf : affineMap a = faceEmbedding j := canonical_face_affine j
  rw [hf] at h
  unfold homotopyGenerator
  rw [representative_delta]
  exact h.symm

theorem homotopyGenerator_boundary {X : TopCat} {n : ℕ}
    (s : SingularSimplex X (n+1)) :
    homotopyGenerator (n+1) s ≫ (chains X).d (n+2) (n+1) =
      globalGenerator (n+1) s - gen s -
        ∑ j : Fin (n+2), (-1 : ℤ)^j.val • homotopyGenerator n ((singularSet X).δ j s) := by
  unfold homotopyGenerator
  rw [affineHomotopy_boundary, canonical_realize]
  unfold globalGenerator
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  exact congrArg (fun f : Coeff ⟶ Ch X (n+1) => (-1 : ℤ)^j.val • f)
    (homotopyGenerator_face s j)

/-- Actual coproduct linear extension of the degree-raising maps. -/
def homotopyAt (X : TopCat) (n : ℕ) : Ch X n ⟶ Ch X (n+1) :=
  Sigma.desc (fun s => homotopyGenerator n s)

lemma gen_homotopyAt {X : TopCat} (n : ℕ) (s : SingularSimplex X n) :
    gen s ≫ homotopyAt X n = homotopyGenerator n s := by
  unfold homotopyAt gen
  exact Sigma.ι_comp_desc _ _

theorem homotopyAt_zero (X : TopCat) : homotopyAt X 0 = 0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  change gen s ≫ homotopyAt X 0 = gen s ≫ 0
  rw [gen_homotopyAt, homotopyGenerator_zero, comp_zero]

/-- Actual all-positive-degree homotopy equation in the singular
chain objects after linear extension. -/
theorem homotopyAt_comm (X : TopCat) (n : ℕ) :
    homotopyAt X (n+1) ≫ (chains X).d (n+2) (n+1) +
        (chains X).d (n+1) n ≫ homotopyAt X n =
      subdivisionAt X (n+1) - 𝟙 (Ch X (n+1)) := by
  apply SSet.chainComplex_hom_ext
  intro s
  change gen s ≫ (homotopyAt X (n+1) ≫ (chains X).d (n+2) (n+1) +
      (chains X).d (n+1) n ≫ homotopyAt X n) =
    gen s ≫ (subdivisionAt X (n+1) - 𝟙 (Ch X (n+1)))
  simp only [Preadditive.comp_add, Preadditive.comp_sub, Category.comp_id]
  rw [← Category.assoc, gen_homotopyAt, homotopyGenerator_boundary, gen_subdivisionAt]
  have h : gen s ≫ ((chains X).d (n+1) n ≫ homotopyAt X n) =
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val • homotopyGenerator n ((singularSet X).δ j s) := by
    rw [← Category.assoc]
    unfold gen
    rw [SSet.ιChainComplex_d, Preadditive.sum_comp]
    simp_rw [Preadditive.zsmul_comp]
    apply Finset.sum_congr rfl
    intro j _
    exact congrArg (fun f : Coeff ⟶ Ch X (n+1) => (-1 : ℤ)^j.val • f)
      (gen_homotopyAt n ((singularSet X).δ j s))
  rw [h]
  abel

theorem homotopyAt_comm_zero (X : TopCat) :
    homotopyAt X 0 ≫ (chains X).d 1 0 = subdivisionAt X 0 - 𝟙 (Ch X 0) := by
  rw [homotopyAt_zero, subdivisionAt_zero, zero_comp, sub_self]

/-- A full two-index homotopy family: non-adjacent entries are zero. -/
def homotopyFamily (X : TopCat) (i j : ℕ) : Ch X i ⟶ Ch X j :=
  if h : j = i+1 then by subst j; exact homotopyAt X i
  else 0

lemma homotopyFamily_adjacent (X : TopCat) (n : ℕ) :
    homotopyFamily X n (n+1) = homotopyAt X n := by
  simp [homotopyFamily]

/-- Genuine Mathlib chain homotopy between actual barycentric
subdivision and the identity of the integral singular chain complex. -/
def singularSubdivisionHomotopy (X : TopCat) :
    Homotopy (singularSubdivision X) (𝟙 (chains X)) where
  hom := homotopyFamily X
  zero i j h := by
    have hh : j ≠ i+1 := by
      intro hj
      apply h
      simp [ComplexShape.down_Rel, hj]
    simp [homotopyFamily, hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex, Homotopy.prevD_chainComplex,
        homotopyFamily_adjacent]
      change subdivisionAt X 0 = 0 + homotopyAt X 0 ≫ (chains X).d 1 0 + 𝟙 (Ch X 0)
      rw [homotopyAt_zero, subdivisionAt_zero]
      simp
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex,
        homotopyFamily_adjacent, homotopyFamily_adjacent]
      change subdivisionAt X (n+1) =
        (chains X).d (n+1) n ≫ homotopyAt X n +
          homotopyAt X (n+1) ≫ (chains X).d (n+2) (n+1) + 𝟙 (Ch X (n+1))
      calc
        _ = (subdivisionAt X (n+1) - 𝟙 (Ch X (n+1))) + 𝟙 (Ch X (n+1)) := by abel
        _ = _ := by rw [← homotopyAt_comm]; abel

#print axioms mapTuple_delete
#print axioms mapTuple_cone
#print axioms mapTuple_center
#print axioms coneEval_substitution
#print axioms evalSubdivision_substitution
#print axioms evalT_substitution
#print axioms affineHomotopy_substitution
#print axioms canonical_realize
#print axioms homotopyGenerator_zero
#print axioms homotopyGenerator_face
#print axioms homotopyGenerator_boundary
#print axioms gen_homotopyAt
#print axioms homotopyAt_zero
#print axioms homotopyAt_comm
#print axioms homotopyAt_comm_zero
#print axioms homotopyFamily_adjacent
#print axioms singularSubdivisionHomotopy

end
end WST.Hodge.SingularSubdivisionHomotopy
