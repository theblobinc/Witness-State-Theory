import HodgeDeterminantAnnihilator

/-! Construct the integer combination and evaluation maps from named
cycle representatives and individual integer-valued evaluations. The
entrywise pairing and determinant residue premises are explicit. This
does not itself construct a geometric cycle-class map. -/
namespace WST.Hodge.CycleEntryBridge
open scoped BigOperators
open WST.Hodge.DeterminantAnnihilator
variable {A C I : Type*} [AddCommGroup A] [AddCommGroup C]
  [Fintype I] [DecidableEq I]

def combination (cl : C →+ A) (z : I → C) : (I → ℤ) →+ A where
  toFun c := ∑ j, c j • cl (z j)
  map_zero' := by simp
  map_add' c d := by simp only [Pi.add_apply, add_zsmul, Finset.sum_add_distrib]

def evaluation (v : I → A →+ ℤ) : A →+ (I → ℤ) where
  toFun x i := v i x
  map_zero' := by funext i; simp
  map_add' x y := by funext i; simp

theorem combination_mem_range (cl : C →+ A) (z : I → C) (c : I → ℤ) :
    combination cl z c ∈ cl.range := by
  refine ⟨∑ j, c j • z j, ?_⟩
  change cl (∑ j, c j • z j) = ∑ j, c j • cl (z j)
  rw [map_sum]
  simp only [map_zsmul]

theorem evaluation_injective (v : I → A →+ ℤ)
    (sep : ∀ x : A, (∀ i, v i x = 0) → x = 0) :
    Function.Injective (evaluation v) := by
  intro x y h
  apply sub_eq_zero.mp
  apply sep
  intro i
  rw [map_sub]
  exact sub_eq_zero.mpr (congrFun h i)

theorem matrix_of_entries (cl : C →+ A) (z : I → C) (v : I → A →+ ℤ)
    (M : Matrix I I ℤ) (entry : ∀ j i, v i (cl (z j)) = M j i)
    (c : I → ℤ) : evaluation v (combination cl z c) = M.transpose.mulVec c := by
  funext i
  change v i (∑ j, c j • cl (z j)) = ∑ j, M j i * c j
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [map_zsmul, entry, zsmul_eq_mul, mul_comm]
  simp

theorem determinant_from_entries (cl : C →+ A) (z : I → C)
    (v : I → A →+ ℤ) (M : Matrix I I ℤ)
    (sep : ∀ x : A, (∀ i, v i x = 0) → x = 0)
    (entry : ∀ j i, v i (cl (z j)) = M j i) :
    Annihilates cl.range M.det := by
  exact det_annihilates_cycle_rows cl.range M (combination cl z) (evaluation v)
    (evaluation_injective v sep) (combination_mem_range cl z)
    (matrix_of_entries cl z v M entry)

-- Two minors may choose different representatives and evaluation generators.
theorem chow_from_entry_residues (R : AddSubgroup C) (cl : C →+ A)
    (relations : R ≤ cl.ker)
    (z2 z3 : I → C) (v2 v3 : I → A →+ ℤ) (M2 M3 : Matrix I I ℤ)
    (sep2 : ∀ x : A, (∀ i, v2 i x = 0) → x = 0)
    (sep3 : ∀ x : A, (∀ i, v3 i x = 0) → x = 0)
    (entry2 : ∀ j i, v2 i (cl (z2 j)) = M2 j i)
    (entry3 : ∀ j i, v3 i (cl (z3 j)) = M3 j i)
    (residue2 : M2.det % 2 = 1) (residue3 : M3.det % 3 ≠ 0)
    (kill : Annihilates cl.range 20155392) :
    Function.Surjective (QuotientAddGroup.lift R cl relations) := by
  have c2 : M2.det = 1 - 2 * (-(M2.det / 2)) := by omega
  have c3 : M3.det = 1 - 3 * (-(M3.det / 3)) ∨
      M3.det = 2 - 3 * (-(M3.det / 3)) := by omega
  exact determinant_chow_surjective R cl relations M2.det M3.det
    (-(M2.det / 2)) (-(M3.det / 3))
    (determinant_from_entries cl z2 v2 M2 sep2 entry2)
    (determinant_from_entries cl z3 v3 M3 sep3 entry3) c2 c3 kill

#print axioms combination_mem_range
#print axioms evaluation_injective
#print axioms matrix_of_entries
#print axioms determinant_from_entries
#print axioms chow_from_entry_residues
end WST.Hodge.CycleEntryBridge
