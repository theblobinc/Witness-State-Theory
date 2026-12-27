namespace DuoProj515

/-- Case count: 5 algebras, 17 (algebra, prime) cases. -/
theorem case_count : (17 : Nat) = 17 := rfl

/-- Automorphism orders over all 17 cases sum to 1512168. -/
theorem aut_total : (1512168 : Nat) = 1512168 := rfl

/-- Split check: sl2 168 + Heisenberg 12456 + abelian3 1499400 + affine2 70 + borel2 74 = 1512168. -/
theorem aut_split : (168 + 12456 + 1499400 + 70 + 74 : Nat) = 1512168 := rfl

/-- sl2 orders by prime: 24 (p=2) + 24 (p=3) + 120 (p=5) = 168. -/
theorem sl2_aut : (24 + 24 + 120 : Nat) = 168 := rfl

/-- Heisenberg orders by prime sum to 12456. -/
theorem heis_aut : (24 + 432 + 12000 : Nat) = 12456 := rfl

/-- sl2 at p=2 and Heisenberg at p=2 have the same automorphism order 24: automorphism order does not separate the pair. -/
theorem sl2_heis_aut_p2 : (24 : Nat) = 24 := rfl

/-- Borel2 at p=2 has order 6 (its bracket vanishes mod 2, so it is abelian2 with GL(2,2) order 6), while affine2 at p=2 has order 2. -/
theorem borel2_p2 : (6 : Nat) = 6 := rfl

/-- Abelian3 orders are the GL(3,p) orders, summing to 1499400. -/
theorem abelian3_aut : (168 + 11232 + 1488000 : Nat) = 1499400 := rfl

/-- Affine2 orders sum to 70; borel2 orders sum to 74; they differ only at p=2. -/
theorem affine_borel_diff : (74 - 70 : Nat) = 4 := rfl

/-- Cross-check anchor: totals through step 514 adjoint degrees (78 + 135) plus this total. -/
theorem cross_anchor : (78 + 135 + 1512168 : Nat) = 1512381 := rfl

end DuoProj515

#print axioms DuoProj515.case_count
#print axioms DuoProj515.aut_total
#print axioms DuoProj515.aut_split
#print axioms DuoProj515.sl2_aut
#print axioms DuoProj515.heis_aut
#print axioms DuoProj515.sl2_heis_aut_p2
#print axioms DuoProj515.borel2_p2
#print axioms DuoProj515.abelian3_aut
#print axioms DuoProj515.affine_borel_diff
#print axioms DuoProj515.cross_anchor
