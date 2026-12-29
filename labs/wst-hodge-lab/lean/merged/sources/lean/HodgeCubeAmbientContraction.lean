import HodgeCubeRadialHomotopy

/-! Actual ordinary contraction of the closed cube to its center, with
literal interval endpoints and center fixed. This is the ambient
geometric premise for the augmented relative-pair connecting argument;
not by itself a homology calculation. -/

namespace WST.Hodge.CubeAmbientContraction
open CategoryTheory Convexity
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.IntervalBoundary WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair
open WST.Hodge.CubeRadialHomotopy
noncomputable section

def cubeContract (n : ℕ) : C(Δ 1 × Cube (n+1), Cube (n+1)) where
  toFun p i := iConvexComb p.1 (two (p.2 i) (centerCube n i))
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous_iff]
    unfold Function.comp
    refine continuous_pi fun j => ?_
    simp only [affine_coord,two]
    fun_prop

theorem cubeContract_bottom (n : ℕ) (x : Cube (n+1)) :
    cubeContract n (v0,x) = x := by
  funext i
  change iConvexComb v0 (two (x i) (centerCube n i)) = x i
  simp [v0,two]

theorem cubeContract_top (n : ℕ) (x : Cube (n+1)) :
    cubeContract n (v1,x) = centerCube n := by
  funext i
  change iConvexComb v1 (two (x i) (centerCube n i)) = centerCube n i
  simp [v1,two]

theorem cubeContract_fixes_center (n : ℕ) (t : Δ 1) :
    cubeContract n (t,centerCube n) = centerCube n := by
  funext i
  change iConvexComb t (two (centerCube n i) (centerCube n i)) = centerCube n i
  rw [two_same]
  exact iConvexComb_const t _

theorem cubeContract_centered (n : ℕ) (t : Δ 1) (x : Cube (n+1)) (i : Fin (n+1)) :
    centered (cubeContract n (t,x) i) = t.weights 0 * centered (x i) := by
  have h : centered (cubeContract n (t,x) i) =
      t.weights 0 * centered (x i) + t.weights 1 * centered (centerCube n i) := by
    unfold centered
    change 2 * (iConvexComb t (two (x i) (centerCube n i))).weights 1 - 1 = _
    rw [affine_coord,Fin.sum_univ_two]
    change 2 * (t.weights 0 * (x i).weights 1 + t.weights 1 * (centerCube n i).weights 1) - 1 = _
    nlinarith [t.total_fin_two]
  rw [centered_centerCube,mul_zero,add_zero] at h
  exact h

#print axioms cubeContract
#print axioms cubeContract_bottom
#print axioms cubeContract_top
#print axioms cubeContract_fixes_center
#print axioms cubeContract_centered
end
end WST.Hodge.CubeAmbientContraction
