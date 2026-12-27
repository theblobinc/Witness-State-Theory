-- PrefixResidue701.lean -- run 701: m=26 pinning + prefix-4 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue700
namespace CollatzLab
theorem t_form_1694577218886 (x : Nat) : x = 1694577218886 * (x / 1694577218886) + x % 1694577218886 :=
  (Nat.div_add_mod x 1694577218886).symm
theorem pin26_t_form (x G : Nat)
    (hpin : G % 2541865828329 = (2 ^ (x % 1694577218886)) % 2541865828329) :
    G % 2541865828329 = (2 ^ (x % 1694577218886)) % 2541865828329 ∧ x = 1694577218886 * (x / 1694577218886) + x % 1694577218886 :=
  ⟨hpin, t_form_1694577218886 x⟩
theorem gap_ratio24 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 24 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 23 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 23 <= y)
  have h2 : (3 : Nat) ^ 23 = 94143178827 := by decide
  have h10 : 94143178827 <= 3 ^ y := by omega
  rw [h]; omega
/-- Prefix-4 exclusion, case (1,1,1,a4), a4>=4 (run 701): P_4=81, D_4=2^(3+a4)>=128, S_4=65.
    (D_4-81)*n <= 65 impossible for n>=2 since D_4-81>=47 and 47*2=94>65. -/
theorem prefix4_excl_111 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (3 + a) - 81) * n <= 65) := by
  have h128 : (128 : Nat) <= 2 ^ (3 + a) := by
    calc (128 : Nat) = 2 ^ 7 := by decide
    _ <= 2 ^ (3 + a) := Nat.pow_le_pow_right (by omega) (by omega : 7 <= 3 + a)
  have hd : 47 <= 2 ^ (3 + a) - 81 := by omega
  have h47 : 47 * R <= (2 ^ (3 + a) - 81) * R := Nat.mul_le_mul_right R hd
  have hbound : 65 < (2 ^ (3 + a) - 81) * R := by omega
  exact fullU_exclusion 81 (2 ^ (3 + a)) 65 R n hRn hbound
/-- Prefix-4 exclusion, case (1,1,2,a4), a4>=3: P_4=81, D_4=2^(4+a4)>=128, S_4=73.
    (D_4-81)*n <= 73 impossible for n>=2 since 47*2=94>73. -/
theorem prefix4_excl_112 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (4 + a) - 81) * n <= 73) := by
  have h128 : (128 : Nat) <= 2 ^ (4 + a) := by
    calc (128 : Nat) = 2 ^ 7 := by decide
    _ <= 2 ^ (4 + a) := Nat.pow_le_pow_right (by omega) (by omega : 7 <= 4 + a)
  have hd : 47 <= 2 ^ (4 + a) - 81 := by omega
  have h47 : 47 * R <= (2 ^ (4 + a) - 81) * R := Nat.mul_le_mul_right R hd
  have hbound : 73 < (2 ^ (4 + a) - 81) * R := by omega
  exact fullU_exclusion 81 (2 ^ (4 + a)) 73 R n hRn hbound
/-- Prefix-4 exclusion, case (1,2,1,a4), a4>=3: P_4=81, D_4=2^(4+a4)>=128, S_4=85.
    (D_4-81)*n <= 85 impossible for n>=2 since 47*2=94>85. -/
theorem prefix4_excl_121 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (4 + a) - 81) * n <= 85) := by
  have h128 : (128 : Nat) <= 2 ^ (4 + a) := by
    calc (128 : Nat) = 2 ^ 7 := by decide
    _ <= 2 ^ (4 + a) := Nat.pow_le_pow_right (by omega) (by omega : 7 <= 4 + a)
  have hd : 47 <= 2 ^ (4 + a) - 81 := by omega
  have h47 : 47 * R <= (2 ^ (4 + a) - 81) * R := Nat.mul_le_mul_right R hd
  have hbound : 85 < (2 ^ (4 + a) - 81) * R := by omega
  exact fullU_exclusion 81 (2 ^ (4 + a)) 85 R n hRn hbound
/-- Prefix-4 residual (run 701): surviving prefixes have A_4 in {4,5,6}, D_4 in {16,32,64} < 81 = P_4:
    no eligible bound at prefix 4. Residual count in run 701 census: 10,155 of 12,500. -/
theorem prefix4_residual (A : Nat) (hA : A = 4 ∨ A = 5 ∨ A = 6) : 2 ^ A < 81 := by
  rcases hA with rfl | rfl | rfl <;> decide
end CollatzLab
