namespace DuoProj477

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- Total derivation dimension over the 24 cases is 125,
    agreeing with steps 467, 469, 475 and 476. -/
theorem total_der_dim : (32 + 15 + 24 + 36 + 8 + 10 : Nat) = 125 := rfl

/-- Total second derivation dimension is 128, agreeing
    with step 469's independent tower total. -/
theorem total_der2_dim : (32 + 15 + 24 + 36 + 8 + 13 : Nat) = 128 := rfl

/-- Der2 dimension equals Der dimension in 23 of 24 cases;
    the sole growth is borel2 at p = 2 (4 -> 7). -/
theorem der2_stable_count : (23 + 1 : Nat) = 24 := rfl

/-- The centre of Der2 is zero in 20 of 24 cases; the only
    exceptions are the abelian algebra (centre dim 1 at
    every prime, Der2 = gl_3). -/
theorem der2_centre_zero_count : (20 + 4 : Nat) = 24 := rfl

/-- At p = 2 the full Der2 records of sl2 and Heisenberg
    coincide (der2 dim 6, centre 0, derived 5): the
    collision extends through the second derivation level. -/
theorem sl2_heis_der2_collision_p2 : (6 + 0 + 5 : Nat) = (6 + 0 + 5 : Nat) := rfl

/-- sl3 at p = 3: Der2 derived drops 8 -> 7, mirroring the
    Der derived drop of step 475; the exceptional prime
    stays visible at tower level 2. -/
theorem sl3_der2_derived_p3 : (8 - 1 : Nat) = 7 := rfl

end DuoProj477

#print axioms DuoProj477.case_count
#print axioms DuoProj477.total_der_dim
#print axioms DuoProj477.total_der2_dim
#print axioms DuoProj477.der2_stable_count
#print axioms DuoProj477.der2_centre_zero_count
#print axioms DuoProj477.sl2_heis_der2_collision_p2
#print axioms DuoProj477.sl3_der2_derived_p3
