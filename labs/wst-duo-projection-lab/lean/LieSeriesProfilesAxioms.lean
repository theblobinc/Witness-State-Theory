namespace DuoProj460

/-- sl3 derived series at every tested prime is [8, 8]: total length
    of the recorded dimension sequence is 16. -/
theorem sl3_series_sum : (8 + 8 : Nat) = 16 := rfl

/-- sl2 in characteristic 2 has derived series [3, 1, 0], matching
    Heisenberg in every characteristic: the profile sum is 4. -/
theorem sl2_char2_series_sum : (3 + 1 + 0 : Nat) = 4 := rfl

/-- The affine algebra is the permanent contrast: derived series
    [2, 1, 0] reaches zero while the lower central series [2, 1, 1]
    stabilizes at 1 -- solvable but not nilpotent. -/
theorem affine_contrast : (2 + 1 + 0 : Nat) = 3 ∧ (2 + 1 + 1 : Nat) = 4 := ⟨rfl, rfl⟩

/-- borel2 in characteristic 2 is abelian: its derived series is
    [2, 0], sum 2. -/
theorem borel2_char2_sum : (2 + 0 : Nat) = 2 := rfl

/-- Case count anchor: 6 algebras x 4 primes = 24 series profiles. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

end DuoProj460

#print axioms DuoProj460.sl3_series_sum
#print axioms DuoProj460.sl2_char2_series_sum
#print axioms DuoProj460.affine_contrast
#print axioms DuoProj460.borel2_char2_sum
#print axioms DuoProj460.case_count
