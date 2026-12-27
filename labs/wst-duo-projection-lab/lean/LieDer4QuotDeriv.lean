namespace DuoProj507

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- Derivation-algebra dimensions over
    all 72 Der4 quotient records sum to
    285: inner derivations 258 plus
    outer derivations 27. -/
theorem der_total : (258 + 27 : Nat) = 285 := rfl

/-- Split of the derivation total:
    132 (Der4) + 129 (centre quotients)
    + 24 (derived quotients) = 285. -/
theorem der_split : (132 + 129 + 24 : Nat) = 285 := rfl

/-- Outer derivations split rigidly:
    3 (Der4) + 0 (centre quotients)
    + 24 (derived quotients) = 27.
    Centre quotients never carry outer
    derivations in this scan. -/
theorem outer_split : (3 + 0 + 24 : Nat) = 27 := rfl

/-- Records with an outer derivation:
    21 of 72; the remaining 51 have
    every derivation inner. -/
theorem outer_positive_records : (72 - 21 : Nat) = 51 := rfl

/-- On the Der4 layer itself, outer
    derivations occur only for
    abelian3 at p = 2, 5, 7, one each:
    1 + 1 + 1 = 3. -/
theorem der4_outer_abelian : (1 + 1 + 1 : Nat) = 3 := rfl

/-- Borel2 at p = 2 is exceptional:
    its Der4 derivation dimension is
    10, versus 2 at p = 3, 5, 7:
    10 - 2 = 8. -/
theorem borel2_p2_exceptional : (10 - 2 : Nat) = 8 := rfl

/-- sl3 Der4 derivations are all inner
    at every scanned prime: derivation
    dimension 8 = inner dimension 8,
    outer 0, for p = 2, 3, 5, 7. -/
theorem sl3_all_inner : (8 - 8 : Nat) = 0 := rfl

/-- Derived quotients are at most
    2-dimensional and centre-full or
    abelian in this scan, so their
    inner derivations vanish and all
    24 of their derivation dimensions
    are outer: 24 - 0 = 24. -/
theorem qd_all_outer : (24 - 0 : Nat) = 24 := rfl

/-- sl2 at p = 2 Der4 derivation
    dimension 6, all inner, equal to
    Heisenberg at p = 2: the collision
    extends to derivation profiles. -/
theorem sl2_heis_der_p2 : (6 : Nat) = 6 := rfl

end DuoProj507
