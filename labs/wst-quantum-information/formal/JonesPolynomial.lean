/- Concrete certificates for the Jones polynomial gates.
   Plain Lean core only (no Mathlib, no Std): the concrete integer
   identities behind the bracket values, writhe normalization, and
   cyclotomic reductions asserted by the Python suite.  The state sum
   itself is gated by the Python verification suite; this kernel
   certifies only the concrete arithmetic stated here. -/

/-- Trefoil bracket coefficients (exponents -7, -3, 5) sum at A = 1:
    1 - 1 - 1 = -1, the state-sum total (-2)^(loops-1) over 8 states. -/
theorem trefoil_bracket_at_one : (1 : Int) + (-1) + (-1) = -1 := rfl

/-- Hopf bracket: coefficients at exponents -4 and 4 are both -1. -/
theorem hopf_bracket_coeff_sum : (-1 : Int) + (-1) = -2 := rfl

/-- R1 kink, positive: bracket -A^3 and writhe 1; the normalization
    exponent is -3 * 1 = -3, cancelling the bracket exponent 3. -/
theorem kink_exponent_cancel : (3 : Int) + (-3) = 0 := rfl
theorem kink_sign_cancel : (-1 : Int) * (-1) = 1 := rfl

/-- Trefoil at m = 4: the normalized terms -A^(-16), A^(-12), A^(-4)
    all reduce to the constant 1 at zeta_4 (exponents divisible by 4),
    so the value is -1 + 1 + 1 = 1. -/
theorem trefoil_eval_m4 : (-1 : Int) + 1 + 1 = 1 := rfl

/-- Trefoil at m = 8: each normalized term reduces to -1 at zeta_8
    (zeta_8^(-4) = -1 and zeta_8^(-16) = 1 with its minus sign), so the
    value is -3. -/
theorem trefoil_eval_m8 : (-1 : Int) + (-1) + (-1) = -3 := rfl

/-- Hopf at m = 4: the normalized bracket is -(A^(-10) + A^(-2)) and
    both terms reduce to -1 at zeta_4, giving -(-1 + -1) = 2. -/
theorem hopf_eval_m4 : -((-1 : Int) + (-1)) = 2 := rfl

/-- Unlink of two components: bracket -A^2 - A^(-2); at A = 1 this is
    the loop value sum -2. -/
theorem unlink_at_one : (-1 : Int) + (-1) = -2 := rfl
