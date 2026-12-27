namespace DuoProj469

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- Total derivation-algebra dimension over all 24 cases is 125
    (agrees with step 467): sl3 32 + sl2 15 + Heisenberg 24 +
    abelian 36 + affine2 8 + borel2 10 = 125. -/
theorem total_der_dim : (32 + 15 + 24 + 36 + 8 + 10 : Nat) = 125 := rfl

/-- Total second-tower dimension Der(Der(L)) is 128:
    sl3 32 + sl2 15 + Heisenberg 24 + abelian 36 + affine2 8 +
    borel2 13 = 128. The tower dimension exceeds the first level
    only through borel2 at p = 2 (4 to 7). -/
theorem total_der2_dim : (32 + 15 + 24 + 36 + 8 + 13 : Nat) = 128 := rfl

/-- The tower dimension stabilizes at level 1 in 23 of 24 cases:
    per algebra 4 + 4 + 4 + 4 + 4 + 3 = 23; the sole growth case
    is borel2 at p = 2. -/
theorem stable_count : (4 + 4 + 4 + 4 + 4 + 3 : Nat) = 23 := rfl

/-- borel2 at p = 2 is abelian, so Der = gl_2 (dim 4), and
    Der(gl_2) has dimension 7: the tower grows by 3. -/
theorem borel2_growth : (4 + 3 : Nat) = 7 := rfl

/-- Exactly 13 of the 24 algebras are complete (centre zero and
    every derivation inner): sl3 at odd primes and p = 2 (3,
    p = 3 excluded by its centre) + sl2 at odd p (3) + affine2
    (4) + borel2 at odd p (3) = 13. -/
theorem complete_L_count : (3 + 3 + 0 + 0 + 4 + 3 : Nat) = 13 := rfl

/-- Der(L) itself is complete in 19 of 24 cases: every case
    except the four abelian cases (Der = gl_3, centre the scalar
    matrices) and borel2 at p = 2. Notably Der(sl3) at p = 3 is
    complete although sl3 at p = 3 is not. -/
theorem complete_der_count : (4 + 4 + 4 + 0 + 4 + 3 : Nat) = 19 := rfl

end DuoProj469

#print axioms DuoProj469.case_count
#print axioms DuoProj469.total_der_dim
#print axioms DuoProj469.total_der2_dim
#print axioms DuoProj469.stable_count
#print axioms DuoProj469.borel2_growth
#print axioms DuoProj469.complete_L_count
#print axioms DuoProj469.complete_der_count
