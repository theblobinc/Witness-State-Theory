import HodgeComplexElementaryWord
import Mathlib.LinearAlgebra.Matrix.Transvection

/-! Every invertible finite complex matrix has a typed elementary word;
in particular, actual overlap coefficient maps admit puncture-preserving
paths from the identity. Geometric local homology compatibility is separate. -/
namespace WST.Hodge.ComplexElementaryWord
open WST.Hodge.ComplexElementaryPath
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatRatioRemainder
open WST.Hodge.FermatChartTransition WST.Hodge.FermatTransitionOrientation
open Matrix Set Function Topology
noncomputable section
variable {n : ℕ}

theorem wordMatrix_append (a b : List (Elementary n)) :
    wordMatrix (a ++ b) = wordMatrix a * wordMatrix b := by
  induction a with
  | nil => simp [wordMatrix]
  | cons e es ih => simp [wordMatrix, ih, Matrix.mul_assoc]

theorem opMatrix_add_transvection (i j : Fin n) (hij : i ≠ j) (c : ℂ) :
    opMatrix (.add i j hij c) = Matrix.transvection i j c := by
  rw [← Matrix.updateRow_eq_transvection]
  ext r s
  by_cases hr : r = i
  · subst r
    simp [opMatrix, unitRow, Matrix.updateRow_self, Matrix.one_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, eq_comm]
  · simp [opMatrix, unitRow, Matrix.updateRow_ne, hr, Ne.symm hr, Matrix.one_apply, eq_comm]

theorem opMatrix_scale_diagonal (i : Fin n) (c : ℂ) (hc : c ≠ 0) :
    opMatrix (.scale i c hc) = Matrix.diagonal (fun r => if r = i then c else 1) := by
  ext r s
  by_cases hr : r = i
  · subst r
    by_cases hs : s = i
    · subst s; simp [opMatrix, unitRow]
    · simp [opMatrix, unitRow, Matrix.diagonal_apply_ne _ (Ne.symm hs), hs]
  · by_cases hs : s = r
    · subst s; simp [opMatrix, unitRow, hr]
    · simp [opMatrix, unitRow, Matrix.diagonal_apply_ne _ (Ne.symm hs), hr, hs]

theorem diagonal_partial_word (D : Fin n → ℂ) (hD : ∀ i, D i ≠ 0) (s : Finset (Fin n)) :
    ∃ es : List (Elementary n), wordMatrix es = Matrix.diagonal (fun i => if i ∈ s then D i else 1) := by
  induction s using Finset.induction_on with
  | empty => exact ⟨[], by simp [wordMatrix]⟩
  | @insert i s hi ih =>
    obtain ⟨es, he⟩ := ih
    refine ⟨Elementary.scale i (D i) (hD i) :: es, ?_⟩
    rw [wordMatrix, opMatrix_scale_diagonal, he, Matrix.diagonal_mul_diagonal]
    congr 1
    funext j
    by_cases hj : j = i
    · subst j; simp [hi]
    · simp [hj]

theorem invertible_diagonal_word (D : Fin n → ℂ) (hD : (Matrix.diagonal D).det ≠ 0) :
    ∃ es : List (Elementary n), wordMatrix es = Matrix.diagonal D := by
  have hn : ∀ i, D i ≠ 0 := by
    intro i h
    apply hD
    rw [Matrix.det_diagonal]
    exact Finset.prod_eq_zero (Finset.mem_univ i) h
  simpa using diagonal_partial_word D hn Finset.univ

theorem invertible_matrix_word (M : Matrix (Fin n) (Fin n) ℂ) (hM : M.det ≠ 0) :
    ∃ es : List (Elementary n), wordMatrix es = M := by
  apply Matrix.diagonal_transvection_induction_of_det_ne_zero (fun A => ∃ es : List (Elementary n), wordMatrix es = A) M hM
  · exact invertible_diagonal_word
  · intro t
    refine ⟨[Elementary.add t.i t.j t.hij t.c], ?_⟩
    simp [wordMatrix, Matrix.TransvectionStruct.toMatrix, opMatrix_add_transvection]
  · intro A B _ _ hA hB
    obtain ⟨a, ha⟩ := hA
    obtain ⟨b, hb⟩ := hB
    exact ⟨a ++ b, by rw [wordMatrix_append, ha, hb]⟩

theorem actualCoefficient_unconditional_word_path {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b) :
    ∃ H : ℝ × V → V, Continuous H ∧ (∀ h, H (0,h) = h) ∧
      (∀ h, H (1,h) = transitionLinear hjk hlm a v.val h) ∧
      (∀ t, H (t,0) = 0) ∧ (∀ t h, h ≠ 0 → H (t,h) ≠ 0) := by
  obtain ⟨es, he⟩ := invertible_matrix_word _ (actualCoefficientMatrix_det_ne_zero hjk hlm ha hb v hv)
  exact actualCoefficient_word_path hjk hlm a v.val es he

#print axioms wordMatrix_append
#print axioms opMatrix_add_transvection
#print axioms opMatrix_scale_diagonal
#print axioms diagonal_partial_word
#print axioms invertible_diagonal_word
#print axioms invertible_matrix_word
#print axioms actualCoefficient_unconditional_word_path
end
end WST.Hodge.ComplexElementaryWord
