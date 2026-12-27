-- PrefixResidue706.lean -- run 706: m=31 pinning + prefix-9 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue705
namespace CollatzLab
theorem t_form_411782264189298 (x : Nat) : x = 411782264189298 * (x / 411782264189298) + x % 411782264189298 :=
  (Nat.div_add_mod x 411782264189298).symm
theorem pin31_t_form (x G : Nat)
    (hpin : G % 617673396283947 = (2 ^ (x % 411782264189298)) % 617673396283947) :
    G % 617673396283947 = (2 ^ (x % 411782264189298)) % 617673396283947 ∧ x = 411782264189298 * (x / 411782264189298) + x % 411782264189298 :=
  ⟨hpin, t_form_411782264189298 x⟩
theorem gap_ratio29 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 29 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 28 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 28 <= y)
  have h2 : (3 : Nat) ^ 28 = 22876792454961 := by decide
  have h10 : 22876792454961 <= 3 ^ y := by omega
  rw [h]; omega
-- Prefix-9 exclusion, case 11111111 with a9>=7 (run 706): P_9=19683, D_9=2^(8+a)>=32768, S_9=19171. (D_9-19683)*n <= 19171 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>19171. -/
theorem prefix9_excl_11111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 19683) * n <= 19171) := by
  have hD : (32768 : Nat) <= 2 ^ (8 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 8 + a)
  have hd : 13085 <= 2 ^ (8 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (8 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 19171 < (2 ^ (8 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (8 + a)) 19171 R n hRn hbound
-- Prefix-9 exclusion, case 11111112 with a9>=6 (run 706): P_9=19683, D_9=2^(9+a)>=32768, S_9=19427. (D_9-19683)*n <= 19427 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>19427. -/
theorem prefix9_excl_11111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 19683) * n <= 19427) := by
  have hD : (32768 : Nat) <= 2 ^ (9 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 9 + a)
  have hd : 13085 <= 2 ^ (9 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (9 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 19427 < (2 ^ (9 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (9 + a)) 19427 R n hRn hbound
-- Prefix-9 exclusion, case 11111113 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=19939. (D_9-19683)*n <= 19939 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>19939. -/
theorem prefix9_excl_11111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 19939) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 19939 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 19939 R n hRn hbound
-- Prefix-9 exclusion, case 11111114 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=20963. (D_9-19683)*n <= 20963 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>20963. -/
theorem prefix9_excl_11111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 20963) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 20963 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 20963 R n hRn hbound
-- Prefix-9 exclusion, case 11111115 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=23011. (D_9-19683)*n <= 23011 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23011. -/
theorem prefix9_excl_11111115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 23011) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23011 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 23011 R n hRn hbound
-- Prefix-9 exclusion, case 11111121 with a9>=6 (run 706): P_9=19683, D_9=2^(9+a)>=32768, S_9=19811. (D_9-19683)*n <= 19811 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>19811. -/
theorem prefix9_excl_11111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 19683) * n <= 19811) := by
  have hD : (32768 : Nat) <= 2 ^ (9 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 9 + a)
  have hd : 13085 <= 2 ^ (9 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (9 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 19811 < (2 ^ (9 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (9 + a)) 19811 R n hRn hbound
-- Prefix-9 exclusion, case 11111122 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=20323. (D_9-19683)*n <= 20323 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>20323. -/
theorem prefix9_excl_11111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 20323) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 20323 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 20323 R n hRn hbound
-- Prefix-9 exclusion, case 11111123 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=21347. (D_9-19683)*n <= 21347 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>21347. -/
theorem prefix9_excl_11111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 21347) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 21347 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 21347 R n hRn hbound
-- Prefix-9 exclusion, case 11111124 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=23395. (D_9-19683)*n <= 23395 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23395. -/
theorem prefix9_excl_11111124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 23395) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23395 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 23395 R n hRn hbound
-- Prefix-9 exclusion, case 11111131 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=21091. (D_9-19683)*n <= 21091 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>21091. -/
theorem prefix9_excl_11111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 21091) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 21091 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 21091 R n hRn hbound
-- Prefix-9 exclusion, case 11111132 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=22115. (D_9-19683)*n <= 22115 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>22115. -/
theorem prefix9_excl_11111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 22115) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 22115 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 22115 R n hRn hbound
-- Prefix-9 exclusion, case 11111133 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=24163. (D_9-19683)*n <= 24163 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24163. -/
theorem prefix9_excl_11111133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 24163) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24163 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 24163 R n hRn hbound
-- Prefix-9 exclusion, case 11111141 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=23651. (D_9-19683)*n <= 23651 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23651. -/
theorem prefix9_excl_11111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 23651) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23651 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 23651 R n hRn hbound
-- Prefix-9 exclusion, case 11111142 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=25699. (D_9-19683)*n <= 25699 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25699. -/
theorem prefix9_excl_11111142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 25699) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25699 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 25699 R n hRn hbound
-- Prefix-9 exclusion, case 11111151 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=28771. (D_9-19683)*n <= 28771 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28771. -/
theorem prefix9_excl_11111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 28771) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28771 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 28771 R n hRn hbound
-- Prefix-9 exclusion, case 11111211 with a9>=6 (run 706): P_9=19683, D_9=2^(9+a)>=32768, S_9=20387. (D_9-19683)*n <= 20387 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>20387. -/
theorem prefix9_excl_11111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 19683) * n <= 20387) := by
  have hD : (32768 : Nat) <= 2 ^ (9 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 9 + a)
  have hd : 13085 <= 2 ^ (9 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (9 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 20387 < (2 ^ (9 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (9 + a)) 20387 R n hRn hbound
-- Prefix-9 exclusion, case 11111212 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=20899. (D_9-19683)*n <= 20899 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>20899. -/
theorem prefix9_excl_11111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 20899) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 20899 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 20899 R n hRn hbound
-- Prefix-9 exclusion, case 11111213 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=21923. (D_9-19683)*n <= 21923 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>21923. -/
theorem prefix9_excl_11111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 21923) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 21923 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 21923 R n hRn hbound
-- Prefix-9 exclusion, case 11111214 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=23971. (D_9-19683)*n <= 23971 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23971. -/
theorem prefix9_excl_11111214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 23971) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23971 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 23971 R n hRn hbound
-- Prefix-9 exclusion, case 11111221 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=21667. (D_9-19683)*n <= 21667 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>21667. -/
theorem prefix9_excl_11111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 21667) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 21667 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 21667 R n hRn hbound
-- Prefix-9 exclusion, case 11111222 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=22691. (D_9-19683)*n <= 22691 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>22691. -/
theorem prefix9_excl_11111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 22691) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 22691 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 22691 R n hRn hbound
-- Prefix-9 exclusion, case 11111223 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=24739. (D_9-19683)*n <= 24739 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24739. -/
theorem prefix9_excl_11111223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 24739) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24739 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 24739 R n hRn hbound
-- Prefix-9 exclusion, case 11111231 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=24227. (D_9-19683)*n <= 24227 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24227. -/
theorem prefix9_excl_11111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 24227) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24227 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 24227 R n hRn hbound
-- Prefix-9 exclusion, case 11111232 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=26275. (D_9-19683)*n <= 26275 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26275. -/
theorem prefix9_excl_11111232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 26275) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26275 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 26275 R n hRn hbound
-- Prefix-9 exclusion, case 11111241 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=29347. (D_9-19683)*n <= 29347 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29347. -/
theorem prefix9_excl_11111241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 29347) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29347 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 29347 R n hRn hbound
-- Prefix-9 exclusion, case 11111311 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=22819. (D_9-19683)*n <= 22819 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>22819. -/
theorem prefix9_excl_11111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 22819) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 22819 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 22819 R n hRn hbound
-- Prefix-9 exclusion, case 11111312 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=23843. (D_9-19683)*n <= 23843 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23843. -/
theorem prefix9_excl_11111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 23843) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23843 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 23843 R n hRn hbound
-- Prefix-9 exclusion, case 11111313 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=25891. (D_9-19683)*n <= 25891 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25891. -/
theorem prefix9_excl_11111313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 25891) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25891 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 25891 R n hRn hbound
-- Prefix-9 exclusion, case 11111321 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=25379. (D_9-19683)*n <= 25379 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25379. -/
theorem prefix9_excl_11111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 25379) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25379 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 25379 R n hRn hbound
-- Prefix-9 exclusion, case 11111322 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=27427. (D_9-19683)*n <= 27427 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27427. -/
theorem prefix9_excl_11111322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 27427) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27427 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 27427 R n hRn hbound
-- Prefix-9 exclusion, case 11111331 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=30499. (D_9-19683)*n <= 30499 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30499. -/
theorem prefix9_excl_11111331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 30499) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30499 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 30499 R n hRn hbound
-- Prefix-9 exclusion, case 11111411 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=27683. (D_9-19683)*n <= 27683 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27683. -/
theorem prefix9_excl_11111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 27683) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27683 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 27683 R n hRn hbound
-- Prefix-9 exclusion, case 11111412 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=29731. (D_9-19683)*n <= 29731 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29731. -/
theorem prefix9_excl_11111412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 29731) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29731 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 29731 R n hRn hbound
-- Prefix-9 exclusion, case 11111421 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=32803. (D_9-19683)*n <= 32803 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32803. -/
theorem prefix9_excl_11111421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 32803) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32803 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 32803 R n hRn hbound
-- Prefix-9 exclusion, case 11112111 with a9>=6 (run 706): P_9=19683, D_9=2^(9+a)>=32768, S_9=21251. (D_9-19683)*n <= 21251 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>21251. -/
theorem prefix9_excl_11112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 19683) * n <= 21251) := by
  have hD : (32768 : Nat) <= 2 ^ (9 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 9 + a)
  have hd : 13085 <= 2 ^ (9 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (9 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 21251 < (2 ^ (9 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (9 + a)) 21251 R n hRn hbound
-- Prefix-9 exclusion, case 11112112 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=21763. (D_9-19683)*n <= 21763 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>21763. -/
theorem prefix9_excl_11112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 21763) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 21763 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 21763 R n hRn hbound
-- Prefix-9 exclusion, case 11112113 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=22787. (D_9-19683)*n <= 22787 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>22787. -/
theorem prefix9_excl_11112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 22787) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 22787 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 22787 R n hRn hbound
-- Prefix-9 exclusion, case 11112114 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=24835. (D_9-19683)*n <= 24835 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24835. -/
theorem prefix9_excl_11112114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 24835) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24835 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 24835 R n hRn hbound
-- Prefix-9 exclusion, case 11112121 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=22531. (D_9-19683)*n <= 22531 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>22531. -/
theorem prefix9_excl_11112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 22531) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 22531 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 22531 R n hRn hbound
-- Prefix-9 exclusion, case 11112122 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=23555. (D_9-19683)*n <= 23555 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23555. -/
theorem prefix9_excl_11112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 23555) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23555 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 23555 R n hRn hbound
-- Prefix-9 exclusion, case 11112123 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=25603. (D_9-19683)*n <= 25603 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25603. -/
theorem prefix9_excl_11112123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 25603) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25603 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 25603 R n hRn hbound
-- Prefix-9 exclusion, case 11112131 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=25091. (D_9-19683)*n <= 25091 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25091. -/
theorem prefix9_excl_11112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 25091) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25091 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 25091 R n hRn hbound
-- Prefix-9 exclusion, case 11112132 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=27139. (D_9-19683)*n <= 27139 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27139. -/
theorem prefix9_excl_11112132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 27139) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27139 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 27139 R n hRn hbound
-- Prefix-9 exclusion, case 11112141 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=30211. (D_9-19683)*n <= 30211 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30211. -/
theorem prefix9_excl_11112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 30211) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30211 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 30211 R n hRn hbound
-- Prefix-9 exclusion, case 11112211 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=23683. (D_9-19683)*n <= 23683 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23683. -/
theorem prefix9_excl_11112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 23683) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23683 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 23683 R n hRn hbound
-- Prefix-9 exclusion, case 11112212 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=24707. (D_9-19683)*n <= 24707 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24707. -/
theorem prefix9_excl_11112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 24707) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24707 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 24707 R n hRn hbound
-- Prefix-9 exclusion, case 11112213 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=26755. (D_9-19683)*n <= 26755 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26755. -/
theorem prefix9_excl_11112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 26755) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26755 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 26755 R n hRn hbound
-- Prefix-9 exclusion, case 11112221 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=26243. (D_9-19683)*n <= 26243 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26243. -/
theorem prefix9_excl_11112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 26243) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26243 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 26243 R n hRn hbound
-- Prefix-9 exclusion, case 11112222 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=28291. (D_9-19683)*n <= 28291 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28291. -/
theorem prefix9_excl_11112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 28291) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28291 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 28291 R n hRn hbound
-- Prefix-9 exclusion, case 11112231 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=31363. (D_9-19683)*n <= 31363 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31363. -/
theorem prefix9_excl_11112231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 31363) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31363 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 31363 R n hRn hbound
-- Prefix-9 exclusion, case 11112311 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=28547. (D_9-19683)*n <= 28547 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28547. -/
theorem prefix9_excl_11112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 28547) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28547 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 28547 R n hRn hbound
-- Prefix-9 exclusion, case 11112312 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=30595. (D_9-19683)*n <= 30595 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30595. -/
theorem prefix9_excl_11112312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 30595) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30595 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 30595 R n hRn hbound
-- Prefix-9 exclusion, case 11112321 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33667. (D_9-19683)*n <= 33667 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33667. -/
theorem prefix9_excl_11112321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33667) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33667 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33667 R n hRn hbound
-- Prefix-9 exclusion, case 11113111 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=25411. (D_9-19683)*n <= 25411 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25411. -/
theorem prefix9_excl_11113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 25411) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25411 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 25411 R n hRn hbound
-- Prefix-9 exclusion, case 11113112 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=26435. (D_9-19683)*n <= 26435 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26435. -/
theorem prefix9_excl_11113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 26435) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26435 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 26435 R n hRn hbound
-- Prefix-9 exclusion, case 11113113 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=28483. (D_9-19683)*n <= 28483 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28483. -/
theorem prefix9_excl_11113113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 28483) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28483 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 28483 R n hRn hbound
-- Prefix-9 exclusion, case 11113121 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=27971. (D_9-19683)*n <= 27971 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27971. -/
theorem prefix9_excl_11113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 27971) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27971 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 27971 R n hRn hbound
-- Prefix-9 exclusion, case 11113122 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=30019. (D_9-19683)*n <= 30019 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30019. -/
theorem prefix9_excl_11113122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 30019) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30019 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 30019 R n hRn hbound
-- Prefix-9 exclusion, case 11113131 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33091. (D_9-19683)*n <= 33091 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33091. -/
theorem prefix9_excl_11113131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33091) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33091 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33091 R n hRn hbound
-- Prefix-9 exclusion, case 11113211 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=30275. (D_9-19683)*n <= 30275 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30275. -/
theorem prefix9_excl_11113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 30275) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30275 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 30275 R n hRn hbound
-- Prefix-9 exclusion, case 11113212 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=32323. (D_9-19683)*n <= 32323 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32323. -/
theorem prefix9_excl_11113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 32323) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32323 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 32323 R n hRn hbound
-- Prefix-9 exclusion, case 11113221 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=35395. (D_9-19683)*n <= 35395 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>35395. -/
theorem prefix9_excl_11113221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 35395) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 35395 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 35395 R n hRn hbound
-- Prefix-9 exclusion, case 11121111 with a9>=6 (run 706): P_9=19683, D_9=2^(9+a)>=32768, S_9=22547. (D_9-19683)*n <= 22547 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>22547. -/
theorem prefix9_excl_11121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 19683) * n <= 22547) := by
  have hD : (32768 : Nat) <= 2 ^ (9 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 9 + a)
  have hd : 13085 <= 2 ^ (9 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (9 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 22547 < (2 ^ (9 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (9 + a)) 22547 R n hRn hbound
-- Prefix-9 exclusion, case 11121112 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=23059. (D_9-19683)*n <= 23059 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23059. -/
theorem prefix9_excl_11121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 23059) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23059 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 23059 R n hRn hbound
-- Prefix-9 exclusion, case 11121113 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=24083. (D_9-19683)*n <= 24083 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24083. -/
theorem prefix9_excl_11121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 24083) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24083 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 24083 R n hRn hbound
-- Prefix-9 exclusion, case 11121114 with a9>=3 (run 706): P_9=19683, D_9=2^(12+a)>=32768, S_9=26131. (D_9-19683)*n <= 26131 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>26131. -/
theorem prefix9_excl_11121114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 26131) := by
  have hD : (32768 : Nat) <= 2 ^ (12 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 12 + a)
  have hd : 13085 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26131 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 26131 R n hRn hbound
-- Prefix-9 exclusion, case 11121121 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=23827. (D_9-19683)*n <= 23827 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>23827. -/
theorem prefix9_excl_11121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 23827) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 23827 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 23827 R n hRn hbound
-- Prefix-9 exclusion, case 11121122 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=24851. (D_9-19683)*n <= 24851 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24851. -/
theorem prefix9_excl_11121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 24851) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24851 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 24851 R n hRn hbound
-- Prefix-9 exclusion, case 11121123 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=26899. (D_9-19683)*n <= 26899 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26899. -/
theorem prefix9_excl_11121123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 26899) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26899 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 26899 R n hRn hbound
-- Prefix-9 exclusion, case 11121131 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=26387. (D_9-19683)*n <= 26387 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26387. -/
theorem prefix9_excl_11121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 26387) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26387 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 26387 R n hRn hbound
-- Prefix-9 exclusion, case 11121132 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=28435. (D_9-19683)*n <= 28435 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28435. -/
theorem prefix9_excl_11121132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 28435) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28435 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 28435 R n hRn hbound
-- Prefix-9 exclusion, case 11121141 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=31507. (D_9-19683)*n <= 31507 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31507. -/
theorem prefix9_excl_11121141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 31507) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31507 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 31507 R n hRn hbound
-- Prefix-9 exclusion, case 11121211 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=24979. (D_9-19683)*n <= 24979 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24979. -/
theorem prefix9_excl_11121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 24979) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24979 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 24979 R n hRn hbound
-- Prefix-9 exclusion, case 11121212 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=26003. (D_9-19683)*n <= 26003 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>26003. -/
theorem prefix9_excl_11121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 26003) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26003 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 26003 R n hRn hbound
-- Prefix-9 exclusion, case 11121213 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=28051. (D_9-19683)*n <= 28051 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28051. -/
theorem prefix9_excl_11121213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 28051) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28051 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 28051 R n hRn hbound
-- Prefix-9 exclusion, case 11121221 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=27539. (D_9-19683)*n <= 27539 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27539. -/
theorem prefix9_excl_11121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 27539) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27539 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 27539 R n hRn hbound
-- Prefix-9 exclusion, case 11121222 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=29587. (D_9-19683)*n <= 29587 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29587. -/
theorem prefix9_excl_11121222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 29587) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29587 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 29587 R n hRn hbound
-- Prefix-9 exclusion, case 11121231 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=32659. (D_9-19683)*n <= 32659 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32659. -/
theorem prefix9_excl_11121231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 32659) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32659 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 32659 R n hRn hbound
-- Prefix-9 exclusion, case 11121311 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=29843. (D_9-19683)*n <= 29843 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29843. -/
theorem prefix9_excl_11121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 29843) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29843 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 29843 R n hRn hbound
-- Prefix-9 exclusion, case 11121312 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=31891. (D_9-19683)*n <= 31891 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31891. -/
theorem prefix9_excl_11121312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 31891) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31891 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 31891 R n hRn hbound
-- Prefix-9 exclusion, case 11121321 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=34963. (D_9-19683)*n <= 34963 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34963. -/
theorem prefix9_excl_11121321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 34963) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34963 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 34963 R n hRn hbound
-- Prefix-9 exclusion, case 11122111 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=26707. (D_9-19683)*n <= 26707 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26707. -/
theorem prefix9_excl_11122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 26707) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26707 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 26707 R n hRn hbound
-- Prefix-9 exclusion, case 11122112 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=27731. (D_9-19683)*n <= 27731 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27731. -/
theorem prefix9_excl_11122112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 27731) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27731 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 27731 R n hRn hbound
-- Prefix-9 exclusion, case 11122113 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=29779. (D_9-19683)*n <= 29779 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29779. -/
theorem prefix9_excl_11122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 29779) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29779 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 29779 R n hRn hbound
-- Prefix-9 exclusion, case 11122121 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=29267. (D_9-19683)*n <= 29267 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29267. -/
theorem prefix9_excl_11122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 29267) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29267 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 29267 R n hRn hbound
-- Prefix-9 exclusion, case 11122122 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=31315. (D_9-19683)*n <= 31315 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31315. -/
theorem prefix9_excl_11122122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 31315) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31315 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 31315 R n hRn hbound
-- Prefix-9 exclusion, case 11122131 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=34387. (D_9-19683)*n <= 34387 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34387. -/
theorem prefix9_excl_11122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 34387) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34387 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 34387 R n hRn hbound
-- Prefix-9 exclusion, case 11122211 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=31571. (D_9-19683)*n <= 31571 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31571. -/
theorem prefix9_excl_11122211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 31571) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31571 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 31571 R n hRn hbound
-- Prefix-9 exclusion, case 11122212 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33619. (D_9-19683)*n <= 33619 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33619. -/
theorem prefix9_excl_11122212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33619) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33619 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33619 R n hRn hbound
-- Prefix-9 exclusion, case 11122221 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36691. (D_9-19683)*n <= 36691 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36691. -/
theorem prefix9_excl_11122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36691) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36691 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36691 R n hRn hbound
-- Prefix-9 exclusion, case 11131111 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=29299. (D_9-19683)*n <= 29299 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29299. -/
theorem prefix9_excl_11131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 29299) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29299 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 29299 R n hRn hbound
-- Prefix-9 exclusion, case 11131112 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=30323. (D_9-19683)*n <= 30323 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30323. -/
theorem prefix9_excl_11131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 30323) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30323 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 30323 R n hRn hbound
-- Prefix-9 exclusion, case 11131113 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=32371. (D_9-19683)*n <= 32371 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32371. -/
theorem prefix9_excl_11131113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 32371) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32371 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 32371 R n hRn hbound
-- Prefix-9 exclusion, case 11131121 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=31859. (D_9-19683)*n <= 31859 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31859. -/
theorem prefix9_excl_11131121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 31859) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31859 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 31859 R n hRn hbound
-- Prefix-9 exclusion, case 11131122 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33907. (D_9-19683)*n <= 33907 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33907. -/
theorem prefix9_excl_11131122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33907) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33907 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33907 R n hRn hbound
-- Prefix-9 exclusion, case 11131131 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36979. (D_9-19683)*n <= 36979 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36979. -/
theorem prefix9_excl_11131131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36979) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36979 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36979 R n hRn hbound
-- Prefix-9 exclusion, case 11131211 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=34163. (D_9-19683)*n <= 34163 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34163. -/
theorem prefix9_excl_11131211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 34163) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34163 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 34163 R n hRn hbound
-- Prefix-9 exclusion, case 11131212 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36211. (D_9-19683)*n <= 36211 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36211. -/
theorem prefix9_excl_11131212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36211) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36211 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36211 R n hRn hbound
-- Prefix-9 exclusion, case 11131221 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=39283. (D_9-19683)*n <= 39283 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>39283. -/
theorem prefix9_excl_11131221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 39283) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 39283 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 39283 R n hRn hbound
-- Prefix-9 exclusion, case 11211111 with a9>=6 (run 706): P_9=19683, D_9=2^(9+a)>=32768, S_9=24491. (D_9-19683)*n <= 24491 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>24491. -/
theorem prefix9_excl_11211111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 19683) * n <= 24491) := by
  have hD : (32768 : Nat) <= 2 ^ (9 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 9 + a)
  have hd : 13085 <= 2 ^ (9 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (9 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 24491 < (2 ^ (9 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (9 + a)) 24491 R n hRn hbound
-- Prefix-9 exclusion, case 11211112 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=25003. (D_9-19683)*n <= 25003 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25003. -/
theorem prefix9_excl_11211112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 25003) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25003 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 25003 R n hRn hbound
-- Prefix-9 exclusion, case 11211113 with a9>=4 (run 706): P_9=19683, D_9=2^(11+a)>=32768, S_9=26027. (D_9-19683)*n <= 26027 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>26027. -/
theorem prefix9_excl_11211113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 26027) := by
  have hD : (32768 : Nat) <= 2 ^ (11 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 11 + a)
  have hd : 13085 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26027 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 26027 R n hRn hbound
-- Prefix-9 exclusion, case 11211114 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=28075. (D_9-19683)*n <= 28075 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28075. -/
theorem prefix9_excl_11211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 28075) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28075 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 28075 R n hRn hbound
-- Prefix-9 exclusion, case 11211121 with a9>=5 (run 706): P_9=19683, D_9=2^(10+a)>=32768, S_9=25771. (D_9-19683)*n <= 25771 impossible for n>=2 since D_9-19683>=13085 and 13085*2=26170>25771. -/
theorem prefix9_excl_11211121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 25771) := by
  have hD : (32768 : Nat) <= 2 ^ (10 + a) := by
    calc (32768 : Nat) = 2 ^ 15 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 15 <= 10 + a)
  have hd : 13085 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 13085 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 25771 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 25771 R n hRn hbound
-- Prefix-9 exclusion, case 11211122 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=26795. (D_9-19683)*n <= 26795 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26795. -/
theorem prefix9_excl_11211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 26795) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26795 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 26795 R n hRn hbound
-- Prefix-9 exclusion, case 11211123 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=28843. (D_9-19683)*n <= 28843 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28843. -/
theorem prefix9_excl_11211123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 28843) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28843 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 28843 R n hRn hbound
-- Prefix-9 exclusion, case 11211131 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=28331. (D_9-19683)*n <= 28331 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28331. -/
theorem prefix9_excl_11211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 28331) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28331 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 28331 R n hRn hbound
-- Prefix-9 exclusion, case 11211132 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=30379. (D_9-19683)*n <= 30379 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30379. -/
theorem prefix9_excl_11211132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 30379) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30379 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 30379 R n hRn hbound
-- Prefix-9 exclusion, case 11211141 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33451. (D_9-19683)*n <= 33451 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33451. -/
theorem prefix9_excl_11211141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33451) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33451 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33451 R n hRn hbound
-- Prefix-9 exclusion, case 11211211 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=26923. (D_9-19683)*n <= 26923 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>26923. -/
theorem prefix9_excl_11211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 26923) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 26923 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 26923 R n hRn hbound
-- Prefix-9 exclusion, case 11211212 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=27947. (D_9-19683)*n <= 27947 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27947. -/
theorem prefix9_excl_11211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 27947) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27947 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 27947 R n hRn hbound
-- Prefix-9 exclusion, case 11211213 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=29995. (D_9-19683)*n <= 29995 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29995. -/
theorem prefix9_excl_11211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 29995) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29995 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 29995 R n hRn hbound
-- Prefix-9 exclusion, case 11211221 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=29483. (D_9-19683)*n <= 29483 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29483. -/
theorem prefix9_excl_11211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 29483) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29483 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 29483 R n hRn hbound
-- Prefix-9 exclusion, case 11211222 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=31531. (D_9-19683)*n <= 31531 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31531. -/
theorem prefix9_excl_11211222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 31531) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31531 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 31531 R n hRn hbound
-- Prefix-9 exclusion, case 11211231 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=34603. (D_9-19683)*n <= 34603 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34603. -/
theorem prefix9_excl_11211231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 34603) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34603 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 34603 R n hRn hbound
-- Prefix-9 exclusion, case 11211311 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=31787. (D_9-19683)*n <= 31787 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31787. -/
theorem prefix9_excl_11211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 31787) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31787 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 31787 R n hRn hbound
-- Prefix-9 exclusion, case 11211312 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33835. (D_9-19683)*n <= 33835 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33835. -/
theorem prefix9_excl_11211312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33835) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33835 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33835 R n hRn hbound
-- Prefix-9 exclusion, case 11211321 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36907. (D_9-19683)*n <= 36907 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36907. -/
theorem prefix9_excl_11211321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36907) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36907 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36907 R n hRn hbound
-- Prefix-9 exclusion, case 11212111 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=28651. (D_9-19683)*n <= 28651 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28651. -/
theorem prefix9_excl_11212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 28651) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28651 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 28651 R n hRn hbound
-- Prefix-9 exclusion, case 11212112 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=29675. (D_9-19683)*n <= 29675 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29675. -/
theorem prefix9_excl_11212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 29675) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29675 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 29675 R n hRn hbound
-- Prefix-9 exclusion, case 11212113 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=31723. (D_9-19683)*n <= 31723 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31723. -/
theorem prefix9_excl_11212113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 31723) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31723 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 31723 R n hRn hbound
-- Prefix-9 exclusion, case 11212121 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=31211. (D_9-19683)*n <= 31211 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31211. -/
theorem prefix9_excl_11212121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 31211) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31211 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 31211 R n hRn hbound
-- Prefix-9 exclusion, case 11212122 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33259. (D_9-19683)*n <= 33259 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33259. -/
theorem prefix9_excl_11212122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33259) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33259 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33259 R n hRn hbound
-- Prefix-9 exclusion, case 11212131 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36331. (D_9-19683)*n <= 36331 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36331. -/
theorem prefix9_excl_11212131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36331) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36331 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36331 R n hRn hbound
-- Prefix-9 exclusion, case 11212211 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=33515. (D_9-19683)*n <= 33515 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33515. -/
theorem prefix9_excl_11212211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 33515) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33515 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 33515 R n hRn hbound
-- Prefix-9 exclusion, case 11212212 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=35563. (D_9-19683)*n <= 35563 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>35563. -/
theorem prefix9_excl_11212212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 35563) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 35563 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 35563 R n hRn hbound
-- Prefix-9 exclusion, case 11212221 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=38635. (D_9-19683)*n <= 38635 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>38635. -/
theorem prefix9_excl_11212221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 38635) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 38635 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 38635 R n hRn hbound
-- Prefix-9 exclusion, case 11221111 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=31243. (D_9-19683)*n <= 31243 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31243. -/
theorem prefix9_excl_11221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 31243) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31243 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 31243 R n hRn hbound
-- Prefix-9 exclusion, case 11221112 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=32267. (D_9-19683)*n <= 32267 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32267. -/
theorem prefix9_excl_11221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 32267) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32267 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 32267 R n hRn hbound
-- Prefix-9 exclusion, case 11221113 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=34315. (D_9-19683)*n <= 34315 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34315. -/
theorem prefix9_excl_11221113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 34315) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34315 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 34315 R n hRn hbound
-- Prefix-9 exclusion, case 11221121 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=33803. (D_9-19683)*n <= 33803 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33803. -/
theorem prefix9_excl_11221121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 33803) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33803 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 33803 R n hRn hbound
-- Prefix-9 exclusion, case 11221122 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=35851. (D_9-19683)*n <= 35851 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>35851. -/
theorem prefix9_excl_11221122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 35851) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 35851 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 35851 R n hRn hbound
-- Prefix-9 exclusion, case 11221131 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=38923. (D_9-19683)*n <= 38923 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>38923. -/
theorem prefix9_excl_11221131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 38923) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 38923 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 38923 R n hRn hbound
-- Prefix-9 exclusion, case 11221211 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=36107. (D_9-19683)*n <= 36107 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36107. -/
theorem prefix9_excl_11221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 36107) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36107 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 36107 R n hRn hbound
-- Prefix-9 exclusion, case 11221212 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=38155. (D_9-19683)*n <= 38155 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>38155. -/
theorem prefix9_excl_11221212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 38155) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 38155 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 38155 R n hRn hbound
-- Prefix-9 exclusion, case 11221221 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=41227. (D_9-19683)*n <= 41227 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>41227. -/
theorem prefix9_excl_11221221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 41227) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 41227 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 41227 R n hRn hbound
-- Prefix-9 exclusion, case 12111111 with a9>=7 (run 706): P_9=19683, D_9=2^(9+a)>=65536, S_9=27407. (D_9-19683)*n <= 27407 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27407. -/
theorem prefix9_excl_12111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 19683) * n <= 27407) := by
  have hD : (65536 : Nat) <= 2 ^ (9 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 9 + a)
  have hd : 45853 <= 2 ^ (9 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (9 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27407 < (2 ^ (9 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (9 + a)) 27407 R n hRn hbound
-- Prefix-9 exclusion, case 12111112 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=27919. (D_9-19683)*n <= 27919 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>27919. -/
theorem prefix9_excl_12111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 27919) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 27919 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 27919 R n hRn hbound
-- Prefix-9 exclusion, case 12111113 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=28943. (D_9-19683)*n <= 28943 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28943. -/
theorem prefix9_excl_12111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 28943) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28943 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 28943 R n hRn hbound
-- Prefix-9 exclusion, case 12111114 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=30991. (D_9-19683)*n <= 30991 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30991. -/
theorem prefix9_excl_12111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 30991) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30991 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 30991 R n hRn hbound
-- Prefix-9 exclusion, case 12111121 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=28687. (D_9-19683)*n <= 28687 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>28687. -/
theorem prefix9_excl_12111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 28687) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 28687 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 28687 R n hRn hbound
-- Prefix-9 exclusion, case 12111122 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=29711. (D_9-19683)*n <= 29711 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29711. -/
theorem prefix9_excl_12111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 29711) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29711 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 29711 R n hRn hbound
-- Prefix-9 exclusion, case 12111123 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=31759. (D_9-19683)*n <= 31759 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31759. -/
theorem prefix9_excl_12111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 31759) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31759 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 31759 R n hRn hbound
-- Prefix-9 exclusion, case 12111131 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=31247. (D_9-19683)*n <= 31247 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31247. -/
theorem prefix9_excl_12111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 31247) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31247 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 31247 R n hRn hbound
-- Prefix-9 exclusion, case 12111132 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=33295. (D_9-19683)*n <= 33295 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>33295. -/
theorem prefix9_excl_12111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 33295) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 33295 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 33295 R n hRn hbound
-- Prefix-9 exclusion, case 12111141 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36367. (D_9-19683)*n <= 36367 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36367. -/
theorem prefix9_excl_12111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36367) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36367 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36367 R n hRn hbound
-- Prefix-9 exclusion, case 12111211 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=29839. (D_9-19683)*n <= 29839 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>29839. -/
theorem prefix9_excl_12111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 29839) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 29839 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 29839 R n hRn hbound
-- Prefix-9 exclusion, case 12111212 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=30863. (D_9-19683)*n <= 30863 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>30863. -/
theorem prefix9_excl_12111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 30863) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 30863 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 30863 R n hRn hbound
-- Prefix-9 exclusion, case 12111213 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=32911. (D_9-19683)*n <= 32911 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32911. -/
theorem prefix9_excl_12111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 32911) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32911 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 32911 R n hRn hbound
-- Prefix-9 exclusion, case 12111221 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=32399. (D_9-19683)*n <= 32399 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32399. -/
theorem prefix9_excl_12111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 32399) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32399 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 32399 R n hRn hbound
-- Prefix-9 exclusion, case 12111222 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=34447. (D_9-19683)*n <= 34447 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34447. -/
theorem prefix9_excl_12111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 34447) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34447 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 34447 R n hRn hbound
-- Prefix-9 exclusion, case 12111231 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=37519. (D_9-19683)*n <= 37519 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>37519. -/
theorem prefix9_excl_12111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 37519) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 37519 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 37519 R n hRn hbound
-- Prefix-9 exclusion, case 12111311 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=34703. (D_9-19683)*n <= 34703 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34703. -/
theorem prefix9_excl_12111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 34703) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34703 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 34703 R n hRn hbound
-- Prefix-9 exclusion, case 12111312 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36751. (D_9-19683)*n <= 36751 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36751. -/
theorem prefix9_excl_12111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36751) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36751 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36751 R n hRn hbound
-- Prefix-9 exclusion, case 12111321 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=39823. (D_9-19683)*n <= 39823 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>39823. -/
theorem prefix9_excl_12111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 39823) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 39823 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 39823 R n hRn hbound
-- Prefix-9 exclusion, case 12112111 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=31567. (D_9-19683)*n <= 31567 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>31567. -/
theorem prefix9_excl_12112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 31567) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 31567 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 31567 R n hRn hbound
-- Prefix-9 exclusion, case 12112112 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=32591. (D_9-19683)*n <= 32591 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>32591. -/
theorem prefix9_excl_12112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 32591) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 32591 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 32591 R n hRn hbound
-- Prefix-9 exclusion, case 12112113 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=34639. (D_9-19683)*n <= 34639 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34639. -/
theorem prefix9_excl_12112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 34639) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34639 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 34639 R n hRn hbound
-- Prefix-9 exclusion, case 12112121 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=34127. (D_9-19683)*n <= 34127 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34127. -/
theorem prefix9_excl_12112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 34127) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34127 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 34127 R n hRn hbound
-- Prefix-9 exclusion, case 12112122 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=36175. (D_9-19683)*n <= 36175 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36175. -/
theorem prefix9_excl_12112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 36175) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36175 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 36175 R n hRn hbound
-- Prefix-9 exclusion, case 12112131 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=39247. (D_9-19683)*n <= 39247 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>39247. -/
theorem prefix9_excl_12112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 39247) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 39247 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 39247 R n hRn hbound
-- Prefix-9 exclusion, case 12112211 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=36431. (D_9-19683)*n <= 36431 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36431. -/
theorem prefix9_excl_12112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 36431) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36431 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 36431 R n hRn hbound
-- Prefix-9 exclusion, case 12112212 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=38479. (D_9-19683)*n <= 38479 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>38479. -/
theorem prefix9_excl_12112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 38479) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 38479 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 38479 R n hRn hbound
-- Prefix-9 exclusion, case 12112221 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=41551. (D_9-19683)*n <= 41551 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>41551. -/
theorem prefix9_excl_12112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 41551) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 41551 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 41551 R n hRn hbound
-- Prefix-9 exclusion, case 12121111 with a9>=6 (run 706): P_9=19683, D_9=2^(10+a)>=65536, S_9=34159. (D_9-19683)*n <= 34159 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>34159. -/
theorem prefix9_excl_12121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 19683) * n <= 34159) := by
  have hD : (65536 : Nat) <= 2 ^ (10 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 10 + a)
  have hd : 45853 <= 2 ^ (10 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (10 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 34159 < (2 ^ (10 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (10 + a)) 34159 R n hRn hbound
-- Prefix-9 exclusion, case 12121112 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=35183. (D_9-19683)*n <= 35183 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>35183. -/
theorem prefix9_excl_12121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 35183) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 35183 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 35183 R n hRn hbound
-- Prefix-9 exclusion, case 12121113 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=37231. (D_9-19683)*n <= 37231 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>37231. -/
theorem prefix9_excl_12121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 37231) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 37231 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 37231 R n hRn hbound
-- Prefix-9 exclusion, case 12121121 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=36719. (D_9-19683)*n <= 36719 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>36719. -/
theorem prefix9_excl_12121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 36719) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 36719 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 36719 R n hRn hbound
-- Prefix-9 exclusion, case 12121122 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=38767. (D_9-19683)*n <= 38767 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>38767. -/
theorem prefix9_excl_12121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 38767) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 38767 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 38767 R n hRn hbound
-- Prefix-9 exclusion, case 12121131 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=41839. (D_9-19683)*n <= 41839 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>41839. -/
theorem prefix9_excl_12121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 41839) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 41839 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 41839 R n hRn hbound
-- Prefix-9 exclusion, case 12121211 with a9>=5 (run 706): P_9=19683, D_9=2^(11+a)>=65536, S_9=39023. (D_9-19683)*n <= 39023 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>39023. -/
theorem prefix9_excl_12121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 19683) * n <= 39023) := by
  have hD : (65536 : Nat) <= 2 ^ (11 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 11 + a)
  have hd : 45853 <= 2 ^ (11 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (11 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 39023 < (2 ^ (11 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (11 + a)) 39023 R n hRn hbound
-- Prefix-9 exclusion, case 12121212 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=41071. (D_9-19683)*n <= 41071 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>41071. -/
theorem prefix9_excl_12121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 41071) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 41071 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 41071 R n hRn hbound
-- Prefix-9 exclusion, case 12121221 with a9>=4 (run 706): P_9=19683, D_9=2^(12+a)>=65536, S_9=44143. (D_9-19683)*n <= 44143 impossible for n>=2 since D_9-19683>=45853 and 45853*2=91706>44143. -/
theorem prefix9_excl_12121221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 19683) * n <= 44143) := by
  have hD : (65536 : Nat) <= 2 ^ (12 + a) := by
    calc (65536 : Nat) = 2 ^ 16 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 16 <= 12 + a)
  have hd : 45853 <= 2 ^ (12 + a) - 19683 := by omega
  have hdiff : 45853 * R <= (2 ^ (12 + a) - 19683) * R := Nat.mul_le_mul_right R hd
  have hbound : 44143 < (2 ^ (12 + a) - 19683) * R := by omega
  exact fullU_exclusion 19683 (2 ^ (12 + a)) 44143 R n hRn hbound
-- Prefix-9 residual (run 706): surviving prefixes have A_9 in {9,10,11,12,13,14}, D_9 in {512,1024,2048,4096,8192,16384} < 19683 = P_9: no eligible bound at prefix 9. Residual count in run 706 census: 3,954 of 4,481. -/
theorem prefix9_residual (A : Nat) (hA : A = 9 ∨ A = 10 ∨ A = 11 ∨ A = 12 ∨ A = 13 ∨ A = 14) : 2 ^ A < 19683 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
