theorem last_step_ge_two_word (d Aprev a : Nat) (hd : 1 <= d) (ha : 1 <= a)
    (hpre : 2 ^ Aprev <= 3 ^ (d - 1)) (hcross : 3 ^ d < 2 ^ (Aprev + a)) :
    2 <= a := by
  rcases lt_or_ge a 2 with hlt | hge
  · exfalso
    have ha1 : a = 1 := by omega
    have hd3 : 3 ^ d = 3 * 3 ^ (d - 1) := by
      conv_lhs => rw [← Nat.sub_add_cancel hd]
      rw [pow_succ, Nat.mul_comm]
    have hpos : 0 < 3 ^ (d - 1) := Nat.pow_pos (by omega) _
    have key : 2 ^ (Aprev + a) <= 3 ^ d := by
      calc 2 ^ (Aprev + a) <= 2 ^ (Aprev + 1) :=
            Nat.pow_le_pow_right (by omega) (by omega)
        _ = 2 * 2 ^ Aprev := by rw [pow_succ, Nat.mul_comm]
        _ <= 2 * 3 ^ (d - 1) := Nat.mul_le_mul_left 2 hpre
        _ < 3 * 3 ^ (d - 1) := by omega
        _ = 3 ^ d := by rw [← hd3]
    omega
  · exact hge
