-- PrefixResidue703.lean -- run 703: m=28 pinning + prefix-6 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue702
namespace CollatzLab
theorem t_form_15251194969974 (x : Nat) : x = 15251194969974 * (x / 15251194969974) + x % 15251194969974 :=
  (Nat.div_add_mod x 15251194969974).symm
theorem pin28_t_form (x G : Nat)
    (hpin : G % 22876792454961 = (2 ^ (x % 15251194969974)) % 22876792454961) :
    G % 22876792454961 = (2 ^ (x % 15251194969974)) % 22876792454961 ∧ x = 15251194969974 * (x / 15251194969974) + x % 15251194969974 :=
  ⟨hpin, t_form_15251194969974 x⟩
theorem gap_ratio26 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 26 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 25 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 25 <= y)
  have h2 : (3 : Nat) ^ 25 = 847288609443 := by decide
  have h10 : 847288609443 <= 3 ^ y := by omega
  rw [h]; omega

/-- Prefix-6 exclusion, case 11111 with a6>=6 (run 703): P_6=729, D_6=2^(5+a)>=2048, S_6=665.
    (D_6-729)*n <= 665 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>665. -/
theorem prefix6_excl_11111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (5 + a) - 729) * n <= 665) := by
  have h2048 : (2048 : Nat) <= 2 ^ (5 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (5 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 5 + a)
  have hd : 1319 <= 2 ^ (5 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (5 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 665 < (2 ^ (5 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (5 + a)) 665 R n hRn hbound

/-- Prefix-6 exclusion, case 11112 with a6>=5 (run 703): P_6=729, D_6=2^(6+a)>=2048, S_6=697.
    (D_6-729)*n <= 697 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>697. -/
theorem prefix6_excl_11112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 729) * n <= 697) := by
  have h2048 : (2048 : Nat) <= 2 ^ (6 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 6 + a)
  have hd : 1319 <= 2 ^ (6 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (6 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 697 < (2 ^ (6 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (6 + a)) 697 R n hRn hbound

/-- Prefix-6 exclusion, case 11113 with a6>=4 (run 703): P_6=729, D_6=2^(7+a)>=2048, S_6=761.
    (D_6-729)*n <= 761 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>761. -/
theorem prefix6_excl_11113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 729) * n <= 761) := by
  have h2048 : (2048 : Nat) <= 2 ^ (7 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 7 + a)
  have hd : 1319 <= 2 ^ (7 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (7 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 761 < (2 ^ (7 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (7 + a)) 761 R n hRn hbound

/-- Prefix-6 exclusion, case 11121 with a6>=5 (run 703): P_6=729, D_6=2^(6+a)>=2048, S_6=745.
    (D_6-729)*n <= 745 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>745. -/
theorem prefix6_excl_11121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 729) * n <= 745) := by
  have h2048 : (2048 : Nat) <= 2 ^ (6 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 6 + a)
  have hd : 1319 <= 2 ^ (6 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (6 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 745 < (2 ^ (6 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (6 + a)) 745 R n hRn hbound

/-- Prefix-6 exclusion, case 11122 with a6>=4 (run 703): P_6=729, D_6=2^(7+a)>=2048, S_6=809.
    (D_6-729)*n <= 809 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>809. -/
theorem prefix6_excl_11122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 729) * n <= 809) := by
  have h2048 : (2048 : Nat) <= 2 ^ (7 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 7 + a)
  have hd : 1319 <= 2 ^ (7 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (7 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 809 < (2 ^ (7 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (7 + a)) 809 R n hRn hbound

/-- Prefix-6 exclusion, case 11131 with a6>=4 (run 703): P_6=729, D_6=2^(7+a)>=2048, S_6=905.
    (D_6-729)*n <= 905 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>905. -/
theorem prefix6_excl_11131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 729) * n <= 905) := by
  have h2048 : (2048 : Nat) <= 2 ^ (7 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 7 + a)
  have hd : 1319 <= 2 ^ (7 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (7 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 905 < (2 ^ (7 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (7 + a)) 905 R n hRn hbound

/-- Prefix-6 exclusion, case 11211 with a6>=5 (run 703): P_6=729, D_6=2^(6+a)>=2048, S_6=817.
    (D_6-729)*n <= 817 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>817. -/
theorem prefix6_excl_11211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 729) * n <= 817) := by
  have h2048 : (2048 : Nat) <= 2 ^ (6 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 6 + a)
  have hd : 1319 <= 2 ^ (6 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (6 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 817 < (2 ^ (6 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (6 + a)) 817 R n hRn hbound

/-- Prefix-6 exclusion, case 11212 with a6>=4 (run 703): P_6=729, D_6=2^(7+a)>=2048, S_6=881.
    (D_6-729)*n <= 881 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>881. -/
theorem prefix6_excl_11212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 729) * n <= 881) := by
  have h2048 : (2048 : Nat) <= 2 ^ (7 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 7 + a)
  have hd : 1319 <= 2 ^ (7 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (7 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 881 < (2 ^ (7 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (7 + a)) 881 R n hRn hbound

/-- Prefix-6 exclusion, case 11221 with a6>=4 (run 703): P_6=729, D_6=2^(7+a)>=2048, S_6=977.
    (D_6-729)*n <= 977 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>977. -/
theorem prefix6_excl_11221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 729) * n <= 977) := by
  have h2048 : (2048 : Nat) <= 2 ^ (7 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 7 + a)
  have hd : 1319 <= 2 ^ (7 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (7 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 977 < (2 ^ (7 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (7 + a)) 977 R n hRn hbound

/-- Prefix-6 exclusion, case 12111 with a6>=5 (run 703): P_6=729, D_6=2^(6+a)>=2048, S_6=925.
    (D_6-729)*n <= 925 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>925. -/
theorem prefix6_excl_12111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 729) * n <= 925) := by
  have h2048 : (2048 : Nat) <= 2 ^ (6 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 6 + a)
  have hd : 1319 <= 2 ^ (6 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (6 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 925 < (2 ^ (6 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (6 + a)) 925 R n hRn hbound

/-- Prefix-6 exclusion, case 12112 with a6>=4 (run 703): P_6=729, D_6=2^(7+a)>=2048, S_6=989.
    (D_6-729)*n <= 989 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>989. -/
theorem prefix6_excl_12112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 729) * n <= 989) := by
  have h2048 : (2048 : Nat) <= 2 ^ (7 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 7 + a)
  have hd : 1319 <= 2 ^ (7 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (7 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 989 < (2 ^ (7 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (7 + a)) 989 R n hRn hbound

/-- Prefix-6 exclusion, case 12121 with a6>=4 (run 703): P_6=729, D_6=2^(7+a)>=2048, S_6=1085.
    (D_6-729)*n <= 1085 impossible for n>=2 since D_6-729>=1319 and 1319*2=2638>1085. -/
theorem prefix6_excl_12121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 729) * n <= 1085) := by
  have h2048 : (2048 : Nat) <= 2 ^ (7 + a) := by
    calc (2048 : Nat) = 2 ^ 11 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 11 <= 7 + a)
  have hd : 1319 <= 2 ^ (7 + a) - 729 := by omega
  have h1319 : 1319 * R <= (2 ^ (7 + a) - 729) * R := Nat.mul_le_mul_right R hd
  have hbound : 1085 < (2 ^ (7 + a) - 729) * R := by omega
  exact fullU_exclusion 729 (2 ^ (7 + a)) 1085 R n hRn hbound

/-- Prefix-6 residual (run 703): surviving prefixes have A_6 in {6,7,8,9}, D_6 in {64,128,256,512} < 729 = P_6:
    no eligible bound at prefix 6. Residual count in run 703 census: 6,250 of 7,421. -/
theorem prefix6_residual (A : Nat) (hA : A = 6 ∨ A = 7 ∨ A = 8 ∨ A = 9) : 2 ^ A < 729 := by
  rcases hA with rfl | rfl | rfl | rfl <;> decide
end CollatzLab
