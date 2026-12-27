namespace DuoProj

def bMinF : Nat -> Nat -> Nat
  | 0, _ => 0
  | fuel + 1, k => if k <= 1 then 0 else bMinF fuel ((k + 1) / 2) + 1

def bMin (k : Nat) : Nat := bMinF k k

theorem bMinF_add : forall k : Nat, forall d : Nat,
    bMinF (k + d) k = bMinF k k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro d
    by_cases hk : k <= 1
    · cases k with
      | zero => rfl
      | succ k' =>
        cases k' with
        | zero => rfl
        | succ k'' => omega
    · have hk2 : 2 <= k := by omega
      have hmk : (k + 1) / 2 < k := Nat.div_lt_self (show 0 < k by omega) (show 1 < 2 by omega)
      have e1 : bMinF (k + d) k = bMinF (k + d - 1) ((k + 1) / 2) + 1 := by
        have hkd : k + d = (k + d - 1) + 1 := by omega
        conv_lhs => rw [hkd]
        show (if k <= 1 then 0 else bMinF (k + d - 1) ((k + 1) / 2) + 1) = _
        rw [if_neg hk]
      have e2 : bMinF k k = bMinF (k - 1) ((k + 1) / 2) + 1 := by
        have hkk : k = (k - 1) + 1 := by omega
        conv_lhs => rw [hkk]
        show (if k <= 1 then 0 else bMinF (k - 1) ((k + 1) / 2) + 1) = _
        rw [if_neg hk]
      have g1 : bMinF (k + d - 1) ((k + 1) / 2) = bMinF ((k + 1) / 2) ((k + 1) / 2) :=
        ih ((k + 1) / 2) hmk (k + d - 1 - (k + 1) / 2)
      have g1' : bMinF ((k + 1) / 2 + (k + d - 1 - (k + 1) / 2)) ((k + 1) / 2)
          = bMinF (k + d - 1) ((k + 1) / 2) := by
        have hrw : (k + 1) / 2 + (k + d - 1 - (k + 1) / 2) = k + d - 1 := by omega
        rw [hrw]
      have g2 : bMinF (k - 1) ((k + 1) / 2) = bMinF ((k + 1) / 2) ((k + 1) / 2) :=
        ih ((k + 1) / 2) hmk (k - 1 - (k + 1) / 2)
      have g2' : bMinF ((k + 1) / 2 + (k - 1 - (k + 1) / 2)) ((k + 1) / 2)
          = bMinF (k - 1) ((k + 1) / 2) := by
        have hrw : (k + 1) / 2 + (k - 1 - (k + 1) / 2) = k - 1 := by omega
        rw [hrw]
      rw [e1, e2, g1'.symm ▸ g1, g2'.symm ▸ g2]

theorem bMin_eq : forall k : Nat, 2 <= k ->
    bMin k = bMin ((k + 1) / 2) + 1 := by
  intro k hk
  have hmk : (k + 1) / 2 < k := Nat.div_lt_self (show 0 < k by omega) (show 1 < 2 by omega)
  have e2 : bMinF k k = bMinF (k - 1) ((k + 1) / 2) + 1 := by
    have hkk : k = (k - 1) + 1 := by omega
    conv_lhs => rw [hkk]
    show (if k <= 1 then 0 else bMinF (k - 1) ((k + 1) / 2) + 1) = _
    rw [if_neg (by omega : ¬ k <= 1)]
  have g : bMinF (k - 1) ((k + 1) / 2) = bMinF ((k + 1) / 2) ((k + 1) / 2) := by
    have h := bMinF_add ((k + 1) / 2) (k - 1 - (k + 1) / 2)
    have hrw : (k + 1) / 2 + (k - 1 - (k + 1) / 2) = k - 1 := by omega
    rw [hrw] at h
    exact h
  show bMinF k k = bMinF ((k + 1) / 2) ((k + 1) / 2) + 1
  rw [e2, g]

theorem bMin_small : forall k : Nat, k <= 1 -> bMin k = 0 := by
  intro k hk
  cases k with
  | zero => rfl
  | succ k' =>
    cases k' with
    | zero => rfl
    | succ k'' => omega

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
      · rw [bMin_small k hk]; exact Nat.le_trans (by omega) (Nat.one_le_two_pow)
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      have hmk : (k + 1) / 2 < k := Nat.div_lt_self (show 0 < k by omega) (show 1 < 2 by omega)
      have h2m : k <= 2 * ((k + 1) / 2) ∧ 2 * ((k + 1) / 2) <= k + 1 := by
        constructor <;> omega
      have ihS : (k + 1) / 2 <= 2 ^ (bMin ((k + 1) / 2)) := (ih ((k + 1) / 2) hmk).1
      have ihN : 2 <= (k + 1) / 2 -> 2 ^ (bMin ((k + 1) / 2) - 1) < (k + 1) / 2 :=
        (ih ((k + 1) / 2) hmk).2
      have hbm : bMin k = bMin ((k + 1) / 2) + 1 := bMin_eq k hk2
      constructor
      · rw [hbm, Nat.pow_succ]
        have hle : k <= 2 * 2 ^ (bMin ((k + 1) / 2)) :=
          le_trans h2m.1 (Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        rw [hbm]
        have hsub : bMin ((k + 1) / 2) + 1 - 1 = bMin ((k + 1) / 2) := by omega
        rw [hsub]
        by_cases hm2 : 2 <= (k + 1) / 2
        · have hN := ihN hm2
          have hbm1 : 1 <= bMin ((k + 1) / 2) := by
            have e := bMin_eq ((k + 1) / 2) hm2
            omega
          have hpow : 2 ^ (bMin ((k + 1) / 2)) = 2 * 2 ^ (bMin ((k + 1) / 2) - 1) := by
            rw [← Nat.pow_succ']
            congr 1
            omega
          omega
        · have hm_eq : (k + 1) / 2 = 1 := by omega
          rw [hm_eq]; decide

theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) :=
  fun k => (bMin_bounds k).1

theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k :=
  fun k hk => (bMin_bounds k).2 hk

theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · rw [bMin_small a ha]; exact Nat.zero_le _
  · have ha2 : 2 <= a := by omega
    by_cases hle0 : bMin b <= bMin a
    · exact hle0
    · exfalso
      have hlt : bMin b < bMin a := not_le.mp hle0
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
