-- PrefixResidue702.lean -- run 702: m=27 pinning + prefix-5 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue701
namespace CollatzLab
theorem t_form_5083731656658 (x : Nat) : x = 5083731656658 * (x / 5083731656658) + x % 5083731656658 :=
  (Nat.div_add_mod x 5083731656658).symm
theorem pin27_t_form (x G : Nat)
    (hpin : G % 7625597484987 = (2 ^ (x % 5083731656658)) % 7625597484987) :
    G % 7625597484987 = (2 ^ (x % 5083731656658)) % 7625597484987 ∧ x = 5083731656658 * (x / 5083731656658) + x % 5083731656658 :=
  ⟨hpin, t_form_5083731656658 x⟩
theorem gap_ratio25 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 25 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 24 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 24 <= y)
  have h2 : (3 : Nat) ^ 24 = 282429536481 := by decide
  have h10 : 282429536481 <= 3 ^ y := by omega
  rw [h]; omega

/-- Prefix-5 exclusion, case (1,1,1,1,a5), a5>=5 (run 702): P_5=243, D_5=2^(4+a)>=512, S_5=211.
    (D_5-243)*n <= 211 impossible for n>=2 since D_5-243>=269 and 269*2=538>211. -/
theorem prefix5_excl_1111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (4 + a) - 243) * n <= 211) := by
  have h512 : (512 : Nat) <= 2 ^ (4 + a) := by
    calc (512 : Nat) = 2 ^ 9 := by decide
    _ <= 2 ^ (4 + a) := Nat.pow_le_pow_right (by omega) (by omega : 9 <= 4 + a)
  have hd : 269 <= 2 ^ (4 + a) - 243 := by omega
  have h269 : 269 * R <= (2 ^ (4 + a) - 243) * R := Nat.mul_le_mul_right R hd
  have hbound : 211 < (2 ^ (4 + a) - 243) * R := by omega
  exact fullU_exclusion 243 (2 ^ (4 + a)) 211 R n hRn hbound

/-- Prefix-5 exclusion, case (1,1,1,2,a5), a5>=4 (run 702): P_5=243, D_5=2^(5+a)>=512, S_5=227.
    (D_5-243)*n <= 227 impossible for n>=2 since D_5-243>=269 and 269*2=538>227. -/
theorem prefix5_excl_1112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (5 + a) - 243) * n <= 227) := by
  have h512 : (512 : Nat) <= 2 ^ (5 + a) := by
    calc (512 : Nat) = 2 ^ 9 := by decide
    _ <= 2 ^ (5 + a) := Nat.pow_le_pow_right (by omega) (by omega : 9 <= 5 + a)
  have hd : 269 <= 2 ^ (5 + a) - 243 := by omega
  have h269 : 269 * R <= (2 ^ (5 + a) - 243) * R := Nat.mul_le_mul_right R hd
  have hbound : 227 < (2 ^ (5 + a) - 243) * R := by omega
  exact fullU_exclusion 243 (2 ^ (5 + a)) 227 R n hRn hbound

/-- Prefix-5 exclusion, case (1,1,1,3,a5), a5>=3 (run 702): P_5=243, D_5=2^(6+a)>=512, S_5=259.
    (D_5-243)*n <= 259 impossible for n>=2 since D_5-243>=269 and 269*2=538>259. -/
theorem prefix5_excl_1113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 243) * n <= 259) := by
  have h512 : (512 : Nat) <= 2 ^ (6 + a) := by
    calc (512 : Nat) = 2 ^ 9 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 9 <= 6 + a)
  have hd : 269 <= 2 ^ (6 + a) - 243 := by omega
  have h269 : 269 * R <= (2 ^ (6 + a) - 243) * R := Nat.mul_le_mul_right R hd
  have hbound : 259 < (2 ^ (6 + a) - 243) * R := by omega
  exact fullU_exclusion 243 (2 ^ (6 + a)) 259 R n hRn hbound

/-- Prefix-5 exclusion, case (1,1,2,1,a5), a5>=4 (run 702): P_5=243, D_5=2^(5+a)>=512, S_5=251.
    (D_5-243)*n <= 251 impossible for n>=2 since D_5-243>=269 and 269*2=538>251. -/
theorem prefix5_excl_1121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (5 + a) - 243) * n <= 251) := by
  have h512 : (512 : Nat) <= 2 ^ (5 + a) := by
    calc (512 : Nat) = 2 ^ 9 := by decide
    _ <= 2 ^ (5 + a) := Nat.pow_le_pow_right (by omega) (by omega : 9 <= 5 + a)
  have hd : 269 <= 2 ^ (5 + a) - 243 := by omega
  have h269 : 269 * R <= (2 ^ (5 + a) - 243) * R := Nat.mul_le_mul_right R hd
  have hbound : 251 < (2 ^ (5 + a) - 243) * R := by omega
  exact fullU_exclusion 243 (2 ^ (5 + a)) 251 R n hRn hbound

/-- Prefix-5 exclusion, case (1,1,2,2,a5), a5>=3 (run 702): P_5=243, D_5=2^(6+a)>=512, S_5=283.
    (D_5-243)*n <= 283 impossible for n>=2 since D_5-243>=269 and 269*2=538>283. -/
theorem prefix5_excl_1122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 243) * n <= 283) := by
  have h512 : (512 : Nat) <= 2 ^ (6 + a) := by
    calc (512 : Nat) = 2 ^ 9 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 9 <= 6 + a)
  have hd : 269 <= 2 ^ (6 + a) - 243 := by omega
  have h269 : 269 * R <= (2 ^ (6 + a) - 243) * R := Nat.mul_le_mul_right R hd
  have hbound : 283 < (2 ^ (6 + a) - 243) * R := by omega
  exact fullU_exclusion 243 (2 ^ (6 + a)) 283 R n hRn hbound

/-- Prefix-5 exclusion, case (1,2,1,1,a5), a5>=4 (run 702): P_5=243, D_5=2^(5+a)>=512, S_5=287.
    (D_5-243)*n <= 287 impossible for n>=2 since D_5-243>=269 and 269*2=538>287. -/
theorem prefix5_excl_1211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (5 + a) - 243) * n <= 287) := by
  have h512 : (512 : Nat) <= 2 ^ (5 + a) := by
    calc (512 : Nat) = 2 ^ 9 := by decide
    _ <= 2 ^ (5 + a) := Nat.pow_le_pow_right (by omega) (by omega : 9 <= 5 + a)
  have hd : 269 <= 2 ^ (5 + a) - 243 := by omega
  have h269 : 269 * R <= (2 ^ (5 + a) - 243) * R := Nat.mul_le_mul_right R hd
  have hbound : 287 < (2 ^ (5 + a) - 243) * R := by omega
  exact fullU_exclusion 243 (2 ^ (5 + a)) 287 R n hRn hbound

/-- Prefix-5 exclusion, case (1,2,1,2,a5), a5>=3 (run 702): P_5=243, D_5=2^(6+a)>=512, S_5=319.
    (D_5-243)*n <= 319 impossible for n>=2 since D_5-243>=269 and 269*2=538>319. -/
theorem prefix5_excl_1212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 243) * n <= 319) := by
  have h512 : (512 : Nat) <= 2 ^ (6 + a) := by
    calc (512 : Nat) = 2 ^ 9 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 9 <= 6 + a)
  have hd : 269 <= 2 ^ (6 + a) - 243 := by omega
  have h269 : 269 * R <= (2 ^ (6 + a) - 243) * R := Nat.mul_le_mul_right R hd
  have hbound : 319 < (2 ^ (6 + a) - 243) * R := by omega
  exact fullU_exclusion 243 (2 ^ (6 + a)) 319 R n hRn hbound

/-- Prefix-5 residual (run 702): surviving prefixes have A_5 in {5,6,7}, D_5 in {32,64,128} < 243 = P_5:
    no eligible bound at prefix 5. Residual count in run 702 census: 7,421 of 10,155. -/
theorem prefix5_residual (A : Nat) (hA : A = 5 ∨ A = 6 ∨ A = 7) : 2 ^ A < 243 := by
  rcases hA with rfl | rfl | rfl <;> decide
end CollatzLab
