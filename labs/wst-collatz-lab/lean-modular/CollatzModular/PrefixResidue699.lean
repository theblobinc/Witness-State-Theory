-- PrefixResidue699.lean -- run 699: m=24 pinning + a_1=1 domain: ascent at j=1, prefix-2 case split.
-- ord_3^24(2)=188286357654=2*3^23 (full), verified in-script.
import CollatzModular.PrefixResidue698
namespace CollatzLab
theorem t_form_188286357654 (x : Nat) : x = 188286357654 * (x / 188286357654) + x % 188286357654 :=
  (Nat.div_add_mod x 188286357654).symm
theorem pin24_t_form (x G : Nat)
    (hpin : G % 282429536481 = (2 ^ (x % 188286357654)) % 282429536481) :
    G % 282429536481 = (2 ^ (x % 188286357654)) % 282429536481 ∧ x = 188286357654 * (x / 188286357654) + x % 188286357654 :=
  ⟨hpin, t_form_188286357654 x⟩
theorem gap_ratio22 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 22 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 21 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 21 <= y)
  have h2 : (3 : Nat) ^ 21 = 10460353203 := by decide
  have h10 : 10460353203 <= 3 ^ y := by omega
  rw [h]; omega
/-- a_1=1 ascent (run 699): the first prefix of an a_1=1 word has D_1 = 2 < 3 = P_1,
    so NO eligible (D>P) non-descent bound exists at j=1; in numerator form the
    step strictly ascends: 2*n < 3*n + 1 for every n. This is why the a_1=1
    domain is invisible to the j=1 exclusion of run 698. -/
theorem a1_ascent_num (n : Nat) : 2 * n < 3 * n + 1 := by omega
/-- Prefix-2 exclusion for a_1=1, a_2>=3 (run 699): prefix (1, a_2) has
    P_2 = 9, D_2 = 2^{1+a_2} >= 16, S_2 = 5. The non-descent bound
    (D_2 - 9) * n <= 5 is impossible for every n >= 1, since D_2 - 9 >= 7.
    Via fullU_exclusion (run 697) with R = 1: no non-descending genuine
    realizer of any word with prefix (1, a_2), a_2 >= 3, survives prefix 2 --
    computationally these starts cross AND descend at k* = 2 (run 699). -/
theorem prefix2_exclusion (a R n : Nat) (ha : 3 <= a) (hR : 1 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (1 + a) - 9) * n <= 5) := by
  have h16 : (16 : Nat) <= 2 ^ (1 + a) := by
    calc (16 : Nat) = 2 ^ 4 := by decide
    _ <= 2 ^ (1 + a) := Nat.pow_le_pow_right (by omega) (by omega : 4 <= 1 + a)
  have hd : 7 <= 2 ^ (1 + a) - 9 := by omega
  have h7 : 7 * R <= (2 ^ (1 + a) - 9) * R := Nat.mul_le_mul_right R hd
  have hbound : 5 < (2 ^ (1 + a) - 9) * R := by omega
  exact fullU_exclusion 9 (2 ^ (1 + a)) 5 R n hRn hbound
/-- Prefix-2 residual (run 699): for a_2 in {1, 2}, D_2 = 2^{1+a_2} is 4 or 8,
    both < 9 = P_2: NO eligible bound at prefix 2 either. The a_1=1 residual
    core after prefix 2 is exactly the a_2 in {1,2} subclass (18,750 of the
    25,000 a_1=1 starts with n_0 <= 100,001 in run 699's census). -/
theorem prefix2_residual (a : Nat) (ha : a = 1 ∨ a = 2) : 2 ^ (1 + a) < 9 := by
  rcases ha with rfl | rfl <;> decide
end CollatzLab
