-- PrefixResidue705.lean -- run 705: m=30 pinning + prefix-8 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue704
namespace CollatzLab
theorem t_form_137260754729766 (x : Nat) : x = 137260754729766 * (x / 137260754729766) + x % 137260754729766 :=
  (Nat.div_add_mod x 137260754729766).symm
theorem pin30_t_form (x G : Nat)
    (hpin : G % 205891132094649 = (2 ^ (x % 137260754729766)) % 205891132094649) :
    G % 205891132094649 = (2 ^ (x % 137260754729766)) % 205891132094649 ∧ x = 137260754729766 * (x / 137260754729766) + x % 137260754729766 :=
  ⟨hpin, t_form_137260754729766 x⟩
theorem gap_ratio28 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 28 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 27 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 27 <= y)
  have h2 : (3 : Nat) ^ 27 = 7625597484987 := by decide
  have h10 : 7625597484987 <= 3 ^ y := by omega
  rw [h]; omega
-- Prefix-8 exclusion, case 1111111 with a8>=7 (run 705): P_8=6561, D_8=2^(7+a)>=16384, S_8=6305. (D_8-6561)*n <= 6305 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>6305. -/
theorem prefix8_excl_1111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 6561) * n <= 6305) := by
  have h16384 : (16384 : Nat) <= 2 ^ (7 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 7 + a)
  have hd : 9823 <= 2 ^ (7 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (7 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 6305 < (2 ^ (7 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (7 + a)) 6305 R n hRn hbound
-- Prefix-8 exclusion, case 1111112 with a8>=6 (run 705): P_8=6561, D_8=2^(8+a)>=16384, S_8=6433. (D_8-6561)*n <= 6433 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>6433. -/
theorem prefix8_excl_1111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 6561) * n <= 6433) := by
  have h16384 : (16384 : Nat) <= 2 ^ (8 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 8 + a)
  have hd : 9823 <= 2 ^ (8 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (8 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 6433 < (2 ^ (8 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (8 + a)) 6433 R n hRn hbound
-- Prefix-8 exclusion, case 1111113 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=6689. (D_8-6561)*n <= 6689 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>6689. -/
theorem prefix8_excl_1111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 6689) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 6689 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 6689 R n hRn hbound
-- Prefix-8 exclusion, case 1111114 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=7201. (D_8-6561)*n <= 7201 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7201. -/
theorem prefix8_excl_1111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 7201) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7201 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 7201 R n hRn hbound
-- Prefix-8 exclusion, case 1111115 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=8225. (D_8-6561)*n <= 8225 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8225. -/
theorem prefix8_excl_1111115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 8225) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8225 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 8225 R n hRn hbound
-- Prefix-8 exclusion, case 1111121 with a8>=6 (run 705): P_8=6561, D_8=2^(8+a)>=16384, S_8=6625. (D_8-6561)*n <= 6625 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>6625. -/
theorem prefix8_excl_1111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 6561) * n <= 6625) := by
  have h16384 : (16384 : Nat) <= 2 ^ (8 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 8 + a)
  have hd : 9823 <= 2 ^ (8 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (8 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 6625 < (2 ^ (8 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (8 + a)) 6625 R n hRn hbound
-- Prefix-8 exclusion, case 1111122 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=6881. (D_8-6561)*n <= 6881 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>6881. -/
theorem prefix8_excl_1111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 6881) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 6881 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 6881 R n hRn hbound
-- Prefix-8 exclusion, case 1111123 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=7393. (D_8-6561)*n <= 7393 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7393. -/
theorem prefix8_excl_1111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 7393) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7393 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 7393 R n hRn hbound
-- Prefix-8 exclusion, case 1111124 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=8417. (D_8-6561)*n <= 8417 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8417. -/
theorem prefix8_excl_1111124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 8417) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8417 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 8417 R n hRn hbound
-- Prefix-8 exclusion, case 1111131 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=7265. (D_8-6561)*n <= 7265 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7265. -/
theorem prefix8_excl_1111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 7265) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7265 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 7265 R n hRn hbound
-- Prefix-8 exclusion, case 1111132 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=7777. (D_8-6561)*n <= 7777 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7777. -/
theorem prefix8_excl_1111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 7777) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7777 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 7777 R n hRn hbound
-- Prefix-8 exclusion, case 1111133 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=8801. (D_8-6561)*n <= 8801 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8801. -/
theorem prefix8_excl_1111133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 8801) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8801 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 8801 R n hRn hbound
-- Prefix-8 exclusion, case 1111141 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=8545. (D_8-6561)*n <= 8545 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8545. -/
theorem prefix8_excl_1111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 8545) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8545 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 8545 R n hRn hbound
-- Prefix-8 exclusion, case 1111142 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=9569. (D_8-6561)*n <= 9569 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9569. -/
theorem prefix8_excl_1111142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 9569) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9569 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 9569 R n hRn hbound
-- Prefix-8 exclusion, case 1111211 with a8>=6 (run 705): P_8=6561, D_8=2^(8+a)>=16384, S_8=6913. (D_8-6561)*n <= 6913 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>6913. -/
theorem prefix8_excl_1111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 6561) * n <= 6913) := by
  have h16384 : (16384 : Nat) <= 2 ^ (8 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 8 + a)
  have hd : 9823 <= 2 ^ (8 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (8 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 6913 < (2 ^ (8 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (8 + a)) 6913 R n hRn hbound
-- Prefix-8 exclusion, case 1111212 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=7169. (D_8-6561)*n <= 7169 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7169. -/
theorem prefix8_excl_1111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 7169) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7169 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 7169 R n hRn hbound
-- Prefix-8 exclusion, case 1111213 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=7681. (D_8-6561)*n <= 7681 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7681. -/
theorem prefix8_excl_1111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 7681) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7681 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 7681 R n hRn hbound
-- Prefix-8 exclusion, case 1111214 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=8705. (D_8-6561)*n <= 8705 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8705. -/
theorem prefix8_excl_1111214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 8705) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8705 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 8705 R n hRn hbound
-- Prefix-8 exclusion, case 1111221 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=7553. (D_8-6561)*n <= 7553 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7553. -/
theorem prefix8_excl_1111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 7553) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7553 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 7553 R n hRn hbound
-- Prefix-8 exclusion, case 1111222 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=8065. (D_8-6561)*n <= 8065 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8065. -/
theorem prefix8_excl_1111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 8065) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8065 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 8065 R n hRn hbound
-- Prefix-8 exclusion, case 1111223 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=9089. (D_8-6561)*n <= 9089 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9089. -/
theorem prefix8_excl_1111223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 9089) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9089 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 9089 R n hRn hbound
-- Prefix-8 exclusion, case 1111231 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=8833. (D_8-6561)*n <= 8833 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8833. -/
theorem prefix8_excl_1111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 8833) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8833 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 8833 R n hRn hbound
-- Prefix-8 exclusion, case 1111232 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=9857. (D_8-6561)*n <= 9857 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9857. -/
theorem prefix8_excl_1111232 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 9857) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9857 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 9857 R n hRn hbound
-- Prefix-8 exclusion, case 1111311 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=8129. (D_8-6561)*n <= 8129 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8129. -/
theorem prefix8_excl_1111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 8129) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8129 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 8129 R n hRn hbound
-- Prefix-8 exclusion, case 1111312 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=8641. (D_8-6561)*n <= 8641 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8641. -/
theorem prefix8_excl_1111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 8641) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8641 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 8641 R n hRn hbound
-- Prefix-8 exclusion, case 1111313 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=9665. (D_8-6561)*n <= 9665 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9665. -/
theorem prefix8_excl_1111313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 9665) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9665 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 9665 R n hRn hbound
-- Prefix-8 exclusion, case 1111321 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9409. (D_8-6561)*n <= 9409 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9409. -/
theorem prefix8_excl_1111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9409) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9409 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9409 R n hRn hbound
-- Prefix-8 exclusion, case 1111322 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10433. (D_8-6561)*n <= 10433 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10433. -/
theorem prefix8_excl_1111322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10433) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10433 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10433 R n hRn hbound
-- Prefix-8 exclusion, case 1112111 with a8>=6 (run 705): P_8=6561, D_8=2^(8+a)>=16384, S_8=7345. (D_8-6561)*n <= 7345 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7345. -/
theorem prefix8_excl_1112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 6561) * n <= 7345) := by
  have h16384 : (16384 : Nat) <= 2 ^ (8 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 8 + a)
  have hd : 9823 <= 2 ^ (8 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (8 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7345 < (2 ^ (8 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (8 + a)) 7345 R n hRn hbound
-- Prefix-8 exclusion, case 1112112 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=7601. (D_8-6561)*n <= 7601 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7601. -/
theorem prefix8_excl_1112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 7601) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7601 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 7601 R n hRn hbound
-- Prefix-8 exclusion, case 1112113 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=8113. (D_8-6561)*n <= 8113 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8113. -/
theorem prefix8_excl_1112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 8113) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8113 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 8113 R n hRn hbound
-- Prefix-8 exclusion, case 1112114 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=9137. (D_8-6561)*n <= 9137 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9137. -/
theorem prefix8_excl_1112114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 9137) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9137 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 9137 R n hRn hbound
-- Prefix-8 exclusion, case 1112121 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=7985. (D_8-6561)*n <= 7985 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7985. -/
theorem prefix8_excl_1112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 7985) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7985 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 7985 R n hRn hbound
-- Prefix-8 exclusion, case 1112122 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=8497. (D_8-6561)*n <= 8497 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8497. -/
theorem prefix8_excl_1112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 8497) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8497 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 8497 R n hRn hbound
-- Prefix-8 exclusion, case 1112123 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=9521. (D_8-6561)*n <= 9521 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9521. -/
theorem prefix8_excl_1112123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 9521) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9521 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 9521 R n hRn hbound
-- Prefix-8 exclusion, case 1112131 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9265. (D_8-6561)*n <= 9265 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9265. -/
theorem prefix8_excl_1112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9265) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9265 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9265 R n hRn hbound
-- Prefix-8 exclusion, case 1112132 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10289. (D_8-6561)*n <= 10289 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10289. -/
theorem prefix8_excl_1112132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10289) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10289 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10289 R n hRn hbound
-- Prefix-8 exclusion, case 1112211 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=8561. (D_8-6561)*n <= 8561 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8561. -/
theorem prefix8_excl_1112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 8561) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8561 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 8561 R n hRn hbound
-- Prefix-8 exclusion, case 1112212 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9073. (D_8-6561)*n <= 9073 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9073. -/
theorem prefix8_excl_1112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9073) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9073 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9073 R n hRn hbound
-- Prefix-8 exclusion, case 1112213 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10097. (D_8-6561)*n <= 10097 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10097. -/
theorem prefix8_excl_1112213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10097) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10097 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10097 R n hRn hbound
-- Prefix-8 exclusion, case 1112221 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9841. (D_8-6561)*n <= 9841 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9841. -/
theorem prefix8_excl_1112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9841) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9841 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9841 R n hRn hbound
-- Prefix-8 exclusion, case 1112222 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10865. (D_8-6561)*n <= 10865 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10865. -/
theorem prefix8_excl_1112222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10865) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10865 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10865 R n hRn hbound
-- Prefix-8 exclusion, case 1113111 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=9425. (D_8-6561)*n <= 9425 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9425. -/
theorem prefix8_excl_1113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 9425) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9425 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 9425 R n hRn hbound
-- Prefix-8 exclusion, case 1113112 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9937. (D_8-6561)*n <= 9937 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9937. -/
theorem prefix8_excl_1113112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9937) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9937 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9937 R n hRn hbound
-- Prefix-8 exclusion, case 1113113 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10961. (D_8-6561)*n <= 10961 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10961. -/
theorem prefix8_excl_1113113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10961) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10961 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10961 R n hRn hbound
-- Prefix-8 exclusion, case 1113121 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=10705. (D_8-6561)*n <= 10705 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10705. -/
theorem prefix8_excl_1113121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 10705) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10705 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 10705 R n hRn hbound
-- Prefix-8 exclusion, case 1113122 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=11729. (D_8-6561)*n <= 11729 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11729. -/
theorem prefix8_excl_1113122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 11729) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11729 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 11729 R n hRn hbound
-- Prefix-8 exclusion, case 1121111 with a8>=6 (run 705): P_8=6561, D_8=2^(8+a)>=16384, S_8=7993. (D_8-6561)*n <= 7993 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>7993. -/
theorem prefix8_excl_1121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 6561) * n <= 7993) := by
  have h16384 : (16384 : Nat) <= 2 ^ (8 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 8 + a)
  have hd : 9823 <= 2 ^ (8 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (8 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 7993 < (2 ^ (8 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (8 + a)) 7993 R n hRn hbound
-- Prefix-8 exclusion, case 1121112 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=8249. (D_8-6561)*n <= 8249 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8249. -/
theorem prefix8_excl_1121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 8249) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8249 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 8249 R n hRn hbound
-- Prefix-8 exclusion, case 1121113 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=8761. (D_8-6561)*n <= 8761 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8761. -/
theorem prefix8_excl_1121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 8761) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8761 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 8761 R n hRn hbound
-- Prefix-8 exclusion, case 1121114 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=9785. (D_8-6561)*n <= 9785 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9785. -/
theorem prefix8_excl_1121114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 9785) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9785 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 9785 R n hRn hbound
-- Prefix-8 exclusion, case 1121121 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=8633. (D_8-6561)*n <= 8633 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8633. -/
theorem prefix8_excl_1121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 8633) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8633 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 8633 R n hRn hbound
-- Prefix-8 exclusion, case 1121122 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9145. (D_8-6561)*n <= 9145 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9145. -/
theorem prefix8_excl_1121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9145) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9145 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9145 R n hRn hbound
-- Prefix-8 exclusion, case 1121123 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10169. (D_8-6561)*n <= 10169 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10169. -/
theorem prefix8_excl_1121123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10169) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10169 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10169 R n hRn hbound
-- Prefix-8 exclusion, case 1121131 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9913. (D_8-6561)*n <= 9913 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9913. -/
theorem prefix8_excl_1121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9913) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9913 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9913 R n hRn hbound
-- Prefix-8 exclusion, case 1121132 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10937. (D_8-6561)*n <= 10937 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10937. -/
theorem prefix8_excl_1121132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10937) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10937 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10937 R n hRn hbound
-- Prefix-8 exclusion, case 1121211 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=9209. (D_8-6561)*n <= 9209 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9209. -/
theorem prefix8_excl_1121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 9209) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9209 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 9209 R n hRn hbound
-- Prefix-8 exclusion, case 1121212 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9721. (D_8-6561)*n <= 9721 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9721. -/
theorem prefix8_excl_1121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9721) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9721 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9721 R n hRn hbound
-- Prefix-8 exclusion, case 1121213 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10745. (D_8-6561)*n <= 10745 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10745. -/
theorem prefix8_excl_1121213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10745) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10745 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10745 R n hRn hbound
-- Prefix-8 exclusion, case 1121221 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=10489. (D_8-6561)*n <= 10489 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10489. -/
theorem prefix8_excl_1121221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 10489) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10489 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 10489 R n hRn hbound
-- Prefix-8 exclusion, case 1121222 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=11513. (D_8-6561)*n <= 11513 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11513. -/
theorem prefix8_excl_1121222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 11513) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11513 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 11513 R n hRn hbound
-- Prefix-8 exclusion, case 1122111 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=10073. (D_8-6561)*n <= 10073 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10073. -/
theorem prefix8_excl_1122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 10073) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10073 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 10073 R n hRn hbound
-- Prefix-8 exclusion, case 1122112 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=10585. (D_8-6561)*n <= 10585 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10585. -/
theorem prefix8_excl_1122112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 10585) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10585 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 10585 R n hRn hbound
-- Prefix-8 exclusion, case 1122113 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=11609. (D_8-6561)*n <= 11609 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11609. -/
theorem prefix8_excl_1122113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 11609) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11609 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 11609 R n hRn hbound
-- Prefix-8 exclusion, case 1122121 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=11353. (D_8-6561)*n <= 11353 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11353. -/
theorem prefix8_excl_1122121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 11353) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11353 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 11353 R n hRn hbound
-- Prefix-8 exclusion, case 1122122 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=12377. (D_8-6561)*n <= 12377 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>12377. -/
theorem prefix8_excl_1122122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 12377) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 12377 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 12377 R n hRn hbound
-- Prefix-8 exclusion, case 1211111 with a8>=6 (run 705): P_8=6561, D_8=2^(8+a)>=16384, S_8=8965. (D_8-6561)*n <= 8965 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>8965. -/
theorem prefix8_excl_1211111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 6561) * n <= 8965) := by
  have h16384 : (16384 : Nat) <= 2 ^ (8 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 8 + a)
  have hd : 9823 <= 2 ^ (8 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (8 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 8965 < (2 ^ (8 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (8 + a)) 8965 R n hRn hbound
-- Prefix-8 exclusion, case 1211112 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=9221. (D_8-6561)*n <= 9221 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9221. -/
theorem prefix8_excl_1211112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 9221) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9221 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 9221 R n hRn hbound
-- Prefix-8 exclusion, case 1211113 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=9733. (D_8-6561)*n <= 9733 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9733. -/
theorem prefix8_excl_1211113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 9733) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9733 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 9733 R n hRn hbound
-- Prefix-8 exclusion, case 1211114 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=10757. (D_8-6561)*n <= 10757 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10757. -/
theorem prefix8_excl_1211114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 10757) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10757 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 10757 R n hRn hbound
-- Prefix-8 exclusion, case 1211121 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=9605. (D_8-6561)*n <= 9605 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>9605. -/
theorem prefix8_excl_1211121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 9605) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 9605 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 9605 R n hRn hbound
-- Prefix-8 exclusion, case 1211122 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=10117. (D_8-6561)*n <= 10117 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10117. -/
theorem prefix8_excl_1211122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 10117) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10117 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 10117 R n hRn hbound
-- Prefix-8 exclusion, case 1211123 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=11141. (D_8-6561)*n <= 11141 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11141. -/
theorem prefix8_excl_1211123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 11141) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11141 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 11141 R n hRn hbound
-- Prefix-8 exclusion, case 1211131 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=10885. (D_8-6561)*n <= 10885 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10885. -/
theorem prefix8_excl_1211131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 10885) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10885 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 10885 R n hRn hbound
-- Prefix-8 exclusion, case 1211132 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=11909. (D_8-6561)*n <= 11909 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11909. -/
theorem prefix8_excl_1211132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 11909) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11909 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 11909 R n hRn hbound
-- Prefix-8 exclusion, case 1211211 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=10181. (D_8-6561)*n <= 10181 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10181. -/
theorem prefix8_excl_1211211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 10181) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10181 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 10181 R n hRn hbound
-- Prefix-8 exclusion, case 1211212 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=10693. (D_8-6561)*n <= 10693 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>10693. -/
theorem prefix8_excl_1211212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 10693) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 10693 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 10693 R n hRn hbound
-- Prefix-8 exclusion, case 1211213 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=11717. (D_8-6561)*n <= 11717 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11717. -/
theorem prefix8_excl_1211213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 11717) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11717 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 11717 R n hRn hbound
-- Prefix-8 exclusion, case 1211221 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=11461. (D_8-6561)*n <= 11461 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11461. -/
theorem prefix8_excl_1211221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 11461) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11461 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 11461 R n hRn hbound
-- Prefix-8 exclusion, case 1211222 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=12485. (D_8-6561)*n <= 12485 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>12485. -/
theorem prefix8_excl_1211222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 12485) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 12485 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 12485 R n hRn hbound
-- Prefix-8 exclusion, case 1212111 with a8>=5 (run 705): P_8=6561, D_8=2^(9+a)>=16384, S_8=11045. (D_8-6561)*n <= 11045 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11045. -/
theorem prefix8_excl_1212111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 6561) * n <= 11045) := by
  have h16384 : (16384 : Nat) <= 2 ^ (9 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 9 + a)
  have hd : 9823 <= 2 ^ (9 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (9 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11045 < (2 ^ (9 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (9 + a)) 11045 R n hRn hbound
-- Prefix-8 exclusion, case 1212112 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=11557. (D_8-6561)*n <= 11557 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>11557. -/
theorem prefix8_excl_1212112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 11557) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 11557 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 11557 R n hRn hbound
-- Prefix-8 exclusion, case 1212113 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=12581. (D_8-6561)*n <= 12581 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>12581. -/
theorem prefix8_excl_1212113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 12581) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 12581 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 12581 R n hRn hbound
-- Prefix-8 exclusion, case 1212121 with a8>=4 (run 705): P_8=6561, D_8=2^(10+a)>=16384, S_8=12325. (D_8-6561)*n <= 12325 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>12325. -/
theorem prefix8_excl_1212121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 6561) * n <= 12325) := by
  have h16384 : (16384 : Nat) <= 2 ^ (10 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 10 + a)
  have hd : 9823 <= 2 ^ (10 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (10 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 12325 < (2 ^ (10 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (10 + a)) 12325 R n hRn hbound
-- Prefix-8 exclusion, case 1212122 with a8>=3 (run 705): P_8=6561, D_8=2^(11+a)>=16384, S_8=13349. (D_8-6561)*n <= 13349 impossible for n>=2 since D_8-6561>=9823 and 9823*2=19646>13349. -/
theorem prefix8_excl_1212122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 6561) * n <= 13349) := by
  have h16384 : (16384 : Nat) <= 2 ^ (11 + a) := by
    calc (16384 : Nat) = 2 ^ 14 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 14 <= 11 + a)
  have hd : 9823 <= 2 ^ (11 + a) - 6561 := by omega
  have h9823 : 9823 * R <= (2 ^ (11 + a) - 6561) * R := Nat.mul_le_mul_right R hd
  have hbound : 13349 < (2 ^ (11 + a) - 6561) * R := by omega
  exact fullU_exclusion 6561 (2 ^ (11 + a)) 13349 R n hRn hbound
-- Prefix-8 residual (run 705): surviving prefixes have A_8 in {8,9,10,11,12}, D_8 in {256,512,1024,2048,4096} < 6561 = P_8: no eligible bound at prefix 8. Residual count in run 705 census: 4,481 of 5,519. -/
theorem prefix8_residual (A : Nat) (hA : A = 8 ∨ A = 9 ∨ A = 10 ∨ A = 11 ∨ A = 12) : 2 ^ A < 6561 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
