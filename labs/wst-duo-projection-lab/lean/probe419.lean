namespace DuoProj

def bMinF : Nat -> Nat -> Nat
  | 0, _ => 0
  | fuel + 1, k => if k <= 1 then 0 else bMinF fuel ((k + 1) / 2) + 1

def bMin (k : Nat) : Nat := bMinF k k

theorem bMinF_succ : forall (f k : Nat),
    bMinF (f + 1) k = if k <= 1 then 0 else bMinF f ((k + 1) / 2) + 1 := fun _ _ => rfl

theorem bMinF_stable : forall (f1 f2 k : Nat), k <= f1 -> f1 <= f2 ->
    bMinF f1 k = bMinF f2 k := by
  intro f1
  induction f1 with
  | zero => intro f2 k hk _; simp at hk; subst hk; rfl
  | succ f ih =>
    intro f2 k hk hle
    obtain ⟨f2', rfl⟩ : exists g, f2 = (f + g) + 1 := ⟨f2 - f - 1, by omega⟩
    by_cases hkk : k <= 1
    · simp only [bMinF, if_pos hkk]
    · have hmk : (k + 1) / 2 < k := Nat.div_lt_self (by omega) (by omega)
      have h1 : bMinF (f + 1) k = bMinF f ((k + 1) / 2) + 1 := by
        simp only [bMinF, if_neg hkk]
      have h2 : bMinF (f + g + 1) k = bMinF (f + g) ((k + 1) / 2) + 1 := by
        simp only [bMinF, if_neg hkk]
      rw [h1, h2, ih (f + g) ((k + 1) / 2) (by omega) (by omega)]

theorem bMin_eq : forall k : Nat, 2 <= k ->
    bMin k = bMin ((k + 1) / 2) + 1 := by
  intro k hk
  have hmk : (k + 1) / 2 < k := Nat.div_lt_self (by omega) (by omega)
  unfold bMin
  rw [show k = (k - 1) + 1 by omega, bMinF_succ]
  simp only [if_neg (by omega : ¬ k <= 1)]
  congr 1
  exact bMinF_stable (k - 1) ((k + 1) / 2) ((k + 1) / 2) (by omega) (by omega)

theorem bMin_zero : bMin 0 = 0 := rfl
theorem bMin_one : bMin 1 = 0 := rfl
theorem bMin_two : bMin 2 = 1 := by decide
theorem bMin_three : bMin 3 = 2 := by decide
theorem bMin_four : bMin 4 = 2 := by decide
theorem bMin_eight : bMin 8 = 3 := by decide

theorem bMin_bounds : forall k : Nat,
    k <= 2 ^ (bMin k) ∧ (2 <= k -> 2 ^ (bMin k - 1) < k) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hk : k <= 1
    · constructor
      · have hz : bMin k = 0 := by
          unfold bMin
          cases k with
          | zero => rfl
          | succ k' => cases k' with
            | zero => rfl
            | succ k'' => omega
        rw [hz]; exact Nat.le_trans (by omega) (Nat.one_le_two_pow)
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      set m := (k + 1) / 2 with hm
      have hmk : m < k := Nat.div_lt_self (by omega) (by omega)
      have h2m : k <= 2 * m ∧ 2 * m <= k + 1 := by
        constructor <;> rw [hm] <;> omega
      obtain ⟨ihS, ihN⟩ := ih m hmk
      have hbm : bMin k = bMin m + 1 := bMin_eq k hk2
      constructor
      · rw [hbm, Nat.pow_succ]
        have hle : k <= 2 * 2 ^ (bMin m) := le_trans h2m.1 (Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        rw [hbm]
        have hsub : bMin m + 1 - 1 = bMin m := by omega
        rw [hsub]
        by_cases hm2 : 2 <= m
        · have hN := ihN hm2
          have hbm1 : 1 <= bMin m := by
            have e := bMin_eq m hm2
            omega
          have hpow : 2 ^ (bMin m) = 2 * 2 ^ (bMin m - 1) := by
            conv_lhs => rw [← Nat.sub_add_cancel hbm1]
            rw [Nat.pow_succ]
          omega
        · have hm_eq : m = 1 := by omega
          rw [hm_eq]; decide

theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) :=
  fun k => (bMin_bounds k).1

theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k :=
  fun k hk => (bMin_bounds k).2 hk

theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · have hz : bMin a = 0 := by
      unfold bMin
      cases a with
      | zero => rfl
      | succ a' => cases a' with
        | zero => rfl
        | succ a'' => omega
    rw [hz]; exact Nat.zero_le _
  · have ha2 : 2 <= a := by omega
    by_contra hcon
    push_neg at hcon
    have hle : bMin b <= bMin a - 1 := by omega
    have hpow : 2 ^ (bMin b) <= 2 ^ (bMin a - 1) :=
      Nat.pow_le_pow_right (by omega) hle
    have hN := bMin_necessary a ha2
    have hS := bMin_suffices b
    omega

theorem bMin_le_full : forall {t n : Nat}, t <= n -> bMin t <= bMin n :=
  fun h => bMin_mono h

theorem bMin_eight_pattern : bMin 8 = 3 ∧ 2 ^ (3 - 1) < 8 ∧ 8 <= 2 ^ 3 :=
  ⟨bMin_eight, by decide, by decide⟩

end DuoProj
