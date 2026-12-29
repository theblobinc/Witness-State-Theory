import HodgePackedRowTrace

/-! Structural properties of the actual Init-only row checker.
These are uniform in width and trace length, independent of Mathlib. -/
namespace WST.Hodge.PackedTraceStructure
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace

theorem runRow_append {n : Nat} (p : Nat) (i : Fin n)
    (a b : Trace n) (r : Row n) :
    runRow p i (a ++ b) r = (runRow p i a r).bind (runRow p i b) := by
  induction a generalizing r with
  | nil => rfl
  | cons s ss ih =>
    simp only [List.cons_append, runRow]
    cases h : rowStep p i r s with
    | none => simp [h]
    | some t => simpa [h] using ih t

theorem own_pivot_nonzero {n : Nat} (p : Nat) (s : Pivot n) (r out : Row n)
    (h : rowStep p s.1 r s = some out) : coeff r s.1.val ≠ 0 := by
  intro hz
  simp [rowStep, hz] at h

theorem own_pivot_lt {n : Nat} (p : Nat) (s : Pivot n) (r out : Row n)
    (h : rowStep p s.1 r s = some out) : coeff r s.1.val < p := by
  by_cases ht : coeff r s.1.val < p
  · exact ht
  · have hg : p ≤ coeff r s.1.val := Nat.le_of_not_gt ht
    simp [rowStep, hg] at h

theorem own_pivot_normalized {n : Nat} (p : Nat) (s : Pivot n) (r out : Row n)
    (h : rowStep p s.1 r s = some out) :
    scale (coeff r s.1.val) r = s.2 ∧ out = s.2 := by
  have hz := own_pivot_nonzero p s r out h
  have hl := own_pivot_lt p s r out h
  have hg : ¬ p ≤ coeff r s.1.val := Nat.not_le.mpr hl
  by_cases hn : scale (coeff r s.1.val) r = s.2
  · exact ⟨hn, by simpa [rowStep, hz, hg, hn] using h.symm⟩
  · simp [rowStep, hz, hg, hn] at h

theorem other_pivot {n : Nat} (p : Nat) (i : Fin n)
    (s : Pivot n) (r : Row n) (hi : i ≠ s.1) :
    rowStep p i r s = some
      (plus p r (scale ((p-coeff r s.1.val)%p) s.2)) := by
  simp [rowStep, hi]

theorem rowCheck_data {n : Nat} (p : Nat) (i : Fin n)
    (trace : Trace n) (r : Row n) (h : rowCheck p trace i r = true) :
    goodRow p r = true ∧ runRow p i trace r = some (unitRow i) := by
  simpa [rowCheck] using h

#print axioms runRow_append
#print axioms own_pivot_nonzero
#print axioms own_pivot_lt
#print axioms own_pivot_normalized
#print axioms other_pivot
#print axioms rowCheck_data
end WST.Hodge.PackedTraceStructure
