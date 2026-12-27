theorem last_step_ge_two_word (d Aprev a : Nat) (hd : 1 <= d) (ha : 1 <= a)
    (hpre : 2 ^ Aprev <= 3 ^ (d - 1)) (hcross : 3 ^ d < 2 ^ (Aprev + a)) :
    2 <= a := by
  obtain ⟨d', rfl⟩ : ∃ d', d = d' + 1 := ⟨d - 1, by omega⟩
  rw [Nat.add_sub_cancel] at hpre
  have h31 : (3 : Nat) ^ (1 : Nat) = 3 := rfl
  have hd3 : 3 ^ (d' + 1) = 3 * 3 ^ d' := by
    rw [Nat.pow_add, h31, Nat.mul_comm]
  by_cases h : 2 <= a
  · exact h
  · exfalso
    have ha1 : a = 1 := by omega
    have hpos : 0 < 3 ^ d' := Nat.pow_pos (by omega) _
    have key : 2 ^ (Aprev + a) <= 3 ^ (d' + 1) := by
      calc 2 ^ (Aprev + a) <= 2 ^ (Aprev + 1) :=
            Nat.pow_le_pow_right (by omega) (by omega)
        _ = 2 * 2 ^ Aprev := by
            have h21 : (2 : Nat) ^ (1 : Nat) = 2 := rfl
            rw [Nat.pow_add, h21, Nat.mul_comm]
        _ <= 2 * 3 ^ d' := Nat.mul_le_mul_left 2 hpre
        _ < 3 * 3 ^ d' := by omega
        _ = 3 ^ (d' + 1) := by rw [← hd3]
    omega
