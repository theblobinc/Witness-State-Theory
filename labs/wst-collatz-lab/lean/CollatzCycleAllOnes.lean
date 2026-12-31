/-
  WST Collatz lab — LeftToSolve work list item W7 (cycle branch), part 1.
  work_id: collatz-lts-w7-cycle-branch-20261231
  MIT, (c) Us / TBI.

  The all-ones obstruction for the accelerated Collatz map, formalized.
  This is item (i) of the lab's two standing cycle results (worklist W7,
  docs/LTS-COLLATZ-WORKLIST-20261230.md): no finite positive integer
  realizes the infinite all-ones witness word — its only realizer is the
  2-adic integer -1 — and consequently the all-ones word has no periodic
  point at all.

  The desk step this serves is `CollatzConjecture.collatz_conjecture.R1.H2`
  of @Dugongue's reduction R1 (mirror at
  labs/wst-arithmetic-synthesis-lab/l2s-corpus/oma-collatz/, upstream HEAD
  41854acd): "no nontrivial cycles". The H2 statement below is copied
  character-for-character from the reduction file
  `reductions/CollatzConjecture.collatz_conjecture.R1.lean`, with
  `collatzStep` staged as a shim carrying the FormalConjectures definition
  verbatim (the same disclosed staging device as work items W1 and W2b,
  whose audits prove no audited declaration depends on the upstream
  statement module's own sorry).

  No `native_decide`, no `sorry`. See docs/LTS-W7-CYCLE-BRANCH-20261231.md.
-/
import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Nat.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace CollatzCycle

/-- The Collatz step, exactly as in FormalConjectures
    (`CollatzConjecture.collatzStep`): divide by two on even inputs,
    triple and add one on odd inputs. -/
def collatzStep (n : Nat) : Nat :=
  if Even n then n / 2 else 3 * n + 1

/-- @Dugongue's hypothesis H2 of reduction R1, verbatim: no nontrivial
    cycles — a positive integer that returns to itself under the
    unaccelerated map lies on the trivial cycle `{1, 2, 4}`. -/
def H2 : Prop :=
  ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n = 1 ∨ n = 2 ∨ n = 4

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
    `k`-th iterate. This is the lab's standing identity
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

end CollatzCycle
