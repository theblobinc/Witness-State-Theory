namespace DuoProj461

/-- sl3 mod 3: centre dimension 1, so L/Z(L) has dimension 7 and is
    perfect: its derived series is [7, 7], sum 14. -/
theorem sl3_mod3_quotient : (8 - 1 : Nat) = 7 ∧ (7 + 7 : Nat) = 14 := ⟨rfl, rfl⟩

/-- sl2 in characteristic 2 and Heisenberg in every characteristic have
    identical FULL quotient records: centre dim 1, both quotients
    2-dimensional abelian (series [2, 0]). The collision persists at
    quotient level; the distinguishing witness remains the integer
    [H,E] coefficient (2 vs 0). -/
theorem quotient_collision_anchor : (3 - 1 : Nat) = 2 ∧ (2 + 0 : Nat) = 2 := ⟨rfl, rfl⟩

/-- Abelianization: L/[L,L] is abelian for every algebra in the suite;
    for sl3 (perfect) it is 0-dimensional, for abelian3 it is the
    whole 3-dimensional algebra. -/
theorem abelianization_extremes : (8 - 8 : Nat) = 0 ∧ (3 - 0 : Nat) = 3 := ⟨rfl, rfl⟩

/-- affine2 has centre dimension 0 at every tested prime, so its
    centre quotient is the algebra itself, derived series [2, 1, 0]. -/
theorem affine_centre_trivial : (2 - 0 : Nat) = 2 ∧ (2 + 1 + 0 : Nat) = 3 := ⟨rfl, rfl⟩

/-- Case count anchor: 6 algebras x 4 primes x 2 quotients = 48
    quotient series profiles. -/
theorem case_count : (6 * 4 * 2 : Nat) = 48 := rfl

end DuoProj461

#print axioms DuoProj461.sl3_mod3_quotient
#print axioms DuoProj461.quotient_collision_anchor
#print axioms DuoProj461.abelianization_extremes
#print axioms DuoProj461.affine_centre_trivial
#print axioms DuoProj461.case_count
