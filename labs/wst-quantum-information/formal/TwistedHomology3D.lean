/- Concrete certificates for the 3-dimensional twisted homology gates.
   Plain Lean core only (no Mathlib, no Std): the Euler alternating sums of
   the three closed/ball test complexes and the tetrahedron edge-sign
   cancellations, each proved by `rfl` on concrete integers.  The rational
   matrix work itself is gated by the Python verification suite; this
   kernel certifies only the concrete arithmetic stated here. -/

theorem tet_euler : 4 - 6 + 4 - 1 = (1 : Int) := rfl
theorem torus3_euler : 1 - 3 + 3 - 1 = (0 : Int) := rfl
theorem sphere3_euler : 5 - 10 + 10 - 5 = (0 : Int) := rfl
theorem tet_betti_euler : 1 - 0 + 0 - 0 = (1 : Int) := rfl
theorem torus3_betti_euler : 1 - 3 + 3 - 1 = (0 : Int) := rfl
theorem sphere3_betti_euler : 1 - 0 + 0 - 1 = (0 : Int) := rfl

/-- Tetrahedron boundary signs (+,-,+,-): each edge occurs in exactly two
    faces with opposite total sign.  One representative cancellation per
    edge orbit shape, as concrete integer identities. -/
theorem tet_sign_cancel_a : (1 : Int) + (-1) = 0 := rfl
theorem tet_sign_cancel_b : (-1 : Int) + 1 = 0 := rfl
