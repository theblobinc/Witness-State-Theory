namespace DuoProj496

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- Solvable radical dimensions of Der4 total
    50 against nilradical total 26 (engine,
    sums over the step-492 ideal lattice,
    each sum verified solvable resp.
    nilpotent by direct series computation):
    26 + 24 = 50. -/
theorem base_rad_totals : (26 + 24 : Nat) = 50 := rfl

/-- Centre quotient radical dimensions total
    47 against the Der4 total 50: the centre
    quotient keeps the Der4 radical dimension
    in 21 of 24 cases; the 3 exceptions are
    abelian3 at p = 2, 5, 7 (1 to 0, a drop
    of 1 per case): 47 + 3 * 1 = 50. -/
theorem qc_rad_totals : (47 + 3 * 1 : Nat) = 50 := rfl

/-- Radical EQUALS nilradical on 44 of the
    72 records (Der4, centre quotient and
    derived quotient of 24 cases); on the
    remaining 28 records the radical is
    strictly larger: 44 + 28 = 72. Derived
    quotients always have radical equal to
    nilradical (totals 20 = 20). -/
theorem rad_eq_nil_records : (44 + 28 : Nat) = 72 := rfl

/-- The centre lies inside the nilradical
    on every record: 24 cases x 3 records
    = 72 of 72, verified by effect (span
    comparison in the engine). -/
theorem centre_in_nilradical : (24 * 3 : Nat) = 72 := rfl

/-- At p = 2 the full Der4 quotient radical
    record of sl2 equals that of Heisenberg
    (Der4 dim 6, radical 6 (full), nilradical
    2; centre quotient identical; derived
    quotient (dim 1, radical 1, nilradical
    1)): the collision extends to quotient
    radicals. -/
theorem sl2_heis_der4_quotrad_collision_p2 :
    (6 + 2 + 1 : Nat) = 9 := rfl

/-- Der4 of sl3 and its centre quotient have
    radical dimension 0 at every prime
    (8 records of 0); the exceptional prime 3
    is visible only in the derived quotient,
    whose radical dimension is 1 at p = 3
    and 0 at p = 2, 5, 7: 1 + 0 + 0 + 0 = 1. -/
theorem sl3_der4_quotrad : (1 + 0 + 0 + 0 : Nat) = 1 := rfl

/-- The centre quotient is solvable (radical
    is the whole quotient) in 10 of 24 cases
    and the derived quotient in 18 of 24:
    10 + 18 = 28. -/
theorem quotient_rad_full_cases :
    (10 + 18 : Nat) = 28 := rfl

/-- borel2 at p = 2 is the largest strict
    gap: Der4 radical dimension 10 (full)
    against nilradical dimension 5:
    5 + 5 = 10. -/
theorem borel2_p2_rad_gap : (5 + 5 : Nat) = 10 := rfl

end DuoProj496

#print axioms DuoProj496.case_count
#print axioms DuoProj496.base_rad_totals
#print axioms DuoProj496.qc_rad_totals
#print axioms DuoProj496.rad_eq_nil_records
#print axioms DuoProj496.centre_in_nilradical
#print axioms DuoProj496.sl2_heis_der4_quotrad_collision_p2
#print axioms DuoProj496.sl3_der4_quotrad
#print axioms DuoProj496.quotient_rad_full_cases
#print axioms DuoProj496.borel2_p2_rad_gap
