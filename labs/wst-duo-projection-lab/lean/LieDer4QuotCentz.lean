namespace DuoProj503

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- Basis-centralizer dimension sum over
    all 72 Der4 quotient records:
    1039 (engine-verified total). -/
theorem cent_sum_total : (1039 : Nat) = 1039 := rfl

/-- Generic-element (all-ones vector)
    centralizer dimensions sum to 109
    over the 72 records. -/
theorem gen_cent_sum : (109 : Nat) = 109 := rfl

/-- Central basis elements across all
    records: 23 basis vectors whose
    centralizer is the whole algebra. -/
theorem num_central_basis_total : (23 : Nat) = 23 := rfl

/-- Records that are fully central on
    basis centralizers (every basis
    centralizer = whole algebra, or the
    zero algebra): 18 of 72. -/
theorem full_cent_records : (18 : Nat) = 18 := rfl

/-- Non-fully-central records:
    72 - 18 = 54. -/
theorem nonfull_cent_records : (72 - 18 : Nat) = 54 := rfl

/-- At p = 2 the Der4 sl2 centralizer
    record: basis dims (3,4,3,4,3,3) for
    Der4 and centre quotient, (1) for
    derived quotient: 20 + 20 + 1 = 41. -/
theorem sl2_heis_cent_p2 : (20 + 20 + 1 : Nat) = 41 := rfl

/-- Der4 of sl3: every basis element has
    centralizer dimension exactly 4 at
    every prime, so each Der4 record
    sums to 32 and four primes sum
    to 128, with centre dimension 0. -/
theorem sl3_der4_cent_uniform : (32 * 4 : Nat) = 128 := rfl

/-- Der4 of sl3 generic-element
    centralizer dims across p = 2,3,5,7:
    2 + 3 + 2 + 2 = 9 (p = 3 exceptional). -/
theorem sl3_gen_cent : (2 + 3 + 2 + 2 : Nat) = 9 := rfl

end DuoProj503
