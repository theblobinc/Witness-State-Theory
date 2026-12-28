import HodgeSphereCoverDeformation

/-! The actual zero-dimensional Euclidean sphere has exactly two discrete
points, and its signed point ordering is matched with the actual boundary
of the standard interval. No homology transport is assumed here. -/

namespace WST.Hodge.SphereZeroModel
open CategoryTheory Convexity
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.IntervalBoundary
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeEuclideanSphere
noncomputable section

abbrev S0 := euclideanSphere 0
abbrev S0Top : TopCat.{0} := TopCat.of S0

theorem sphere0_square (x : S0) : (x.val 0)^2 = 1 := by
  have h : sqSum x.val = 1 := x.property
  simpa [sqSum,Fin.sum_univ_one] using h

theorem sphere0_coordinate (x : S0) : x.val 0 = -1 ∨ x.val 0 = 1 := by
  have h := sphere0_square x
  have he : (x.val 0 + 1) * (x.val 0 - 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp he with h | h
  · left; linarith
  · right; linarith

def sphereVertex (i : Fin 2) : S0 :=
  ⟨fun _ => if i = 0 then (-1 : ℝ) else 1, by
    change sqSum (fun _ : Fin 1 => if i = 0 then (-1 : ℝ) else 1) = 1
    by_cases h : i = 0 <;> simp [sqSum,Fin.sum_univ_one,h]⟩

theorem sphereVertex_zero : (sphereVertex 0).val 0 = -1 := by simp [sphereVertex]
theorem sphereVertex_one : (sphereVertex 1).val 0 = 1 := by simp [sphereVertex]

theorem sphereVertex_injective : Function.Injective sphereVertex := by
  intro i j h
  have he := congrArg (fun x : S0 => x.val 0) h
  rcases finTwo_cases i with rfl | rfl <;> rcases finTwo_cases j with rfl | rfl <;>
    simp [sphereVertex_zero,sphereVertex_one] at he ⊢ <;> norm_num at he

theorem sphereVertex_surjective : Function.Surjective sphereVertex := by
  letI : Subsingleton (Fin (0+1)) := ⟨fun a b => (Fin.eq_zero a).trans (Fin.eq_zero b).symm⟩
  intro x
  rcases sphere0_coordinate x with h | h
  · refine ⟨0,Subtype.ext ?_⟩
    funext i
    have hi : i = (0 : Fin 1) := Subsingleton.elim _ _
    rw [hi,sphereVertex_zero,h]
  · refine ⟨1,Subtype.ext ?_⟩
    funext i
    have hi : i = (0 : Fin 1) := Subsingleton.elim _ _
    rw [hi,sphereVertex_one,h]

local instance : Finite S0 := Finite.of_surjective sphereVertex sphereVertex_surjective
local instance : DiscreteTopology S0 := Finite.instDiscreteTopology
local instance : DiscreteTopology B := boundary_discrete

theorem sphereZero_discrete : DiscreteTopology S0 := inferInstance

def indexEquiv : Fin 2 ≃ S0 :=
  Equiv.ofBijective sphereVertex ⟨sphereVertex_injective,sphereVertex_surjective⟩

def boundaryIndexEquiv : Fin 2 ≃ B :=
  Equiv.ofBijective vertex ⟨vertex_injective,vertex_surjective⟩

def boundarySphereZeroEquiv : B ≃ S0 :=
  boundaryIndexEquiv.symm.trans indexEquiv

def boundarySphereZeroHomeomorph : B ≃ₜ S0 where
  toEquiv := boundarySphereZeroEquiv
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

theorem boundarySphereZero_vertex (i : Fin 2) :
    boundarySphereZeroHomeomorph (vertex i) = sphereVertex i := by
  change indexEquiv (boundaryIndexEquiv.symm (boundaryIndexEquiv i)) = sphereVertex i
  rw [Equiv.symm_apply_apply]
  rfl

#print axioms sphere0_square
#print axioms sphere0_coordinate
#print axioms sphereVertex
#print axioms sphereVertex_zero
#print axioms sphereVertex_one
#print axioms sphereVertex_injective
#print axioms sphereVertex_surjective
#print axioms sphereZero_discrete
#print axioms boundarySphereZeroHomeomorph
#print axioms boundarySphereZero_vertex
end
end WST.Hodge.SphereZeroModel
