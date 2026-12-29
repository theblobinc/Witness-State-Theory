import HodgeAffineSimplex
import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Colimits

/-! Actual singular-simplex coface compatibility and affine-cone
boundary in integral singular chains. Qualification is recorded
separately. No assertion of arbitrary cone on all singular simplices,
recursive barycentric subdivision, small chains or excision. -/

namespace WST.Hodge.AffineSingularBoundary
open CategoryTheory AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex
noncomputable section

abbrev singularSet (X : TopCat) := TopCat.toSSet.obj X

/-- The transported representative face is the actual singular-set
coface action, definitionally precomposition with the topological
simplex map inserting zero at j. -/
theorem representativeFace_eq_delta {n : ℕ} {X : TopCat} (j : Fin (n+2))
    (s : SingularSimplex X (n+1)) :
    representativeFace j s = (singularSet X).δ j s := by
  apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).injective
  simp only [representativeFace, Equiv.apply_symm_apply]
  ext w : 1
  rfl

theorem actual_affine_face {m n : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (v : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    (singularSet X).δ j (realizeSingular σ v) =
      realizeSingular σ (deleteVertex v j) := by
  rw [← representativeFace_eq_delta]
  exact representativeFace_realize σ v j

theorem actual_cone_face_zero {m n : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (b : Δ m) (v : Fin (n+1) → Δ m) :
    (singularSet X).δ 0 (realizeSingular σ (coneVertices b v)) =
      realizeSingular σ v := by
  rw [actual_affine_face, cone_delete_zero]

theorem actual_cone_face_succ {m n : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (b : Δ m) (v : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    (singularSet X).δ j.succ (realizeSingular σ (coneVertices b v)) =
      realizeSingular σ (coneVertices b (deleteVertex v j)) := by
  rw [actual_affine_face, cone_delete_succ]

abbrev Coeff := ModuleCat.of ℤ ℤ
abbrev chains (X : TopCat) := (singularSet X).chainComplex Coeff
abbrev Ch (X : TopCat) (n : ℕ) := (chains X).X n

/-- The actual free integral singular chain generator as morphism
from Z. Its value at 1 gives the underlying chain. -/
def gen {X : TopCat} {n : ℕ} (s : SingularSimplex X n) : Coeff ⟶ Ch X n :=
  (singularSet X).ιChainComplex s

/-- Exact boundary of a first-apex affine cone after postcomposition
with the original actual continuous singular representative. Works
without affine independence of the vertex list. Degree n+1 >= 1. -/
theorem actual_cone_boundary {m n : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (b : Δ m) (v : Fin (n+2) → Δ m) :
    gen (realizeSingular σ (coneVertices b v)) ≫ (chains X).d (n+2) (n+1) =
      gen (realizeSingular σ v) -
        ∑ j : Fin (n+2), (-1 : ℤ)^j.val •
          gen (realizeSingular σ (coneVertices b (deleteVertex v j))) := by
  unfold gen
  rw [SSet.ιChainComplex_d, Fin.sum_univ_succ]
  simp only [actual_cone_face_zero, actual_cone_face_succ, Fin.val_zero,
    pow_zero, one_zsmul, Fin.val_succ, pow_succ, mul_neg, mul_one,
    neg_smul, Finset.sum_neg_distrib, sub_eq_add_neg]

/-- Linear extension of the literal cone boundary to any finite
weighted list of affine simplices of the same ambient simplex.
No formal choice of a vertex-list representative of an arbitrary
singular chain is assumed. -/
theorem finite_actual_cone_boundary {m n : ℕ} {X : TopCat} {A : Type*}
    [Fintype A] (σ : C(Δ m, X)) (b : Δ m)
    (v : A → Fin (n+2) → Δ m) (c : A → ℤ) :
    (∑ a, c a • gen (realizeSingular σ (coneVertices b (v a)))) ≫
      (chains X).d (n+2) (n+1) =
    ∑ a, c a • (gen (realizeSingular σ (v a)) -
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val •
        gen (realizeSingular σ (coneVertices b (deleteVertex (v a) j)))) := by
  rw [Preadditive.sum_comp]
  apply Finset.sum_congr rfl
  intro a _
  rw [Preadditive.zsmul_comp, actual_cone_boundary]

#print axioms representativeFace_eq_delta
#print axioms actual_affine_face
#print axioms actual_cone_face_zero
#print axioms actual_cone_face_succ
#print axioms actual_cone_boundary
#print axioms finite_actual_cone_boundary

end
end WST.Hodge.AffineSingularBoundary
