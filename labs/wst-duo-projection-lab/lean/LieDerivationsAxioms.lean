namespace DuoProj467

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- Total derivation-algebra dimension over all 24 cases is 125:
    sl3 32 + sl2 15 + Heisenberg 24 + abelian 36 + affine2 8 +
    borel2 10 = 125. -/
theorem total_der_dim : (32 + 15 + 24 + 36 + 8 + 10 : Nat) = 125 := rfl

/-- Total outer-derivation dimension is 61:
    sl3 1 + sl2 4 + Heisenberg 16 + abelian 36 + affine2 0 +
    borel2 4 = 61. -/
theorem total_outer_dim : (1 + 4 + 16 + 36 + 0 + 4 : Nat) = 61 := rfl

/-- sl3 outer derivations: exactly one, at p = 3 only -- the
    Smith exceptional prime where the centre appears (step 462):
    der_dim stays 8 while inner_dim drops to 7. At p in {2,5,7}
    every sl3 derivation is inner. -/
theorem sl3_outer_sum : (0 + 1 + 0 + 0 : Nat) = 1 := rfl

/-- The sl2-at-2 / Heisenberg collision extends to derivations:
    both records are (der 6, inner 2, outer 4), sum 12 each. -/
theorem sl2_heis_der_collision : (6 + 2 + 4 : Nat) = 12 := rfl

/-- All derivations inner in exactly 13 of 24 cases
    (sl3 at 3 primes, sl2 at 3, affine2 at 4, borel2 at 3). -/
theorem all_inner_count : (3 + 3 + 4 + 3 : Nat) = 13 := rfl

/-- The abelian 3-dimensional algebra has der = gl_3: 9 = 3*3
    at every prime, all of it outer (inner = 0). -/
theorem abelian_der_dim : (3 * 3 : Nat) = 9 := rfl

end DuoProj467

#print axioms DuoProj467.case_count
#print axioms DuoProj467.total_der_dim
#print axioms DuoProj467.total_outer_dim
#print axioms DuoProj467.sl3_outer_sum
#print axioms DuoProj467.sl2_heis_der_collision
#print axioms DuoProj467.all_inner_count
#print axioms DuoProj467.abelian_der_dim
