theorem coprime_pow32 (d A : Nat) : Nat.Coprime (3^d) (2^A) := by
  have h : Nat.Coprime 3 2 := by decide
  exact h.pow d A
theorem coprime_M (d A : Nat) (h : 3^d < 2^A) : Nat.Coprime (3^d) (2^A - 3^d) := by
  have hc := coprime_pow32 d A
  have hmod : (2^A - 3^d) % 3^d = 2^A % 3^d := by
    have e : 2^A - 3^d + 3^d = 2^A := Nat.sub_add_cancel (Nat.le_of_lt h)
    have h2 := congrArg (fun x => x % 3^d) e
    rwa [Nat.add_mod_right] at h2
  show Nat.gcd (3^d) (2^A - 3^d) = 1
  calc Nat.gcd (3^d) (2^A - 3^d) = Nat.gcd ((2^A - 3^d) % 3^d) (3^d) := Nat.gcd_rec _ _
    _ = Nat.gcd (2^A % 3^d) (3^d) := by rw [hmod]
    _ = Nat.gcd (3^d) (2^A) := (Nat.gcd_rec _ _).symm
    _ = 1 := hc
theorem dvd_drop568 (d A e : Nat) (h : 3^d < 2^A) (hdvd : (2^A - 3^d) ∣ (e * 3^d)) :
    (2^A - 3^d) ∣ e := by
  have hc : Nat.Coprime (2^A - 3^d) (3^d) := (coprime_M d A h).symm
  exact hc.dvd_of_dvd_mul_right hdvd
theorem m_bound569 (d A e : Nat) (h : 3^d < 2^A) (hdvd : (2^A - 3^d) ∣ (e * 3^d))
    (hlt : e < 2^A - 3^d) : e = 0 := by
  have h1 : (2^A - 3^d) ∣ e := dvd_drop568 d A e h hdvd
  exact Nat.eq_zero_of_dvd_of_lt h1 hlt
theorem drop_eq_two569 (d A drop : Nat) (h : 3^d < 2^A) (hdrop : 2 ≤ drop)
    (hdvd : (2^A - 3^d) ∣ ((drop - 2) * 3^d)) (hlt : drop - 2 < 2^A - 3^d) : drop = 2 := by
  have h0 : drop - 2 = 0 := m_bound569 d A (drop - 2) h hdvd hlt
  omega
\n#print axioms m_bound569\n#print axioms drop_eq_two569\n