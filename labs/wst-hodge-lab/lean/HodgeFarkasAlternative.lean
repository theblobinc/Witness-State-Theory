/-
  HodgeFarkasAlternative.lean

  Formalization of the Farkas / Fredholm alternative leaf of the
  wp-hodge-conjecture reduction tree: leaf
  `wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.H3` (hypothesis H3),
  queue rank 8 of the prooffinder queue. The queue-head probe pass
  (PROOFFINDER-PROBE-RESULTS-20261231.md) reclassified this leaf as
  LEAN-DRAFTABLE: unlike the other eight exact-probe leaves it quantifies
  over no varieties; it is the Farkas alternative, equivalently the
  Fredholm alternative, for finitely supported rational linear systems,
  a true universal theorem whose finite content the probe pass verified
  exhaustively on 244 instances (91 solvable with verified solutions,
  153 unsolvable with verified certificates, zero failures, by two
  independent exact implementations on prod3 and vm1).

  The leaf's statement, in its own terms: for all types `S` and `F`, all
  `m`, all face maps `face : S → Fin m → F`, all sets `E ⊆ S` of imposed
  equations, and all rational functions `u : S → ℚ`, if no function
  `φ : F → ℚ` solves the signed face-incidence equations
  `∑ h, (-1)^h * φ (face s h) = u s` for all `s ∈ E`, then there is a
  finitely supported rational function `A` on `S`, supported inside `E`,
  whose signed face-incidence combination vanishes identically while
  `∑ s, A s * u s ≠ 0`. This module proves that statement
  (`farkas_alternative`), the incompatibility of the two alternatives
  (`farkas_not_both`), and the dichotomy form (`farkas_dichotomy`).
  It also proves the classical finite-dimensional matrix form
  (`matrix_farkas`, `matrix_farkas_not_both`): for a rational matrix
  `A` and vector `b`, exactly one of `∃ x, A *ᵥ x = b` and
  `∃ y, y ᵥ* A = 0 ∧ y ⬝ᵥ b ≠ 0` holds.

  What Mathlib supplied: the annihilator separation fact
  `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` and the dual-map
  kernel identity `LinearMap.ker_dualMap_eq_dualAnnihilator_range`
  (Mathlib.LinearAlgebra.Dual), the `Finsupp.linearCombination` API, the
  supported-submodule API `Finsupp.supported`, quotient factorisation
  `Submodule.liftQ` with `LinearMap.quotKerEquivRange`, complements in
  vector spaces `Submodule.exists_isCompl`, and projections
  `Submodule.projectionOnto`. What is proved here: both alternatives,
  by reduction to those ingredients; no new axioms, no `sorry`.
-/

import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.Matrix.Mul

namespace WST.Hodge.Farkas

open Finset
open scoped Matrix

noncomputable section

/-! ## Part A: the finite-dimensional matrix form -/

section MatrixFarkas

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

/-- Every functional on `ι → ℚ` is the pairing with its coordinate values:
`φ v = ∑ i, v i * φ (Pi.single i 1)`. -/
lemma dual_apply_eq_sum (φ : Module.Dual ℚ (ι → ℚ)) (v : ι → ℚ) :
    φ v = ∑ i, v i * φ (Pi.single i 1) := by
  have hv : v = ∑ j, Pi.single j (v j) := by
    funext i
    rw [Finset.sum_apply, Fintype.sum_pi_single]
  conv_lhs => rw [hv, map_sum]
  apply Finset.sum_congr rfl
  intro j _
  have h1 : Pi.single j (v j) = v j • Pi.single j (1 : ℚ) := by
    rw [← Pi.single_smul]; simp
  rw [h1, map_smul, smul_eq_mul]

/-- The Farkas alternative for a finite rational linear system: for a
matrix `A` over `ℚ` and a vector `b`, at least one of solvability of
`A *ᵥ x = b` and existence of a Farkas certificate `y` with
`y ᵥ* A = 0` and `y ⬝ᵥ b ≠ 0` holds. -/
theorem matrix_farkas (A : Matrix ι κ ℚ) (b : ι → ℚ) :
    (∃ x : κ → ℚ, A *ᵥ x = b) ∨
    (∃ y : ι → ℚ, y ᵥ* A = 0 ∧ y ⬝ᵥ b ≠ 0) := by
  by_cases hb : b ∈ LinearMap.range (Matrix.mulVecLin A)
  · left
    obtain ⟨x, hx⟩ := hb
    exact ⟨x, by rw [← hx, Matrix.mulVecLin_apply]⟩
  · right
    have hb' : ¬ ∀ φ : Module.Dual ℚ (ι → ℚ),
        φ ∈ (LinearMap.range (Matrix.mulVecLin A)).dualAnnihilator → φ b = 0 :=
      fun h => hb ((Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff _ _).mp h)
    push_neg at hb'
    obtain ⟨φ, hφ, hbφ⟩ := hb'
    have hφ0 : ∀ w ∈ LinearMap.range (Matrix.mulVecLin A), φ w = 0 :=
      ((Submodule.mem_dualAnnihilator φ).mp hφ)
    refine ⟨fun i => φ (Pi.single i 1), ?_, ?_⟩
    · funext j
      have h1 : φ (A *ᵥ Pi.single j 1) = 0 := by
        have := hφ0 _ (LinearMap.mem_range_self (Matrix.mulVecLin A) (Pi.single j 1))
        rwa [Matrix.mulVecLin_apply] at this
      have h2 : φ (A *ᵥ Pi.single j 1) = ∑ i, φ (Pi.single i 1) * A i j := by
        rw [dual_apply_eq_sum, Matrix.mulVec_single_one]
        apply Finset.sum_congr rfl
        intro i _
        rw [Matrix.col_apply, mul_comm]
      rw [Matrix.vecMul_apply, dotProduct]
      simp only [Matrix.col_apply]
      rw [← h2, h1, Pi.zero_apply]
    · have h2 : φ b = ∑ i, φ (Pi.single i 1) * b i := by
        rw [dual_apply_eq_sum]
        apply Finset.sum_congr rfl
        intro i _
        rw [mul_comm]
      rw [dotProduct, ← h2]
      exact hbφ

/-- The two alternatives of `matrix_farkas` cannot hold simultaneously. -/
theorem matrix_farkas_not_both (A : Matrix ι κ ℚ) (b : ι → ℚ) :
    ¬ ((∃ x : κ → ℚ, A *ᵥ x = b) ∧
      (∃ y : ι → ℚ, y ᵥ* A = 0 ∧ y ⬝ᵥ b ≠ 0)) := by
  rintro ⟨⟨x, hx⟩, ⟨y, hy, hyb⟩⟩
  apply hyb
  rw [← hx, Matrix.dotProduct_mulVec, hy]
  simp [dotProduct]

end MatrixFarkas

/-! ## Part B: the leaf statement (signed face-incidence systems) -/

section Leaf

variable {S F : Type*} [DecidableEq S] [DecidableEq F] {m : ℕ}

/-- The signed face-incidence row of `s`: the finitely supported function
on `F` given by `∑ h, single (face s h) ((-1)^h)`, so that pairing it with
`φ : F → ℚ` gives `∑ h, (-1)^h * φ (face s h)`. -/
def faceRow (face : S → Fin m → F) (s : S) : F →₀ ℚ :=
  ∑ h : Fin m, Finsupp.single (face s h) ((-1 : ℚ) ^ (h : ℕ))

/-- Pairing a face row with `φ` gives the signed face-incidence sum. -/
lemma linearCombination_faceRow (φ : F → ℚ) (face : S → Fin m → F) (s : S) :
    Finsupp.linearCombination ℚ φ (faceRow face s)
      = ∑ h : Fin m, (-1 : ℚ) ^ (h : ℕ) * φ (face s h) := by
  rw [faceRow, map_sum]
  apply Finset.sum_congr rfl
  intro h _
  rw [Finsupp.linearCombination_single, smul_eq_mul]

/-- Pointwise form of the certificate's vanishing condition:
the combined row `∑ s, A s • faceRow s` is identically zero iff at every
`f : F` the signed incidence sum `∑ s ∈ A.support, A s * (faceRow s) f`
vanishes. -/
lemma linearCombination_faceRow_eq_zero_iff (face : S → Fin m → F) (A : S →₀ ℚ) :
    Finsupp.linearCombination ℚ (faceRow face) A = 0 ↔
      ∀ f : F, ∑ s ∈ A.support, A s * (faceRow face s) f = 0 := by
  constructor
  · intro h f
    have hf := (Finsupp.ext_iff.mp h) f
    rw [Finsupp.linearCombination_apply, Finsupp.sum_apply] at hf
    rw [Finsupp.zero_apply] at hf
    rw [← hf]
    apply Finset.sum_congr rfl
    intro s _
    show A s * (faceRow face s) f = (A s • faceRow face s) f
    rw [Finsupp.smul_apply, smul_eq_mul]
  · intro h
    ext f
    rw [Finsupp.linearCombination_apply, Finsupp.sum_apply, Finsupp.zero_apply]
    rw [← h f]
    apply Finset.sum_congr rfl
    intro s _
    show (A s • faceRow face s) f = A s * (faceRow face s) f
    rw [Finsupp.smul_apply, smul_eq_mul]

/-- Two linear functionals out of `S →₀ ℚ` that agree after composition:
if `ψ` is a linear functional on `F →₀ ℚ` and `w : S → (F →₀ ℚ)`, then
`ψ ∘ (linearCombination ℚ w) = linearCombination ℚ (ψ ∘ w)`. -/
lemma linearCombination_comp_apply (ψ : (F →₀ ℚ) →ₗ[ℚ] ℚ) (w : S → (F →₀ ℚ))
    (A : S →₀ ℚ) :
    ψ (Finsupp.linearCombination ℚ w A)
      = Finsupp.linearCombination ℚ (fun s => ψ (w s)) A := by
  have h : ψ.comp (Finsupp.linearCombination ℚ w)
      = Finsupp.linearCombination ℚ (fun s => ψ (w s)) := by
    apply Finsupp.basisSingleOne.ext
    intro s
    simp [Finsupp.linearCombination_single]
  exact congrFun (congrArg DFunLike.coe h) A

/-- A linear functional on `F →₀ ℚ` is the `linearCombination` of its
values on the coordinate singles. -/
lemma linearCombination_single_values (Λ : (F →₀ ℚ) →ₗ[ℚ] ℚ) :
    Finsupp.linearCombination ℚ (fun f => Λ (Finsupp.single f 1)) = Λ := by
  apply Finsupp.basisSingleOne.ext
  intro f
  simp [Finsupp.linearCombination_single]

/-- The dichotomy behind the leaf: for every face map, every set `E` of
imposed equations and every `u`, either the signed face-incidence system
has a solution `φ` (stated via the pairing `linearCombination ℚ φ` against
the face rows; `linearCombination_faceRow` unfolds this to the signed
sum), or a finitely supported Farkas certificate exists. -/
theorem farkas_dichotomy (face : S → Fin m → F) (E : Set S) (u : S → ℚ) :
    (∃ φ : F → ℚ, ∀ s ∈ E,
        Finsupp.linearCombination ℚ φ (faceRow face s) = u s) ∨
    (∃ A : S →₀ ℚ, ↑A.support ⊆ E ∧
      Finsupp.linearCombination ℚ (faceRow face) A = 0 ∧
      Finsupp.linearCombination ℚ u A ≠ 0) := by
  classical
  set D : Submodule ℚ (S →₀ ℚ) := Finsupp.supported ℚ ℚ E with hD
  set LD : D →ₗ[ℚ] (F →₀ ℚ) :=
    (Finsupp.linearCombination ℚ (faceRow face)).comp D.subtype with hLD
  set gD : D →ₗ[ℚ] ℚ := (Finsupp.linearCombination ℚ u).comp D.subtype with hgD
  by_cases hcert : ∃ A : D, LD A = 0 ∧ gD A ≠ 0
  · right
    obtain ⟨⟨A, hA⟩, hL0, hg0⟩ := hcert
    refine ⟨A, ?_, ?_, ?_⟩
    · rwa [hD, Finsupp.mem_supported] at hA
    · exact hL0
    · exact hg0
  · left
    have hker : LinearMap.ker LD ≤ LinearMap.ker gD := by
      intro c hc
      rw [LinearMap.mem_ker] at hc ⊢
      by_contra hne
      exact hcert ⟨c, hc, hne⟩
    set Λ : (LinearMap.range LD) →ₗ[ℚ] ℚ :=
      ((LinearMap.ker LD).liftQ gD hker).comp
        (LinearMap.quotKerEquivRange LD).symm.toLinearMap with hΛ
    have hΛ_apply : ∀ c : D,
        Λ ⟨LD c, LinearMap.mem_range_self LD c⟩ = gD c := by
      intro c
      have hsymm : (LinearMap.quotKerEquivRange LD).symm
            ⟨LD c, LinearMap.mem_range_self LD c⟩ = Submodule.Quotient.mk c := by
        rw [LinearMap.quotKerEquivRange_symm_apply_image, Submodule.mkQ_apply]
      rw [hΛ, LinearMap.comp_apply, LinearEquiv.coe_coe, hsymm, Submodule.liftQ_apply]
    obtain ⟨W', hW'⟩ := (LinearMap.range LD).exists_isCompl
    set Λt : (F →₀ ℚ) →ₗ[ℚ] ℚ :=
      Λ.comp ((LinearMap.range LD).projectionOnto W' hW') with hΛt
    refine ⟨fun f => Λt (Finsupp.single f 1), ?_⟩
    intro s hs
    have hsingle : Finsupp.single s 1 ∈ D := by
      rw [hD]
      exact Finsupp.single_mem_supported ℚ 1 hs
    have hrow : LD ⟨Finsupp.single s 1, hsingle⟩ = faceRow face s := by
      show (Finsupp.linearCombination ℚ (faceRow face)) (Finsupp.single s 1)
          = faceRow face s
      rw [Finsupp.linearCombination_single, one_smul]
    have hmem : faceRow face s ∈ LinearMap.range LD :=
      ⟨⟨Finsupp.single s 1, hsingle⟩, hrow⟩
    have heq : (⟨LD ⟨Finsupp.single s 1, hsingle⟩,
        LinearMap.mem_range_self LD ⟨Finsupp.single s 1, hsingle⟩⟩ :
        LinearMap.range LD) = ⟨faceRow face s, hmem⟩ := Subtype.ext hrow
    rw [linearCombination_single_values]
    show Λt (faceRow face s) = u s
    rw [hΛt, LinearMap.comp_apply,
      Submodule.projectionOnto_apply_of_mem_left hW' hmem, ← heq, hΛ_apply]
    show (Finsupp.linearCombination ℚ u) (Finsupp.single s 1) = u s
    rw [Finsupp.linearCombination_single, one_smul]

/-- The leaf statement itself: if the signed face-incidence system has
no solution on `E`, then a finitely supported Farkas certificate
supported inside `E` exists. -/
theorem farkas_alternative (face : S → Fin m → F) (E : Set S) (u : S → ℚ)
    (h : ¬ ∃ φ : F → ℚ, ∀ s ∈ E,
        ∑ h : Fin m, (-1 : ℚ) ^ (h : ℕ) * φ (face s h) = u s) :
    ∃ A : S →₀ ℚ, ↑A.support ⊆ E ∧
      Finsupp.linearCombination ℚ (faceRow face) A = 0 ∧
      Finsupp.linearCombination ℚ u A ≠ 0 := by
  rcases farkas_dichotomy face E u with ⟨φ, hφ⟩ | hcert
  · exfalso
    apply h
    refine ⟨φ, fun s hs => ?_⟩
    have h1 := hφ s hs
    rwa [linearCombination_faceRow] at h1
  · exact hcert

/-- The two alternatives cannot hold simultaneously: pairing a solution
with a certificate forces `∑ s, A s * u s = 0`. -/
theorem farkas_not_both (face : S → Fin m → F) (E : Set S) (u : S → ℚ) :
    ¬ ((∃ φ : F → ℚ, ∀ s ∈ E,
        ∑ h : Fin m, (-1 : ℚ) ^ (h : ℕ) * φ (face s h) = u s) ∧
      (∃ A : S →₀ ℚ, ↑A.support ⊆ E ∧
        Finsupp.linearCombination ℚ (faceRow face) A = 0 ∧
        Finsupp.linearCombination ℚ u A ≠ 0)) := by
  rintro ⟨⟨φ, hφ⟩, ⟨A, hsupp, hL0, hg0⟩⟩
  apply hg0
  have key : Finsupp.linearCombination ℚ u A
      = Finsupp.linearCombination ℚ φ
          (Finsupp.linearCombination ℚ (faceRow face) A) := by
    rw [linearCombination_comp_apply, Finsupp.linearCombination_apply,
      Finsupp.linearCombination_apply]
    apply Finsupp.sum_congr
    intro s hs
    rw [smul_eq_mul, smul_eq_mul, linearCombination_faceRow]
    exact congrArg (fun t => A s * t) (hφ s (hsupp hs)).symm
  rw [key, hL0, map_zero]

end Leaf

end

#print axioms matrix_farkas
#print axioms matrix_farkas_not_both
#print axioms farkas_dichotomy
#print axioms farkas_alternative
#print axioms farkas_not_both

end WST.Hodge.Farkas
