import OMAReductions.R_CollatzConjecture_collatz_conjecture_R1

-- Reduction CollatzConjecture.collatz_conjecture.R1.H2.R1 of step CollatzConjecture.collatz_conjecture.R1.H2
-- Credit: @theblobinc

/-!
Reduction of the cycle step `CollatzConjecture.collatz_conjecture.R1.H2`
(@Dugongue's reduction R1, hypothesis H2: no nontrivial cycles) to two
named hypotheses:

* `H1` (the bridge hypothesis): every positive periodic point of the
  unaccelerated map has an odd point in its forward orbit which is a
  return point of a single accelerated word of positive witnesses, the
  two points lying on the same cycle.
* `H2` (the remaining cycle hypothesis): every odd return point of a
  word that is not the all-ones word equals `1`.

The all-ones case of the case split in `main` is discharged outright by
`allOnes_not_blockReturns`, not assumed: a return point of a nonempty
word satisfies the exact fixed-point form `(2 ^ A - 3 ^ k) * x = S` with
`2 ^ A = 3 ^ k + d` for a positive `d` (`blockReturns_fixed_point`), and
the all-ones word would force `2 ^ k = 3 ^ k + d`, contradicting
`2 ^ k < 3 ^ k`. The accelerated-map form of the same obstruction is
proved as well (`no_allOnes_periodic`, `no_allOnes_realizer`): along an
all-ones prefix, `2 ^ k * (n_k + 1) = 3 ^ k * (n + 1)`
(`onesIter_identity`), so `2 ^ k` divides `n + 1`
(`ones_prefix_dvd`), and no positive integer realizes the all-ones word
at every length — its only realizer is the 2-adic integer `-1`.

Neither `H1` nor `H2` is asserted. This file is a reduction of the step,
not a proof of it.
-/

namespace OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1

open CollatzConjecture

/-- The offset `S` of a witness word: for the word `a :: w` (first step
    with division witness `a`, then the word `w`), one accelerated step
    gives `2 ^ a * n_1 = 3 * n + 1` and the word `w` gives
    `2 ^ (sum w) * n' = 3 ^ (length w) * n_1 + S w`; eliminating `n_1`
    yields `S (a :: w) = 3 ^ (length w) + 2 ^ a * S w`. -/
def wordOffset : List Nat → Nat
  | [] => 0
  | a :: w => 3 ^ w.length + 2 ^ a * wordOffset w

/-- The return equation of a word: `x` is a return point of `w` when one
    full block of accelerated steps with the witnesses `w` brings `x`
    back to itself, i.e. `2 ^ (sum w) * x = 3 ^ (length w) * x + S w`. -/
def BlockReturns (x : Nat) (w : List Nat) : Prop :=
  2 ^ w.sum * x = 3 ^ w.length * x + wordOffset w

/-- The bridge hypothesis: every positive periodic point `n` of the
    unaccelerated map has an odd point `x` in its forward orbit which is
    a return point of a single accelerated word `w` of positive
    witnesses, and `n` is in turn an iterate of `x`, so the two points
    lie on the same cycle. -/
def H1 : Prop :=
  ∀ n k : Nat, 0 < n → 0 < k → collatzStep^[k] n = n →
    ∃ x : Nat, ∃ w : List Nat, Odd x ∧ w ≠ [] ∧ (∀ a ∈ w, 0 < a) ∧
      BlockReturns x w ∧ (∃ i : Nat, collatzStep^[i] n = x) ∧
      (∃ j : Nat, collatzStep^[j] x = n)

/-- The remaining cycle hypothesis: every odd return point of a word
    that is not the all-ones word equals `1`, the unique odd member of
    the trivial cycle. This is exactly the remaining case: the
    multi-block periodic cycles, together with the realization check
    for a single non-ones block — the fixed-point theorem below narrows
    each such word to the single candidate `x = S / (2 ^ A - 3 ^ k)`,
    and this hypothesis asserts that no such candidate other than `1`
    (whose word is the trivial cycle's) both is a positive integer and
    realizes its word. -/
def H2 : Prop :=
  ∀ x : Nat, ∀ w : List Nat, Odd x → w ≠ [] → (∀ a ∈ w, 0 < a) →
    (¬ ∀ a ∈ w, a = 1) → BlockReturns x w → x = 1

/-- The ones-step of the accelerated map: one accelerated step whose
    division witness is `a = 1`, i.e. `n ↦ (3n + 1) / 2`. The division is
    exact exactly on odd inputs, which is the standing hypothesis of every
    theorem below. -/
def accStep (n : Nat) : Nat := (3 * n + 1) / 2

theorem accStep_eq {n : Nat} (hn : Odd n) : 2 * accStep n = 3 * n + 1 := by
  obtain ⟨k, rfl⟩ := hn
  unfold accStep
  omega

/-- The closed-form identity along an all-ones prefix: if the first `k`
    accelerated iterates of `n` are all odd (so every ones-step divides
    exactly), then `2 ^ k * (n_k + 1) = 3 ^ k * (n + 1)`, where `n_k` is the
    `k`-th iterate. This is the standing identity
    `n_k + 1 = (3 / 2) ^ k * (n_0 + 1)` for the all-ones word, in exact
    integer form. -/
theorem onesIter_identity (n : Nat) :
    ∀ k : Nat, (∀ i : Nat, i < k → Odd (accStep^[i] n)) →
      2 ^ k * (accStep^[k] n + 1) = 3 ^ k * (n + 1) := by
  intro k
  induction k with
  | zero => intro _; simp
  | succ k ih =>
    intro hodd
    have hk : ∀ i, i < k → Odd (accStep^[i] n) :=
      fun i hi => hodd i (Nat.lt_succ_of_lt hi)
    have ih' := ih hk
    have hodd_k : Odd (accStep^[k] n) := hodd k (Nat.lt_succ_self k)
    have hstep : 2 * accStep (accStep^[k] n) = 3 * accStep^[k] n + 1 :=
      accStep_eq hodd_k
    have hsucc : accStep^[k + 1] n = accStep (accStep^[k] n) :=
      Function.iterate_succ_apply' accStep k n
    rw [hsucc]
    have h2 : 2 * (accStep (accStep^[k] n) + 1) = 3 * (accStep^[k] n + 1) := by
      omega
    have key : 2 ^ (k + 1) * (accStep (accStep^[k] n) + 1)
        = 3 * (2 ^ k * (accStep^[k] n + 1)) := by
      rw [pow_succ]
      calc (2 ^ k * 2) * (accStep (accStep^[k] n) + 1)
          = 2 ^ k * (2 * (accStep (accStep^[k] n) + 1)) := by ring
        _ = 2 ^ k * (3 * (accStep^[k] n + 1)) := by rw [h2]
        _ = 3 * (2 ^ k * (accStep^[k] n + 1)) := by ring
    rw [key, ih', pow_succ]
    ring

/-- Divisibility form of the all-ones obstruction: a length-`k` all-ones
    prefix forces `2 ^ k ∣ n + 1`. In particular the least positive realizer
    of the length-`k` all-ones word is `2 ^ k - 1`. -/
theorem ones_prefix_dvd (n k : Nat)
    (hodd : ∀ i, i < k → Odd (accStep^[i] n)) : 2 ^ k ∣ n + 1 := by
  have hid := onesIter_identity n k hodd
  have hdvd : 2 ^ k ∣ 3 ^ k * (n + 1) := ⟨accStep^[k] n + 1, hid.symm⟩
  have hcop : Nat.Coprime (2 ^ k) (3 ^ k) := by
    apply Nat.Coprime.pow
    decide
  exact hcop.dvd_of_dvd_mul_left hdvd

/-- The all-ones word has no periodic point: no natural number returns to
    itself after a positive-length all-ones block whose steps all divide
    exactly. -/
theorem no_allOnes_periodic (n k : Nat) (hk : 0 < k)
    (hodd : ∀ i, i < k → Odd (accStep^[i] n))
    (hper : accStep^[k] n = n) : False := by
  have hid := onesIter_identity n k hodd
  rw [hper] at hid
  have hpos : 0 < n + 1 := Nat.succ_pos n
  have heq : 2 ^ k = 3 ^ k := Nat.eq_of_mul_eq_mul_right hpos hid
  have hlt : 2 ^ k < 3 ^ k := by
    apply Nat.pow_lt_pow_left (by norm_num : 2 < 3)
    omega
  omega

/-- The infinite all-ones word has no positive integer realizer: there is
    no positive `n` whose accelerated ones-iterates stay odd at every
    length. Its only realizer is the 2-adic integer `-1`. -/
theorem no_allOnes_realizer (n : Nat) (hn : 0 < n)
    (h : ∀ k, ∀ i, i < k → Odd (accStep^[i] n)) : False := by
  have hdvd := ones_prefix_dvd n (n + 2) (h (n + 2))
  have hle : 2 ^ (n + 2) ≤ n + 1 := Nat.le_of_dvd (by omega) hdvd
  have hgt : n + 1 < 2 ^ (n + 2) := by
    calc n + 1 < 2 ^ (n + 1) := Nat.lt_two_pow_self
      _ < 2 ^ (n + 2) := by
          apply Nat.pow_lt_pow_right (by norm_num) (by omega)
  omega

theorem wordOffset_pos {w : List Nat} (hw : w ≠ []) : 0 < wordOffset w := by
  cases w with
  | nil => exact absurd rfl hw
  | cons a w =>
    show 0 < 3 ^ w.length + 2 ^ a * wordOffset w
    exact Nat.add_pos_left (Nat.pow_pos (by norm_num)) _

/-- The fixed-point half of the block theorem: a return point of a
    nonempty word satisfies `(2 ^ A - 3 ^ k) * x = S` with
    `2 ^ A = 3 ^ k + d` for a positive `d`; in particular `2 ^ A > 3 ^ k`
    (a returning block is expanding in the `D` versus `P` comparison) and
    `x` is the unique rational fixed point `S / (2 ^ A - 3 ^ k)` of the
    block. -/
theorem blockReturns_fixed_point {x : Nat} {w : List Nat} (hw : w ≠ [])
    (h : BlockReturns x w) :
    ∃ d : Nat, 0 < d ∧ 2 ^ w.sum = 3 ^ w.length + d ∧ d * x = wordOffset w := by
  have hS : 0 < wordOffset w := wordOffset_pos hw
  have hlt : 3 ^ w.length * x < 2 ^ w.sum * x := by
    have h' := h
    unfold BlockReturns at h'
    omega
  have hx : 0 < x := by
    by_contra hx0
    have hx0' : x = 0 := Nat.eq_zero_of_le_zero (Nat.le_of_not_lt hx0)
    rw [hx0'] at hlt
    simp at hlt
  have hpow : 3 ^ w.length < 2 ^ w.sum := by
    by_contra hcon
    have hle : 2 ^ w.sum * x ≤ 3 ^ w.length * x :=
      Nat.mul_le_mul (Nat.le_of_not_lt hcon) (Nat.le_refl x)
    omega
  refine ⟨2 ^ w.sum - 3 ^ w.length, by omega, by omega, ?_⟩
  have hsub : (2 ^ w.sum - 3 ^ w.length) * x
      = 2 ^ w.sum * x - 3 ^ w.length * x := Nat.sub_mul _ _ _
  rw [hsub]
  have h' := h
  unfold BlockReturns at h'
  omega

/-- The all-ones word has no return point, in word form: for the word
    `replicate k 1` the fixed-point form would read `2 ^ k = 3 ^ k + d`
    with `d` positive, contradicting `2 ^ k < 3 ^ k`. -/
theorem allOnes_not_blockReturns {x : Nat} {k : Nat} (hk : 0 < k) :
    ¬ BlockReturns x (List.replicate k 1) := by
  intro h
  have hw : List.replicate k 1 ≠ [] := by
    intro hc
    have hlen := congrArg List.length hc
    simp [List.length_replicate] at hlen
    omega
  obtain ⟨d, hd, hpow, -⟩ := blockReturns_fixed_point hw h
  rw [List.sum_replicate_nat, List.length_replicate, Nat.mul_one] at hpow
  have hlt : 2 ^ k < 3 ^ k := by
    apply Nat.pow_lt_pow_left (by norm_num : 2 < 3)
    omega
  omega

theorem step_one : collatzStep 1 = 4 := by decide

theorem step_four : collatzStep 4 = 2 := by decide

theorem step_two : collatzStep 2 = 1 := by decide

/-- Every iterate of `1` under the unaccelerated map lies on the trivial
    cycle `{1, 2, 4}` (the orbit is `1 → 4 → 2 → 1`, of period three). -/
theorem iterate_one_mem (j : Nat) :
    collatzStep^[j] 1 = 1 ∨ collatzStep^[j] 1 = 4 ∨ collatzStep^[j] 1 = 2 := by
  have h3 : ∀ j, collatzStep^[j + 3] 1 = collatzStep^[j] 1 := by
    intro j
    rw [Function.iterate_add_apply]
    have h31 : collatzStep^[3] 1 = 1 := by decide
    rw [h31]
  obtain ⟨q, r, hr, rfl⟩ : ∃ q r, r < 3 ∧ j = 3 * q + r :=
    ⟨j / 3, j % 3, Nat.mod_lt _ (by norm_num), (Nat.div_add_mod j 3).symm⟩
  induction q with
  | zero =>
    have hr3 : r = 0 ∨ r = 1 ∨ r = 2 := by omega
    rcases hr3 with rfl | rfl | rfl <;> decide
  | succ q ih =>
    have hsucc : 3 * (q + 1) + r = (3 * q + r) + 3 := by ring
    rw [hsucc, h3]
    exact ih

/-- Every iterate of `4` under the unaccelerated map lies on the trivial
    cycle `{1, 2, 4}`. -/
theorem iterate_four_mem (j : Nat) :
    collatzStep^[j] 4 = 1 ∨ collatzStep^[j] 4 = 4 ∨ collatzStep^[j] 4 = 2 := by
  have h4 : collatzStep^[j] 4 = collatzStep^[j + 1] 1 := by
    rw [Function.iterate_add_apply, Function.iterate_one, step_one]
  rw [h4]
  exact iterate_one_mem (j + 1)

/-- Every iterate of `2` under the unaccelerated map lies on the trivial
    cycle `{1, 2, 4}`. -/
theorem iterate_two_mem (j : Nat) :
    collatzStep^[j] 2 = 1 ∨ collatzStep^[j] 2 = 4 ∨ collatzStep^[j] 2 = 2 := by
  have h2 : collatzStep^[j] 2 = collatzStep^[j + 1] 4 := by
    rw [Function.iterate_add_apply, Function.iterate_one, step_four]
  rw [h2]
  exact iterate_four_mem (j + 1)

/-- A word all of whose entries are `1` is the all-ones word of its own
    length. -/
theorem replicate_of_all_eq_one :
    ∀ w : List Nat, (∀ a ∈ w, a = 1) → w = List.replicate w.length 1 := by
  intro w
  induction w with
  | nil => intro _; rfl
  | cons a w ih =>
    intro h
    have ha : a = 1 := h a List.mem_cons_self
    have hw : w = List.replicate w.length 1 :=
      ih (fun b hb => h b (List.mem_cons_of_mem a hb))
    rw [List.length_cons, List.replicate_succ, ← hw, ha]

/-- The reduction: the step's conclusion `H2` of reduction R1 follows
    from the bridge hypothesis `H1` and the remaining cycle hypothesis
    `H2` of this file. The all-ones case of the case split is discharged
    by `allOnes_not_blockReturns`, not assumed. -/
theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R1.H2 := by
  intro hbridge hrem n k hn hk hper
  obtain ⟨x, w, hxodd, hwne, hwpos, hret, ⟨i, _⟩, ⟨j, hj⟩⟩ :=
    hbridge n k hn hk hper
  by_cases hones : ∀ a ∈ w, a = 1
  · exfalso
    have hw : w = List.replicate w.length 1 :=
      replicate_of_all_eq_one w hones
    have hk0 : 0 < w.length := List.length_pos_of_ne_nil hwne
    rw [hw] at hret
    exact allOnes_not_blockReturns hk0 hret
  · have hx1 : x = 1 := hrem x w hxodd hwne hwpos hones hret
    rw [← hj, hx1]
    rcases iterate_one_mem j with h | h | h <;> rw [h] <;> decide

end OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1
