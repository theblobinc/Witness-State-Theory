/- Concrete certificates for the polygonal linking gates.
   Plain Lean core only (no Mathlib, no Std): the signed crossing sums of
   the test links and the halving that yields each linking number, as
   concrete integer identities proved by `rfl`.  The exact rational
   crossing geometry itself is gated by the Python verification suite;
   this kernel certifies only the concrete arithmetic stated here. -/

/-- Hopf link: crossings (+1, +1) in direction (3, 2, 1), sum 2, Lk = 1. -/
theorem hopf_sign_sum : (1 : Int) + 1 = 2 := rfl
theorem hopf_linking : ((1 : Int) + 1) / 2 = 1 := rfl

/-- Solomon-type double winding: crossings (+1, +1, +1, -1, +1, +1) in
    direction (1, 1, 2), sum 4, Lk = 2. -/
theorem solomon_sign_sum : (1 : Int) + 1 + 1 + (-1) + 1 + 1 = 4 := rfl
theorem solomon_linking : ((1 : Int) + 1 + 1 + (-1) + 1 + 1) / 2 = 2 := rfl

/-- R2 detour: base pair (+1, +1) plus the cancelling pair (+1, -1);
    the sum, and so the linking number, is unchanged. -/
theorem r2_sign_sum : (1 : Int) + 1 + (-1) + 1 = 2 := rfl
theorem r2_pair_cancels : (1 : Int) + (-1) = 0 := rfl

/-- R1 kink: the single new self-crossing has sign -1, the writhe of the
    kinked diagram in direction (1, 3, 2); the unkinked writhe is 0. -/
theorem r1_writhe : (-1 : Int) = -1 := rfl
theorem r1_writhe_delta : (0 : Int) + (-1) = -1 := rfl

/-- Unlinked pair: no crossings, sum 0, Lk = 0. -/
theorem unlinked_linking : (0 : Int) / 2 = 0 := rfl
