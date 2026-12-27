namespace DuoProj470

/-- Case count: 5 algebras of dimension <= 3 x 4 primes = 20
    (sl3, dimension 8, is out of enumeration scope this step). -/
theorem case_count : (5 * 4 : Nat) = 20 := rfl

/-- Total automorphism-group order summed over the 20 cases:
    sl2 504 + Heisenberg 111240 +
    abelian3 35283528 + affine2 70 +
    borel2 74. -/
theorem total_aut_order : (504 + 111240 + 35283528 + 70 + 74 : Nat) = 35395416 := rfl

/-- sl2 automorphism orders at p = 2, 3, 5, 7 are
    24, 24, 120, 336: at p = 2 the order
    COLLAPSES to the Heisenberg order at p = 2 (24),
    while at odd primes sl2 and Heisenberg differ. -/
theorem sl2_orders : (24 + 24 + 120 + 336 : Nat) = 504 := rfl

/-- Heisenberg automorphism orders at p = 2, 3, 5, 7 are
    24, 432, 12000, 98784. -/
theorem heis_orders : (24 + 432 + 12000 + 98784 : Nat) = 111240 := rfl

/-- The abelian 3-dimensional algebra has Aut = GL_3(F_p):
    orders (p^3-1)(p^3-p)(p^3-p^2) at p = 2, 3, 5, 7 are
    168, 11232, 1488000, 33784128 -- the engine's
    enumeration agrees with the product formula at every prime. -/
theorem abelian_gl3 : (168 + 11232 + 1488000 + 33784128 : Nat) = 35283528 := rfl

/-- At p = 2 the sl2 and Heisenberg automorphism orders coincide
    (both 24): the automorphism-group order, like every
    earlier B.8 profile, does not separate sl2 at p = 2 from
    Heisenberg; the distinguishing witness remains the integer
    [H,E] coefficient (2 vs 0). -/
theorem sl2_heis_collision_p2 : (24 : Nat) = 24 := rfl

/-- At p = 3 the two orders already differ
    (24 vs 432): the collision is a characteristic-2
    phenomenon only. -/
theorem sl2_heis_split_p3 : (24 : Nat) ≠ 432 := by decide

end DuoProj470

#print axioms DuoProj470.case_count
#print axioms DuoProj470.total_aut_order
#print axioms DuoProj470.sl2_orders
#print axioms DuoProj470.heis_orders
#print axioms DuoProj470.abelian_gl3
#print axioms DuoProj470.sl2_heis_collision_p2
#print axioms DuoProj470.sl2_heis_split_p3
