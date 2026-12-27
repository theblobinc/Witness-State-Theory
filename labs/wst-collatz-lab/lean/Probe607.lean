
def step1_607 (n : Nat) : Nat := (3 * n + 1) / 2
def iter1_607 : Nat -> Nat -> Nat
  | 0, n => n
  | k+1, n => iter1_607 k (step1_607 n)
theorem step1_gt607 (n : Nat) (hn : 0 < n) : n < step1_607 n := by
  unfold step1_607; omega
theorem step1_ge607 (n : Nat) : n <= step1_607 n := by
  unfold step1_607; omega
theorem iter1_ge607 : forall k n, n <= iter1_607 k n := by
  intro k
  induction k with
  | zero =>
    intro n
    have e : iter1_607 0 n = n := rfl
    omega
  | succ k ih =>
    intro n
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : step1_607 n <= iter1_607 k (step1_607 n) := ih (step1_607 n)
    have h3 : n <= step1_607 n := step1_ge607 n
    omega
theorem iter1_gt607 : forall k n, 0 < k -> 0 < n -> n < iter1_607 k n := by
  intro k
  cases k with
  | zero => intro n hk; omega
  | succ k =>
    intro n hk hn
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : step1_607 n <= iter1_607 k (step1_607 n) := iter1_ge607 k (step1_607 n)
    have h3 : n < step1_607 n := step1_gt607 n hn
    omega

theorem iter1_bound607 : forall k n, 2^k * (iter1_607 k n + 1) <= 3^k * (n + 1) := by
  intro k
  induction k with
  | zero =>
    intro n
    have e : iter1_607 0 n = n := rfl
    omega
  | succ k ih =>
    intro n
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : 2^k * (iter1_607 k (step1_607 n) + 1) <= 3^k * (step1_607 n + 1) := ih (step1_607 n)
    have h3 : 2 * (step1_607 n + 1) <= 3 * (n + 1) := by unfold step1_607; omega
    have e2 : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
    have e3 : 3^(k+1) = 3^k * 3 := Nat.pow_succ 3 k
    rw [h1, e2, e3]
    have h4 : (2^k * 2) * (iter1_607 k (step1_607 n) + 1) = 2 * (2^k * (iter1_607 k (step1_607 n) + 1)) := by ac_rfl
    have h5 : (3^k * 3) * (n + 1) = 3^k * (3 * (n + 1)) := by ac_rfl
    rw [h4, h5]
    have h6 : 2 * (2^k * (iter1_607 k (step1_607 n) + 1)) <= 2 * (3^k * (step1_607 n + 1)) := Nat.mul_le_mul_left 2 h2
    have h7 : 2 * (3^k * (step1_607 n + 1)) = 3^k * (2 * (step1_607 n + 1)) := by ac_rfl
    have h8 : 3^k * (2 * (step1_607 n + 1)) <= 3^k * (3 * (n + 1)) := Nat.mul_le_mul_left (3^k) h3
    omega

