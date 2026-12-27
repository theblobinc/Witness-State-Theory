-- PrefixResidue707.lean -- run 707: m=32 pinning + prefix-10 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue706
namespace CollatzLab
theorem t_form_1235346792567894 (x : Nat) : x = 1235346792567894 * (x / 1235346792567894) + x % 1235346792567894 :=
  (Nat.div_add_mod x 1235346792567894).symm
theorem pin32_t_form (x G : Nat)
    (hpin : G % 1853020188851841 = (2 ^ (x % 1235346792567894)) % 1853020188851841) :
    G % 1853020188851841 = (2 ^ (x % 1235346792567894)) % 1853020188851841 ∧ x = 1235346792567894 * (x / 1235346792567894) + x % 1235346792567894 :=
  ⟨hpin, t_form_1235346792567894 x⟩
theorem gap_ratio30 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 30 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 29 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 29 <= y)
  have h2 : (3 : Nat) ^ 29 = 68630377364883 := by decide
  have h10 : 68630377364883 <= 3 ^ y := by omega
  rw [h]; omega
-- Prefix-10 exclusion, case 111111111 with a10>=8 (run 707): P_10=59049, D_10=2^(9+a)>=131072, S_10=58025. (D_10-59049)*n <= 58025 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>58025. -/
theorem prefix10_excl_111111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 59049) * n <= 58025) := by
  have hD : (131072 : Nat) <= 2 ^ (9 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 9 + a)
  have hd : 72023 <= 2 ^ (9 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (9 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 58025 < (2 ^ (9 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (9 + a)) 58025 R n hRn hbound
-- Prefix-10 exclusion, case 111111112 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=58537. (D_10-59049)*n <= 58537 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>58537. -/
theorem prefix10_excl_111111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 58537) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 58537 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 58537 R n hRn hbound
-- Prefix-10 exclusion, case 111111113 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=59561. (D_10-59049)*n <= 59561 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>59561. -/
theorem prefix10_excl_111111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 59561) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 59561 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 59561 R n hRn hbound
-- Prefix-10 exclusion, case 111111114 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=61609. (D_10-59049)*n <= 61609 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>61609. -/
theorem prefix10_excl_111111114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 61609) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 61609 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 61609 R n hRn hbound
-- Prefix-10 exclusion, case 111111115 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=65705. (D_10-59049)*n <= 65705 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>65705. -/
theorem prefix10_excl_111111115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 65705) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 65705 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 65705 R n hRn hbound
-- Prefix-10 exclusion, case 111111116 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=73897. (D_10-59049)*n <= 73897 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>73897. -/
theorem prefix10_excl_111111116 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 73897) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 73897 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 73897 R n hRn hbound
-- Prefix-10 exclusion, case 111111121 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=59305. (D_10-59049)*n <= 59305 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>59305. -/
theorem prefix10_excl_111111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 59305) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 59305 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 59305 R n hRn hbound
-- Prefix-10 exclusion, case 111111122 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=60329. (D_10-59049)*n <= 60329 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>60329. -/
theorem prefix10_excl_111111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 60329) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 60329 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 60329 R n hRn hbound
-- Prefix-10 exclusion, case 111111123 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=62377. (D_10-59049)*n <= 62377 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>62377. -/
theorem prefix10_excl_111111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 62377) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 62377 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 62377 R n hRn hbound
-- Prefix-10 exclusion, case 111111124 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=66473. (D_10-59049)*n <= 66473 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>66473. -/
theorem prefix10_excl_111111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 66473) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 66473 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 66473 R n hRn hbound
-- Prefix-10 exclusion, case 111111125 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=74665. (D_10-59049)*n <= 74665 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>74665. -/
theorem prefix10_excl_111111125 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 74665) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 74665 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 74665 R n hRn hbound
-- Prefix-10 exclusion, case 111111131 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=61865. (D_10-59049)*n <= 61865 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>61865. -/
theorem prefix10_excl_111111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 61865) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 61865 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 61865 R n hRn hbound
-- Prefix-10 exclusion, case 111111132 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=63913. (D_10-59049)*n <= 63913 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>63913. -/
theorem prefix10_excl_111111132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 63913) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 63913 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 63913 R n hRn hbound
-- Prefix-10 exclusion, case 111111133 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=68009. (D_10-59049)*n <= 68009 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>68009. -/
theorem prefix10_excl_111111133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 68009) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 68009 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 68009 R n hRn hbound
-- Prefix-10 exclusion, case 111111134 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=76201. (D_10-59049)*n <= 76201 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>76201. -/
theorem prefix10_excl_111111134 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 76201) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 76201 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 76201 R n hRn hbound
-- Prefix-10 exclusion, case 111111141 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=66985. (D_10-59049)*n <= 66985 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>66985. -/
theorem prefix10_excl_111111141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 66985) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 66985 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 66985 R n hRn hbound
-- Prefix-10 exclusion, case 111111142 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=71081. (D_10-59049)*n <= 71081 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>71081. -/
theorem prefix10_excl_111111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 71081) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 71081 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 71081 R n hRn hbound
-- Prefix-10 exclusion, case 111111143 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=79273. (D_10-59049)*n <= 79273 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79273. -/
theorem prefix10_excl_111111143 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 79273) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79273 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 79273 R n hRn hbound
-- Prefix-10 exclusion, case 111111151 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=77225. (D_10-59049)*n <= 77225 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>77225. -/
theorem prefix10_excl_111111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 77225) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 77225 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 77225 R n hRn hbound
-- Prefix-10 exclusion, case 111111152 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=85417. (D_10-59049)*n <= 85417 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>85417. -/
theorem prefix10_excl_111111152 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 85417) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 85417 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 85417 R n hRn hbound
-- Prefix-10 exclusion, case 111111211 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=60457. (D_10-59049)*n <= 60457 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>60457. -/
theorem prefix10_excl_111111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 60457) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 60457 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 60457 R n hRn hbound
-- Prefix-10 exclusion, case 111111212 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=61481. (D_10-59049)*n <= 61481 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>61481. -/
theorem prefix10_excl_111111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 61481) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 61481 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 61481 R n hRn hbound
-- Prefix-10 exclusion, case 111111213 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=63529. (D_10-59049)*n <= 63529 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>63529. -/
theorem prefix10_excl_111111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 63529) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 63529 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 63529 R n hRn hbound
-- Prefix-10 exclusion, case 111111214 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=67625. (D_10-59049)*n <= 67625 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>67625. -/
theorem prefix10_excl_111111214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 67625) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 67625 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 67625 R n hRn hbound
-- Prefix-10 exclusion, case 111111215 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=75817. (D_10-59049)*n <= 75817 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75817. -/
theorem prefix10_excl_111111215 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 75817) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75817 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 75817 R n hRn hbound
-- Prefix-10 exclusion, case 111111221 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=63017. (D_10-59049)*n <= 63017 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>63017. -/
theorem prefix10_excl_111111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 63017) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 63017 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 63017 R n hRn hbound
-- Prefix-10 exclusion, case 111111222 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=65065. (D_10-59049)*n <= 65065 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>65065. -/
theorem prefix10_excl_111111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 65065) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 65065 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 65065 R n hRn hbound
-- Prefix-10 exclusion, case 111111223 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=69161. (D_10-59049)*n <= 69161 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>69161. -/
theorem prefix10_excl_111111223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 69161) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 69161 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 69161 R n hRn hbound
-- Prefix-10 exclusion, case 111111224 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=77353. (D_10-59049)*n <= 77353 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>77353. -/
theorem prefix10_excl_111111224 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 77353) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 77353 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 77353 R n hRn hbound
-- Prefix-10 exclusion, case 111111231 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=68137. (D_10-59049)*n <= 68137 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>68137. -/
theorem prefix10_excl_111111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 68137) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 68137 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 68137 R n hRn hbound
-- Prefix-10 exclusion, case 111111232 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=72233. (D_10-59049)*n <= 72233 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>72233. -/
theorem prefix10_excl_111111232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 72233) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 72233 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 72233 R n hRn hbound
-- Prefix-10 exclusion, case 111111233 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=80425. (D_10-59049)*n <= 80425 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80425. -/
theorem prefix10_excl_111111233 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 80425) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80425 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 80425 R n hRn hbound
-- Prefix-10 exclusion, case 111111241 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=78377. (D_10-59049)*n <= 78377 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>78377. -/
theorem prefix10_excl_111111241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 78377) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 78377 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 78377 R n hRn hbound
-- Prefix-10 exclusion, case 111111242 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=86569. (D_10-59049)*n <= 86569 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>86569. -/
theorem prefix10_excl_111111242 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 86569) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 86569 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 86569 R n hRn hbound
-- Prefix-10 exclusion, case 111111311 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=65321. (D_10-59049)*n <= 65321 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>65321. -/
theorem prefix10_excl_111111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 65321) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 65321 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 65321 R n hRn hbound
-- Prefix-10 exclusion, case 111111312 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=67369. (D_10-59049)*n <= 67369 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>67369. -/
theorem prefix10_excl_111111312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 67369) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 67369 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 67369 R n hRn hbound
-- Prefix-10 exclusion, case 111111313 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=71465. (D_10-59049)*n <= 71465 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>71465. -/
theorem prefix10_excl_111111313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 71465) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 71465 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 71465 R n hRn hbound
-- Prefix-10 exclusion, case 111111314 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=79657. (D_10-59049)*n <= 79657 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79657. -/
theorem prefix10_excl_111111314 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 79657) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79657 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 79657 R n hRn hbound
-- Prefix-10 exclusion, case 111111321 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=70441. (D_10-59049)*n <= 70441 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>70441. -/
theorem prefix10_excl_111111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 70441) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 70441 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 70441 R n hRn hbound
-- Prefix-10 exclusion, case 111111322 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=74537. (D_10-59049)*n <= 74537 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>74537. -/
theorem prefix10_excl_111111322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 74537) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 74537 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 74537 R n hRn hbound
-- Prefix-10 exclusion, case 111111323 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=82729. (D_10-59049)*n <= 82729 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82729. -/
theorem prefix10_excl_111111323 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 82729) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82729 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 82729 R n hRn hbound
-- Prefix-10 exclusion, case 111111331 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=80681. (D_10-59049)*n <= 80681 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80681. -/
theorem prefix10_excl_111111331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 80681) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80681 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 80681 R n hRn hbound
-- Prefix-10 exclusion, case 111111332 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=88873. (D_10-59049)*n <= 88873 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88873. -/
theorem prefix10_excl_111111332 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 88873) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88873 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 88873 R n hRn hbound
-- Prefix-10 exclusion, case 111111411 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=75049. (D_10-59049)*n <= 75049 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75049. -/
theorem prefix10_excl_111111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 75049) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75049 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 75049 R n hRn hbound
-- Prefix-10 exclusion, case 111111412 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=79145. (D_10-59049)*n <= 79145 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79145. -/
theorem prefix10_excl_111111412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 79145) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79145 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 79145 R n hRn hbound
-- Prefix-10 exclusion, case 111111413 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=87337. (D_10-59049)*n <= 87337 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87337. -/
theorem prefix10_excl_111111413 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 87337) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87337 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 87337 R n hRn hbound
-- Prefix-10 exclusion, case 111111421 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=85289. (D_10-59049)*n <= 85289 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>85289. -/
theorem prefix10_excl_111111421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 85289) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 85289 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 85289 R n hRn hbound
-- Prefix-10 exclusion, case 111111422 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=93481. (D_10-59049)*n <= 93481 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93481. -/
theorem prefix10_excl_111111422 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 93481) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93481 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 93481 R n hRn hbound
-- Prefix-10 exclusion, case 111111511 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=94505. (D_10-59049)*n <= 94505 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94505. -/
theorem prefix10_excl_111111511 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 94505) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94505 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 94505 R n hRn hbound
-- Prefix-10 exclusion, case 111111512 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=102697. (D_10-59049)*n <= 102697 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102697. -/
theorem prefix10_excl_111111512 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 102697) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102697 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 102697 R n hRn hbound
-- Prefix-10 exclusion, case 111112111 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=62185. (D_10-59049)*n <= 62185 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>62185. -/
theorem prefix10_excl_111112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 62185) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 62185 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 62185 R n hRn hbound
-- Prefix-10 exclusion, case 111112112 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=63209. (D_10-59049)*n <= 63209 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>63209. -/
theorem prefix10_excl_111112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 63209) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 63209 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 63209 R n hRn hbound
-- Prefix-10 exclusion, case 111112113 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=65257. (D_10-59049)*n <= 65257 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>65257. -/
theorem prefix10_excl_111112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 65257) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 65257 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 65257 R n hRn hbound
-- Prefix-10 exclusion, case 111112114 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=69353. (D_10-59049)*n <= 69353 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>69353. -/
theorem prefix10_excl_111112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 69353) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 69353 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 69353 R n hRn hbound
-- Prefix-10 exclusion, case 111112115 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=77545. (D_10-59049)*n <= 77545 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>77545. -/
theorem prefix10_excl_111112115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 77545) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 77545 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 77545 R n hRn hbound
-- Prefix-10 exclusion, case 111112121 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=64745. (D_10-59049)*n <= 64745 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>64745. -/
theorem prefix10_excl_111112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 64745) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 64745 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 64745 R n hRn hbound
-- Prefix-10 exclusion, case 111112122 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=66793. (D_10-59049)*n <= 66793 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>66793. -/
theorem prefix10_excl_111112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 66793) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 66793 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 66793 R n hRn hbound
-- Prefix-10 exclusion, case 111112123 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=70889. (D_10-59049)*n <= 70889 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>70889. -/
theorem prefix10_excl_111112123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 70889) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 70889 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 70889 R n hRn hbound
-- Prefix-10 exclusion, case 111112124 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=79081. (D_10-59049)*n <= 79081 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79081. -/
theorem prefix10_excl_111112124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 79081) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79081 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 79081 R n hRn hbound
-- Prefix-10 exclusion, case 111112131 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=69865. (D_10-59049)*n <= 69865 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>69865. -/
theorem prefix10_excl_111112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 69865) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 69865 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 69865 R n hRn hbound
-- Prefix-10 exclusion, case 111112132 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=73961. (D_10-59049)*n <= 73961 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>73961. -/
theorem prefix10_excl_111112132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 73961) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 73961 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 73961 R n hRn hbound
-- Prefix-10 exclusion, case 111112133 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=82153. (D_10-59049)*n <= 82153 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82153. -/
theorem prefix10_excl_111112133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 82153) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82153 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 82153 R n hRn hbound
-- Prefix-10 exclusion, case 111112141 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=80105. (D_10-59049)*n <= 80105 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80105. -/
theorem prefix10_excl_111112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 80105) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80105 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 80105 R n hRn hbound
-- Prefix-10 exclusion, case 111112142 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=88297. (D_10-59049)*n <= 88297 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88297. -/
theorem prefix10_excl_111112142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 88297) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88297 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 88297 R n hRn hbound
-- Prefix-10 exclusion, case 111112211 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=67049. (D_10-59049)*n <= 67049 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>67049. -/
theorem prefix10_excl_111112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 67049) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 67049 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 67049 R n hRn hbound
-- Prefix-10 exclusion, case 111112212 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=69097. (D_10-59049)*n <= 69097 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>69097. -/
theorem prefix10_excl_111112212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 69097) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 69097 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 69097 R n hRn hbound
-- Prefix-10 exclusion, case 111112213 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=73193. (D_10-59049)*n <= 73193 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>73193. -/
theorem prefix10_excl_111112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 73193) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 73193 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 73193 R n hRn hbound
-- Prefix-10 exclusion, case 111112214 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=81385. (D_10-59049)*n <= 81385 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>81385. -/
theorem prefix10_excl_111112214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 81385) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 81385 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 81385 R n hRn hbound
-- Prefix-10 exclusion, case 111112221 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=72169. (D_10-59049)*n <= 72169 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>72169. -/
theorem prefix10_excl_111112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 72169) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 72169 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 72169 R n hRn hbound
-- Prefix-10 exclusion, case 111112222 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=76265. (D_10-59049)*n <= 76265 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>76265. -/
theorem prefix10_excl_111112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 76265) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 76265 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 76265 R n hRn hbound
-- Prefix-10 exclusion, case 111112223 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=84457. (D_10-59049)*n <= 84457 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84457. -/
theorem prefix10_excl_111112223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 84457) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84457 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 84457 R n hRn hbound
-- Prefix-10 exclusion, case 111112231 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=82409. (D_10-59049)*n <= 82409 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82409. -/
theorem prefix10_excl_111112231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 82409) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82409 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 82409 R n hRn hbound
-- Prefix-10 exclusion, case 111112232 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=90601. (D_10-59049)*n <= 90601 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90601. -/
theorem prefix10_excl_111112232 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 90601) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90601 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 90601 R n hRn hbound
-- Prefix-10 exclusion, case 111112311 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=76777. (D_10-59049)*n <= 76777 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>76777. -/
theorem prefix10_excl_111112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 76777) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 76777 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 76777 R n hRn hbound
-- Prefix-10 exclusion, case 111112312 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=80873. (D_10-59049)*n <= 80873 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80873. -/
theorem prefix10_excl_111112312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 80873) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80873 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 80873 R n hRn hbound
-- Prefix-10 exclusion, case 111112313 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=89065. (D_10-59049)*n <= 89065 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>89065. -/
theorem prefix10_excl_111112313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 89065) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 89065 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 89065 R n hRn hbound
-- Prefix-10 exclusion, case 111112321 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=87017. (D_10-59049)*n <= 87017 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87017. -/
theorem prefix10_excl_111112321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 87017) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87017 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 87017 R n hRn hbound
-- Prefix-10 exclusion, case 111112322 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=95209. (D_10-59049)*n <= 95209 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95209. -/
theorem prefix10_excl_111112322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 95209) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95209 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 95209 R n hRn hbound
-- Prefix-10 exclusion, case 111112411 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=96233. (D_10-59049)*n <= 96233 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96233. -/
theorem prefix10_excl_111112411 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 96233) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96233 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 96233 R n hRn hbound
-- Prefix-10 exclusion, case 111112412 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=104425. (D_10-59049)*n <= 104425 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>104425. -/
theorem prefix10_excl_111112412 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 104425) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 104425 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 104425 R n hRn hbound
-- Prefix-10 exclusion, case 111113111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=70505. (D_10-59049)*n <= 70505 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>70505. -/
theorem prefix10_excl_111113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 70505) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 70505 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 70505 R n hRn hbound
-- Prefix-10 exclusion, case 111113112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=72553. (D_10-59049)*n <= 72553 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>72553. -/
theorem prefix10_excl_111113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 72553) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 72553 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 72553 R n hRn hbound
-- Prefix-10 exclusion, case 111113113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=76649. (D_10-59049)*n <= 76649 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>76649. -/
theorem prefix10_excl_111113113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 76649) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 76649 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 76649 R n hRn hbound
-- Prefix-10 exclusion, case 111113114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=84841. (D_10-59049)*n <= 84841 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84841. -/
theorem prefix10_excl_111113114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 84841) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84841 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 84841 R n hRn hbound
-- Prefix-10 exclusion, case 111113121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=75625. (D_10-59049)*n <= 75625 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75625. -/
theorem prefix10_excl_111113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 75625) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75625 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 75625 R n hRn hbound
-- Prefix-10 exclusion, case 111113122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=79721. (D_10-59049)*n <= 79721 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79721. -/
theorem prefix10_excl_111113122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 79721) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79721 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 79721 R n hRn hbound
-- Prefix-10 exclusion, case 111113123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=87913. (D_10-59049)*n <= 87913 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87913. -/
theorem prefix10_excl_111113123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 87913) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87913 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 87913 R n hRn hbound
-- Prefix-10 exclusion, case 111113131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=85865. (D_10-59049)*n <= 85865 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>85865. -/
theorem prefix10_excl_111113131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 85865) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 85865 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 85865 R n hRn hbound
-- Prefix-10 exclusion, case 111113132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=94057. (D_10-59049)*n <= 94057 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94057. -/
theorem prefix10_excl_111113132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 94057) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94057 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 94057 R n hRn hbound
-- Prefix-10 exclusion, case 111113211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=80233. (D_10-59049)*n <= 80233 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80233. -/
theorem prefix10_excl_111113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 80233) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80233 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 80233 R n hRn hbound
-- Prefix-10 exclusion, case 111113212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=84329. (D_10-59049)*n <= 84329 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84329. -/
theorem prefix10_excl_111113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 84329) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84329 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 84329 R n hRn hbound
-- Prefix-10 exclusion, case 111113213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=92521. (D_10-59049)*n <= 92521 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>92521. -/
theorem prefix10_excl_111113213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 92521) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 92521 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 92521 R n hRn hbound
-- Prefix-10 exclusion, case 111113221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=90473. (D_10-59049)*n <= 90473 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90473. -/
theorem prefix10_excl_111113221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 90473) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90473 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 90473 R n hRn hbound
-- Prefix-10 exclusion, case 111113222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=98665. (D_10-59049)*n <= 98665 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>98665. -/
theorem prefix10_excl_111113222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 98665) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 98665 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 98665 R n hRn hbound
-- Prefix-10 exclusion, case 111113311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=99689. (D_10-59049)*n <= 99689 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99689. -/
theorem prefix10_excl_111113311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 99689) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99689 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 99689 R n hRn hbound
-- Prefix-10 exclusion, case 111113312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=107881. (D_10-59049)*n <= 107881 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>107881. -/
theorem prefix10_excl_111113312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 107881) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 107881 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 107881 R n hRn hbound
-- Prefix-10 exclusion, case 111114111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=87145. (D_10-59049)*n <= 87145 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87145. -/
theorem prefix10_excl_111114111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 87145) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87145 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 87145 R n hRn hbound
-- Prefix-10 exclusion, case 111114112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=91241. (D_10-59049)*n <= 91241 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91241. -/
theorem prefix10_excl_111114112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 91241) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91241 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 91241 R n hRn hbound
-- Prefix-10 exclusion, case 111114113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=99433. (D_10-59049)*n <= 99433 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99433. -/
theorem prefix10_excl_111114113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 99433) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99433 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 99433 R n hRn hbound
-- Prefix-10 exclusion, case 111114121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=97385. (D_10-59049)*n <= 97385 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97385. -/
theorem prefix10_excl_111114121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 97385) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97385 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 97385 R n hRn hbound
-- Prefix-10 exclusion, case 111114122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=105577. (D_10-59049)*n <= 105577 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105577. -/
theorem prefix10_excl_111114122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 105577) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105577 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 105577 R n hRn hbound
-- Prefix-10 exclusion, case 111114211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=106601. (D_10-59049)*n <= 106601 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106601. -/
theorem prefix10_excl_111114211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 106601) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106601 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 106601 R n hRn hbound
-- Prefix-10 exclusion, case 111114212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=114793. (D_10-59049)*n <= 114793 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>114793. -/
theorem prefix10_excl_111114212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 114793) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 114793 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 114793 R n hRn hbound
-- Prefix-10 exclusion, case 111121111 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=64777. (D_10-59049)*n <= 64777 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>64777. -/
theorem prefix10_excl_111121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 64777) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 64777 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 64777 R n hRn hbound
-- Prefix-10 exclusion, case 111121112 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=65801. (D_10-59049)*n <= 65801 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>65801. -/
theorem prefix10_excl_111121112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 65801) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 65801 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 65801 R n hRn hbound
-- Prefix-10 exclusion, case 111121113 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=67849. (D_10-59049)*n <= 67849 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>67849. -/
theorem prefix10_excl_111121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 67849) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 67849 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 67849 R n hRn hbound
-- Prefix-10 exclusion, case 111121114 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=71945. (D_10-59049)*n <= 71945 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>71945. -/
theorem prefix10_excl_111121114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 71945) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 71945 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 71945 R n hRn hbound
-- Prefix-10 exclusion, case 111121115 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=80137. (D_10-59049)*n <= 80137 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80137. -/
theorem prefix10_excl_111121115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 80137) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80137 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 80137 R n hRn hbound
-- Prefix-10 exclusion, case 111121121 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=67337. (D_10-59049)*n <= 67337 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>67337. -/
theorem prefix10_excl_111121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 67337) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 67337 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 67337 R n hRn hbound
-- Prefix-10 exclusion, case 111121122 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=69385. (D_10-59049)*n <= 69385 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>69385. -/
theorem prefix10_excl_111121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 69385) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 69385 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 69385 R n hRn hbound
-- Prefix-10 exclusion, case 111121123 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=73481. (D_10-59049)*n <= 73481 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>73481. -/
theorem prefix10_excl_111121123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 73481) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 73481 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 73481 R n hRn hbound
-- Prefix-10 exclusion, case 111121124 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=81673. (D_10-59049)*n <= 81673 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>81673. -/
theorem prefix10_excl_111121124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 81673) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 81673 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 81673 R n hRn hbound
-- Prefix-10 exclusion, case 111121131 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=72457. (D_10-59049)*n <= 72457 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>72457. -/
theorem prefix10_excl_111121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 72457) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 72457 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 72457 R n hRn hbound
-- Prefix-10 exclusion, case 111121132 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=76553. (D_10-59049)*n <= 76553 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>76553. -/
theorem prefix10_excl_111121132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 76553) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 76553 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 76553 R n hRn hbound
-- Prefix-10 exclusion, case 111121133 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=84745. (D_10-59049)*n <= 84745 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84745. -/
theorem prefix10_excl_111121133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 84745) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84745 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 84745 R n hRn hbound
-- Prefix-10 exclusion, case 111121141 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=82697. (D_10-59049)*n <= 82697 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82697. -/
theorem prefix10_excl_111121141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 82697) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82697 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 82697 R n hRn hbound
-- Prefix-10 exclusion, case 111121142 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=90889. (D_10-59049)*n <= 90889 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90889. -/
theorem prefix10_excl_111121142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 90889) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90889 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 90889 R n hRn hbound
-- Prefix-10 exclusion, case 111121211 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=69641. (D_10-59049)*n <= 69641 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>69641. -/
theorem prefix10_excl_111121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 69641) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 69641 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 69641 R n hRn hbound
-- Prefix-10 exclusion, case 111121212 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=71689. (D_10-59049)*n <= 71689 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>71689. -/
theorem prefix10_excl_111121212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 71689) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 71689 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 71689 R n hRn hbound
-- Prefix-10 exclusion, case 111121213 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=75785. (D_10-59049)*n <= 75785 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75785. -/
theorem prefix10_excl_111121213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 75785) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75785 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 75785 R n hRn hbound
-- Prefix-10 exclusion, case 111121214 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=83977. (D_10-59049)*n <= 83977 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>83977. -/
theorem prefix10_excl_111121214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 83977) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 83977 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 83977 R n hRn hbound
-- Prefix-10 exclusion, case 111121221 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=74761. (D_10-59049)*n <= 74761 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>74761. -/
theorem prefix10_excl_111121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 74761) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 74761 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 74761 R n hRn hbound
-- Prefix-10 exclusion, case 111121222 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=78857. (D_10-59049)*n <= 78857 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>78857. -/
theorem prefix10_excl_111121222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 78857) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 78857 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 78857 R n hRn hbound
-- Prefix-10 exclusion, case 111121223 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=87049. (D_10-59049)*n <= 87049 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87049. -/
theorem prefix10_excl_111121223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 87049) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87049 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 87049 R n hRn hbound
-- Prefix-10 exclusion, case 111121231 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=85001. (D_10-59049)*n <= 85001 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>85001. -/
theorem prefix10_excl_111121231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 85001) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 85001 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 85001 R n hRn hbound
-- Prefix-10 exclusion, case 111121232 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=93193. (D_10-59049)*n <= 93193 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93193. -/
theorem prefix10_excl_111121232 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 93193) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93193 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 93193 R n hRn hbound
-- Prefix-10 exclusion, case 111121311 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=79369. (D_10-59049)*n <= 79369 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79369. -/
theorem prefix10_excl_111121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 79369) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79369 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 79369 R n hRn hbound
-- Prefix-10 exclusion, case 111121312 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=83465. (D_10-59049)*n <= 83465 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>83465. -/
theorem prefix10_excl_111121312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 83465) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 83465 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 83465 R n hRn hbound
-- Prefix-10 exclusion, case 111121313 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=91657. (D_10-59049)*n <= 91657 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91657. -/
theorem prefix10_excl_111121313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 91657) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91657 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 91657 R n hRn hbound
-- Prefix-10 exclusion, case 111121321 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=89609. (D_10-59049)*n <= 89609 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>89609. -/
theorem prefix10_excl_111121321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 89609) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 89609 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 89609 R n hRn hbound
-- Prefix-10 exclusion, case 111121322 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=97801. (D_10-59049)*n <= 97801 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97801. -/
theorem prefix10_excl_111121322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 97801) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97801 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 97801 R n hRn hbound
-- Prefix-10 exclusion, case 111121411 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=98825. (D_10-59049)*n <= 98825 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>98825. -/
theorem prefix10_excl_111121411 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 98825) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 98825 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 98825 R n hRn hbound
-- Prefix-10 exclusion, case 111121412 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=107017. (D_10-59049)*n <= 107017 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>107017. -/
theorem prefix10_excl_111121412 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 107017) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 107017 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 107017 R n hRn hbound
-- Prefix-10 exclusion, case 111122111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=73097. (D_10-59049)*n <= 73097 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>73097. -/
theorem prefix10_excl_111122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 73097) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 73097 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 73097 R n hRn hbound
-- Prefix-10 exclusion, case 111122112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=75145. (D_10-59049)*n <= 75145 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75145. -/
theorem prefix10_excl_111122112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 75145) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75145 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 75145 R n hRn hbound
-- Prefix-10 exclusion, case 111122113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=79241. (D_10-59049)*n <= 79241 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79241. -/
theorem prefix10_excl_111122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 79241) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79241 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 79241 R n hRn hbound
-- Prefix-10 exclusion, case 111122114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=87433. (D_10-59049)*n <= 87433 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87433. -/
theorem prefix10_excl_111122114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 87433) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87433 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 87433 R n hRn hbound
-- Prefix-10 exclusion, case 111122121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=78217. (D_10-59049)*n <= 78217 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>78217. -/
theorem prefix10_excl_111122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 78217) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 78217 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 78217 R n hRn hbound
-- Prefix-10 exclusion, case 111122122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=82313. (D_10-59049)*n <= 82313 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82313. -/
theorem prefix10_excl_111122122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 82313) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82313 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 82313 R n hRn hbound
-- Prefix-10 exclusion, case 111122123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=90505. (D_10-59049)*n <= 90505 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90505. -/
theorem prefix10_excl_111122123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 90505) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90505 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 90505 R n hRn hbound
-- Prefix-10 exclusion, case 111122131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=88457. (D_10-59049)*n <= 88457 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88457. -/
theorem prefix10_excl_111122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 88457) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88457 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 88457 R n hRn hbound
-- Prefix-10 exclusion, case 111122132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=96649. (D_10-59049)*n <= 96649 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96649. -/
theorem prefix10_excl_111122132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 96649) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96649 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 96649 R n hRn hbound
-- Prefix-10 exclusion, case 111122211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=82825. (D_10-59049)*n <= 82825 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82825. -/
theorem prefix10_excl_111122211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 82825) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82825 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 82825 R n hRn hbound
-- Prefix-10 exclusion, case 111122212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=86921. (D_10-59049)*n <= 86921 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>86921. -/
theorem prefix10_excl_111122212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 86921) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 86921 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 86921 R n hRn hbound
-- Prefix-10 exclusion, case 111122213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=95113. (D_10-59049)*n <= 95113 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95113. -/
theorem prefix10_excl_111122213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 95113) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95113 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 95113 R n hRn hbound
-- Prefix-10 exclusion, case 111122221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=93065. (D_10-59049)*n <= 93065 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93065. -/
theorem prefix10_excl_111122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 93065) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93065 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 93065 R n hRn hbound
-- Prefix-10 exclusion, case 111122222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=101257. (D_10-59049)*n <= 101257 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101257. -/
theorem prefix10_excl_111122222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 101257) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101257 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 101257 R n hRn hbound
-- Prefix-10 exclusion, case 111122311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=102281. (D_10-59049)*n <= 102281 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102281. -/
theorem prefix10_excl_111122311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 102281) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102281 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 102281 R n hRn hbound
-- Prefix-10 exclusion, case 111122312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=110473. (D_10-59049)*n <= 110473 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110473. -/
theorem prefix10_excl_111122312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 110473) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110473 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 110473 R n hRn hbound
-- Prefix-10 exclusion, case 111123111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=89737. (D_10-59049)*n <= 89737 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>89737. -/
theorem prefix10_excl_111123111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 89737) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 89737 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 89737 R n hRn hbound
-- Prefix-10 exclusion, case 111123112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=93833. (D_10-59049)*n <= 93833 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93833. -/
theorem prefix10_excl_111123112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 93833) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93833 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 93833 R n hRn hbound
-- Prefix-10 exclusion, case 111123113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=102025. (D_10-59049)*n <= 102025 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102025. -/
theorem prefix10_excl_111123113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 102025) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102025 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 102025 R n hRn hbound
-- Prefix-10 exclusion, case 111123121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=99977. (D_10-59049)*n <= 99977 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99977. -/
theorem prefix10_excl_111123121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 99977) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99977 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 99977 R n hRn hbound
-- Prefix-10 exclusion, case 111123122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=108169. (D_10-59049)*n <= 108169 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>108169. -/
theorem prefix10_excl_111123122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 108169) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 108169 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 108169 R n hRn hbound
-- Prefix-10 exclusion, case 111123211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=109193. (D_10-59049)*n <= 109193 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>109193. -/
theorem prefix10_excl_111123211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 109193) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 109193 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 109193 R n hRn hbound
-- Prefix-10 exclusion, case 111123212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=117385. (D_10-59049)*n <= 117385 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>117385. -/
theorem prefix10_excl_111123212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 117385) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 117385 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 117385 R n hRn hbound
-- Prefix-10 exclusion, case 111131111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=78281. (D_10-59049)*n <= 78281 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>78281. -/
theorem prefix10_excl_111131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 78281) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 78281 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 78281 R n hRn hbound
-- Prefix-10 exclusion, case 111131112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=80329. (D_10-59049)*n <= 80329 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80329. -/
theorem prefix10_excl_111131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 80329) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80329 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 80329 R n hRn hbound
-- Prefix-10 exclusion, case 111131113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=84425. (D_10-59049)*n <= 84425 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84425. -/
theorem prefix10_excl_111131113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 84425) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84425 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 84425 R n hRn hbound
-- Prefix-10 exclusion, case 111131114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=92617. (D_10-59049)*n <= 92617 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>92617. -/
theorem prefix10_excl_111131114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 92617) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 92617 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 92617 R n hRn hbound
-- Prefix-10 exclusion, case 111131121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=83401. (D_10-59049)*n <= 83401 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>83401. -/
theorem prefix10_excl_111131121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 83401) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 83401 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 83401 R n hRn hbound
-- Prefix-10 exclusion, case 111131122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=87497. (D_10-59049)*n <= 87497 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87497. -/
theorem prefix10_excl_111131122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 87497) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87497 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 87497 R n hRn hbound
-- Prefix-10 exclusion, case 111131123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=95689. (D_10-59049)*n <= 95689 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95689. -/
theorem prefix10_excl_111131123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 95689) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95689 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 95689 R n hRn hbound
-- Prefix-10 exclusion, case 111131131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=93641. (D_10-59049)*n <= 93641 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93641. -/
theorem prefix10_excl_111131131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 93641) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93641 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 93641 R n hRn hbound
-- Prefix-10 exclusion, case 111131132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=101833. (D_10-59049)*n <= 101833 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101833. -/
theorem prefix10_excl_111131132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 101833) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101833 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 101833 R n hRn hbound
-- Prefix-10 exclusion, case 111131211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=88009. (D_10-59049)*n <= 88009 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88009. -/
theorem prefix10_excl_111131211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 88009) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88009 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 88009 R n hRn hbound
-- Prefix-10 exclusion, case 111131212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=92105. (D_10-59049)*n <= 92105 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>92105. -/
theorem prefix10_excl_111131212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 92105) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 92105 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 92105 R n hRn hbound
-- Prefix-10 exclusion, case 111131213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=100297. (D_10-59049)*n <= 100297 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>100297. -/
theorem prefix10_excl_111131213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 100297) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 100297 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 100297 R n hRn hbound
-- Prefix-10 exclusion, case 111131221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=98249. (D_10-59049)*n <= 98249 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>98249. -/
theorem prefix10_excl_111131221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 98249) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 98249 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 98249 R n hRn hbound
-- Prefix-10 exclusion, case 111131222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=106441. (D_10-59049)*n <= 106441 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106441. -/
theorem prefix10_excl_111131222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 106441) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106441 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 106441 R n hRn hbound
-- Prefix-10 exclusion, case 111131311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=107465. (D_10-59049)*n <= 107465 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>107465. -/
theorem prefix10_excl_111131311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 107465) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 107465 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 107465 R n hRn hbound
-- Prefix-10 exclusion, case 111131312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=115657. (D_10-59049)*n <= 115657 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>115657. -/
theorem prefix10_excl_111131312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 115657) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 115657 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 115657 R n hRn hbound
-- Prefix-10 exclusion, case 111132111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=94921. (D_10-59049)*n <= 94921 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94921. -/
theorem prefix10_excl_111132111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 94921) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94921 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 94921 R n hRn hbound
-- Prefix-10 exclusion, case 111132112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=99017. (D_10-59049)*n <= 99017 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99017. -/
theorem prefix10_excl_111132112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 99017) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99017 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 99017 R n hRn hbound
-- Prefix-10 exclusion, case 111132113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=107209. (D_10-59049)*n <= 107209 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>107209. -/
theorem prefix10_excl_111132113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 107209) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 107209 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 107209 R n hRn hbound
-- Prefix-10 exclusion, case 111132121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=105161. (D_10-59049)*n <= 105161 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105161. -/
theorem prefix10_excl_111132121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 105161) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105161 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 105161 R n hRn hbound
-- Prefix-10 exclusion, case 111132122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=113353. (D_10-59049)*n <= 113353 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>113353. -/
theorem prefix10_excl_111132122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 113353) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 113353 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 113353 R n hRn hbound
-- Prefix-10 exclusion, case 111132211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=114377. (D_10-59049)*n <= 114377 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>114377. -/
theorem prefix10_excl_111132211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 114377) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 114377 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 114377 R n hRn hbound
-- Prefix-10 exclusion, case 111132212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=122569. (D_10-59049)*n <= 122569 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>122569. -/
theorem prefix10_excl_111132212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 122569) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 122569 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 122569 R n hRn hbound
-- Prefix-10 exclusion, case 111211111 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=68665. (D_10-59049)*n <= 68665 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>68665. -/
theorem prefix10_excl_111211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 68665) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 68665 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 68665 R n hRn hbound
-- Prefix-10 exclusion, case 111211112 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=69689. (D_10-59049)*n <= 69689 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>69689. -/
theorem prefix10_excl_111211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 69689) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 69689 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 69689 R n hRn hbound
-- Prefix-10 exclusion, case 111211113 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=71737. (D_10-59049)*n <= 71737 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>71737. -/
theorem prefix10_excl_111211113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 71737) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 71737 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 71737 R n hRn hbound
-- Prefix-10 exclusion, case 111211114 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=75833. (D_10-59049)*n <= 75833 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75833. -/
theorem prefix10_excl_111211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 75833) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75833 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 75833 R n hRn hbound
-- Prefix-10 exclusion, case 111211115 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=84025. (D_10-59049)*n <= 84025 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84025. -/
theorem prefix10_excl_111211115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 84025) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84025 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 84025 R n hRn hbound
-- Prefix-10 exclusion, case 111211121 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=71225. (D_10-59049)*n <= 71225 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>71225. -/
theorem prefix10_excl_111211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 71225) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 71225 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 71225 R n hRn hbound
-- Prefix-10 exclusion, case 111211122 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=73273. (D_10-59049)*n <= 73273 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>73273. -/
theorem prefix10_excl_111211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 73273) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 73273 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 73273 R n hRn hbound
-- Prefix-10 exclusion, case 111211123 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=77369. (D_10-59049)*n <= 77369 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>77369. -/
theorem prefix10_excl_111211123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 77369) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 77369 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 77369 R n hRn hbound
-- Prefix-10 exclusion, case 111211124 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=85561. (D_10-59049)*n <= 85561 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>85561. -/
theorem prefix10_excl_111211124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 85561) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 85561 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 85561 R n hRn hbound
-- Prefix-10 exclusion, case 111211131 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=76345. (D_10-59049)*n <= 76345 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>76345. -/
theorem prefix10_excl_111211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 76345) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 76345 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 76345 R n hRn hbound
-- Prefix-10 exclusion, case 111211132 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=80441. (D_10-59049)*n <= 80441 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>80441. -/
theorem prefix10_excl_111211132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 80441) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 80441 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 80441 R n hRn hbound
-- Prefix-10 exclusion, case 111211133 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=88633. (D_10-59049)*n <= 88633 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88633. -/
theorem prefix10_excl_111211133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 88633) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88633 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 88633 R n hRn hbound
-- Prefix-10 exclusion, case 111211141 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=86585. (D_10-59049)*n <= 86585 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>86585. -/
theorem prefix10_excl_111211141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 86585) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 86585 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 86585 R n hRn hbound
-- Prefix-10 exclusion, case 111211142 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=94777. (D_10-59049)*n <= 94777 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94777. -/
theorem prefix10_excl_111211142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 94777) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94777 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 94777 R n hRn hbound
-- Prefix-10 exclusion, case 111211211 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=73529. (D_10-59049)*n <= 73529 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>73529. -/
theorem prefix10_excl_111211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 73529) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 73529 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 73529 R n hRn hbound
-- Prefix-10 exclusion, case 111211212 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=75577. (D_10-59049)*n <= 75577 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75577. -/
theorem prefix10_excl_111211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 75577) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75577 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 75577 R n hRn hbound
-- Prefix-10 exclusion, case 111211213 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=79673. (D_10-59049)*n <= 79673 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79673. -/
theorem prefix10_excl_111211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 79673) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79673 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 79673 R n hRn hbound
-- Prefix-10 exclusion, case 111211214 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=87865. (D_10-59049)*n <= 87865 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87865. -/
theorem prefix10_excl_111211214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 87865) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87865 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 87865 R n hRn hbound
-- Prefix-10 exclusion, case 111211221 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=78649. (D_10-59049)*n <= 78649 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>78649. -/
theorem prefix10_excl_111211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 78649) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 78649 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 78649 R n hRn hbound
-- Prefix-10 exclusion, case 111211222 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=82745. (D_10-59049)*n <= 82745 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82745. -/
theorem prefix10_excl_111211222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 82745) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82745 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 82745 R n hRn hbound
-- Prefix-10 exclusion, case 111211223 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=90937. (D_10-59049)*n <= 90937 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90937. -/
theorem prefix10_excl_111211223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 90937) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90937 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 90937 R n hRn hbound
-- Prefix-10 exclusion, case 111211231 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=88889. (D_10-59049)*n <= 88889 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88889. -/
theorem prefix10_excl_111211231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 88889) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88889 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 88889 R n hRn hbound
-- Prefix-10 exclusion, case 111211232 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=97081. (D_10-59049)*n <= 97081 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97081. -/
theorem prefix10_excl_111211232 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 97081) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97081 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 97081 R n hRn hbound
-- Prefix-10 exclusion, case 111211311 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=83257. (D_10-59049)*n <= 83257 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>83257. -/
theorem prefix10_excl_111211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 83257) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 83257 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 83257 R n hRn hbound
-- Prefix-10 exclusion, case 111211312 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=87353. (D_10-59049)*n <= 87353 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87353. -/
theorem prefix10_excl_111211312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 87353) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87353 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 87353 R n hRn hbound
-- Prefix-10 exclusion, case 111211313 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=95545. (D_10-59049)*n <= 95545 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95545. -/
theorem prefix10_excl_111211313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 95545) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95545 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 95545 R n hRn hbound
-- Prefix-10 exclusion, case 111211321 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=93497. (D_10-59049)*n <= 93497 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93497. -/
theorem prefix10_excl_111211321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 93497) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93497 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 93497 R n hRn hbound
-- Prefix-10 exclusion, case 111211322 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=101689. (D_10-59049)*n <= 101689 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101689. -/
theorem prefix10_excl_111211322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 101689) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101689 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 101689 R n hRn hbound
-- Prefix-10 exclusion, case 111211411 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=102713. (D_10-59049)*n <= 102713 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102713. -/
theorem prefix10_excl_111211411 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 102713) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102713 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 102713 R n hRn hbound
-- Prefix-10 exclusion, case 111211412 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=110905. (D_10-59049)*n <= 110905 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110905. -/
theorem prefix10_excl_111211412 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 110905) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110905 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 110905 R n hRn hbound
-- Prefix-10 exclusion, case 111212111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=76985. (D_10-59049)*n <= 76985 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>76985. -/
theorem prefix10_excl_111212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 76985) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 76985 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 76985 R n hRn hbound
-- Prefix-10 exclusion, case 111212112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=79033. (D_10-59049)*n <= 79033 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79033. -/
theorem prefix10_excl_111212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 79033) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79033 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 79033 R n hRn hbound
-- Prefix-10 exclusion, case 111212113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=83129. (D_10-59049)*n <= 83129 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>83129. -/
theorem prefix10_excl_111212113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 83129) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 83129 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 83129 R n hRn hbound
-- Prefix-10 exclusion, case 111212114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=91321. (D_10-59049)*n <= 91321 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91321. -/
theorem prefix10_excl_111212114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 91321) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91321 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 91321 R n hRn hbound
-- Prefix-10 exclusion, case 111212121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=82105. (D_10-59049)*n <= 82105 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82105. -/
theorem prefix10_excl_111212121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 82105) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82105 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 82105 R n hRn hbound
-- Prefix-10 exclusion, case 111212122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=86201. (D_10-59049)*n <= 86201 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>86201. -/
theorem prefix10_excl_111212122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 86201) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 86201 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 86201 R n hRn hbound
-- Prefix-10 exclusion, case 111212123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=94393. (D_10-59049)*n <= 94393 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94393. -/
theorem prefix10_excl_111212123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 94393) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94393 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 94393 R n hRn hbound
-- Prefix-10 exclusion, case 111212131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=92345. (D_10-59049)*n <= 92345 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>92345. -/
theorem prefix10_excl_111212131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 92345) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 92345 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 92345 R n hRn hbound
-- Prefix-10 exclusion, case 111212132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=100537. (D_10-59049)*n <= 100537 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>100537. -/
theorem prefix10_excl_111212132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 100537) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 100537 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 100537 R n hRn hbound
-- Prefix-10 exclusion, case 111212211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=86713. (D_10-59049)*n <= 86713 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>86713. -/
theorem prefix10_excl_111212211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 86713) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 86713 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 86713 R n hRn hbound
-- Prefix-10 exclusion, case 111212212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=90809. (D_10-59049)*n <= 90809 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90809. -/
theorem prefix10_excl_111212212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 90809) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90809 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 90809 R n hRn hbound
-- Prefix-10 exclusion, case 111212213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=99001. (D_10-59049)*n <= 99001 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99001. -/
theorem prefix10_excl_111212213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 99001) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99001 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 99001 R n hRn hbound
-- Prefix-10 exclusion, case 111212221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=96953. (D_10-59049)*n <= 96953 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96953. -/
theorem prefix10_excl_111212221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 96953) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96953 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 96953 R n hRn hbound
-- Prefix-10 exclusion, case 111212222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=105145. (D_10-59049)*n <= 105145 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105145. -/
theorem prefix10_excl_111212222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 105145) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105145 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 105145 R n hRn hbound
-- Prefix-10 exclusion, case 111212311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=106169. (D_10-59049)*n <= 106169 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106169. -/
theorem prefix10_excl_111212311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 106169) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106169 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 106169 R n hRn hbound
-- Prefix-10 exclusion, case 111212312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=114361. (D_10-59049)*n <= 114361 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>114361. -/
theorem prefix10_excl_111212312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 114361) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 114361 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 114361 R n hRn hbound
-- Prefix-10 exclusion, case 111213111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=93625. (D_10-59049)*n <= 93625 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93625. -/
theorem prefix10_excl_111213111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 93625) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93625 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 93625 R n hRn hbound
-- Prefix-10 exclusion, case 111213112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=97721. (D_10-59049)*n <= 97721 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97721. -/
theorem prefix10_excl_111213112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 97721) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97721 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 97721 R n hRn hbound
-- Prefix-10 exclusion, case 111213113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=105913. (D_10-59049)*n <= 105913 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105913. -/
theorem prefix10_excl_111213113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 105913) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105913 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 105913 R n hRn hbound
-- Prefix-10 exclusion, case 111213121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=103865. (D_10-59049)*n <= 103865 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>103865. -/
theorem prefix10_excl_111213121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 103865) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 103865 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 103865 R n hRn hbound
-- Prefix-10 exclusion, case 111213122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=112057. (D_10-59049)*n <= 112057 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>112057. -/
theorem prefix10_excl_111213122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 112057) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 112057 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 112057 R n hRn hbound
-- Prefix-10 exclusion, case 111213211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=113081. (D_10-59049)*n <= 113081 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>113081. -/
theorem prefix10_excl_111213211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 113081) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 113081 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 113081 R n hRn hbound
-- Prefix-10 exclusion, case 111213212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=121273. (D_10-59049)*n <= 121273 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>121273. -/
theorem prefix10_excl_111213212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 121273) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 121273 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 121273 R n hRn hbound
-- Prefix-10 exclusion, case 111221111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=82169. (D_10-59049)*n <= 82169 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82169. -/
theorem prefix10_excl_111221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 82169) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82169 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 82169 R n hRn hbound
-- Prefix-10 exclusion, case 111221112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=84217. (D_10-59049)*n <= 84217 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84217. -/
theorem prefix10_excl_111221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 84217) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84217 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 84217 R n hRn hbound
-- Prefix-10 exclusion, case 111221113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=88313. (D_10-59049)*n <= 88313 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88313. -/
theorem prefix10_excl_111221113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 88313) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88313 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 88313 R n hRn hbound
-- Prefix-10 exclusion, case 111221114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=96505. (D_10-59049)*n <= 96505 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96505. -/
theorem prefix10_excl_111221114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 96505) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96505 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 96505 R n hRn hbound
-- Prefix-10 exclusion, case 111221121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=87289. (D_10-59049)*n <= 87289 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87289. -/
theorem prefix10_excl_111221121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 87289) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87289 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 87289 R n hRn hbound
-- Prefix-10 exclusion, case 111221122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=91385. (D_10-59049)*n <= 91385 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91385. -/
theorem prefix10_excl_111221122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 91385) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91385 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 91385 R n hRn hbound
-- Prefix-10 exclusion, case 111221123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=99577. (D_10-59049)*n <= 99577 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99577. -/
theorem prefix10_excl_111221123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 99577) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99577 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 99577 R n hRn hbound
-- Prefix-10 exclusion, case 111221131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=97529. (D_10-59049)*n <= 97529 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97529. -/
theorem prefix10_excl_111221131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 97529) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97529 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 97529 R n hRn hbound
-- Prefix-10 exclusion, case 111221132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=105721. (D_10-59049)*n <= 105721 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105721. -/
theorem prefix10_excl_111221132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 105721) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105721 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 105721 R n hRn hbound
-- Prefix-10 exclusion, case 111221211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=91897. (D_10-59049)*n <= 91897 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91897. -/
theorem prefix10_excl_111221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 91897) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91897 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 91897 R n hRn hbound
-- Prefix-10 exclusion, case 111221212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=95993. (D_10-59049)*n <= 95993 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95993. -/
theorem prefix10_excl_111221212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 95993) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95993 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 95993 R n hRn hbound
-- Prefix-10 exclusion, case 111221213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=104185. (D_10-59049)*n <= 104185 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>104185. -/
theorem prefix10_excl_111221213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 104185) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 104185 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 104185 R n hRn hbound
-- Prefix-10 exclusion, case 111221221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=102137. (D_10-59049)*n <= 102137 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102137. -/
theorem prefix10_excl_111221221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 102137) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102137 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 102137 R n hRn hbound
-- Prefix-10 exclusion, case 111221222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=110329. (D_10-59049)*n <= 110329 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110329. -/
theorem prefix10_excl_111221222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 110329) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110329 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 110329 R n hRn hbound
-- Prefix-10 exclusion, case 111221311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=111353. (D_10-59049)*n <= 111353 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111353. -/
theorem prefix10_excl_111221311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 111353) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111353 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 111353 R n hRn hbound
-- Prefix-10 exclusion, case 111221312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=119545. (D_10-59049)*n <= 119545 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>119545. -/
theorem prefix10_excl_111221312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 119545) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 119545 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 119545 R n hRn hbound
-- Prefix-10 exclusion, case 111222111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=98809. (D_10-59049)*n <= 98809 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>98809. -/
theorem prefix10_excl_111222111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 98809) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 98809 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 98809 R n hRn hbound
-- Prefix-10 exclusion, case 111222112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=102905. (D_10-59049)*n <= 102905 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102905. -/
theorem prefix10_excl_111222112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 102905) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102905 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 102905 R n hRn hbound
-- Prefix-10 exclusion, case 111222113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=111097. (D_10-59049)*n <= 111097 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111097. -/
theorem prefix10_excl_111222113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 111097) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111097 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 111097 R n hRn hbound
-- Prefix-10 exclusion, case 111222121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=109049. (D_10-59049)*n <= 109049 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>109049. -/
theorem prefix10_excl_111222121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 109049) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 109049 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 109049 R n hRn hbound
-- Prefix-10 exclusion, case 111222122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=117241. (D_10-59049)*n <= 117241 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>117241. -/
theorem prefix10_excl_111222122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 117241) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 117241 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 117241 R n hRn hbound
-- Prefix-10 exclusion, case 111222211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=118265. (D_10-59049)*n <= 118265 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118265. -/
theorem prefix10_excl_111222211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 118265) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118265 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 118265 R n hRn hbound
-- Prefix-10 exclusion, case 111222212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=126457. (D_10-59049)*n <= 126457 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>126457. -/
theorem prefix10_excl_111222212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 126457) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 126457 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 126457 R n hRn hbound
-- Prefix-10 exclusion, case 111311111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=89945. (D_10-59049)*n <= 89945 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>89945. -/
theorem prefix10_excl_111311111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 89945) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 89945 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 89945 R n hRn hbound
-- Prefix-10 exclusion, case 111311112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=91993. (D_10-59049)*n <= 91993 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91993. -/
theorem prefix10_excl_111311112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 91993) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91993 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 91993 R n hRn hbound
-- Prefix-10 exclusion, case 111311113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=96089. (D_10-59049)*n <= 96089 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96089. -/
theorem prefix10_excl_111311113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 96089) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96089 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 96089 R n hRn hbound
-- Prefix-10 exclusion, case 111311114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=104281. (D_10-59049)*n <= 104281 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>104281. -/
theorem prefix10_excl_111311114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 104281) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 104281 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 104281 R n hRn hbound
-- Prefix-10 exclusion, case 111311121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=95065. (D_10-59049)*n <= 95065 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95065. -/
theorem prefix10_excl_111311121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 95065) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95065 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 95065 R n hRn hbound
-- Prefix-10 exclusion, case 111311122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=99161. (D_10-59049)*n <= 99161 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99161. -/
theorem prefix10_excl_111311122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 99161) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99161 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 99161 R n hRn hbound
-- Prefix-10 exclusion, case 111311123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=107353. (D_10-59049)*n <= 107353 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>107353. -/
theorem prefix10_excl_111311123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 107353) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 107353 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 107353 R n hRn hbound
-- Prefix-10 exclusion, case 111311131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=105305. (D_10-59049)*n <= 105305 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105305. -/
theorem prefix10_excl_111311131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 105305) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105305 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 105305 R n hRn hbound
-- Prefix-10 exclusion, case 111311132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=113497. (D_10-59049)*n <= 113497 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>113497. -/
theorem prefix10_excl_111311132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 113497) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 113497 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 113497 R n hRn hbound
-- Prefix-10 exclusion, case 111311211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=99673. (D_10-59049)*n <= 99673 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99673. -/
theorem prefix10_excl_111311211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 99673) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99673 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 99673 R n hRn hbound
-- Prefix-10 exclusion, case 111311212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=103769. (D_10-59049)*n <= 103769 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>103769. -/
theorem prefix10_excl_111311212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 103769) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 103769 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 103769 R n hRn hbound
-- Prefix-10 exclusion, case 111311213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=111961. (D_10-59049)*n <= 111961 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111961. -/
theorem prefix10_excl_111311213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 111961) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111961 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 111961 R n hRn hbound
-- Prefix-10 exclusion, case 111311221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=109913. (D_10-59049)*n <= 109913 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>109913. -/
theorem prefix10_excl_111311221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 109913) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 109913 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 109913 R n hRn hbound
-- Prefix-10 exclusion, case 111311222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=118105. (D_10-59049)*n <= 118105 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118105. -/
theorem prefix10_excl_111311222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 118105) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118105 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 118105 R n hRn hbound
-- Prefix-10 exclusion, case 111311311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=119129. (D_10-59049)*n <= 119129 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>119129. -/
theorem prefix10_excl_111311311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 119129) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 119129 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 119129 R n hRn hbound
-- Prefix-10 exclusion, case 111311312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=127321. (D_10-59049)*n <= 127321 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>127321. -/
theorem prefix10_excl_111311312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 127321) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 127321 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 127321 R n hRn hbound
-- Prefix-10 exclusion, case 111312111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=106585. (D_10-59049)*n <= 106585 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106585. -/
theorem prefix10_excl_111312111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 106585) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106585 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 106585 R n hRn hbound
-- Prefix-10 exclusion, case 111312112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=110681. (D_10-59049)*n <= 110681 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110681. -/
theorem prefix10_excl_111312112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 110681) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110681 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 110681 R n hRn hbound
-- Prefix-10 exclusion, case 111312113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=118873. (D_10-59049)*n <= 118873 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118873. -/
theorem prefix10_excl_111312113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 118873) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118873 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 118873 R n hRn hbound
-- Prefix-10 exclusion, case 111312121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=116825. (D_10-59049)*n <= 116825 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>116825. -/
theorem prefix10_excl_111312121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 116825) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 116825 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 116825 R n hRn hbound
-- Prefix-10 exclusion, case 111312122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=125017. (D_10-59049)*n <= 125017 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>125017. -/
theorem prefix10_excl_111312122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 125017) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 125017 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 125017 R n hRn hbound
-- Prefix-10 exclusion, case 111312211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=126041. (D_10-59049)*n <= 126041 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>126041. -/
theorem prefix10_excl_111312211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 126041) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 126041 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 126041 R n hRn hbound
-- Prefix-10 exclusion, case 111312212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=134233. (D_10-59049)*n <= 134233 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>134233. -/
theorem prefix10_excl_111312212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 134233) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 134233 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 134233 R n hRn hbound
-- Prefix-10 exclusion, case 112111111 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=74497. (D_10-59049)*n <= 74497 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>74497. -/
theorem prefix10_excl_112111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 74497) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 74497 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 74497 R n hRn hbound
-- Prefix-10 exclusion, case 112111112 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=75521. (D_10-59049)*n <= 75521 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>75521. -/
theorem prefix10_excl_112111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 75521) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 75521 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 75521 R n hRn hbound
-- Prefix-10 exclusion, case 112111113 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=77569. (D_10-59049)*n <= 77569 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>77569. -/
theorem prefix10_excl_112111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 77569) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 77569 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 77569 R n hRn hbound
-- Prefix-10 exclusion, case 112111114 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=81665. (D_10-59049)*n <= 81665 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>81665. -/
theorem prefix10_excl_112111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 81665) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 81665 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 81665 R n hRn hbound
-- Prefix-10 exclusion, case 112111115 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=89857. (D_10-59049)*n <= 89857 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>89857. -/
theorem prefix10_excl_112111115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 89857) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 89857 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 89857 R n hRn hbound
-- Prefix-10 exclusion, case 112111121 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=77057. (D_10-59049)*n <= 77057 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>77057. -/
theorem prefix10_excl_112111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 77057) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 77057 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 77057 R n hRn hbound
-- Prefix-10 exclusion, case 112111122 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=79105. (D_10-59049)*n <= 79105 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79105. -/
theorem prefix10_excl_112111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 79105) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79105 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 79105 R n hRn hbound
-- Prefix-10 exclusion, case 112111123 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=83201. (D_10-59049)*n <= 83201 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>83201. -/
theorem prefix10_excl_112111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 83201) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 83201 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 83201 R n hRn hbound
-- Prefix-10 exclusion, case 112111124 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=91393. (D_10-59049)*n <= 91393 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91393. -/
theorem prefix10_excl_112111124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 91393) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91393 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 91393 R n hRn hbound
-- Prefix-10 exclusion, case 112111131 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=82177. (D_10-59049)*n <= 82177 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82177. -/
theorem prefix10_excl_112111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 82177) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82177 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 82177 R n hRn hbound
-- Prefix-10 exclusion, case 112111132 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=86273. (D_10-59049)*n <= 86273 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>86273. -/
theorem prefix10_excl_112111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 86273) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 86273 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 86273 R n hRn hbound
-- Prefix-10 exclusion, case 112111133 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=94465. (D_10-59049)*n <= 94465 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94465. -/
theorem prefix10_excl_112111133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 94465) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94465 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 94465 R n hRn hbound
-- Prefix-10 exclusion, case 112111141 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=92417. (D_10-59049)*n <= 92417 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>92417. -/
theorem prefix10_excl_112111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 92417) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 92417 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 92417 R n hRn hbound
-- Prefix-10 exclusion, case 112111142 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=100609. (D_10-59049)*n <= 100609 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>100609. -/
theorem prefix10_excl_112111142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 100609) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 100609 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 100609 R n hRn hbound
-- Prefix-10 exclusion, case 112111211 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=79361. (D_10-59049)*n <= 79361 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>79361. -/
theorem prefix10_excl_112111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 79361) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 79361 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 79361 R n hRn hbound
-- Prefix-10 exclusion, case 112111212 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=81409. (D_10-59049)*n <= 81409 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>81409. -/
theorem prefix10_excl_112111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 81409) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 81409 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 81409 R n hRn hbound
-- Prefix-10 exclusion, case 112111213 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=85505. (D_10-59049)*n <= 85505 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>85505. -/
theorem prefix10_excl_112111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 85505) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 85505 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 85505 R n hRn hbound
-- Prefix-10 exclusion, case 112111214 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=93697. (D_10-59049)*n <= 93697 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93697. -/
theorem prefix10_excl_112111214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 93697) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93697 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 93697 R n hRn hbound
-- Prefix-10 exclusion, case 112111221 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=84481. (D_10-59049)*n <= 84481 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84481. -/
theorem prefix10_excl_112111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 84481) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84481 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 84481 R n hRn hbound
-- Prefix-10 exclusion, case 112111222 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=88577. (D_10-59049)*n <= 88577 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88577. -/
theorem prefix10_excl_112111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 88577) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88577 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 88577 R n hRn hbound
-- Prefix-10 exclusion, case 112111223 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=96769. (D_10-59049)*n <= 96769 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96769. -/
theorem prefix10_excl_112111223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 96769) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96769 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 96769 R n hRn hbound
-- Prefix-10 exclusion, case 112111231 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=94721. (D_10-59049)*n <= 94721 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94721. -/
theorem prefix10_excl_112111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 94721) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94721 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 94721 R n hRn hbound
-- Prefix-10 exclusion, case 112111232 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=102913. (D_10-59049)*n <= 102913 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102913. -/
theorem prefix10_excl_112111232 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 102913) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102913 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 102913 R n hRn hbound
-- Prefix-10 exclusion, case 112111311 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=89089. (D_10-59049)*n <= 89089 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>89089. -/
theorem prefix10_excl_112111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 89089) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 89089 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 89089 R n hRn hbound
-- Prefix-10 exclusion, case 112111312 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=93185. (D_10-59049)*n <= 93185 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93185. -/
theorem prefix10_excl_112111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 93185) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93185 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 93185 R n hRn hbound
-- Prefix-10 exclusion, case 112111313 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=101377. (D_10-59049)*n <= 101377 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101377. -/
theorem prefix10_excl_112111313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 101377) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101377 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 101377 R n hRn hbound
-- Prefix-10 exclusion, case 112111321 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=99329. (D_10-59049)*n <= 99329 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99329. -/
theorem prefix10_excl_112111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 99329) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99329 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 99329 R n hRn hbound
-- Prefix-10 exclusion, case 112111322 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=107521. (D_10-59049)*n <= 107521 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>107521. -/
theorem prefix10_excl_112111322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 107521) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 107521 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 107521 R n hRn hbound
-- Prefix-10 exclusion, case 112111411 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=108545. (D_10-59049)*n <= 108545 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>108545. -/
theorem prefix10_excl_112111411 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 108545) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 108545 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 108545 R n hRn hbound
-- Prefix-10 exclusion, case 112111412 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=116737. (D_10-59049)*n <= 116737 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>116737. -/
theorem prefix10_excl_112111412 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 116737) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 116737 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 116737 R n hRn hbound
-- Prefix-10 exclusion, case 112112111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=82817. (D_10-59049)*n <= 82817 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>82817. -/
theorem prefix10_excl_112112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 82817) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 82817 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 82817 R n hRn hbound
-- Prefix-10 exclusion, case 112112112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=84865. (D_10-59049)*n <= 84865 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84865. -/
theorem prefix10_excl_112112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 84865) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84865 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 84865 R n hRn hbound
-- Prefix-10 exclusion, case 112112113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=88961. (D_10-59049)*n <= 88961 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88961. -/
theorem prefix10_excl_112112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 88961) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88961 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 88961 R n hRn hbound
-- Prefix-10 exclusion, case 112112114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=97153. (D_10-59049)*n <= 97153 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97153. -/
theorem prefix10_excl_112112114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 97153) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97153 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 97153 R n hRn hbound
-- Prefix-10 exclusion, case 112112121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=87937. (D_10-59049)*n <= 87937 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87937. -/
theorem prefix10_excl_112112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 87937) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87937 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 87937 R n hRn hbound
-- Prefix-10 exclusion, case 112112122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=92033. (D_10-59049)*n <= 92033 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>92033. -/
theorem prefix10_excl_112112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 92033) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 92033 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 92033 R n hRn hbound
-- Prefix-10 exclusion, case 112112123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=100225. (D_10-59049)*n <= 100225 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>100225. -/
theorem prefix10_excl_112112123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 100225) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 100225 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 100225 R n hRn hbound
-- Prefix-10 exclusion, case 112112131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=98177. (D_10-59049)*n <= 98177 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>98177. -/
theorem prefix10_excl_112112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 98177) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 98177 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 98177 R n hRn hbound
-- Prefix-10 exclusion, case 112112132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=106369. (D_10-59049)*n <= 106369 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106369. -/
theorem prefix10_excl_112112132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 106369) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106369 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 106369 R n hRn hbound
-- Prefix-10 exclusion, case 112112211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=92545. (D_10-59049)*n <= 92545 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>92545. -/
theorem prefix10_excl_112112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 92545) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 92545 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 92545 R n hRn hbound
-- Prefix-10 exclusion, case 112112212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=96641. (D_10-59049)*n <= 96641 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96641. -/
theorem prefix10_excl_112112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 96641) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96641 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 96641 R n hRn hbound
-- Prefix-10 exclusion, case 112112213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=104833. (D_10-59049)*n <= 104833 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>104833. -/
theorem prefix10_excl_112112213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 104833) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 104833 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 104833 R n hRn hbound
-- Prefix-10 exclusion, case 112112221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=102785. (D_10-59049)*n <= 102785 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102785. -/
theorem prefix10_excl_112112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 102785) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102785 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 102785 R n hRn hbound
-- Prefix-10 exclusion, case 112112222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=110977. (D_10-59049)*n <= 110977 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110977. -/
theorem prefix10_excl_112112222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 110977) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110977 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 110977 R n hRn hbound
-- Prefix-10 exclusion, case 112112311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=112001. (D_10-59049)*n <= 112001 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>112001. -/
theorem prefix10_excl_112112311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 112001) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 112001 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 112001 R n hRn hbound
-- Prefix-10 exclusion, case 112112312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=120193. (D_10-59049)*n <= 120193 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>120193. -/
theorem prefix10_excl_112112312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 120193) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 120193 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 120193 R n hRn hbound
-- Prefix-10 exclusion, case 112113111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=99457. (D_10-59049)*n <= 99457 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>99457. -/
theorem prefix10_excl_112113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 99457) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 99457 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 99457 R n hRn hbound
-- Prefix-10 exclusion, case 112113112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=103553. (D_10-59049)*n <= 103553 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>103553. -/
theorem prefix10_excl_112113112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 103553) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 103553 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 103553 R n hRn hbound
-- Prefix-10 exclusion, case 112113113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=111745. (D_10-59049)*n <= 111745 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111745. -/
theorem prefix10_excl_112113113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 111745) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111745 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 111745 R n hRn hbound
-- Prefix-10 exclusion, case 112113121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=109697. (D_10-59049)*n <= 109697 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>109697. -/
theorem prefix10_excl_112113121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 109697) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 109697 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 109697 R n hRn hbound
-- Prefix-10 exclusion, case 112113122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=117889. (D_10-59049)*n <= 117889 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>117889. -/
theorem prefix10_excl_112113122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 117889) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 117889 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 117889 R n hRn hbound
-- Prefix-10 exclusion, case 112113211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=118913. (D_10-59049)*n <= 118913 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118913. -/
theorem prefix10_excl_112113211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 118913) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118913 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 118913 R n hRn hbound
-- Prefix-10 exclusion, case 112113212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=127105. (D_10-59049)*n <= 127105 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>127105. -/
theorem prefix10_excl_112113212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 127105) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 127105 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 127105 R n hRn hbound
-- Prefix-10 exclusion, case 112121111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=88001. (D_10-59049)*n <= 88001 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88001. -/
theorem prefix10_excl_112121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 88001) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88001 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 88001 R n hRn hbound
-- Prefix-10 exclusion, case 112121112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=90049. (D_10-59049)*n <= 90049 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90049. -/
theorem prefix10_excl_112121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 90049) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90049 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 90049 R n hRn hbound
-- Prefix-10 exclusion, case 112121113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=94145. (D_10-59049)*n <= 94145 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94145. -/
theorem prefix10_excl_112121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 94145) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94145 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 94145 R n hRn hbound
-- Prefix-10 exclusion, case 112121114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=102337. (D_10-59049)*n <= 102337 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102337. -/
theorem prefix10_excl_112121114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 102337) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102337 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 102337 R n hRn hbound
-- Prefix-10 exclusion, case 112121121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=93121. (D_10-59049)*n <= 93121 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93121. -/
theorem prefix10_excl_112121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 93121) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93121 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 93121 R n hRn hbound
-- Prefix-10 exclusion, case 112121122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=97217. (D_10-59049)*n <= 97217 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97217. -/
theorem prefix10_excl_112121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 97217) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97217 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 97217 R n hRn hbound
-- Prefix-10 exclusion, case 112121123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=105409. (D_10-59049)*n <= 105409 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105409. -/
theorem prefix10_excl_112121123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 105409) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105409 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 105409 R n hRn hbound
-- Prefix-10 exclusion, case 112121131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=103361. (D_10-59049)*n <= 103361 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>103361. -/
theorem prefix10_excl_112121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 103361) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 103361 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 103361 R n hRn hbound
-- Prefix-10 exclusion, case 112121132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=111553. (D_10-59049)*n <= 111553 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111553. -/
theorem prefix10_excl_112121132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 111553) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111553 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 111553 R n hRn hbound
-- Prefix-10 exclusion, case 112121211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=97729. (D_10-59049)*n <= 97729 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97729. -/
theorem prefix10_excl_112121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 97729) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97729 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 97729 R n hRn hbound
-- Prefix-10 exclusion, case 112121212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=101825. (D_10-59049)*n <= 101825 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101825. -/
theorem prefix10_excl_112121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 101825) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101825 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 101825 R n hRn hbound
-- Prefix-10 exclusion, case 112121213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=110017. (D_10-59049)*n <= 110017 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110017. -/
theorem prefix10_excl_112121213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 110017) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110017 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 110017 R n hRn hbound
-- Prefix-10 exclusion, case 112121221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=107969. (D_10-59049)*n <= 107969 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>107969. -/
theorem prefix10_excl_112121221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 107969) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 107969 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 107969 R n hRn hbound
-- Prefix-10 exclusion, case 112121222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=116161. (D_10-59049)*n <= 116161 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>116161. -/
theorem prefix10_excl_112121222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 116161) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 116161 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 116161 R n hRn hbound
-- Prefix-10 exclusion, case 112121311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=117185. (D_10-59049)*n <= 117185 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>117185. -/
theorem prefix10_excl_112121311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 117185) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 117185 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 117185 R n hRn hbound
-- Prefix-10 exclusion, case 112121312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=125377. (D_10-59049)*n <= 125377 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>125377. -/
theorem prefix10_excl_112121312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 125377) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 125377 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 125377 R n hRn hbound
-- Prefix-10 exclusion, case 112122111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=104641. (D_10-59049)*n <= 104641 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>104641. -/
theorem prefix10_excl_112122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 104641) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 104641 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 104641 R n hRn hbound
-- Prefix-10 exclusion, case 112122112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=108737. (D_10-59049)*n <= 108737 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>108737. -/
theorem prefix10_excl_112122112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 108737) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 108737 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 108737 R n hRn hbound
-- Prefix-10 exclusion, case 112122113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=116929. (D_10-59049)*n <= 116929 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>116929. -/
theorem prefix10_excl_112122113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 116929) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 116929 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 116929 R n hRn hbound
-- Prefix-10 exclusion, case 112122121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=114881. (D_10-59049)*n <= 114881 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>114881. -/
theorem prefix10_excl_112122121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 114881) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 114881 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 114881 R n hRn hbound
-- Prefix-10 exclusion, case 112122122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=123073. (D_10-59049)*n <= 123073 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>123073. -/
theorem prefix10_excl_112122122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 123073) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 123073 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 123073 R n hRn hbound
-- Prefix-10 exclusion, case 112122211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=124097. (D_10-59049)*n <= 124097 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>124097. -/
theorem prefix10_excl_112122211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 124097) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 124097 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 124097 R n hRn hbound
-- Prefix-10 exclusion, case 112122212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=132289. (D_10-59049)*n <= 132289 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>132289. -/
theorem prefix10_excl_112122212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 132289) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 132289 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 132289 R n hRn hbound
-- Prefix-10 exclusion, case 112211111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=95777. (D_10-59049)*n <= 95777 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95777. -/
theorem prefix10_excl_112211111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 95777) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95777 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 95777 R n hRn hbound
-- Prefix-10 exclusion, case 112211112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=97825. (D_10-59049)*n <= 97825 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97825. -/
theorem prefix10_excl_112211112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 97825) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97825 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 97825 R n hRn hbound
-- Prefix-10 exclusion, case 112211113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=101921. (D_10-59049)*n <= 101921 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101921. -/
theorem prefix10_excl_112211113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 101921) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101921 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 101921 R n hRn hbound
-- Prefix-10 exclusion, case 112211114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=110113. (D_10-59049)*n <= 110113 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110113. -/
theorem prefix10_excl_112211114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 110113) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110113 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 110113 R n hRn hbound
-- Prefix-10 exclusion, case 112211121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=100897. (D_10-59049)*n <= 100897 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>100897. -/
theorem prefix10_excl_112211121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 100897) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 100897 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 100897 R n hRn hbound
-- Prefix-10 exclusion, case 112211122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=104993. (D_10-59049)*n <= 104993 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>104993. -/
theorem prefix10_excl_112211122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 104993) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 104993 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 104993 R n hRn hbound
-- Prefix-10 exclusion, case 112211123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=113185. (D_10-59049)*n <= 113185 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>113185. -/
theorem prefix10_excl_112211123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 113185) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 113185 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 113185 R n hRn hbound
-- Prefix-10 exclusion, case 112211131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=111137. (D_10-59049)*n <= 111137 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111137. -/
theorem prefix10_excl_112211131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 111137) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111137 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 111137 R n hRn hbound
-- Prefix-10 exclusion, case 112211132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=119329. (D_10-59049)*n <= 119329 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>119329. -/
theorem prefix10_excl_112211132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 119329) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 119329 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 119329 R n hRn hbound
-- Prefix-10 exclusion, case 112211211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=105505. (D_10-59049)*n <= 105505 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105505. -/
theorem prefix10_excl_112211211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 105505) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105505 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 105505 R n hRn hbound
-- Prefix-10 exclusion, case 112211212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=109601. (D_10-59049)*n <= 109601 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>109601. -/
theorem prefix10_excl_112211212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 109601) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 109601 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 109601 R n hRn hbound
-- Prefix-10 exclusion, case 112211213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=117793. (D_10-59049)*n <= 117793 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>117793. -/
theorem prefix10_excl_112211213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 117793) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 117793 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 117793 R n hRn hbound
-- Prefix-10 exclusion, case 112211221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=115745. (D_10-59049)*n <= 115745 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>115745. -/
theorem prefix10_excl_112211221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 115745) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 115745 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 115745 R n hRn hbound
-- Prefix-10 exclusion, case 112211222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=123937. (D_10-59049)*n <= 123937 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>123937. -/
theorem prefix10_excl_112211222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 123937) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 123937 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 123937 R n hRn hbound
-- Prefix-10 exclusion, case 112211311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=124961. (D_10-59049)*n <= 124961 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>124961. -/
theorem prefix10_excl_112211311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 124961) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 124961 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 124961 R n hRn hbound
-- Prefix-10 exclusion, case 112211312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=133153. (D_10-59049)*n <= 133153 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>133153. -/
theorem prefix10_excl_112211312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 133153) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 133153 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 133153 R n hRn hbound
-- Prefix-10 exclusion, case 112212111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=112417. (D_10-59049)*n <= 112417 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>112417. -/
theorem prefix10_excl_112212111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 112417) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 112417 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 112417 R n hRn hbound
-- Prefix-10 exclusion, case 112212112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=116513. (D_10-59049)*n <= 116513 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>116513. -/
theorem prefix10_excl_112212112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 116513) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 116513 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 116513 R n hRn hbound
-- Prefix-10 exclusion, case 112212113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=124705. (D_10-59049)*n <= 124705 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>124705. -/
theorem prefix10_excl_112212113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 124705) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 124705 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 124705 R n hRn hbound
-- Prefix-10 exclusion, case 112212121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=122657. (D_10-59049)*n <= 122657 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>122657. -/
theorem prefix10_excl_112212121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 122657) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 122657 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 122657 R n hRn hbound
-- Prefix-10 exclusion, case 112212122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=130849. (D_10-59049)*n <= 130849 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>130849. -/
theorem prefix10_excl_112212122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 130849) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 130849 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 130849 R n hRn hbound
-- Prefix-10 exclusion, case 112212211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=131873. (D_10-59049)*n <= 131873 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>131873. -/
theorem prefix10_excl_112212211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 131873) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 131873 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 131873 R n hRn hbound
-- Prefix-10 exclusion, case 112212212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=140065. (D_10-59049)*n <= 140065 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>140065. -/
theorem prefix10_excl_112212212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 140065) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 140065 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 140065 R n hRn hbound
-- Prefix-10 exclusion, case 121111111 with a10>=7 (run 707): P_10=59049, D_10=2^(10+a)>=131072, S_10=83245. (D_10-59049)*n <= 83245 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>83245. -/
theorem prefix10_excl_121111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 59049) * n <= 83245) := by
  have hD : (131072 : Nat) <= 2 ^ (10 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 10 + a)
  have hd : 72023 <= 2 ^ (10 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (10 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 83245 < (2 ^ (10 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (10 + a)) 83245 R n hRn hbound
-- Prefix-10 exclusion, case 121111112 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=84269. (D_10-59049)*n <= 84269 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>84269. -/
theorem prefix10_excl_121111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 84269) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 84269 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 84269 R n hRn hbound
-- Prefix-10 exclusion, case 121111113 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=86317. (D_10-59049)*n <= 86317 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>86317. -/
theorem prefix10_excl_121111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 86317) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 86317 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 86317 R n hRn hbound
-- Prefix-10 exclusion, case 121111114 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=90413. (D_10-59049)*n <= 90413 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90413. -/
theorem prefix10_excl_121111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 90413) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90413 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 90413 R n hRn hbound
-- Prefix-10 exclusion, case 121111115 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=98605. (D_10-59049)*n <= 98605 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>98605. -/
theorem prefix10_excl_121111115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 98605) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 98605 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 98605 R n hRn hbound
-- Prefix-10 exclusion, case 121111121 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=85805. (D_10-59049)*n <= 85805 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>85805. -/
theorem prefix10_excl_121111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 85805) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 85805 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 85805 R n hRn hbound
-- Prefix-10 exclusion, case 121111122 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=87853. (D_10-59049)*n <= 87853 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>87853. -/
theorem prefix10_excl_121111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 87853) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 87853 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 87853 R n hRn hbound
-- Prefix-10 exclusion, case 121111123 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=91949. (D_10-59049)*n <= 91949 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91949. -/
theorem prefix10_excl_121111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 91949) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91949 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 91949 R n hRn hbound
-- Prefix-10 exclusion, case 121111124 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=100141. (D_10-59049)*n <= 100141 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>100141. -/
theorem prefix10_excl_121111124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 100141) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 100141 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 100141 R n hRn hbound
-- Prefix-10 exclusion, case 121111131 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=90925. (D_10-59049)*n <= 90925 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90925. -/
theorem prefix10_excl_121111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 90925) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90925 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 90925 R n hRn hbound
-- Prefix-10 exclusion, case 121111132 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=95021. (D_10-59049)*n <= 95021 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>95021. -/
theorem prefix10_excl_121111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 95021) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 95021 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 95021 R n hRn hbound
-- Prefix-10 exclusion, case 121111133 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=103213. (D_10-59049)*n <= 103213 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>103213. -/
theorem prefix10_excl_121111133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 103213) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 103213 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 103213 R n hRn hbound
-- Prefix-10 exclusion, case 121111141 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=101165. (D_10-59049)*n <= 101165 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101165. -/
theorem prefix10_excl_121111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 101165) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101165 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 101165 R n hRn hbound
-- Prefix-10 exclusion, case 121111142 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=109357. (D_10-59049)*n <= 109357 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>109357. -/
theorem prefix10_excl_121111142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 109357) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 109357 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 109357 R n hRn hbound
-- Prefix-10 exclusion, case 121111211 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=88109. (D_10-59049)*n <= 88109 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>88109. -/
theorem prefix10_excl_121111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 88109) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 88109 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 88109 R n hRn hbound
-- Prefix-10 exclusion, case 121111212 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=90157. (D_10-59049)*n <= 90157 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>90157. -/
theorem prefix10_excl_121111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 90157) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 90157 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 90157 R n hRn hbound
-- Prefix-10 exclusion, case 121111213 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=94253. (D_10-59049)*n <= 94253 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>94253. -/
theorem prefix10_excl_121111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 94253) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 94253 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 94253 R n hRn hbound
-- Prefix-10 exclusion, case 121111214 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=102445. (D_10-59049)*n <= 102445 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102445. -/
theorem prefix10_excl_121111214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 102445) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102445 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 102445 R n hRn hbound
-- Prefix-10 exclusion, case 121111221 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=93229. (D_10-59049)*n <= 93229 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93229. -/
theorem prefix10_excl_121111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 93229) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93229 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 93229 R n hRn hbound
-- Prefix-10 exclusion, case 121111222 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=97325. (D_10-59049)*n <= 97325 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97325. -/
theorem prefix10_excl_121111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 97325) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97325 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 97325 R n hRn hbound
-- Prefix-10 exclusion, case 121111223 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=105517. (D_10-59049)*n <= 105517 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105517. -/
theorem prefix10_excl_121111223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 105517) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105517 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 105517 R n hRn hbound
-- Prefix-10 exclusion, case 121111231 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=103469. (D_10-59049)*n <= 103469 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>103469. -/
theorem prefix10_excl_121111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 103469) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 103469 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 103469 R n hRn hbound
-- Prefix-10 exclusion, case 121111232 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=111661. (D_10-59049)*n <= 111661 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111661. -/
theorem prefix10_excl_121111232 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 111661) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111661 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 111661 R n hRn hbound
-- Prefix-10 exclusion, case 121111311 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=97837. (D_10-59049)*n <= 97837 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97837. -/
theorem prefix10_excl_121111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 97837) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97837 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 97837 R n hRn hbound
-- Prefix-10 exclusion, case 121111312 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=101933. (D_10-59049)*n <= 101933 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101933. -/
theorem prefix10_excl_121111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 101933) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101933 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 101933 R n hRn hbound
-- Prefix-10 exclusion, case 121111313 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=110125. (D_10-59049)*n <= 110125 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110125. -/
theorem prefix10_excl_121111313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 110125) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110125 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 110125 R n hRn hbound
-- Prefix-10 exclusion, case 121111321 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=108077. (D_10-59049)*n <= 108077 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>108077. -/
theorem prefix10_excl_121111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 108077) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 108077 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 108077 R n hRn hbound
-- Prefix-10 exclusion, case 121111322 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=116269. (D_10-59049)*n <= 116269 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>116269. -/
theorem prefix10_excl_121111322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 116269) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 116269 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 116269 R n hRn hbound
-- Prefix-10 exclusion, case 121111411 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=117293. (D_10-59049)*n <= 117293 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>117293. -/
theorem prefix10_excl_121111411 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 117293) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 117293 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 117293 R n hRn hbound
-- Prefix-10 exclusion, case 121111412 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=125485. (D_10-59049)*n <= 125485 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>125485. -/
theorem prefix10_excl_121111412 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 125485) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 125485 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 125485 R n hRn hbound
-- Prefix-10 exclusion, case 121112111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=91565. (D_10-59049)*n <= 91565 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>91565. -/
theorem prefix10_excl_121112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 91565) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 91565 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 91565 R n hRn hbound
-- Prefix-10 exclusion, case 121112112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=93613. (D_10-59049)*n <= 93613 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>93613. -/
theorem prefix10_excl_121112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 93613) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 93613 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 93613 R n hRn hbound
-- Prefix-10 exclusion, case 121112113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=97709. (D_10-59049)*n <= 97709 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>97709. -/
theorem prefix10_excl_121112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 97709) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 97709 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 97709 R n hRn hbound
-- Prefix-10 exclusion, case 121112114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=105901. (D_10-59049)*n <= 105901 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105901. -/
theorem prefix10_excl_121112114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 105901) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105901 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 105901 R n hRn hbound
-- Prefix-10 exclusion, case 121112121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=96685. (D_10-59049)*n <= 96685 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96685. -/
theorem prefix10_excl_121112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 96685) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96685 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 96685 R n hRn hbound
-- Prefix-10 exclusion, case 121112122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=100781. (D_10-59049)*n <= 100781 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>100781. -/
theorem prefix10_excl_121112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 100781) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 100781 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 100781 R n hRn hbound
-- Prefix-10 exclusion, case 121112123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=108973. (D_10-59049)*n <= 108973 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>108973. -/
theorem prefix10_excl_121112123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 108973) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 108973 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 108973 R n hRn hbound
-- Prefix-10 exclusion, case 121112131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=106925. (D_10-59049)*n <= 106925 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106925. -/
theorem prefix10_excl_121112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 106925) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106925 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 106925 R n hRn hbound
-- Prefix-10 exclusion, case 121112132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=115117. (D_10-59049)*n <= 115117 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>115117. -/
theorem prefix10_excl_121112132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 115117) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 115117 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 115117 R n hRn hbound
-- Prefix-10 exclusion, case 121112211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=101293. (D_10-59049)*n <= 101293 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101293. -/
theorem prefix10_excl_121112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 101293) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101293 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 101293 R n hRn hbound
-- Prefix-10 exclusion, case 121112212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=105389. (D_10-59049)*n <= 105389 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105389. -/
theorem prefix10_excl_121112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 105389) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105389 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 105389 R n hRn hbound
-- Prefix-10 exclusion, case 121112213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=113581. (D_10-59049)*n <= 113581 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>113581. -/
theorem prefix10_excl_121112213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 113581) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 113581 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 113581 R n hRn hbound
-- Prefix-10 exclusion, case 121112221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=111533. (D_10-59049)*n <= 111533 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111533. -/
theorem prefix10_excl_121112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 111533) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111533 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 111533 R n hRn hbound
-- Prefix-10 exclusion, case 121112222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=119725. (D_10-59049)*n <= 119725 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>119725. -/
theorem prefix10_excl_121112222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 119725) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 119725 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 119725 R n hRn hbound
-- Prefix-10 exclusion, case 121112311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=120749. (D_10-59049)*n <= 120749 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>120749. -/
theorem prefix10_excl_121112311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 120749) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 120749 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 120749 R n hRn hbound
-- Prefix-10 exclusion, case 121112312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=128941. (D_10-59049)*n <= 128941 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>128941. -/
theorem prefix10_excl_121112312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 128941) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 128941 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 128941 R n hRn hbound
-- Prefix-10 exclusion, case 121113111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=108205. (D_10-59049)*n <= 108205 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>108205. -/
theorem prefix10_excl_121113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 108205) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 108205 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 108205 R n hRn hbound
-- Prefix-10 exclusion, case 121113112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=112301. (D_10-59049)*n <= 112301 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>112301. -/
theorem prefix10_excl_121113112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 112301) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 112301 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 112301 R n hRn hbound
-- Prefix-10 exclusion, case 121113113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=120493. (D_10-59049)*n <= 120493 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>120493. -/
theorem prefix10_excl_121113113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 120493) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 120493 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 120493 R n hRn hbound
-- Prefix-10 exclusion, case 121113121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=118445. (D_10-59049)*n <= 118445 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118445. -/
theorem prefix10_excl_121113121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 118445) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118445 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 118445 R n hRn hbound
-- Prefix-10 exclusion, case 121113122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=126637. (D_10-59049)*n <= 126637 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>126637. -/
theorem prefix10_excl_121113122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 126637) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 126637 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 126637 R n hRn hbound
-- Prefix-10 exclusion, case 121113211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=127661. (D_10-59049)*n <= 127661 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>127661. -/
theorem prefix10_excl_121113211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 127661) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 127661 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 127661 R n hRn hbound
-- Prefix-10 exclusion, case 121113212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=135853. (D_10-59049)*n <= 135853 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>135853. -/
theorem prefix10_excl_121113212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 135853) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 135853 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 135853 R n hRn hbound
-- Prefix-10 exclusion, case 121121111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=96749. (D_10-59049)*n <= 96749 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>96749. -/
theorem prefix10_excl_121121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 96749) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 96749 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 96749 R n hRn hbound
-- Prefix-10 exclusion, case 121121112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=98797. (D_10-59049)*n <= 98797 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>98797. -/
theorem prefix10_excl_121121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 98797) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 98797 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 98797 R n hRn hbound
-- Prefix-10 exclusion, case 121121113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=102893. (D_10-59049)*n <= 102893 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>102893. -/
theorem prefix10_excl_121121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 102893) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 102893 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 102893 R n hRn hbound
-- Prefix-10 exclusion, case 121121114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=111085. (D_10-59049)*n <= 111085 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>111085. -/
theorem prefix10_excl_121121114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 111085) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 111085 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 111085 R n hRn hbound
-- Prefix-10 exclusion, case 121121121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=101869. (D_10-59049)*n <= 101869 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>101869. -/
theorem prefix10_excl_121121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 101869) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 101869 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 101869 R n hRn hbound
-- Prefix-10 exclusion, case 121121122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=105965. (D_10-59049)*n <= 105965 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>105965. -/
theorem prefix10_excl_121121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 105965) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 105965 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 105965 R n hRn hbound
-- Prefix-10 exclusion, case 121121123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=114157. (D_10-59049)*n <= 114157 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>114157. -/
theorem prefix10_excl_121121123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 114157) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 114157 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 114157 R n hRn hbound
-- Prefix-10 exclusion, case 121121131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=112109. (D_10-59049)*n <= 112109 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>112109. -/
theorem prefix10_excl_121121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 112109) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 112109 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 112109 R n hRn hbound
-- Prefix-10 exclusion, case 121121132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=120301. (D_10-59049)*n <= 120301 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>120301. -/
theorem prefix10_excl_121121132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 120301) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 120301 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 120301 R n hRn hbound
-- Prefix-10 exclusion, case 121121211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=106477. (D_10-59049)*n <= 106477 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106477. -/
theorem prefix10_excl_121121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 106477) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106477 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 106477 R n hRn hbound
-- Prefix-10 exclusion, case 121121212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=110573. (D_10-59049)*n <= 110573 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110573. -/
theorem prefix10_excl_121121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 110573) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110573 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 110573 R n hRn hbound
-- Prefix-10 exclusion, case 121121213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=118765. (D_10-59049)*n <= 118765 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118765. -/
theorem prefix10_excl_121121213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 118765) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118765 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 118765 R n hRn hbound
-- Prefix-10 exclusion, case 121121221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=116717. (D_10-59049)*n <= 116717 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>116717. -/
theorem prefix10_excl_121121221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 116717) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 116717 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 116717 R n hRn hbound
-- Prefix-10 exclusion, case 121121222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=124909. (D_10-59049)*n <= 124909 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>124909. -/
theorem prefix10_excl_121121222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 124909) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 124909 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 124909 R n hRn hbound
-- Prefix-10 exclusion, case 121121311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=125933. (D_10-59049)*n <= 125933 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>125933. -/
theorem prefix10_excl_121121311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 125933) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 125933 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 125933 R n hRn hbound
-- Prefix-10 exclusion, case 121121312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=134125. (D_10-59049)*n <= 134125 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>134125. -/
theorem prefix10_excl_121121312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 134125) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 134125 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 134125 R n hRn hbound
-- Prefix-10 exclusion, case 121122111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=113389. (D_10-59049)*n <= 113389 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>113389. -/
theorem prefix10_excl_121122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 113389) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 113389 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 113389 R n hRn hbound
-- Prefix-10 exclusion, case 121122112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=117485. (D_10-59049)*n <= 117485 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>117485. -/
theorem prefix10_excl_121122112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 117485) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 117485 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 117485 R n hRn hbound
-- Prefix-10 exclusion, case 121122113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=125677. (D_10-59049)*n <= 125677 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>125677. -/
theorem prefix10_excl_121122113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 125677) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 125677 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 125677 R n hRn hbound
-- Prefix-10 exclusion, case 121122121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=123629. (D_10-59049)*n <= 123629 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>123629. -/
theorem prefix10_excl_121122121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 123629) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 123629 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 123629 R n hRn hbound
-- Prefix-10 exclusion, case 121122122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=131821. (D_10-59049)*n <= 131821 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>131821. -/
theorem prefix10_excl_121122122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 131821) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 131821 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 131821 R n hRn hbound
-- Prefix-10 exclusion, case 121122211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=132845. (D_10-59049)*n <= 132845 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>132845. -/
theorem prefix10_excl_121122211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 132845) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 132845 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 132845 R n hRn hbound
-- Prefix-10 exclusion, case 121122212 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=141037. (D_10-59049)*n <= 141037 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>141037. -/
theorem prefix10_excl_121122212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 141037) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 141037 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 141037 R n hRn hbound
-- Prefix-10 exclusion, case 121211111 with a10>=6 (run 707): P_10=59049, D_10=2^(11+a)>=131072, S_10=104525. (D_10-59049)*n <= 104525 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>104525. -/
theorem prefix10_excl_121211111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 59049) * n <= 104525) := by
  have hD : (131072 : Nat) <= 2 ^ (11 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 11 + a)
  have hd : 72023 <= 2 ^ (11 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (11 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 104525 < (2 ^ (11 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (11 + a)) 104525 R n hRn hbound
-- Prefix-10 exclusion, case 121211112 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=106573. (D_10-59049)*n <= 106573 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>106573. -/
theorem prefix10_excl_121211112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 106573) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 106573 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 106573 R n hRn hbound
-- Prefix-10 exclusion, case 121211113 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=110669. (D_10-59049)*n <= 110669 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>110669. -/
theorem prefix10_excl_121211113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 110669) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 110669 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 110669 R n hRn hbound
-- Prefix-10 exclusion, case 121211114 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=118861. (D_10-59049)*n <= 118861 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118861. -/
theorem prefix10_excl_121211114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 118861) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118861 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 118861 R n hRn hbound
-- Prefix-10 exclusion, case 121211121 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=109645. (D_10-59049)*n <= 109645 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>109645. -/
theorem prefix10_excl_121211121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 109645) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 109645 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 109645 R n hRn hbound
-- Prefix-10 exclusion, case 121211122 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=113741. (D_10-59049)*n <= 113741 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>113741. -/
theorem prefix10_excl_121211122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 113741) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 113741 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 113741 R n hRn hbound
-- Prefix-10 exclusion, case 121211123 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=121933. (D_10-59049)*n <= 121933 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>121933. -/
theorem prefix10_excl_121211123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 121933) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 121933 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 121933 R n hRn hbound
-- Prefix-10 exclusion, case 121211131 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=119885. (D_10-59049)*n <= 119885 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>119885. -/
theorem prefix10_excl_121211131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 119885) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 119885 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 119885 R n hRn hbound
-- Prefix-10 exclusion, case 121211132 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=128077. (D_10-59049)*n <= 128077 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>128077. -/
theorem prefix10_excl_121211132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 128077) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 128077 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 128077 R n hRn hbound
-- Prefix-10 exclusion, case 121211211 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=114253. (D_10-59049)*n <= 114253 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>114253. -/
theorem prefix10_excl_121211211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 114253) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 114253 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 114253 R n hRn hbound
-- Prefix-10 exclusion, case 121211212 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=118349. (D_10-59049)*n <= 118349 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>118349. -/
theorem prefix10_excl_121211212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 118349) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 118349 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 118349 R n hRn hbound
-- Prefix-10 exclusion, case 121211213 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=126541. (D_10-59049)*n <= 126541 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>126541. -/
theorem prefix10_excl_121211213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 126541) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 126541 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 126541 R n hRn hbound
-- Prefix-10 exclusion, case 121211221 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=124493. (D_10-59049)*n <= 124493 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>124493. -/
theorem prefix10_excl_121211221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 124493) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 124493 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 124493 R n hRn hbound
-- Prefix-10 exclusion, case 121211222 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=132685. (D_10-59049)*n <= 132685 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>132685. -/
theorem prefix10_excl_121211222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 132685) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 132685 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 132685 R n hRn hbound
-- Prefix-10 exclusion, case 121211311 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=133709. (D_10-59049)*n <= 133709 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>133709. -/
theorem prefix10_excl_121211311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 133709) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 133709 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 133709 R n hRn hbound
-- Prefix-10 exclusion, case 121211312 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=141901. (D_10-59049)*n <= 141901 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>141901. -/
theorem prefix10_excl_121211312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 141901) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 141901 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 141901 R n hRn hbound
-- Prefix-10 exclusion, case 121212111 with a10>=5 (run 707): P_10=59049, D_10=2^(12+a)>=131072, S_10=121165. (D_10-59049)*n <= 121165 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>121165. -/
theorem prefix10_excl_121212111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 59049) * n <= 121165) := by
  have hD : (131072 : Nat) <= 2 ^ (12 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 12 + a)
  have hd : 72023 <= 2 ^ (12 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (12 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 121165 < (2 ^ (12 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (12 + a)) 121165 R n hRn hbound
-- Prefix-10 exclusion, case 121212112 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=125261. (D_10-59049)*n <= 125261 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>125261. -/
theorem prefix10_excl_121212112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 125261) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 125261 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 125261 R n hRn hbound
-- Prefix-10 exclusion, case 121212113 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=133453. (D_10-59049)*n <= 133453 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>133453. -/
theorem prefix10_excl_121212113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 133453) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 133453 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 133453 R n hRn hbound
-- Prefix-10 exclusion, case 121212121 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=131405. (D_10-59049)*n <= 131405 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>131405. -/
theorem prefix10_excl_121212121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 131405) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 131405 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 131405 R n hRn hbound
-- Prefix-10 exclusion, case 121212122 with a10>=3 (run 707): P_10=59049, D_10=2^(14+a)>=131072, S_10=139597. (D_10-59049)*n <= 139597 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>139597. -/
theorem prefix10_excl_121212122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 139597) := by
  have hD : (131072 : Nat) <= 2 ^ (14 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 14 + a)
  have hd : 72023 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 139597 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 139597 R n hRn hbound
-- Prefix-10 exclusion, case 121212211 with a10>=4 (run 707): P_10=59049, D_10=2^(13+a)>=131072, S_10=140621. (D_10-59049)*n <= 140621 impossible for n>=2 since D_10-59049>=72023 and 72023*2=144046>140621. -/
theorem prefix10_excl_121212211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 59049) * n <= 140621) := by
  have hD : (131072 : Nat) <= 2 ^ (13 + a) := by
    calc (131072 : Nat) = 2 ^ 17 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 17 <= 13 + a)
  have hd : 72023 <= 2 ^ (13 + a) - 59049 := by omega
  have hdiff : 72023 * R <= (2 ^ (13 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 140621 < (2 ^ (13 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (13 + a)) 140621 R n hRn hbound
-- Prefix-10 exclusion, case 121212212 with a10>=4 (run 707): P_10=59049, D_10=2^(14+a)>=262144, S_10=148813. (D_10-59049)*n <= 148813 impossible for n>=2 since D_10-59049>=203095 and 203095*2=406190>148813. -/
theorem prefix10_excl_121212212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 59049) * n <= 148813) := by
  have hD : (262144 : Nat) <= 2 ^ (14 + a) := by
    calc (262144 : Nat) = 2 ^ 18 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 18 <= 14 + a)
  have hd : 203095 <= 2 ^ (14 + a) - 59049 := by omega
  have hdiff : 203095 * R <= (2 ^ (14 + a) - 59049) * R := Nat.mul_le_mul_right R hd
  have hbound : 148813 < (2 ^ (14 + a) - 59049) * R := by omega
  exact fullU_exclusion 59049 (2 ^ (14 + a)) 148813 R n hRn hbound
-- Prefix-10 residual (run 707): surviving prefixes have A_10 in (10, 11, 12, 13, 14, 15), D_10 in (1024, 2048, 4096, 8192, 16384, 32768) < 59049 = P_10: no eligible bound at prefix 10. Residual count in run 707 census: 3,230 of 3,954. -/
theorem prefix10_residual (A : Nat) (hA : A = 10 ∨ A = 11 ∨ A = 12 ∨ A = 13 ∨ A = 14 ∨ A = 15) : 2 ^ A < 59049 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
