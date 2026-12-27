namespace DuoProj
def bMin (k : Nat) : Nat := if k <= 1 then 0 else Nat.log2 (k - 1) + 1
theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · unfold bMin; rw [if_pos ha]; exact Nat.zero_le _
  · by_cases hb : b <= 1
    · omega
    · unfold bMin; rw [if_neg ha, if_neg hb]
      by_contra hcon
      push_neg at hcon
      have h1 : Nat.log2 (b - 1) + 1 <= Nat.log2 (a - 1) := by omega
      have h2 : 2 ^ (Nat.log2 (b - 1) + 1) <= 2 ^ Nat.log2 (a - 1) :=
        Nat.pow_le_pow_right (by norm_num) h1
      have h3 : b - 1 < 2 ^ (Nat.log2 (b - 1) + 1) := by
        have := Nat.lt_pow_succ_log2 (show 0 < b - 1 by omega)
        rwa [Nat.succ_eq_add_one] at this
      have h4 : 2 ^ Nat.log2 (a - 1) <= a - 1 := Nat.pow_log2_le (a - 1)
      omega

end DuoProj
