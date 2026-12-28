import HodgeSingularPointCup
import HodgeCubeSignedFaces
/-! Actual ordered coordinate point-difference cup evaluates one on the
identity ordered cube simplex and zero on every other ordered cube
simplex, in every positive dimension.
The step function is discontinuous, which is allowed for ordinary
singular zero-cochains. This is a chain-level normalization only;
the signed chain sum, iterated cup cocycle, collar annihilation,
quotient/homology evaluation and rank-one orientation remain separate. -/
namespace WST.Hodge.CubeCupSimplexEvaluation
open CategoryTheory AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.SingularAlexanderWhitney (Cochain generator)
open WST.Hodge.SingularPointCup (pointVertex orderedPointCup orderedPointCup_eval)
open WST.Hodge.CubeSimplexGeometry
open WST.Hodge.CubeSignedFaces (cubeChainMap signInt)
open WST.Hodge.IntervalPrism (v0 v1)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def cubeStep (d : ℕ) (i : Fin d) (x : cubeTop d) : ℤ :=
  if (1/2 : ℝ)<(x i).weights 1 then 1 else 0

theorem cubeStep_vertex {d : ℕ} (σ : Equiv.Perm (Fin d)) (j : Fin (d+1)) (i : Fin d) :
    cubeStep d i (pointVertex (cubeTop d) (cubeSingular σ) j)=
      if (σ.symm i).val<j.val then 1 else 0 := by
  have h : pointVertex (cubeTop d) (cubeSingular σ) j i =
      if (σ.symm i).val<j.val then v1 else v0 := by
    unfold pointVertex
    rw [cubeSingular_rep]
    exact cube_edge_vertex_unchanged σ j i
  unfold cubeStep
  rw [h]
  by_cases h' : (σ.symm i).val<j.val
  · rw [if_pos h',if_pos h']
    norm_num [v1]
  · rw [if_neg h',if_neg h']
    norm_num [v0]

theorem cubeStep_difference {d : ℕ} (σ : Equiv.Perm (Fin d)) (i : Fin d) :
    cubeStep d i (pointVertex (cubeTop d) (cubeSingular σ) i.succ)-
      cubeStep d i (pointVertex (cubeTop d) (cubeSingular σ) i.castSucc)=
      if σ.symm i=i then 1 else 0 := by
  rw [cubeStep_vertex,cubeStep_vertex]
  change (if (σ.symm i).val < i.val+1 then (1 : ℤ) else 0) -
    (if (σ.symm i).val < i.val then 1 else 0) = if σ.symm i=i then 1 else 0
  by_cases h : σ.symm i=i
  · rw [if_pos h,h]
    simp
  · rw [if_neg h]
    have hn : (σ.symm i).val ≠ i.val := fun hh => h (Fin.ext hh)
    by_cases ht : (σ.symm i).val < i.val
    · have hp : (σ.symm i).val < i.val+1 := by omega
      rw [if_pos hp,if_pos ht]
      norm_num
    · have hp : ¬ (σ.symm i).val < i.val+1 := by omega
      rw [if_neg hp,if_neg ht]
      norm_num

def cubeOrientationCup (n : ℕ) : Cochain (cubeTop (n+1)) (n+1) :=
  orderedPointCup (cubeTop (n+1)) n (cubeStep (n+1))

theorem cube_orientation_simplex_eval (n : ℕ) (σ : Equiv.Perm (Fin (n+1))) :
    cubeOrientationCup n (generator (cubeTop (n+1)) (cubeSingular σ))=
      if σ=1 then 1 else 0 := by
  classical
  unfold cubeOrientationCup
  rw [orderedPointCup_eval]
  have hp : (∏ i : Fin (n+1), (cubeStep (n+1) i
      (pointVertex (cubeTop (n+1)) (cubeSingular σ) i.succ)-
      cubeStep (n+1) i (pointVertex (cubeTop (n+1)) (cubeSingular σ) i.castSucc))) =
      ∏ i : Fin (n+1), (if σ.symm i=i then (1:ℤ) else 0) := by
    apply Finset.prod_congr rfl
    intro i _
    exact cubeStep_difference σ i
  rw [hp]
  by_cases h : σ=1
  · subst σ
    rw [if_pos rfl]
    apply Finset.prod_eq_one
    intro i hi
    have hh : (1 : Equiv.Perm (Fin (n+1))).symm i=i := rfl
    simp [hh]
  · rw [if_neg h]
    have hn : ¬ ∀ i, σ.symm i=i := by
      intro hh
      apply h
      apply Equiv.ext
      intro i
      change σ i=i
      have he := congrArg (fun j => σ j) (hh i)
      rw [σ.apply_symm_apply] at he
      exact he.symm
    obtain ⟨i,hi⟩ := not_forall.mp hn
    apply Finset.prod_eq_zero (Finset.mem_univ i)
    simp [hi]

#print axioms cubeStep_vertex
#print axioms cubeStep_difference
#print axioms cubeOrientationCup
#print axioms cube_orientation_simplex_eval
end
end WST.Hodge.CubeCupSimplexEvaluation
