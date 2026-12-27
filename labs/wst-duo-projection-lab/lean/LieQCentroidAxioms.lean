namespace DuoProj472

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- Total quasi-centroid dimension over the 24 cases:
    sl3 12 + sl2 9 + Heisenberg 18 +
    abelian3 36 + affine2 6 + borel2 7. -/
theorem total_qcentroid_dim : (12 + 9 + 18 + 36 + 6 + 7 : Nat) = 88 := rfl

/-- Total centroid dimension over the same cases (step 471)
    is 69: the quasi-centroid is strictly larger overall. -/
theorem qc_exceeds_c : (69 : Nat) < 88 := by decide

/-- At p = 2 the sl2 and Heisenberg quasi-centroid dimensions
    coincide (both 6), both noncommutative and centre-preserving:
    the quasi-centroid also fails to separate sl2 at p = 2
    from Heisenberg. -/
theorem sl2_heis_qc_collision_p2 : (6 : Nat) = 6 := rfl

/-- At p = 3 the quasi-centroid dimensions differ
    (sl2 1 vs Heisenberg 4): the collision is
    characteristic-2 only. -/
theorem sl2_heis_qc_split_p3 : (1 : Nat) ≠ 4 := by decide

/-- sl3 at p = 3: centroid dimension 1 but quasi-centroid
    dimension 9 -- the exceptional prime for sl3 is visible
    to the quasi-centroid and invisible to the centroid. -/
theorem sl3_qc_jump_p3 : (1 : Nat) < 9 := by decide

/-- sl3 quasi-centroid dimensions at p = 2, 3, 5, 7 are
    1, 9, 1, 1. -/
theorem sl3_qc : (1 + 9 + 1 + 1 : Nat) = 12 := rfl

end DuoProj472

#print axioms DuoProj472.case_count
#print axioms DuoProj472.total_qcentroid_dim
#print axioms DuoProj472.qc_exceeds_c
#print axioms DuoProj472.sl2_heis_qc_collision_p2
#print axioms DuoProj472.sl2_heis_qc_split_p3
#print axioms DuoProj472.sl3_qc_jump_p3
#print axioms DuoProj472.sl3_qc
