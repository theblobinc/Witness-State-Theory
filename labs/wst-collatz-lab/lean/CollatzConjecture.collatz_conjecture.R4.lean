import FormalConjectures.Wikipedia.CollatzConjecture
import OMAReductions.R_CollatzConjecture_collatz_conjecture_R2

-- Reduction CollatzConjecture.collatz_conjecture.R4 of Collatz conjecture
-- Credit: @theblobinc
-- Each H becomes its own step once this file is accepted. Proving all of them closes the problem.
-- Threshold-split improvement of @Twalways's reduction R2 (halving-ratio
-- contraction), authored by @theblobinc (WST Collatz lab, work item W6):
-- H1 below is R2's H1 unchanged, and H2 is the threshold-split hypothesis
-- H2' at T = 1000000. The R2 namespace block proves that the split
-- hypothesis follows from R2's H2 and that H1 with H2' closes the problem.

/-!
# Collatz = finite base check + threshold-split halving-ratio contraction

This file improves @Twalways's reduction `R2` in exactly one place: the
halving-ratio hypothesis `H2`. In `R2`, `H2` asks, for every surviving
`n ≥ 1000`, for a prefix whose even/odd step counts `e, o` satisfy
`3001 ^ o < 2 ^ e * 1000 ^ o`, i.e. `e / o > log₂(3.001) ≈ 1.58544`. The
constant `3001 / 1000` is the uniform bound `(3 * n + 1) ≤ (3001 / 1000) * n`
valid at `n ≥ 1000`: every odd step is charged `3.001` instead of the exact
`3 + 1 / n`. That slack (`≈ 4.8 × 10⁻⁴` over `log₂ 3 ≈ 1.58496`) is an
artefact of the round threshold, not of the mathematics.

For a split threshold `T ≥ 1000` the same descent argument works with the
sharp constant `(3 * T + 1) / T` above `T`, because the linear bound it
needs, `T * (3 * n + 1) ≤ (3 * T + 1) * n`, holds exactly when `T ≤ n`.
The improved hypothesis `H2' T` therefore splits at `T`:

* below `T` (and at least `1000`), the original `3001 / 1000` ratio is
  required, exactly as in `H2` — a finite band of starting values;
* at or above `T`, the sharp ratio `(3 * T + 1) ^ o < 2 ^ e * T ^ o` is
  required, i.e. `e / o > log₂(3 + 1 / T)`.

`H2' T` is strictly weaker than `H2` (`H2_implies_H2'` below: the original
hypothesis proves the split one, since `(3 * T + 1) * 1000 ≤ 3001 * T`
whenever `1000 ≤ T`), and `main'` closes the conjecture from `H1` and
`H2' T` by the same strong-induction argument as `R2`'s `main`, with the
generalised descent lemma `descent_of_ratio_gen` above the split and
@Twalways's `descent_of_ratio` below it. Replacing `H2` by `H2' T`
therefore weakens the remaining open step of the `R2` route without
touching any other part of the reduction.

At `T = 1000000` the sharp constant is `3000001 / 1000000 = 3.000001`,
with `log₂(3.000001) ≈ 1.5849630`: the excess over `log₂ 3` drops from
`≈ 4.8 × 10⁻⁴` to `≈ 4.8 × 10⁻⁷`, a factor of about `1000`. The band
`1000 ≤ n < 1000000` is finite (83,249 surviving starting values) and each
band instance of the original ratio is discharged by an explicit witness
prefix, verified in exact integer arithmetic (see the W6 record,
`docs/LTS-W6-THRESHOLD-SPLIT-20261231.md` in the WST Collatz lab).
-/

namespace OMA.R_CollatzConjecture_collatz_conjecture_R2

open CollatzConjecture

/-- Threshold-split halving-ratio contraction: for every `n ≥ 1000`
surviving the combined sieves of `R2` (the same 8 of 96 residue classes),
there is a prefix whose step counts `e, o` satisfy the original ratio
`3001 ^ o < 2 ^ e * 1000 ^ o` whenever `n < T`, and the sharp ratio
`(3 * T + 1) ^ o < 2 ^ e * T ^ o` whenever `T ≤ n`. -/
def H2' (T : ℕ) : Prop :=
  ∀ n : ℕ, 1000 ≤ n →
    (n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      let e := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
      let o := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
      (n < T → 3001 ^ o < 2 ^ e * 1000 ^ o) ∧
      (T ≤ n → (3 * T + 1) ^ o < 2 ^ e * T ^ o)

/-- Generalised descent from a sharp ratio: @Twalways's
`descent_of_ratio` with the threshold `1000` replaced by an arbitrary
`T ≤ n` and the constant `3001 / 1000` by `(3 * T + 1) / T`. The only
property of `1000` the original proof uses is the linear bound
`1000 * (3 * n + 1) ≤ 3001 * n`; here it is
`T * (3 * n + 1) ≤ (3 * T + 1) * n`, which holds exactly because
`T ≤ n`. -/
lemma descent_of_ratio_gen {T n m : ℕ} (hn : T ≤ n) (hn0 : 0 < n)
    (hratio :
      (3 * T + 1) ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card <
      2 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card *
        T ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card) :
    ∃ t : ℕ, collatzStep^[t] n < n := by
  by_contra! hge
  set e := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
  set o := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
  have hpb := prefix_bound n m (fun t _ => hge t)
  have hge_m : n ≤ collatzStep^[m] n := hge m
  have hstep1 : 2 ^ e * n ^ o * n ≤ (3 * n + 1) ^ o * n :=
    le_trans (Nat.mul_le_mul_left _ hge_m) hpb
  have hstep2 : 2 ^ e * n ^ o ≤ (3 * n + 1) ^ o :=
    Nat.le_of_mul_le_mul_right hstep1 hn0
  have hlin : T * (3 * n + 1) ≤ (3 * T + 1) * n := by
    calc T * (3 * n + 1) = 3 * T * n + T := by ring
      _ ≤ 3 * T * n + n := Nat.add_le_add_left hn _
      _ = (3 * T + 1) * n := by ring
  have hpow : (T * (3 * n + 1)) ^ o ≤ ((3 * T + 1) * n) ^ o :=
    Nat.pow_le_pow_left hlin o
  have hstep3 : 2 ^ e * T ^ o * n ^ o ≤ (3 * T + 1) ^ o * n ^ o := calc
    2 ^ e * T ^ o * n ^ o
        = T ^ o * (2 ^ e * n ^ o) := by ring
    _ ≤ T ^ o * (3 * n + 1) ^ o := Nat.mul_le_mul_left _ hstep2
    _ = (T * (3 * n + 1)) ^ o := by rw [mul_pow]
    _ ≤ ((3 * T + 1) * n) ^ o := hpow
    _ = (3 * T + 1) ^ o * n ^ o := by rw [mul_pow]
  have hmul : (3 * T + 1) ^ o * n ^ o < 2 ^ e * T ^ o * n ^ o := by
    calc (3 * T + 1) ^ o * n ^ o
        < (2 ^ e * T ^ o) * n ^ o :=
          mul_lt_mul_of_pos_right hratio (pow_pos hn0 o)
    _ = 2 ^ e * T ^ o * n ^ o := by ring
  exact absurd (lt_of_lt_of_le hmul hstep3) (lt_irrefl _)

/-- The original hypothesis `H2` proves the split hypothesis `H2' T` for
every `T ≥ 1000`: below `T` the required ratio is `H2`'s own, and above
`T` the sharp ratio follows from `H2`'s because
`(3 * T + 1) * 1000 ≤ 3001 * T`. So `H2' T` is a genuine weakening of
`H2`, and any future proof of `H2' T` discharges strictly less than a
proof of `H2` would. -/
theorem H2_implies_H2' {T : ℕ} (hT : 1000 ≤ T) (h2 : H2) : H2' T := by
  intro n hn1000 hsurv h3
  obtain ⟨m, hm⟩ := h2 n hn1000 hsurv h3
  refine ⟨m, fun _ => hm, fun hnT => ?_⟩
  have hT0 : 0 < T := by omega
  have hlin : (3 * T + 1) * 1000 ≤ 3001 * T := by
    calc (3 * T + 1) * 1000 = 3000 * T + 1000 := by ring
      _ ≤ 3000 * T + T := Nat.add_le_add_left hT _
      _ = 3001 * T := by ring
  have hpow : (3 * T + 1) ^ ((Finset.range m).filter
        (fun i => collatzStep^[i] n % 2 = 1)).card *
      1000 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card ≤
      3001 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card *
      T ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card := by
    calc (3 * T + 1) ^ ((Finset.range m).filter
          (fun i => collatzStep^[i] n % 2 = 1)).card *
        1000 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
        = ((3 * T + 1) * 1000) ^ ((Finset.range m).filter
          (fun i => collatzStep^[i] n % 2 = 1)).card := by rw [mul_pow]
      _ ≤ (3001 * T) ^ ((Finset.range m).filter
          (fun i => collatzStep^[i] n % 2 = 1)).card :=
          Nat.pow_le_pow_left hlin _
      _ = 3001 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card *
          T ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card := by
          rw [mul_pow]
  have hlt : (3 * T + 1) ^ ((Finset.range m).filter
        (fun i => collatzStep^[i] n % 2 = 1)).card *
      1000 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card <
      (2 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card *
        T ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card) *
      1000 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card := by
    calc (3 * T + 1) ^ ((Finset.range m).filter
          (fun i => collatzStep^[i] n % 2 = 1)).card *
        1000 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
        ≤ 3001 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card *
          T ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card := hpow
      _ < (2 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card *
          1000 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card) *
          T ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card :=
          mul_lt_mul_of_pos_right hm (pow_pos hT0 _)
      _ = (2 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card *
          T ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card) *
          1000 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card := by
          ring
  exact Nat.lt_of_mul_lt_mul_right hlt

/-- The improved reduction: the Collatz conjecture follows from the
finite base check `H1` (unchanged from `R2`) and the threshold-split
hypothesis `H2' T`. The proof is @Twalways's `main` with the single
surviving-class case split at `T`: below `T` it applies `H2' T`'s band
clause with the original `descent_of_ratio`; at or above `T` it applies
the sharp clause with `descent_of_ratio_gen`. -/
theorem main' {T : ℕ} (hT : 1000 ≤ T) :
    H1 → H2' T → type_of% @CollatzConjecture.collatz_conjecture := by
  intro h1 h2 n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    by_cases hsmall : n < 1000
    · exact h1 n hn hsmall
    · have hge1000 : 1000 ≤ n := by omega
      have hgt1 : 1 < n := by omega
      by_cases h2m : n % 2 = 0
      · have hlt := descent_even hgt1 h2m
        obtain ⟨r, hr⟩ := ih (collatzStep^[1] n) hlt (iterate_pos hn 1)
        exact ⟨r + 1, by rw [Function.iterate_add_apply, hr]⟩
      · by_cases h4 : n % 4 = 1
        · have hlt := descent_mod4_1 hgt1 h4
          obtain ⟨r, hr⟩ := ih (collatzStep^[3] n) hlt (iterate_pos hn 3)
          exact ⟨r + 3, by rw [Function.iterate_add_apply, hr]⟩
        · by_cases h16 : n % 16 = 3
          · have hlt := descent_mod16_3 h16
            obtain ⟨r, hr⟩ := ih (collatzStep^[6] n) hlt (iterate_pos hn 6)
            exact ⟨r + 6, by rw [Function.iterate_add_apply, hr]⟩
          · by_cases h32a : n % 32 = 11
            · have hlt := descent_mod32_11 h32a
              obtain ⟨r, hr⟩ := ih (collatzStep^[8] n) hlt (iterate_pos hn 8)
              exact ⟨r + 8, by rw [Function.iterate_add_apply, hr]⟩
            · by_cases h32b : n % 32 = 23
              · have hlt := descent_mod32_23 h32b
                obtain ⟨r, hr⟩ := ih (collatzStep^[8] n) hlt (iterate_pos hn 8)
                exact ⟨r + 8, by rw [Function.iterate_add_apply, hr]⟩
              · by_cases h3 : n % 3 = 2
                · have h6 : n % 6 = 5 := by omega
                  obtain ⟨m, hmpos, hmlt, hmeq, hm1, hm2⟩ := coalesce_mod6_5 h6
                  obtain ⟨t, ht⟩ := ih m hmlt hmpos
                  have ht2 : 2 ≤ t := by
                    by_contra! hlt2
                    interval_cases t
                    · simp at ht; exact hm1 ht
                    · simp at ht; exact hm2 ht
                  refine ⟨t - 2, ?_⟩
                  rw [← hmeq, ← Function.iterate_add_apply, Nat.sub_add_cancel ht2, ht]
                · have hsurv : n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31 := by
                    omega
                  obtain ⟨m, hm⟩ := h2 n hge1000 hsurv h3
                  by_cases hnT : n < T
                  · obtain ⟨t, ht⟩ := descent_of_ratio hge1000 (hm.1 hnT)
                    obtain ⟨r, hr⟩ := ih (collatzStep^[t] n) ht (iterate_pos hn t)
                    exact ⟨r + t, by rw [Function.iterate_add_apply, hr]⟩
                  · have hnT' : T ≤ n := by omega
                    obtain ⟨t, ht⟩ := descent_of_ratio_gen hnT' hn (hm.2 hnT')
                    obtain ⟨r, hr⟩ := ih (collatzStep^[t] n) ht (iterate_pos hn t)
                    exact ⟨r + t, by rw [Function.iterate_add_apply, hr]⟩

/-- The split at `T = 1000000`: above a million, the required ratio is
`(3000001 / 1000000) ^ o < 2 ^ e`, with
`log₂(3000001 / 1000000) ≈ 1.5849630` against `R2`'s
`log₂(3001 / 1000) ≈ 1.5854433`. -/
theorem main'_1000000 :
    H1 → H2' 1000000 → type_of% @CollatzConjecture.collatz_conjecture :=
  main' (by norm_num)

end OMA.R_CollatzConjecture_collatz_conjecture_R2

namespace OMA.R_CollatzConjecture_collatz_conjecture_R4

/-- The finite base check, unchanged from @Twalways's reduction R2. -/
def H1 : Prop := OMA.R_CollatzConjecture_collatz_conjecture_R2.H1

/-- The threshold-split halving-ratio hypothesis at `T = 1000000`: below
the split the original ratio of R2's `H2`, at or above it the sharp ratio
`(3 * T + 1) ^ o < 2 ^ e * T ^ o`. The R2 block above proves it follows
from R2's `H2` (`H2_implies_H2'`), so this hypothesis is strictly
weaker than R2's. -/
def H2 : Prop := OMA.R_CollatzConjecture_collatz_conjecture_R2.H2' 1000000

/-- The improved reduction: `H1` and the split hypothesis `H2` close the
Collatz conjecture, by the strong-induction argument of R2 with the
generalised descent lemma above the split. -/
theorem main : H1 → H2 → type_of% @CollatzConjecture.collatz_conjecture :=
  OMA.R_CollatzConjecture_collatz_conjecture_R2.main'_1000000

end OMA.R_CollatzConjecture_collatz_conjecture_R4
