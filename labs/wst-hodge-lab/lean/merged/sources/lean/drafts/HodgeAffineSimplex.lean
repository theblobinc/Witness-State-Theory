import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fin.SuccPred

/-! Unqualified draft: actual affine maps between standard topological
simplices, with ordered vertex and first-vertex cone face laws. The
singular representatives are actual continuous maps via
TopCat.toSSetObjEquiv. No claim of full subdivision or excision. -/

namespace WST.Hodge.AffineSimplex
open CategoryTheory Convexity
open scoped BigOperators
noncomputable section

abbrev Δ (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

/-- Generalization of StdSimplex.weights_iConvexComb to distinct index types. -/
lemma affine_weights {I J : Type*} (w : StdSimplex ℝ I)
    (v : I → StdSimplex ℝ J) :
    (iConvexComb w v).weights =
      w.weights.sum (fun i r => r • (v i).weights) := by
  classical
  simp [iConvexComb, Finsupp.sum_mapDomain_index, add_smul]

lemma affine_coord {m n : ℕ} (w : Δ n) (v : Fin (n+1) → Δ m)
    (j : Fin (m+1)) :
    (iConvexComb w v).weights j = ∑ i, w.weights i * (v i).weights j := by
  classical
  rw [affine_weights, Finsupp.sum_fintype _ _ (by simp)]
  simp [Finsupp.coe_finsetSum, Finset.sum_apply, smul_eq_mul]

/-- Ordered points need not be affinely independent: this is a singular
simplex, including degenerate affine simplices. Its entire image stays
in the ambient simplex, since iConvexComb has codomain Δ m. -/
def affineMap {m n : ℕ} (v : Fin (n+1) → Δ m) : C(Δ n, Δ m) where
  toFun w := iConvexComb w v
  continuous_toFun := by
    rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (m+1))).continuous_iff]
    unfold Function.comp
    refine continuous_pi (fun j ↦ ?_)
    simp only [affine_coord]
    fun_prop

lemma affine_vertex {m n : ℕ} (v : Fin (n+1) → Δ m) (i : Fin (n+1)) :
    affineMap v (StdSimplex.single (R := ℝ) i) = v i := by
  change iConvexComb (StdSimplex.single (R := ℝ) i) v = v i
  simp [iConvexComb]

/-- Geometric face insertion of a zero coordinate at j. -/
def faceEmbedding {n : ℕ} (j : Fin (n+2)) : C(Δ n, Δ (n+1)) where
  toFun := StdSimplex.map j.succAbove
  continuous_toFun := StdSimplex.continuous_map ℝ j.succAbove

def deleteVertex {m n : ℕ} (v : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    Fin (n+1) → Δ m := fun i => v (j.succAbove i)

/-- A face is literally affine interpolation on the remaining vertices;
not merely equality of the list of weights at vertices. -/
lemma affine_face {m n : ℕ} (v : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    (affineMap v).comp (faceEmbedding j) = affineMap (deleteVertex v j) := by
  ext w : 1
  change iConvexComb (StdSimplex.map j.succAbove w) v =
    iConvexComb w (fun i => v (j.succAbove i))
  exact iConvexComb_map w j.succAbove v

/-- Cone insertion is ordered with apex first, regardless of whether the
apex lies on the represented affine simplex. -/
def coneVertices {m n : ℕ} (b : Δ m) (v : Fin (n+1) → Δ m) :
    Fin (n+2) → Δ m := Fin.cons b v

lemma cone_delete_zero {m n : ℕ} (b : Δ m) (v : Fin (n+1) → Δ m) :
    deleteVertex (coneVertices b v) 0 = v := by
  funext i
  simp [deleteVertex, coneVertices]

lemma cone_delete_succ {m n : ℕ} (b : Δ m) (v : Fin (n+2) → Δ m)
    (j : Fin (n+2)) :
    deleteVertex (coneVertices b v) j.succ = coneVertices b (deleteVertex v j) := by
  funext i
  refine Fin.cases ?_ (fun k => ?_) i
  · simp [deleteVertex, coneVertices]
  · simp [deleteVertex, coneVertices, Fin.succ_succAbove_succ]

lemma cone_face_zero {m n : ℕ} (b : Δ m) (v : Fin (n+1) → Δ m) :
    (affineMap (coneVertices b v)).comp (faceEmbedding 0) = affineMap v := by
  rw [affine_face, cone_delete_zero]

lemma cone_face_succ {m n : ℕ} (b : Δ m) (v : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    (affineMap (coneVertices b v)).comp (faceEmbedding j.succ) =
      affineMap (coneVertices b (deleteVertex v j)) := by
  rw [affine_face, cone_delete_succ]

/-- Postcomposition by the given actual singular representative. -/
def realized {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+1) → Δ m) : C(Δ n, X) :=
  σ.comp (affineMap v)

lemma realized_image {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+1) → Δ m) : Set.range (realized σ v) ⊆ Set.range σ := by
  rintro y ⟨w, rfl⟩
  exact ⟨affineMap v w, rfl⟩

lemma realized_face {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    (realized σ v).comp (faceEmbedding j) = realized σ (deleteVertex v j) := by
  ext w : 1
  exact congrArg (fun f : C(Δ n, Δ m) => σ (f w)) (affine_face v j)

abbrev SingularSimplex (X : TopCat) (n : ℕ) :=
  (TopCat.toSSet.obj X).obj (Opposite.op (SimplexCategory.mk n))

/-- Convert the actual continuous representative to a singular SSet simplex. -/
def realizeSingular {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+1) → Δ m) : SingularSimplex X n :=
  (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).symm (realized σ v)

lemma realizeSingular_rep {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+1) → Δ m) :
    TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))
      (realizeSingular σ v) = realized σ v := by
  exact Equiv.apply_symm_apply _ _

/-- Transport the explicit face map through the singular representative
equivalences. Identifying this transported operation with the actual
SSet.δ requires a separate naturality lemma for toSSetObjEquiv.
This draft deliberately does not claim that lemma. -/
def representativeFace {n : ℕ} {X : TopCat} (j : Fin (n+2))
    (s : SingularSimplex X (n+1)) : SingularSimplex X n :=
  (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).symm
    ((TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk (n+1))) s).comp
      (faceEmbedding j))

lemma representativeFace_realize {m n : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (v : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    representativeFace j (realizeSingular σ v) = realizeSingular σ (deleteVertex v j) := by
  unfold representativeFace
  rw [realizeSingular_rep, realized_face]
  rfl

#print axioms affine_weights
#print axioms affine_coord
#print axioms affineMap
#print axioms affine_vertex
#print axioms affine_face
#print axioms cone_delete_zero
#print axioms cone_delete_succ
#print axioms cone_face_zero
#print axioms cone_face_succ
#print axioms realized_image
#print axioms realized_face
#print axioms realizeSingular_rep
#print axioms representativeFace_realize

end
end WST.Hodge.AffineSimplex
