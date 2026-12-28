import HodgeCubeSimplexGeometry
import Mathlib.GroupTheory.Perm.Sign

/-! Draft: actual signed cubical chain interior-face cancellation and
literal endpoint coordinate-face representatives. This module depends
on the separately staged actual cube geometry and Mathlib permutation
sign, and remains unqualified until an exact cluster receipt exists.
No finite-cover comparison, upper-dimensional generator, cup product
or Thom claim. -/
namespace WST.Hodge.CubeSignedFaces
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.CubeSimplexGeometry
noncomputable section

def signInt {d : ℕ} (σ : Equiv.Perm (Fin d)) : ℤ :=
  (Equiv.Perm.sign σ : ℤ)

theorem swap_sign {d : ℕ} (σ : Equiv.Perm (Fin d)) (p q : Fin d) (hpq : p ≠ q) :
    signInt (swapPositions σ p q) = - signInt σ := by
  unfold signInt swapPositions
  rw [Equiv.Perm.sign_trans,Equiv.Perm.sign_swap hpq]
  simp

theorem swap_twice {d : ℕ} (σ : Equiv.Perm (Fin d)) (p q : Fin d) :
    swapPositions (swapPositions σ p q) p q = σ := by
  ext i
  simp [swapPositions,Equiv.swap_apply_self]

theorem swap_ne_self {d : ℕ} (σ : Equiv.Perm (Fin d)) (p q : Fin d) (hpq : p ≠ q) :
    swapPositions σ p q ≠ σ := by
  intro h
  have h1 := congrArg (fun f : Equiv.Perm (Fin d) => f p) h
  change σ (Equiv.swap p q p) = σ p at h1
  rw [Equiv.swap_apply_left] at h1
  exact hpq (σ.injective h1).symm

-- Actual singular chain coefficient morphism for the signed cube.
def cubeChainMap (d : ℕ) : Coeff ⟶ (absC (cubeTop d)).X d :=
  ∑ σ : Equiv.Perm (Fin d), signInt σ • absGen (cubeSingular σ)

def signedFaceSum {n : ℕ} (j : Fin (n+2)) : Coeff ⟶ (absC (cubeTop (n+1))).X n :=
  ∑ σ : Equiv.Perm (Fin (n+1)), signInt σ •
    absGen ((singularSet (cubeTop (n+1))).δ j (cubeSingular σ))

theorem interior_signed_face_zero_of_adjacent {n : ℕ} (p q : Fin (n+1))
    (j : Fin (n+2)) (hnext : p.val + 1 = q.val) (hj : j.val = q.val) :
    signedFaceSum j = 0 := by
  classical
  have hpq : p ≠ q := by intro h; rw [h] at hnext; omega
  unfold signedFaceSum
  refine Finset.sum_ninvolution (fun σ => swapPositions σ p q) ?_ ?_ ?_ ?_
  · intro σ
    rw [swap_sign σ p q hpq,interior_faces_equal σ p q j hnext hj]
    simp
  · intro σ _
    exact swap_ne_self σ p q hpq
  · intro σ
    simp
  · intro σ
    exact swap_twice σ p q

theorem interior_signed_face_zero {n : ℕ} (j : Fin (n+2))
    (h0 : 0 < j.val) (hn : j.val < n+1) : signedFaceSum j = 0 := by
  let p : Fin (n+1) := ⟨j.val-1,by omega⟩
  let q : Fin (n+1) := ⟨j.val,hn⟩
  exact interior_signed_face_zero_of_adjacent p q j (by change j.val-1+1=j.val; omega) rfl

theorem cubeChain_boundary (n : ℕ) :
    cubeChainMap (n+1) ≫ (absC (cubeTop (n+1))).d (n+1) n =
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val • signedFaceSum j := by
  unfold cubeChainMap signedFaceSum
  simp only [Preadditive.sum_comp,Preadditive.zsmul_comp,absGen_boundary,
    Finset.smul_sum,smul_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro σ _
  rw [mul_comm]

-- Actual lifted endpoints of the actual singular cube simplex.
def initialLiftRep {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    C(Δ n,TopCat.of (plusFace (σ 0))) :=
  ⟨fun w => ⟨cubeRepresentative σ (faceEmbedding 0 w),initial_face_support σ w⟩,
    ((cubeRepresentative σ).comp (faceEmbedding 0)).continuous.subtype_mk _⟩

def finalLiftRep {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    C(Δ n,TopCat.of (minusFace (σ (Fin.last n)))) :=
  ⟨fun w => ⟨cubeRepresentative σ (faceEmbedding (Fin.last (n+1)) w),final_face_support σ w⟩,
    ((cubeRepresentative σ).comp (faceEmbedding (Fin.last (n+1)))).continuous.subtype_mk _⟩

def initialLift {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    SingularSimplex (TopCat.of (plusFace (σ 0))) n :=
  (TopCat.toSSetObjEquiv _ (Opposite.op (SimplexCategory.mk n))).symm (initialLiftRep σ)

def finalLift {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    SingularSimplex (TopCat.of (minusFace (σ (Fin.last n)))) n :=
  (TopCat.toSSetObjEquiv _ (Opposite.op (SimplexCategory.mk n))).symm (finalLiftRep σ)

theorem initial_actual_face_projects {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    (TopCat.toSSet.map (inclusion (cubeTop (n+1)) (plusFace (σ 0)))).app
        (Opposite.op (SimplexCategory.mk n)) (initialLift σ) =
      (singularSet (cubeTop (n+1))).δ 0 (cubeSingular σ) := by
  rw [← representativeFace_eq_delta]
  apply (TopCat.toSSetObjEquiv (cubeTop (n+1)) (Opposite.op (SimplexCategory.mk n))).injective
  rw [representative_postcomp]
  simp only [initialLift,representativeFace,Equiv.apply_symm_apply]
  change (inclusion (cubeTop (n+1)) (plusFace (σ 0))).hom.comp (initialLiftRep σ) =
    (TopCat.toSSetObjEquiv (cubeTop (n+1)) (Opposite.op (SimplexCategory.mk (n+1)))
      (cubeSingular σ)).comp (faceEmbedding 0)
  rw [cubeSingular_rep]
  ext w : 1
  rfl

theorem final_actual_face_projects {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    (TopCat.toSSet.map (inclusion (cubeTop (n+1)) (minusFace (σ (Fin.last n))))).app
        (Opposite.op (SimplexCategory.mk n)) (finalLift σ) =
      (singularSet (cubeTop (n+1))).δ (Fin.last (n+1)) (cubeSingular σ) := by
  rw [← representativeFace_eq_delta]
  apply (TopCat.toSSetObjEquiv (cubeTop (n+1)) (Opposite.op (SimplexCategory.mk n))).injective
  rw [representative_postcomp]
  simp only [finalLift,representativeFace,Equiv.apply_symm_apply]
  change (inclusion (cubeTop (n+1)) (minusFace (σ (Fin.last n)))).hom.comp (finalLiftRep σ) =
    (TopCat.toSSetObjEquiv (cubeTop (n+1)) (Opposite.op (SimplexCategory.mk (n+1)))
      (cubeSingular σ)).comp (faceEmbedding (Fin.last (n+1)))
  rw [cubeSingular_rep]
  ext w : 1
  rfl

theorem initial_chain_factor {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    absGen ((singularSet (cubeTop (n+1))).δ 0 (cubeSingular σ)) =
      absGen (initialLift σ) ≫ inc (cubeTop (n+1)) (plusFace (σ 0)) n := by
  rw [← initial_actual_face_projects]
  exact (absGen_map (inclusion (cubeTop (n+1)) (plusFace (σ 0))) n (initialLift σ)).symm

theorem final_chain_factor {n : ℕ} (σ : Equiv.Perm (Fin (n+1))) :
    absGen ((singularSet (cubeTop (n+1))).δ (Fin.last (n+1)) (cubeSingular σ)) =
      absGen (finalLift σ) ≫ inc (cubeTop (n+1)) (minusFace (σ (Fin.last n))) n := by
  rw [← final_actual_face_projects]
  exact (absGen_map (inclusion (cubeTop (n+1)) (minusFace (σ (Fin.last n)))) n (finalLift σ)).symm

#print axioms swap_sign
#print axioms swap_twice
#print axioms swap_ne_self
#print axioms interior_signed_face_zero_of_adjacent
#print axioms interior_signed_face_zero
#print axioms cubeChain_boundary
#print axioms initial_actual_face_projects
#print axioms final_actual_face_projects
#print axioms initial_chain_factor
#print axioms final_chain_factor
end
end WST.Hodge.CubeSignedFaces
