
def step1_607 (n : Nat) : Nat := (3 * n + 1) / 2
def iter1_607 : Nat -> Nat -> Nat
  | 0, n => n
  | k+1, n => iter1_607 k (step1_607 n)
theorem step1_shift608 (k t : Nat) : step1_607 (2^(k+1) * t - 1) = 2^k * (3*t) - 1 := by
  have e : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
  rw [e]
  unfold step1_607
  have h1 : (2^k * 2) * t = 2 * (2^k * t) := by ac_rfl
  have h2 : 2^k * (3 * t) = 3 * (2^k * t) := by ac_rfl
  rw [h1, h2]; omega
theorem iter1_shift608 : forall j k t, j <= k -> 0 < t -> iter1_607 j (2^k * t - 1) = 3^j * 2^(k-j) * t - 1 := by
  intro j
  induction j with
  | zero =>
    intro k t hj ht
    have e1 : iter1_607 0 (2^k*t-1) = 2^k*t-1 := rfl
    have e3 : k - 0 = k := by omega
    have e2 : (3:Nat)^0 = 1 := rfl
    rw [e1, e3, e2, Nat.one_mul]
  | succ j ih =>
    intro k t hj ht
    cases k with
    | zero => omega
    | succ k =>
      have hstep : iter1_607 (j+1) (2^(k+1)*t - 1) = iter1_607 j (step1_607 (2^(k+1)*t - 1)) := rfl
      have hs : step1_607 (2^(k+1)*t - 1) = 2^k * (3*t) - 1 := step1_shift608 k t
      have hjk : j <= k := by omega
      have h3t : 0 < 3*t := by omega
      have hih : iter1_607 j (2^k * (3*t) - 1) = 3^j * 2^(k-j) * (3*t) - 1 := ih k (3*t) hjk h3t
      have esub : (k+1) - (j+1) = k - j := by omega
      have epow : 3^(j+1) = 3^j * 3 := Nat.pow_succ 3 j
      rw [hstep, hs, hih, esub, epow]
      have hprod : 3^j * 2^(k-j) * (3*t) = (3^j * 3) * 2^(k-j) * t := by ac_rfl
      rw [hprod]
theorem iter1_allones608 : forall k, iter1_607 k (2^k - 1) = 3^k - 1 := by
  intro k
  have h : iter1_607 k (2^k * 1 - 1) = 3^k * 2^(k-k) * 1 - 1 := iter1_shift608 k k 1 (by omega) (by omega)
  have e1 : 2^k * 1 = 2^k := Nat.mul_one _
  have e2 : k - k = 0 := by omega
  have e3 : (2:Nat)^0 = 1 := rfl
  rw [e1] at h
  rw [e2, e3] at h
  have e4 : 3^k * 1 * 1 = 3^k := by rw [Nat.mul_one, Nat.mul_one]
  rw [e4] at h
  exact h
def exact1_608 : Nat -> Nat -> Prop
  | 0, _ => True
  | k+1, n => (3 * n + 1) = 2 * step1_607 n /\ exact1_608 k (step1_607 n)
theorem exact1_dvd608 : forall k n, exact1_608 k n -> 2^k ∣ n + 1 := by
  intro k
  induction k with
  | zero =>
    intro n h
    have e : (2:Nat)^0 = 1 := rfl
    rw [e]; exact Nat.one_dvd _
  | succ k ih =>
    intro n h
    have h1 : 3 * n + 1 = 2 * step1_607 n := h.1
    have h2 : exact1_608 k (step1_607 n) := h.2
    have hdvd : 2^k ∣ step1_607 n + 1 := ih _ h2
    obtain ⟨c, hc⟩ := hdvd
    have h3 : 3 * (n + 1) = 2^(k+1) * c := by
      have epow : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
      rw [epow]
      have h4 : 2 * (step1_607 n + 1) = 3 * (n + 1) := by omega
      have h5 : (2^k * 2) * c = 2 * (2^k * c) := by ac_rfl
      rw [h5, <- hc]
      exact h4.symm
    have hcop : Nat.Coprime (2^(k+1)) 3 := by
      have hb : Nat.Coprime 2 3 := by decide
      exact Nat.Coprime.pow_left (k+1) hb
    have hdvd3 : 2^(k+1) ∣ 3 * (n + 1) := ⟨c, h3⟩
    exact hcop.dvd_of_dvd_mul_left hdvd3
