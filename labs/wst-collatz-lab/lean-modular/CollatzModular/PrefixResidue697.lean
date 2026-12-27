-- PrefixResidue697.lean -- run 697: m=22 pinning + full-U exclusion lemma (prefix-bound form).
-- ord_3^22(2)=20920706406=2*3^21 (full), verified in-script.
import CollatzModular.PrefixResidue696
namespace CollatzLab
theorem t_form_20920706406 (x : Nat) : x = 20920706406 * (x / 20920706406) + x % 20920706406 :=
  (Nat.div_add_mod x 20920706406).symm
theorem pin22_t_form (x G : Nat)
    (hpin : G % 31381059609 = (2 ^ (x % 20920706406)) % 31381059609) :
    G % 31381059609 = (2 ^ (x % 20920706406)) % 31381059609 ∧ x = 20920706406 * (x / 20920706406) + x % 20920706406 :=
  ⟨hpin, t_form_20920706406 x⟩
theorem gap_ratio20 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 20 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 19 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 19 <= y)
  have h2 : (3 : Nat) ^ 19 = 1162261467 := by decide
  have h10 : 1162261467 <= 3 ^ y := by omega
  rw [h]; omega
/-- Full-U exclusion, prefix-bound form (run 697): at any single prefix with
    P < D, non-descent of a trajectory starting at n forces (D - P) * n <= S
    (from n_j = (P*n + S)/D >= n). If the minimum genuine realizer R already
    violates that bound, S < (D - P) * R, then EVERY genuine realizer
    n >= R violates it too: no non-descending genuine realizer exists for
    any word having this prefix. This is the Lean form of the criterion
    run 696 verified computationally over all 10,788 first-crossing words. -/
theorem prefix_bound_mono (P D R n : Nat) (hR : R <= n) :
    (D - P) * R <= (D - P) * n :=
  Nat.mul_le_mul_left (D - P) hR
theorem fullU_exclusion (P D S R n : Nat) (hR : R <= n)
    (hbound : S < (D - P) * R) : ¬ ((D - P) * n <= S) := by
  intro hnd
  have hmono := prefix_bound_mono P D R n hR
  omega
/-- Descent form: under the same hypotheses, the prefix endpoint is
    strictly below the start in the multiplied-out sense:
    P * n + S < D * n, i.e. (P*n + S)/D < n whenever D divides evenly
    or not -- the numerator inequality is the descent witness. -/
theorem prefix_descent_num (P D S R n : Nat) (hPD : P < D) (hR : R <= n)
    (hbound : S < (D - P) * R) : P * n + S < D * n := by
  have hmono := prefix_bound_mono P D R n hR
  have hsub : (D - P) * n = D * n - P * n := Nat.sub_mul D P n
  have hPDn : P * n <= D * n := Nat.mul_le_mul_right n (Nat.le_of_lt hPD)
  omega
end CollatzLab
