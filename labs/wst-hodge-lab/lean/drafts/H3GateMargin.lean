/-
DRAFT — NOT QUALIFIED, NOT A PROOF OF ANY PART OF THE NODE.
work_id: lts-r3h2-r1h3-shared-node-20261231. Date: Dec 31, 2026.

Arithmetic skeleton of the gate inside hypothesis H1 of reduction R2 of the
shared node `wp-hodge-conjecture.R3.H2.R1.H3` (Open Math Agents
wp-hodge-conjecture tree, imported HEAD 5a5887fc; reduction file
`reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.lean`, lines 122–147).

In that hypothesis, for a host datum with upper profile `h` and a putative
lower profile `u : ℕ → ℕ`, compatibility is the binomial convolution
  h j = ∑ l ∈ range (j+1), C(j,l) * 2^l * u (j - l),
and the gate at level m is
  2 * f m + (∑ l ∈ range (m+1), C(m,l) * C(l, l/2) * u (m - l)) < h m,
where `f m` is a finrank term. This module formalizes, over ℤ, the two
profiles and the exact margin identity
  h j - c j = ∑ l, C(j,l) * (2^l - C(l, l/2)) * u (j - l),
so the gate is equivalent to `2 * f < (margin convolution)`. This is the
same margin form the Hodge lab's half-defect analysis uses
(`docs/R3-HALF-DEFECT-F1-GATES-FERMAT114-20261230.md`, where the identity
was verified symbolically over ℤ for m = 1..6); here it is proved for
all j. The lemma `choose_half_le_pow` records why the per-index factor
`2^l - C(l, l/2)` is a genuine nonnegative margin over ℕ as well.

NOTHING in this file discharges, or is a step toward discharging, the
node R3.H2.R1.H3 itself: the node's content is the existence of the host
data and of the profiles, not this arithmetic. The file deliberately has
no imports from the OMA shell.
-/

import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

namespace H3Gate

/-- The upper binomial-convolution profile of `u` over ℤ:
`h j = ∑ l ∈ range (j+1), C(j,l) * 2^l * u (j - l)`. -/
def hProfile (u : ℕ → ℤ) (j : ℕ) : ℤ :=
  ∑ l ∈ Finset.range (j + 1), (j.choose l : ℤ) * 2 ^ l * u (j - l)

/-- The central-binomial correction profile of `u` over ℤ:
`c j = ∑ l ∈ range (j+1), C(j,l) * C(l, l/2) * u (j - l)`. -/
def cProfile (u : ℕ → ℤ) (j : ℕ) : ℤ :=
  ∑ l ∈ Finset.range (j + 1), (j.choose l : ℤ) * (l.choose (l / 2) : ℤ) * u (j - l)

/-- The margin identity: `h j - c j` is the same convolution with the
per-index margin factor `2^l - C(l, l/2)`. -/
theorem margin_identity (u : ℕ → ℤ) (j : ℕ) :
    hProfile u j - cProfile u j =
      ∑ l ∈ Finset.range (j + 1),
        (j.choose l : ℤ) * ((2 : ℤ) ^ l - (l.choose (l / 2) : ℤ)) * u (j - l) := by
  unfold hProfile cProfile
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun l _ => ?_
  ring

/-- The gate `2 * f + c j < h j` is equivalent to `2 * f` lying below the
margin convolution. -/
theorem gate_iff_margin (u : ℕ → ℤ) (f : ℤ) (j : ℕ) :
    (2 * f + cProfile u j < hProfile u j) ↔
      2 * f < ∑ l ∈ Finset.range (j + 1),
        (j.choose l : ℤ) * ((2 : ℤ) ^ l - (l.choose (l / 2) : ℤ)) * u (j - l) := by
  rw [← margin_identity, lt_sub_iff_add_lt, add_comm (2 * f) (cProfile u j)]

/-- At level 1 the margin is exactly `u 0`: the `l = 0` factor vanishes
(`2^0 - C(0,0) = 0`) and the `l = 1` factor is `2 - C(1,0) = 1`. -/
theorem margin_one (u : ℕ → ℤ) : hProfile u 1 - cProfile u 1 = u 0 := by
  rw [margin_identity]
  norm_num [Finset.sum_range_succ]

/-- The central binomial coefficient is at most the full power of two,
so the margin factor `2^l - C(l, l/2)` is nonnegative over ℕ: it is the
sum of all the other binomial coefficients in row `l`. -/
theorem choose_half_le_pow (l : ℕ) : l.choose (l / 2) ≤ 2 ^ l := by
  have hle : l.choose (l / 2) ≤ ∑ k ∈ Finset.range (l + 1), l.choose k :=
    Finset.single_le_sum (fun i _ => Nat.zero_le _) (Finset.mem_range.mpr (Nat.lt_succ.mpr (Nat.div_le_self l 2)))
  rwa [Nat.sum_range_choose] at hle

end H3Gate
