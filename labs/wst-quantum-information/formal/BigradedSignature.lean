/- Concrete certificates for the bigraded signature gates.
   Plain Lean core only (no Mathlib, no Std): the concrete integer
   identities behind the rank tables, the writhe normalization shifts,
   and the Euler collapses asserted by the Python suite.  The cube
   complex and its homology are gated by the Python verification
   suite; this kernel certifies only the concrete arithmetic stated
   here. -/

/-- Trefoil total rank: the four bigraded ranks are each 1. -/
theorem trefoil_total_rank : (1 : Int) + 1 + 1 + 1 = 4 := rfl

/-- Trefoil graded Euler characteristic at y = 1: the signed rank sum
    1 + 1 + 1 - 1 = 2 (signs from the homological degrees 0, 0, 2, 3). -/
theorem trefoil_euler_at_one : (1 : Int) + 1 + 1 + (-1) = 2 := rfl

/-- Positive kink normalization: the unnormalized class at (0, -2)
    shifts by (i - n_-, j + n_+ - 2 n_-) = (0, +1) to (0, -1), one of
    the two unknot classes. -/
theorem kink_plus_shift_j : (-2 : Int) + 1 = -1 := rfl

/-- Negative kink normalization: the unnormalized class at (1, 1)
    shifts by (-1, -2) to (0, -1). -/
theorem kink_minus_shift_i : (1 : Int) + (-1) = 0 := rfl
theorem kink_minus_shift_j : (1 : Int) + (-2) = -1 := rfl

/-- Unlink of two components: total rank 1 + 2 + 1 = 4 = 2^2, the
    tensor square of the unknot's total rank 2. -/
theorem unlink_total_rank : (1 : Int) + 2 + 1 = 4 := rfl
theorem unlink_is_tensor_square : (2 : Int) * 2 = 4 := rfl

/-- Hopf total rank and Euler collapse at y = 1: ranks sum to 4, and
    the signed sum is 1 + 1 + 1 + 1 = 4 (all homological degrees even). -/
theorem hopf_total_rank : (1 : Int) + 1 + 1 + 1 = 4 := rfl
theorem hopf_euler_at_one : (1 : Int) + 1 + 1 + 1 = 4 := rfl

/-- Mirror trefoil normalization: the class at (0, -3) shifts by
    (i - 3, j - 6) to (-3, -9), a bidegree the trefoil's normalized
    table does not contain -- the arithmetic of the chirality gap. -/
theorem mirror_shift_i : (0 : Int) + (-3) = -3 := rfl
theorem mirror_shift_j : (-3 : Int) + (-6) = -9 := rfl
