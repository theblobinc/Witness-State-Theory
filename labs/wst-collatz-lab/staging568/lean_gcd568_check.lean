theorem coprime_pow32 (d A : Nat) : Nat.Coprime (3^d) (2^A) := by
  have h : Nat.Coprime 3 2 := by decide
  exact h.pow d A
theorem coprime_M (d A : Nat) (h : 3^d < 2^A) : Nat.Coprime (3^d) (2^A - 3^d) := by
  have hc := coprime_pow32 d A
  have h2 : 2^A - 3^d + 3^d = 2^A := Nat.sub_add_cancel (Nat.le_of_lt h)
  have := (Nat.coprime_self_add_right (m := 3^d) (n := 2^A - 3^d)).mpr (by rwa [h2] at hc ⊢; exact hc)
  exact this
theorem dvd_drop568 (d A drop : Nat) (h : 3^d < 2^A) (hdvd : (2^A - 3^d) ∣ (drop * 3^d)) :
    (2^A - 3^d) ∣ drop := by
  have hc : Nat.Coprime (2^A - 3^d) (3^d) := (coprime_M d A h).symm
  exact hc.dvd_of_dvd_mul_right hdvd
\n#print axioms coprime_M\n#print axioms dvd_drop568\n