theorem t1 (n a : Nat) (hn : 0 < n) (ha : 3 <= a) : (3 * n + 1) / 2 ^ a < n := by
  have h8 : (8 : Nat) <= 2 ^ a := by
    have e : (8 : Nat) = 2 ^ 3 := rfl
    rw [e]
    exact Nat.pow_le_pow_right (by decide) ha
  have hge : 8 * n <= 2 ^ a * n := Nat.mul_le_mul_right n h8
  have hlt : 3 * n + 1 < 2 ^ a * n := by omega
  exact Nat.div_lt_of_lt_mul hlt
