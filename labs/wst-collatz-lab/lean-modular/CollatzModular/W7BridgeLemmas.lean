/-
  WST Collatz lab — W7 bridge lemmas (WCAS attack on W7's hypotheses,
  2026-12-31). MIT, (c) Us / TBI.

  Work identity: `collatz-w7-wcas-bridge-20261231`.

  The W7 desk-form reduction (`lean/desk/W7R1H2Reduction.lean`) reduces
  the cycle step `CollatzConjecture.collatz_conjecture.R1.H2` to two
  hypotheses, there named `H1` (BridgeHypothesis) and `H2`
  (RemainingCycles). This module attacks `H1`. It proves, in the same
  vocabulary (`collatzStep` restated identically to
  FormalConjectures' definition, the lab's disclosed shim device):

  * `exists_odd_iterate` — every positive periodic orbit of the
    unaccelerated map contains an odd point (the all-even case would
    halve at every step, contradicting return). [Lemma A]
  * `exists_iterate_back` — a point on a periodic orbit reaches back:
    from `x = collatzStep^[i] n` on a `k`-periodic orbit of `n`, some
    iterate of `x` is `n`. [Lemma B]
  * `block_identity` — the closed-form identity for the relational
    block form `BlockEq`: `2 ^ (sum w) * y = 3 ^ (length w) * x +
    wordOffset w`, with `wordOffset`/`BlockReturns` copied verbatim
    from the W7 desk file; hence `BlockEq w x x → BlockReturns x w`.
  * `bridge_of_block_decomp` — the capstone: `H1` (in the W7 file's
    exact form) follows from the single remaining hypothesis `hC`,
    the block decomposition of a periodic orbit at an odd point:
    the odd point's return is realized by one accelerated block in
    the relational form `BlockEq`. Lemmas A and B and the closed form
    are proved here; `hC` is the precisely named remainder.
-/

import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Common
import Mathlib.Tactic.Ring

namespace W7Bridge

/-- The unaccelerated Collatz step, identical to FormalConjectures'
    `CollatzConjecture.collatzStep` (the shim device of W1/W2b/W3). -/
def collatzStep (n : ℕ) : ℕ := if Even n then n / 2 else 3 * n + 1

/-- The offset `S` of a witness word, verbatim from the W7 desk file. -/
def wordOffset : List ℕ → ℕ
  | [] => 0
  | a :: w => 3 ^ w.length + 2 ^ a * wordOffset w

/-- The return equation of a word, verbatim from the W7 desk file. -/
def BlockReturns (x : ℕ) (w : List ℕ) : Prop :=
  2 ^ w.sum * x = 3 ^ w.length * x + wordOffset w

/-- Relational form of an accelerated block: `BlockEq w x y` says `y`
    is reached from `x` by the block `w`, each step exact:
    one step `a` from `x` lands on some `z` with `2 ^ a * z = 3 * x + 1`,
    and the remaining word takes `z` to `y`. -/
def BlockEq : List ℕ → ℕ → ℕ → Prop
  | [], x, y => y = x
  | a :: w, x, y => ∃ z : ℕ, 2 ^ a * z = 3 * x + 1 ∧ BlockEq w z y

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

end W7Bridge
