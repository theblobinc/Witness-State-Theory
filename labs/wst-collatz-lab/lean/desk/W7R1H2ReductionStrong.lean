import OMAReductions.R_CollatzConjecture_collatz_conjecture_R1

-- Reduction CollatzConjecture.collatz_conjecture.R1.H2.R1 of step CollatzConjecture.collatz_conjecture.R1.H2
-- Credit: @theblobinc

/-!
Reduction of the cycle step `CollatzConjecture.collatz_conjecture.R1.H2`
(@Dugongue's reduction R1, hypothesis H2: no nontrivial cycles) to the
single remaining hypothesis `H2` of this file:

* `H1` (the bridge hypothesis): every positive periodic point of the
  unaccelerated map has an odd point in its forward orbit which is a
  return point of a single accelerated word of positive witnesses, the
  two points lying on the same cycle. **This file proves `H1`
  outright** (theorem `h1_holds`): the block decomposition of a
  periodic orbit at an odd point (`block_decomp`, collected from the
  one-block step `one_block_step`) discharges the hypothesis `hC` of
  `bridge_of_block_decomp`, and the closed form `block_identity`
  turns the relational block return into the return equation. The
  integrality form of a return is recorded as well
  (`blockEq_self_integrality`): a returning word at an odd point
  forces `3 ^ k < 2 ^ A` and pins the point to the unique candidate
  `S / (2 ^ A - 3 ^ k)`, so `H2` is purely the statement that this
  equation has no non-cycle solutions.
* `H2` (the remaining cycle hypothesis): every odd return point of a
  word that is not the all-ones word equals `1`. This is the one
  hypothesis this reduction still assumes.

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

`main` has the desk skeleton type `H1 → H2 → (the step)`; its `H1`
argument is discharged in-file by `h1_holds` and is not used. This
file is a reduction of the step to `H2` alone, not a proof of the
step: `H2` is not asserted.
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

/-- Relational form of an accelerated block: `BlockEq w x y` says `y`
    is reached from `x` by the block `w`, each step exact:
    one step `a` from `x` lands on some `z` with `2 ^ a * z = 3 * x + 1`,
    and the remaining word takes `z` to `y`. -/
def BlockEq : List ℕ → ℕ → ℕ → Prop
  | [], x, y => y = x
  | a :: w, x, y => ∃ z : ℕ, 2 ^ a * z = 3 * x + 1 ∧ BlockEq w z y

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

/-- The closed form of a block: if `BlockEq w x y` then
    `2 ^ (sum w) * y = 3 ^ (length w) * x + wordOffset w`.
    Pure algebra, by induction on the word. -/
theorem block_identity {w : List ℕ} {x y : ℕ} (h : BlockEq w x y) :
    2 ^ w.sum * y = 3 ^ w.length * x + wordOffset w := by
  induction w generalizing x y with
  | nil =>
    have hy : y = x := h
    simp [hy, wordOffset]
  | cons a w ih =>
    obtain ⟨z, hz, hw⟩ := h
    have ihz := ih hw
    show 2 ^ (a + w.sum) * y
        = 3 ^ (w.length + 1) * x + (3 ^ w.length + 2 ^ a * wordOffset w)
    have key : 2 ^ a * (2 ^ w.sum * y)
        = 2 ^ a * (3 ^ w.length * z + wordOffset w) := by rw [ihz]
    have e1 : 2 ^ (a + w.sum) * y = 2 ^ a * (2 ^ w.sum * y) := by
      rw [pow_add]; ring
    have e2 : 2 ^ a * (3 ^ w.length * z + wordOffset w)
        = 3 ^ (w.length + 1) * x + (3 ^ w.length + 2 ^ a * wordOffset w) := by
      have hmul : 2 ^ a * (3 ^ w.length * z) = 3 ^ w.length * (2 ^ a * z) := by ring
      have hdist : 2 ^ a * (3 ^ w.length * z + wordOffset w)
          = 2 ^ a * (3 ^ w.length * z) + 2 ^ a * wordOffset w := by ring
      rw [hdist, hmul, hz, pow_succ]; ring
    rw [e1, key, e2]

/-- A block that returns its start satisfies the return equation. -/
theorem blockReturns_of_blockEq_self {w : List ℕ} {x : ℕ}
    (h : BlockEq w x x) : BlockReturns x w :=
  block_identity h

/-- Lemma A: a positive periodic orbit of the unaccelerated map
    contains an odd point. (If every iterate were even, each step
    would halve, giving `collatzStep^[k] n = n / 2 ^ k < n`.) -/
theorem exists_odd_iterate {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    (hper : collatzStep^[k] n = n) :
    ∃ i : ℕ, i < k ∧ Odd (collatzStep^[i] n) := by
  by_contra hcon
  push_neg at hcon
  have claim : ∀ i : ℕ, i ≤ k → collatzStep^[i] n = n / 2 ^ i := by
    intro i
    induction i with
    | zero => intro _; simp
    | succ i ih =>
      intro hi
      have ih' := ih (by omega)
      have hik : i < k := by omega
      have hev : Even (collatzStep^[i] n) :=
        Nat.not_odd_iff_even.mp (hcon i hik)
      rw [ih'] at hev
      have hstep : collatzStep^[i + 1] n
          = collatzStep (collatzStep^[i] n) :=
        Function.iterate_succ_apply' _ _ _
      rw [hstep, ih']
      unfold collatzStep
      rw [if_pos hev, Nat.div_div_eq_div_mul, ← pow_succ]
  have hkk := claim k le_rfl
  rw [hper] at hkk
  have h2k : 1 < 2 ^ k := Nat.one_lt_pow (by omega : k ≠ 0) (by norm_num)
  have hlt : n / 2 ^ k < n := Nat.div_lt_self hn h2k
  omega

/-- Periodicity iterates: `collatzStep^[k * m] n = n` for all `m`. -/
theorem iterate_mul_period {n k : ℕ} (hper : collatzStep^[k] n = n) :
    ∀ m : ℕ, collatzStep^[k * m] n = n := by
  intro m
  induction m with
  | zero => simp
  | succ m ih =>
    have e : k * (m + 1) = k + k * m := by ring
    rw [e, Function.iterate_add_apply, ih, hper]

/-- Lemma B: a point on a periodic orbit reaches back — if
    `collatzStep^[k] n = n` and `x = collatzStep^[i] n`, then some
    iterate of `x` equals `n` (the two points lie on the same cycle). -/
theorem exists_iterate_back {n k i : ℕ} (hk : 0 < k)
    (hper : collatzStep^[k] n = n) :
    ∃ j : ℕ, collatzStep^[j] (collatzStep^[i] n) = n := by
  refine ⟨k * (i + 1) - i, ?_⟩
  have hle : i ≤ k * (i + 1) := by
    have h1 : i + 1 ≤ k * (i + 1) := Nat.le_mul_of_pos_left (i + 1) hk
    omega
  have hj : k * (i + 1) - i + i = k * (i + 1) := Nat.sub_add_cancel hle
  have e1 : collatzStep^[k * (i + 1) - i] (collatzStep^[i] n)
      = collatzStep^[k * (i + 1) - i + i] n := by
    rw [Function.iterate_add_apply]
  rw [e1, hj]
  exact iterate_mul_period hper (i + 1)

/-- The capstone: the W7 file's bridge hypothesis `H1` follows from
    the single remaining hypothesis `hC` — the block decomposition of
    a periodic orbit at an odd point of the orbit. Inside the proof,
    `BlockReturns` comes from `block_identity` and the backward
    reachability from `exists_iterate_back`. -/
theorem bridge_of_block_decomp
    (hC : ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n →
      ∃ i : ℕ, ∃ w : List ℕ, Odd (collatzStep^[i] n) ∧ w ≠ [] ∧
        (∀ a ∈ w, 0 < a) ∧
        BlockEq w (collatzStep^[i] n) (collatzStep^[i] n))
    {n k : ℕ} (hn : 0 < n) (hk : 0 < k) (hper : collatzStep^[k] n = n) :
    ∃ x : ℕ, ∃ w : List ℕ, Odd x ∧ w ≠ [] ∧ (∀ a ∈ w, 0 < a) ∧
      BlockReturns x w ∧ (∃ i : ℕ, collatzStep^[i] n = x) ∧
      (∃ j : ℕ, collatzStep^[j] x = n) := by
  obtain ⟨i, w, hodd, hwne, hwpos, hbe⟩ := hC n k hn hk hper
  obtain ⟨j, hj⟩ := exists_iterate_back hk hper (i := i)
  exact ⟨collatzStep^[i] n, w, hodd, hwne, hwpos,
    blockReturns_of_blockEq_self hbe, ⟨i, rfl⟩, ⟨j, hj⟩⟩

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

/-- Every positive natural is a power of two times an odd number.
    Elementary, by strong induction (no factorization API needed). -/
theorem exists_two_pow_mul_odd (n : ℕ) (hn : 0 < n) :
    ∃ a z : ℕ, n = 2 ^ a * z ∧ Odd z := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.even_or_odd n with hev | hodd
    · obtain ⟨m, hm⟩ := hev
      have hm0 : 0 < m := by omega
      have hmn : m < n := by omega
      obtain ⟨a, z, hdecomp, hzodd⟩ := ih m hmn hm0
      refine ⟨a + 1, z, ?_, hzodd⟩
      have e : 2 ^ (a + 1) * z = m + m := by
        calc 2 ^ (a + 1) * z = 2 * (2 ^ a * z) := by rw [pow_succ]; ring
          _ = 2 * m := by rw [← hdecomp]
          _ = m + m := by ring
      omega
    · exact ⟨0, n, by simp, hodd⟩

/-- The unaccelerated step at an odd point. -/
theorem step_of_odd {y : ℕ} (hy : Odd y) : collatzStep y = 3 * y + 1 := by
  unfold collatzStep
  rw [if_neg]
  rintro ⟨r, hr⟩
  obtain ⟨k, hk⟩ := hy
  omega

/-- The unaccelerated step at an even point. -/
theorem step_of_even {y : ℕ} (hy : Even y) : collatzStep y = y / 2 := by
  unfold collatzStep
  rw [if_pos hy]

/-- Splitting a two-power multiple: for `a ≥ 1`,
    `2 ^ a * z = u + u` with `u = 2 ^ (a - 1) * z`. -/
theorem two_pow_mul_split {a z : ℕ} (ha : 1 ≤ a) :
    ∃ u : ℕ, 2 ^ a * z = u + u ∧ u = 2 ^ (a - 1) * z := by
  obtain ⟨b, hb⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  refine ⟨2 ^ b * z, ?_, ?_⟩
  · rw [hb, pow_succ]
    ring
  · rw [hb, Nat.add_sub_cancel]

/-- Iterating from an odd point through one block: if
    `3 * y + 1 = 2 ^ a * z` then for every `j ≤ a`,
    `collatzStep^[j + 1] y = 2 ^ (a - j) * z`. -/
theorem iterate_block {y a z : ℕ} (hy : Odd y) (h : 3 * y + 1 = 2 ^ a * z) :
    ∀ j : ℕ, j ≤ a → collatzStep^[j + 1] y = 2 ^ (a - j) * z := by
  intro j
  induction j with
  | zero =>
    intro _
    show collatzStep y = 2 ^ (a - 0) * z
    rw [step_of_odd hy, Nat.sub_zero]
    exact h
  | succ j ih =>
    intro hj
    have hj' : j ≤ a := by omega
    have hval := ih hj'
    show collatzStep^[j + 2] y = 2 ^ (a - (j + 1)) * z
    have hstep : collatzStep^[j + 2] y
        = collatzStep (collatzStep^[j + 1] y) :=
      Function.iterate_succ_apply' _ _ _
    rw [hstep, hval]
    have hge : 1 ≤ a - j := by omega
    obtain ⟨u, hu_add, hu_eq⟩ := two_pow_mul_split (a := a - j) (z := z) hge
    have hev : Even (2 ^ (a - j) * z) := ⟨u, hu_add⟩
    rw [step_of_even hev, hu_add]
    have hdiv : (u + u) / 2 = u := by omega
    rw [hdiv, hu_eq]
    have e2 : a - (j + 1) = a - j - 1 := by omega
    rw [e2]

/-- The one-block step: from an odd point `y` there are `a ≥ 1` and an
    odd `z` with `2 ^ a * z = 3 * y + 1` (one `BlockEq` step) and
    `collatzStep^[a + 1] y = z` (the block in the unaccelerated orbit:
    one odd step and `a` halvings). -/
theorem one_block_step {y : ℕ} (hy : Odd y) :
    ∃ a z : ℕ, 0 < a ∧ Odd z ∧ 2 ^ a * z = 3 * y + 1 ∧
      collatzStep^[a + 1] y = z := by
  obtain ⟨a, z, hdecomp, hzodd⟩ := exists_two_pow_mul_odd (3 * y + 1) (by omega)
  have ha : 0 < a := by
    rcases Nat.eq_zero_or_pos a with h0 | hpos
    · exfalso
      rw [h0] at hdecomp
      simp at hdecomp
      obtain ⟨k, hk⟩ := hy
      obtain ⟨k2, hk2⟩ := hzodd
      omega
    · exact hpos
  refine ⟨a, z, ha, hzodd, hdecomp.symm, ?_⟩
  have hval := iterate_block hy hdecomp a le_rfl
  rw [Nat.sub_self, pow_zero, one_mul] at hval
  exact hval

/-- The block decomposition, in distance form: between odd points
    `x` and `y` joined by `m` unaccelerated steps there is a positive
    word `w` with `BlockEq w x y` whose total unaccelerated length
    `w.sum + w.length` is exactly `m`. Strong induction on `m`: peel
    one block (`one_block_step`) and recurse on the remaining
    distance, which drops by `a + 1 ≥ 2`. -/
theorem block_decomp (m : ℕ) (x y : ℕ) (hx : Odd x) (hy : Odd y)
    (h : collatzStep^[m] x = y) :
    ∃ w : List ℕ, BlockEq w x y ∧ w.sum + w.length = m ∧
      ∀ a ∈ w, 0 < a := by
  induction m using Nat.strong_induction_on generalizing x y with
  | _ m ih =>
    rcases m with _ | m
    · have hxy : x = y := by
        have h0 : collatzStep^[0] x = x := Function.iterate_zero_apply _ _
        omega
      exact ⟨[], hxy.symm, by simp, by simp⟩
    · obtain ⟨a, z, ha, hzodd, hstep_eq, hiter⟩ := one_block_step hx
      have hale : a ≤ m := by
        by_contra hcon
        push Not at hcon
        have hval := iterate_block hx hstep_eq.symm m (by omega)
        rw [h] at hval
        obtain ⟨k, hk⟩ := hy
        have hge : 1 ≤ a - m := by omega
        obtain ⟨u, hu_add, -⟩ := two_pow_mul_split (a := a - m) (z := z) hge
        rw [hu_add] at hval
        omega
      have hsplit : collatzStep^[m - a] z = y := by
        have e : m + 1 = (m - a) + (a + 1) := by omega
        have h2 : collatzStep^[m + 1] x
            = collatzStep^[m - a] (collatzStep^[a + 1] x) := by
          rw [e, Function.iterate_add_apply]
        rw [hiter] at h2
        omega
      obtain ⟨w', hbe, hsum, hpos⟩ := ih (m - a) (by omega) z y hzodd hy hsplit
      refine ⟨a :: w', ⟨z, hstep_eq, hbe⟩, ?_, ?_⟩
      · have hs : (a :: w').sum = a + w'.sum := List.sum_cons
        have hl : (a :: w').length = w'.length + 1 := List.length_cons
        omega
      · intro b hb
        rcases List.mem_cons.mp hb with rfl | hb'
        · exact ha
        · exact hpos b hb'

/-- **`hC` holds.** The single hypothesis left open by
    `W7BridgeLemmas` is discharged: at an odd point of a periodic
    orbit, the collected word of accelerated blocks between
    consecutive odd points returns the point to itself. Lemma A
    (`exists_odd_iterate`) supplies the odd point; `block_decomp`
    over one full period supplies the word. -/
theorem hC_holds :
    ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n →
      ∃ i : ℕ, ∃ w : List ℕ, Odd (collatzStep^[i] n) ∧ w ≠ [] ∧
        (∀ a ∈ w, 0 < a) ∧
        BlockEq w (collatzStep^[i] n) (collatzStep^[i] n) := by
  intro n k hn hk hper
  obtain ⟨i, -, hodd⟩ := exists_odd_iterate hn hk hper
  have hper_x : collatzStep^[k] (collatzStep^[i] n) = collatzStep^[i] n := by
    have e1 : collatzStep^[k] (collatzStep^[i] n) = collatzStep^[k + i] n := by
      rw [← Function.iterate_add_apply]
    have e2 : collatzStep^[k + i] n = collatzStep^[i] (collatzStep^[k] n) := by
      rw [show k + i = i + k from by omega, Function.iterate_add_apply]
    rw [e1, e2, hper]
  obtain ⟨w, hbe, hsum, hpos⟩ :=
    block_decomp k (collatzStep^[i] n) (collatzStep^[i] n) hodd hodd hper_x
  have hwne : w ≠ [] := by
    intro hw
    rw [hw] at hsum
    simp at hsum
    omega
  exact ⟨i, w, hodd, hwne, hpos, hbe⟩


/-- The integrality form of a return: if a nonempty word returns an
    odd point `x` to itself (`BlockEq w x x`), then
    `3 ^ w.length < 2 ^ w.sum` and
    `(2 ^ w.sum - 3 ^ w.length) * x = wordOffset w` — the candidate
    return point is forced to be `x = S_w / (2 ^ A - 3 ^ k)`, with
    the divisibility `2 ^ A - 3 ^ k ∣ S_w` witnessed by `x`. This is
    the word-level object the WCAS frontier scan identified with
    the CRT context filter at past word = future word = `w` and
    with the H2 integrality test. -/
theorem blockEq_self_integrality {w : List ℕ} {x : ℕ} (hw : w ≠ [])
    (hx : Odd x) (h : BlockEq w x x) :
    (2 ^ w.sum - 3 ^ w.length) * x = wordOffset w ∧
      3 ^ w.length < 2 ^ w.sum := by
  have hbr : 2 ^ w.sum * x = 3 ^ w.length * x + wordOffset w :=
    blockReturns_of_blockEq_self h
  have hx1 : 1 ≤ x := by
    obtain ⟨k, hk⟩ := hx
    omega
  have hS : 0 < wordOffset w := wordOffset_pos hw
  have hlt : 3 ^ w.length < 2 ^ w.sum := by
    by_contra hcon
    push Not at hcon
    have hle : 2 ^ w.sum * x ≤ 3 ^ w.length * x :=
      Nat.mul_le_mul hcon le_rfl
    omega
  have hsub : (2 ^ w.sum - 3 ^ w.length) * x
      = 2 ^ w.sum * x - 3 ^ w.length * x := Nat.sub_mul _ _ _
  exact ⟨by omega, hlt⟩

/-- **The bridge hypothesis `H1` holds outright.** This is
    `bridge_unconditional` of the lab module
    `CollatzModular/W7BlockClosure.lean`, ported into this file's
    vocabulary: the block-decomposition hypothesis `hC` that
    `bridge_of_block_decomp` reduces `H1` to is discharged by
    `hC_holds` above, so no hypothesis remains here. With this
    theorem in the file, the reduction's only unproved hypothesis
    is `H2` (RemainingCycles). -/
theorem h1_holds : H1 :=
  fun n k hn hk hper => bridge_of_block_decomp hC_holds hn hk hper

/-- The reduction: the step's conclusion `H2` of reduction R1 follows
    from the remaining cycle hypothesis `H2` of this file alone. The
    skeleton's `H1` argument is discharged in-file by `h1_holds` and
    is not used. The all-ones case of the case split is discharged
    by `allOnes_not_blockReturns`, not assumed. -/
theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R1.H2 := by
  intro _ hrem n k hn hk hper
  obtain ⟨x, w, hxodd, hwne, hwpos, hret, ⟨i, _⟩, ⟨j, hj⟩⟩ :=
    h1_holds n k hn hk hper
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
