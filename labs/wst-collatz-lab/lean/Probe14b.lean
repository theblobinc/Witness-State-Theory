
theorem pr_rfl_pow (A : Nat) : 2 ^ (A + 1) = 2 ^ A * 2 := rfl
theorem pr_rfl_three (k : Nat) : 3 ^ (k + 1) = 3 ^ k * 3 := rfl
#check @Nat.mul_pos
#check @Nat.one_mul
#check @Nat.mul_mod
#check @Nat.mul_left_comm
#check @Nat.mul_right_comm
#check @Nat.pow_succ
