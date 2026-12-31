/-
  WST Collatz lab — W7 block closure: discharge of the hypothesis `hC`
  left open by `CollatzModular/W7BridgeLemmas.lean` (2026-12-31).
  MIT, (c) Us / TBI.

  Work identity: `collatz-w7-hc-attack-20261231`.

  `W7BridgeLemmas.bridge_of_block_decomp` reduced the W7 desk-form
  reduction's bridge hypothesis `H1` to the single hypothesis

    hC : ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n →
      ∃ i : ℕ, ∃ w : List ℕ, Odd (collatzStep^[i] n) ∧ w ≠ [] ∧
        (∀ a ∈ w, 0 < a) ∧
        BlockEq w (collatzStep^[i] n) (collatzStep^[i] n)

  This module DISCHARGES `hC`, along the route recorded in
  `docs/LTS-W7-WCAS-ATTACK-20261231.md`: the one-block step at an odd
  point (`one_block_step`: from odd `y`, `a = v2(3y + 1) ≥ 1` halvings
  after the odd step land on the next odd point `z` with
  `2 ^ a * z = 3 * y + 1` exactly, i.e. `collatzStep^[a + 1] y = z`),
  collected over the orbit by strong induction on the remaining
  period (`block_decomp`: between any two odd points joined by `m`
  unaccelerated steps there is a positive word `w` with
  `BlockEq w x y` and `w.sum + w.length = m`).

  Consequences recorded here:

  * `hC_holds` — `hC` itself, proved. Hence
  * `bridge_unconditional` — the W7 bridge hypothesis `H1` holds
    unconditionally in this vocabulary (via
    `bridge_of_block_decomp hC_holds`).
  * `blockEq_self_integrality` — the word-level integrality form of a
    return: `BlockEq w x x` at an odd point forces
    `3 ^ w.length < 2 ^ w.sum` and
    `(2 ^ w.sum - 3 ^ w.length) * x = wordOffset w`, i.e.
    `x = S_w / (2 ^ A - 3 ^ k)` with the divisibility witnessed by
    `x` itself. This is the same object the WCAS frontier scan
    (`wcas-collatz-frontier-scan-20261231`, branch record §22)
    identified at the word level: the CRT context filter with past
    word = future word = `w` is the H2 integrality test
    `x = S_w / (2 ^ A - 3 ^ k)`. The scan's bounded-length
    enumeration (699,048 words) is evidence only; the universal
    statement that no non-cycle word passes the test remains
    hypothesis `H2` of the W7 file, untouched by this module.
-/

import CollatzModular.W7BridgeLemmas

namespace W7Bridge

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

/-- The W7 bridge hypothesis `H1`, unconditional in this vocabulary:
    `bridge_of_block_decomp` applied to the proved `hC_holds`. -/
theorem bridge_unconditional {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    (hper : collatzStep^[k] n = n) :
    ∃ x : ℕ, ∃ w : List ℕ, Odd x ∧ w ≠ [] ∧ (∀ a ∈ w, 0 < a) ∧
      BlockReturns x w ∧ (∃ i : ℕ, collatzStep^[i] n = x) ∧
      (∃ j : ℕ, collatzStep^[j] x = n) :=
  bridge_of_block_decomp hC_holds hn hk hper

/-- The offset of a nonempty word is positive. -/
theorem wordOffset_pos {w : List ℕ} (hw : w ≠ []) : 0 < wordOffset w := by
  cases w with
  | nil => exact absurd rfl hw
  | cons a w =>
    have h1 : (0 : ℕ) < 3 ^ w.length := pow_pos (by norm_num) _
    show 0 < 3 ^ w.length + 2 ^ a * wordOffset w
    omega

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

end W7Bridge
