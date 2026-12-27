/- Concrete certificates for the topology synthesis gates.
   Plain Lean core only (no Mathlib, no Std): the concrete integer
   identities behind the construction's vertex counts and the
   target-matrix row sums asserted by the Python suite.  The exact
   linking computation and the synthesis verification are gated by
   the Python verification suite; this kernel certifies only the
   concrete arithmetic stated here. -/

/-- Vertex count of a coil of t turns is 4t + 2: the cases t = 1, 2, 3
    used by the suite give 6, 10, and 14. -/
theorem coil_vertices_one : 4 * (1 : Int) + 2 = 6 := rfl
theorem coil_vertices_two : 4 * (2 : Int) + 2 = 10 := rfl
theorem coil_vertices_three : 4 * (3 : Int) + 2 = 14 := rfl

/-- Total vertices for the profile (2, 0, -3): reference 4, coil of
    2 turns 10, zero satellite 4, coil of 3 turns 14 -- total 32. -/
theorem profile_2_0_neg3_total_vertices :
    (4 : Int) + 10 + 4 + 14 = 32 := rfl

/-- Total prescribed winding for (2, 0, -3): the absolute profile
    entries sum to 5 turns across the two coils. -/
theorem profile_2_0_neg3_total_turns : (2 : Int) + 0 + 3 = 5 := rfl

/-- Target-matrix row sum for the reference component under
    (1, -1): the prescribed entries cancel, 1 + (-1) = 0, while the
    individual entries -- the typed profile -- do not vanish. -/
theorem profile_1_neg1_row_sum : (1 : Int) + (-1) = 0 := rfl

/-- Satellite slab widths for (2, 0, -3) by the construction rule
    8|m| + 6 for a coil and 14 for a zero satellite: 22, 14, 30. -/
theorem slab_width_two : 8 * (2 : Int) + 6 = 22 := rfl
theorem slab_width_three : 8 * (3 : Int) + 6 = 30 := rfl
