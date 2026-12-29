import HodgeCubeCupSimplexEvaluation
/-! The genuine signed permutation cube chain evaluates +1 against the
qualified actual ordered coordinate cup. This is a chain-level
normalization, not yet a cocycle/quotient/homology assertion. -/
namespace WST.Hodge.CubeCupChainEvaluation
open CategoryTheory AlgebraicTopology
open scoped BigOperators
open WST.Hodge.SingularAlexanderWhitney (Coeff Chains Cochain singularSet generator)
open WST.Hodge.CubeSimplexGeometry (cubeTop cubeSingular)
open WST.Hodge.CubeSignedFaces (cubeChainMap signInt)
open WST.Hodge.CubeCupSimplexEvaluation (cubeOrientationCup cube_orientation_simplex_eval)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def cubeChainValue (n : ℕ) : Chains (cubeTop (n+1)) (n+1) :=
  (cubeChainMap (n+1) : Coeff ⟶ Chains (cubeTop (n+1)) (n+1)) (1 : ℤ)

theorem cubeChainValue_sum (n : ℕ) :
    cubeChainValue n =
      ∑ σ : Equiv.Perm (Fin (n+1)), signInt σ •
        generator (cubeTop (n+1)) (cubeSingular σ) := by
  let g : Equiv.Perm (Fin (n+1)) → (Coeff ⟶ Chains (cubeTop (n+1)) (n+1)) :=
    fun σ => (singularSet (cubeTop (n+1))).ιChainComplex (R := Coeff) (cubeSingular σ)
  have hm : (cubeChainMap (n+1) : Coeff ⟶ Chains (cubeTop (n+1)) (n+1)) =
      ∑ σ, signInt σ • g σ := rfl
  let ev : (Coeff ⟶ Chains (cubeTop (n+1)) (n+1)) →+ Chains (cubeTop (n+1)) (n+1) :=
    { toFun := fun g => g (1 : ℤ)
      map_zero' := rfl
      map_add' := fun a b => rfl }
  change ev (cubeChainMap (n+1)) = _
  rw [hm,map_sum]
  apply Finset.sum_congr rfl
  intro σ hσ
  exact map_zsmul ev (signInt σ) (g σ)

theorem cube_orientation_chain_value_eval (n : ℕ) :
    cubeOrientationCup n (cubeChainValue n)=1 := by
  classical
  let f : Cochain (cubeTop (n+1)) (n+1) := cubeOrientationCup n
  change f.hom (cubeChainValue n)=1
  rw [cubeChainValue_sum,map_sum]
  simp only [map_zsmul]
  change (∑ σ : Equiv.Perm (Fin (n+1)), signInt σ •
    cubeOrientationCup n (generator (cubeTop (n+1)) (cubeSingular σ)))=1
  simp only [cube_orientation_simplex_eval]
  rw [Finset.sum_eq_single (1 : Equiv.Perm (Fin (n+1)))]
  · have h : cubeOrientationCup n (generator (cubeTop (n+1)) (cubeSingular (1 : Equiv.Perm (Fin (n+1)))))=1 :=
      (cube_orientation_simplex_eval n 1).trans (if_pos rfl)
    rw [h]
    simp [signInt]
  · intro σ hs hne
    have h : cubeOrientationCup n (generator (cubeTop (n+1)) (cubeSingular σ))=0 :=
      (cube_orientation_simplex_eval n σ).trans (if_neg hne)
    rw [h,smul_zero]
  · simp

theorem cube_orientation_chain_eval (n : ℕ) :
    (cubeChainMap (n+1) ≫ cubeOrientationCup n) (1 : ℤ)=1 :=
  cube_orientation_chain_value_eval n

#print axioms cubeChainValue_sum
#print axioms cube_orientation_chain_value_eval
#print axioms cube_orientation_chain_eval
end
end WST.Hodge.CubeCupChainEvaluation
