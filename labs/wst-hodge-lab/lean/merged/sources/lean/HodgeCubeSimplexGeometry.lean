import HodgeIntervalPrism

/-! Unqualified draft: actual ordered simplex maps into a real product cube, uniformly in
dimension. A permutation orders the coordinate increments. Deleting the
interior vertex between two adjacent increments leaves literally the
same actual continuous singular face when those positions are exchanged.
Deleting either endpoint yields a continuous map into the corresponding
coordinate face. The signed sum cancellation and collar cochain
comparison are separate; no higher fundamental generator is asserted. -/
namespace WST.Hodge.CubeSimplexGeometry
open CategoryTheory AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.IntervalPrism
noncomputable section

abbrev Cube (d : ℕ) := Fin d → Δ 1
abbrev cubeTop (d : ℕ) : TopCat.{0} := TopCat.of (Cube d)

def cubeVertex {d : ℕ} (σ : Equiv.Perm (Fin d)) (j : Fin (d+1)) : Cube d :=
  fun i => if (σ.symm i).val < j.val then v1 else v0

def cubeAffine {d n : ℕ} (v : Fin (n+1) → Cube d) : C(Δ n,Cube d) where
  toFun w i := affineMap (fun k => v k i) w
  continuous_toFun := continuous_pi fun i => (affineMap (fun k => v k i)).continuous

theorem cubeAffine_vertex {d n : ℕ} (v : Fin (n+1) → Cube d) (j : Fin (n+1)) :
    cubeAffine v (StdSimplex.single j) = v j := by
  funext i
  exact affine_vertex (fun k => v k i) j

def cubeDelete {d n : ℕ} (v : Fin (n+2) → Cube d) (j : Fin (n+2)) :
    Fin (n+1) → Cube d := fun k => v (j.succAbove k)

theorem cubeAffine_face {d n : ℕ} (v : Fin (n+2) → Cube d) (j : Fin (n+2)) :
    (cubeAffine v).comp (faceEmbedding j) = cubeAffine (cubeDelete v j) := by
  ext w : 1
  funext i
  exact congrArg (fun f : C(Δ n,Δ 1) => f w) (affine_face (fun k => v k i) j)

def cubeRepresentative {d : ℕ} (σ : Equiv.Perm (Fin d)) : C(Δ d,Cube d) :=
  cubeAffine (cubeVertex σ)

def cubeSingular {d : ℕ} (σ : Equiv.Perm (Fin d)) : SingularSimplex (cubeTop d) d :=
  (TopCat.toSSetObjEquiv (cubeTop d) (Opposite.op (SimplexCategory.mk d))).symm
    (cubeRepresentative σ)

theorem cubeSingular_rep {d : ℕ} (σ : Equiv.Perm (Fin d)) :
    TopCat.toSSetObjEquiv (cubeTop d) (Opposite.op (SimplexCategory.mk d)) (cubeSingular σ) =
      cubeRepresentative σ := Equiv.apply_symm_apply _ _

theorem cube_edge_vertex_unchanged {d : ℕ} (σ : Equiv.Perm (Fin d)) (j : Fin (d+1))
    (i : Fin d) :
    cubeRepresentative σ (StdSimplex.single j) i =
      if (σ.symm i).val < j.val then v1 else v0 := by
  exact congrFun (cubeAffine_vertex (cubeVertex σ) j) i

-- Exchange the two positions, not the coordinate labels in the target.
def swapPositions {d : ℕ} (σ : Equiv.Perm (Fin d)) (p q : Fin d) :
    Equiv.Perm (Fin d) := (Equiv.swap p q).trans σ

theorem swapPositions_symm {d : ℕ} (σ : Equiv.Perm (Fin d)) (p q i : Fin d) :
    (swapPositions σ p q).symm i = Equiv.swap p q (σ.symm i) := by
  simp [swapPositions,Equiv.symm_swap]

theorem swap_threshold {d : ℕ} (p q a : Fin d) (k : Fin (d+1))
    (hnext : p.val + 1 = q.val) (hk : k.val ≠ q.val) :
    (Equiv.swap p q a).val < k.val ↔ a.val < k.val := by
  by_cases h : a = p
  · subst a
    rw [Equiv.swap_apply_left]
    omega
  by_cases h' : a = q
  · subst a
    rw [Equiv.swap_apply_right]
    omega
  rw [Equiv.swap_apply_of_ne_of_ne h h']

theorem cube_delete_adjacent {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) (p q : Fin (n+1))
    (j : Fin (n+2)) (hnext : p.val + 1 = q.val) (hj : j.val = q.val) :
    cubeDelete (cubeVertex (swapPositions σ p q)) j =
      cubeDelete (cubeVertex σ) j := by
  funext k i
  have hk : (j.succAbove k).val ≠ q.val := by
    intro he
    exact Fin.succAbove_ne j k (Fin.ext (he.trans hj.symm))
  simp only [cubeDelete,cubeVertex,swapPositions_symm]
  have h := swap_threshold p q (σ.symm i) (j.succAbove k) hnext hk
  by_cases hh : (σ.symm i).val < (j.succAbove k).val
  · rw [if_pos (h.mpr hh),if_pos hh]
  · rw [if_neg (fun e => hh (h.mp e)),if_neg hh]

theorem interior_faces_equal {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) (p q : Fin (n+1))
    (j : Fin (n+2)) (hnext : p.val + 1 = q.val) (hj : j.val = q.val) :
    (singularSet (cubeTop (n+1))).δ j (cubeSingular (swapPositions σ p q)) =
      (singularSet (cubeTop (n+1))).δ j (cubeSingular σ) := by
  rw [← representativeFace_eq_delta,← representativeFace_eq_delta]
  apply (TopCat.toSSetObjEquiv (cubeTop (n+1))
    (Opposite.op (SimplexCategory.mk n))).injective
  simp only [representativeFace,Equiv.apply_symm_apply]
  change (TopCat.toSSetObjEquiv (cubeTop (n+1)) (Opposite.op (SimplexCategory.mk (n+1)))
      (cubeSingular (swapPositions σ p q))).comp (faceEmbedding j) =
    (TopCat.toSSetObjEquiv (cubeTop (n+1)) (Opposite.op (SimplexCategory.mk (n+1)))
      (cubeSingular σ)).comp (faceEmbedding j)
  rw [cubeSingular_rep,cubeSingular_rep]
  unfold cubeRepresentative
  rw [cubeAffine_face,cubeAffine_face,cube_delete_adjacent σ p q j hnext hj]

-- The two actual coordinate faces of the cube.
def plusFace {d : ℕ} (i : Fin d) : Set (cubeTop d) := {x | x i = v1}
def minusFace {d : ℕ} (i : Fin d) : Set (cubeTop d) := {x | x i = v0}

theorem endpoint_initial_vertex {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) (k : Fin (n+1)) :
    cubeVertex σ ((0 : Fin (n+2)).succAbove k) (σ 0) = v1 := by
  simp [cubeVertex]

theorem endpoint_final_vertex {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) (k : Fin (n+1)) :
    cubeVertex σ ((Fin.last (n+1)).succAbove k) (σ (Fin.last n)) = v0 := by
  unfold cubeVertex
  apply if_neg
  rw [σ.symm_apply_apply,Fin.succAbove_last_apply]
  change ¬ n < k.val
  exact Nat.not_lt.mpr (Nat.le_of_lt_succ k.isLt)

theorem initial_face_support {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) (w : Δ n) :
    cubeRepresentative σ (faceEmbedding 0 w) ∈ plusFace (σ 0) := by
  have h := congrArg (fun f : C(Δ n,Cube (n+1)) => f w (σ 0))
    (cubeAffine_face (cubeVertex σ) (0 : Fin (n+2)))
  change cubeAffine (cubeVertex σ) (faceEmbedding 0 w) (σ 0) = cubeAffine (cubeDelete (cubeVertex σ) 0) w (σ 0) at h
  change cubeAffine (cubeVertex σ) (faceEmbedding 0 w) (σ 0) = v1
  rw [h]
  change affineMap (fun k => cubeVertex σ ((0 : Fin (n+2)).succAbove k) (σ 0)) w = v1
  have hv : (fun k : Fin (n+1) => cubeVertex σ ((0 : Fin (n+2)).succAbove k) (σ 0)) =
      fun _ => v1 := funext (endpoint_initial_vertex σ)
  rw [hv]
  exact iConvexComb_const w v1

theorem final_face_support {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) (w : Δ n) :
    cubeRepresentative σ (faceEmbedding (Fin.last (n+1)) w) ∈ minusFace (σ (Fin.last n)) := by
  have h := congrArg (fun f : C(Δ n,Cube (n+1)) => f w (σ (Fin.last n)))
    (cubeAffine_face (cubeVertex σ) (Fin.last (n+1)))
  change cubeAffine (cubeVertex σ) (faceEmbedding (Fin.last (n+1)) w) (σ (Fin.last n)) = cubeAffine (cubeDelete (cubeVertex σ) (Fin.last (n+1))) w (σ (Fin.last n)) at h
  change cubeAffine (cubeVertex σ) (faceEmbedding (Fin.last (n+1)) w) (σ (Fin.last n)) = v0
  rw [h]
  change affineMap (fun k => cubeVertex σ ((Fin.last (n+1)).succAbove k) (σ (Fin.last n))) w = v0
  have hv : (fun k : Fin (n+1) => cubeVertex σ ((Fin.last (n+1)).succAbove k) (σ (Fin.last n))) =
      fun _ => v0 := funext (endpoint_final_vertex σ)
  rw [hv]
  exact iConvexComb_const w v0

#print axioms cubeAffine
#print axioms cubeAffine_vertex
#print axioms cubeAffine_face
#print axioms cubeSingular_rep
#print axioms cube_edge_vertex_unchanged
#print axioms swapPositions_symm
#print axioms swap_threshold
#print axioms cube_delete_adjacent
#print axioms interior_faces_equal
#print axioms endpoint_initial_vertex
#print axioms endpoint_final_vertex
#print axioms initial_face_support
#print axioms final_face_support
end
end WST.Hodge.CubeSimplexGeometry
