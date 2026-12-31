/-
  WST Collatz lab — W5 finite probe family: the pair-product inequality
  of the terminal-minimum lemma, formalized (2026-12-31).
  work_id: collatz-lts-w5-probe-family-20261231
  MIT, (c) Us / TBI.

  The terminal-minimum cutoff behind the W5 window probes
  (docs/P2_TERMINAL_MINIMUM_BOUND.md) rests on one analytic inequality:
  for every y > 0,

      (1 + 1/(3(y+2)))^9 * (1 + 1/(3(y+6)))^9 < (y+6)/y.

  Clearing positive denominators, this is the positivity of

      (y+6)(3y+6)^9(3y+18)^9 - y(3y+7)^9(3y+19)^9,

  a polynomial whose coefficients in degrees 0 through 17 are all
  strictly positive and whose coefficients in degrees 18 and 19
  vanish. This module proves the positivity and the inequality over
  the rationals, kernel-checked. It is one lemma of the lab's own
  finite-probe machinery serving desk step
  `CollatzConjecture.collatz_conjecture.R1.H1.R1.H1` (@Twalways);
  it proves nothing about the Collatz conjecture itself.

  No `native_decide`, no `sorry`. See
  docs/LTS-W5-PROBE-FAMILY-20261231.md.
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace CollatzLab

/-- The pair-product difference polynomial of the terminal-minimum
lemma is strictly positive at every positive rational. The proof is
the exact coefficient computation recorded in
docs/P2_TERMINAL_MINIMUM_BOUND.md: the difference equals the displayed
sum of positive monomials (degrees 0 to 17; the degree-18 and
degree-19 coefficients cancel to zero). -/
theorem w5_pair_product_pos (y : ℚ) (hy : 0 < y) :
    0 < (y + 6) * (3 * y + 6) ^ 9 * (3 * y + 18) ^ 9
        - y * (3 * y + 7) ^ 9 * (3 * y + 19) ^ 9 := by
  have hid : (y + 6) * (3 * y + 6) ^ 9 * (3 * y + 18) ^ 9
        - y * (3 * y + 7) ^ 9 * (3 * y + 19) ^ 9
      = 11994027762626592768
        + 60941558662955449883 * y
        + 144163376222593493250 * y ^ 2
        + 210814282540124672895 * y ^ 3
        + 213368006432971608048 * y ^ 4
        + 158562419158847412252 * y ^ 5
        + 89557339638954233592 * y ^ 6
        + 39252325331882117052 * y ^ 7
        + 13510232375334139152 * y ^ 8
        + 3671052462695231802 * y ^ 9
        + 787203078625254348 * y ^ 10
        + 132416939316115458 * y ^ 11
        + 17255079243376272 * y ^ 12
        + 1705113914651532 * y ^ 13
        + 123397500836088 * y ^ 14
        + 6163429512780 * y ^ 15
        + 189749946168 * y ^ 16
        + 2711943423 * y ^ 17 := by ring
  rw [hid]
  positivity

/-- The pair-product inequality of the terminal-minimum lemma
(docs/P2_TERMINAL_MINIMUM_BOUND.md): for every y > 0,
(1 + 1/(3(y+2)))^9 * (1 + 1/(3(y+6)))^9 < (y+6)/y over ℚ. -/
theorem w5_pair_product (y : ℚ) (hy : 0 < y) :
    (1 + 1 / (3 * (y + 2))) ^ 9 * (1 + 1 / (3 * (y + 6))) ^ 9
      < (y + 6) / y := by
  have h1 : (1 : ℚ) + 1 / (3 * (y + 2)) = (3 * y + 7) / (3 * y + 6) := by
    field_simp
    ring
  have h2 : (1 : ℚ) + 1 / (3 * (y + 6)) = (3 * y + 19) / (3 * y + 18) := by
    field_simp
    ring
  have hpos := w5_pair_product_pos y hy
  have hL : (1 + 1 / (3 * (y + 2))) ^ 9 * (1 + 1 / (3 * (y + 6))) ^ 9
      = ((3 * y + 7) ^ 9 * (3 * y + 19) ^ 9)
        / ((3 * y + 6) ^ 9 * (3 * y + 18) ^ 9) := by
    rw [h1, h2, div_pow, div_pow, div_mul_div_comm]
  have hB : (0 : ℚ) < (3 * y + 6) ^ 9 * (3 * y + 18) ^ 9 := by positivity
  have hy0 : y ≠ 0 := ne_of_gt hy
  have hB0 : ((3 * y + 6) ^ 9 * (3 * y + 18) ^ 9) ≠ 0 := ne_of_gt hB
  rw [hL]
  field_simp
  nlinarith [hpos]

end CollatzLab
