-- PrefixResidue708.lean -- run 708: m=33 pinning + prefix-11 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue707
namespace CollatzLab
theorem t_form_3706040377703682 (x : Nat) : x = 3706040377703682 * (x / 3706040377703682) + x % 3706040377703682 :=
  (Nat.div_add_mod x 3706040377703682).symm
theorem pin33_t_form (x G : Nat)
    (hpin : G % 5559060566555523 = (2 ^ (x % 3706040377703682)) % 5559060566555523) :
    G % 5559060566555523 = (2 ^ (x % 3706040377703682)) % 5559060566555523 ∧ x = 3706040377703682 * (x / 3706040377703682) + x % 3706040377703682 :=
  ⟨hpin, t_form_3706040377703682 x⟩
theorem gap_ratio31 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 31 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 30 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 30 <= y)
  have h2 : (3 : Nat) ^ 30 = 205891132094649 := by decide
  have h10 : 205891132094649 <= 3 ^ y := by omega
  rw [h]; omega
-- Prefix-11 exclusion, case 1111111111 with a11>=9 (run 708): P_11=177147, D_11=2^(10+a)>=524288, S_11=175099. (D_11-177147)*n <= 175099 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>175099. -/
theorem prefix11_excl_1111111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (10 + a) - 177147) * n <= 175099) := by
  have hD : (524288 : Nat) <= 2 ^ (10 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (10 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 10 + a)
  have hd : 347141 <= 2 ^ (10 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (10 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 175099 < (2 ^ (10 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (10 + a)) 175099 R n hRn hbound
-- Prefix-11 exclusion, case 1111111112 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=176123. (D_11-177147)*n <= 176123 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>176123. -/
theorem prefix11_excl_1111111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 176123) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 176123 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 176123 R n hRn hbound
-- Prefix-11 exclusion, case 1111111113 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=178171. (D_11-177147)*n <= 178171 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>178171. -/
theorem prefix11_excl_1111111113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 178171) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 178171 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 178171 R n hRn hbound
-- Prefix-11 exclusion, case 1111111114 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=182267. (D_11-177147)*n <= 182267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>182267. -/
theorem prefix11_excl_1111111114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 182267) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 182267 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 182267 R n hRn hbound
-- Prefix-11 exclusion, case 1111111115 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=190459. (D_11-177147)*n <= 190459 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>190459. -/
theorem prefix11_excl_1111111115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 190459) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 190459 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 190459 R n hRn hbound
-- Prefix-11 exclusion, case 1111111116 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=206843. (D_11-177147)*n <= 206843 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>206843. -/
theorem prefix11_excl_1111111116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 206843) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 206843 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 206843 R n hRn hbound
-- Prefix-11 exclusion, case 1111111121 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=177659. (D_11-177147)*n <= 177659 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>177659. -/
theorem prefix11_excl_1111111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 177659) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 177659 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 177659 R n hRn hbound
-- Prefix-11 exclusion, case 1111111122 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=179707. (D_11-177147)*n <= 179707 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>179707. -/
theorem prefix11_excl_1111111122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 179707) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 179707 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 179707 R n hRn hbound
-- Prefix-11 exclusion, case 1111111123 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=183803. (D_11-177147)*n <= 183803 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>183803. -/
theorem prefix11_excl_1111111123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 183803) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 183803 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 183803 R n hRn hbound
-- Prefix-11 exclusion, case 1111111124 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=191995. (D_11-177147)*n <= 191995 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>191995. -/
theorem prefix11_excl_1111111124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 191995) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 191995 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 191995 R n hRn hbound
-- Prefix-11 exclusion, case 1111111125 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=208379. (D_11-177147)*n <= 208379 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>208379. -/
theorem prefix11_excl_1111111125 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 208379) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 208379 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 208379 R n hRn hbound
-- Prefix-11 exclusion, case 1111111131 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=182779. (D_11-177147)*n <= 182779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>182779. -/
theorem prefix11_excl_1111111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 182779) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 182779 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 182779 R n hRn hbound
-- Prefix-11 exclusion, case 1111111132 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=186875. (D_11-177147)*n <= 186875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>186875. -/
theorem prefix11_excl_1111111132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 186875) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 186875 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 186875 R n hRn hbound
-- Prefix-11 exclusion, case 1111111133 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=195067. (D_11-177147)*n <= 195067 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>195067. -/
theorem prefix11_excl_1111111133 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 195067) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 195067 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 195067 R n hRn hbound
-- Prefix-11 exclusion, case 1111111134 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=211451. (D_11-177147)*n <= 211451 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>211451. -/
theorem prefix11_excl_1111111134 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 211451) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 211451 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 211451 R n hRn hbound
-- Prefix-11 exclusion, case 1111111141 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=193019. (D_11-177147)*n <= 193019 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>193019. -/
theorem prefix11_excl_1111111141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 193019) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 193019 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 193019 R n hRn hbound
-- Prefix-11 exclusion, case 1111111142 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=201211. (D_11-177147)*n <= 201211 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>201211. -/
theorem prefix11_excl_1111111142 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 201211) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 201211 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 201211 R n hRn hbound
-- Prefix-11 exclusion, case 1111111143 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=217595. (D_11-177147)*n <= 217595 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217595. -/
theorem prefix11_excl_1111111143 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 217595) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217595 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 217595 R n hRn hbound
-- Prefix-11 exclusion, case 1111111151 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=213499. (D_11-177147)*n <= 213499 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>213499. -/
theorem prefix11_excl_1111111151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 213499) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 213499 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 213499 R n hRn hbound
-- Prefix-11 exclusion, case 1111111152 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=229883. (D_11-177147)*n <= 229883 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>229883. -/
theorem prefix11_excl_1111111152 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 229883) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 229883 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 229883 R n hRn hbound
-- Prefix-11 exclusion, case 1111111161 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=254459. (D_11-177147)*n <= 254459 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254459. -/
theorem prefix11_excl_1111111161 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 254459) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254459 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 254459 R n hRn hbound
-- Prefix-11 exclusion, case 1111111211 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=179963. (D_11-177147)*n <= 179963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>179963. -/
theorem prefix11_excl_1111111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 179963) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 179963 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 179963 R n hRn hbound
-- Prefix-11 exclusion, case 1111111212 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=182011. (D_11-177147)*n <= 182011 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>182011. -/
theorem prefix11_excl_1111111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 182011) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 182011 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 182011 R n hRn hbound
-- Prefix-11 exclusion, case 1111111213 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=186107. (D_11-177147)*n <= 186107 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>186107. -/
theorem prefix11_excl_1111111213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 186107) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 186107 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 186107 R n hRn hbound
-- Prefix-11 exclusion, case 1111111214 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=194299. (D_11-177147)*n <= 194299 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>194299. -/
theorem prefix11_excl_1111111214 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 194299) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 194299 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 194299 R n hRn hbound
-- Prefix-11 exclusion, case 1111111215 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=210683. (D_11-177147)*n <= 210683 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>210683. -/
theorem prefix11_excl_1111111215 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 210683) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 210683 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 210683 R n hRn hbound
-- Prefix-11 exclusion, case 1111111221 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=185083. (D_11-177147)*n <= 185083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>185083. -/
theorem prefix11_excl_1111111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 185083) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 185083 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 185083 R n hRn hbound
-- Prefix-11 exclusion, case 1111111222 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=189179. (D_11-177147)*n <= 189179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>189179. -/
theorem prefix11_excl_1111111222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 189179) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 189179 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 189179 R n hRn hbound
-- Prefix-11 exclusion, case 1111111223 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=197371. (D_11-177147)*n <= 197371 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>197371. -/
theorem prefix11_excl_1111111223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 197371) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 197371 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 197371 R n hRn hbound
-- Prefix-11 exclusion, case 1111111224 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=213755. (D_11-177147)*n <= 213755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>213755. -/
theorem prefix11_excl_1111111224 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 213755) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 213755 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 213755 R n hRn hbound
-- Prefix-11 exclusion, case 1111111231 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=195323. (D_11-177147)*n <= 195323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>195323. -/
theorem prefix11_excl_1111111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 195323) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 195323 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 195323 R n hRn hbound
-- Prefix-11 exclusion, case 1111111232 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=203515. (D_11-177147)*n <= 203515 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>203515. -/
theorem prefix11_excl_1111111232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 203515) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 203515 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 203515 R n hRn hbound
-- Prefix-11 exclusion, case 1111111233 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=219899. (D_11-177147)*n <= 219899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>219899. -/
theorem prefix11_excl_1111111233 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 219899) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 219899 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 219899 R n hRn hbound
-- Prefix-11 exclusion, case 1111111241 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=215803. (D_11-177147)*n <= 215803 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>215803. -/
theorem prefix11_excl_1111111241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 215803) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 215803 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 215803 R n hRn hbound
-- Prefix-11 exclusion, case 1111111242 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=232187. (D_11-177147)*n <= 232187 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>232187. -/
theorem prefix11_excl_1111111242 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 232187) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 232187 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 232187 R n hRn hbound
-- Prefix-11 exclusion, case 1111111251 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=256763. (D_11-177147)*n <= 256763 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>256763. -/
theorem prefix11_excl_1111111251 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 256763) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 256763 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 256763 R n hRn hbound
-- Prefix-11 exclusion, case 1111111311 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=189691. (D_11-177147)*n <= 189691 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>189691. -/
theorem prefix11_excl_1111111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 189691) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 189691 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 189691 R n hRn hbound
-- Prefix-11 exclusion, case 1111111312 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=193787. (D_11-177147)*n <= 193787 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>193787. -/
theorem prefix11_excl_1111111312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 193787) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 193787 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 193787 R n hRn hbound
-- Prefix-11 exclusion, case 1111111313 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=201979. (D_11-177147)*n <= 201979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>201979. -/
theorem prefix11_excl_1111111313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 201979) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 201979 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 201979 R n hRn hbound
-- Prefix-11 exclusion, case 1111111314 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=218363. (D_11-177147)*n <= 218363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>218363. -/
theorem prefix11_excl_1111111314 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 218363) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 218363 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 218363 R n hRn hbound
-- Prefix-11 exclusion, case 1111111321 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=199931. (D_11-177147)*n <= 199931 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>199931. -/
theorem prefix11_excl_1111111321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 199931) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 199931 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 199931 R n hRn hbound
-- Prefix-11 exclusion, case 1111111322 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=208123. (D_11-177147)*n <= 208123 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>208123. -/
theorem prefix11_excl_1111111322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 208123) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 208123 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 208123 R n hRn hbound
-- Prefix-11 exclusion, case 1111111323 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=224507. (D_11-177147)*n <= 224507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>224507. -/
theorem prefix11_excl_1111111323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 224507) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 224507 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 224507 R n hRn hbound
-- Prefix-11 exclusion, case 1111111331 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=220411. (D_11-177147)*n <= 220411 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>220411. -/
theorem prefix11_excl_1111111331 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 220411) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 220411 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 220411 R n hRn hbound
-- Prefix-11 exclusion, case 1111111332 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=236795. (D_11-177147)*n <= 236795 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>236795. -/
theorem prefix11_excl_1111111332 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 236795) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 236795 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 236795 R n hRn hbound
-- Prefix-11 exclusion, case 1111111341 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=261371. (D_11-177147)*n <= 261371 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>261371. -/
theorem prefix11_excl_1111111341 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 261371) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 261371 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 261371 R n hRn hbound
-- Prefix-11 exclusion, case 1111111411 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=209147. (D_11-177147)*n <= 209147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>209147. -/
theorem prefix11_excl_1111111411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 209147) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 209147 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 209147 R n hRn hbound
-- Prefix-11 exclusion, case 1111111412 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=217339. (D_11-177147)*n <= 217339 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217339. -/
theorem prefix11_excl_1111111412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 217339) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217339 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 217339 R n hRn hbound
-- Prefix-11 exclusion, case 1111111413 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=233723. (D_11-177147)*n <= 233723 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>233723. -/
theorem prefix11_excl_1111111413 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 233723) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 233723 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 233723 R n hRn hbound
-- Prefix-11 exclusion, case 1111111421 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=229627. (D_11-177147)*n <= 229627 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>229627. -/
theorem prefix11_excl_1111111421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 229627) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 229627 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 229627 R n hRn hbound
-- Prefix-11 exclusion, case 1111111422 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=246011. (D_11-177147)*n <= 246011 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>246011. -/
theorem prefix11_excl_1111111422 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 246011) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 246011 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 246011 R n hRn hbound
-- Prefix-11 exclusion, case 1111111431 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=270587. (D_11-177147)*n <= 270587 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270587. -/
theorem prefix11_excl_1111111431 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 270587) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270587 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 270587 R n hRn hbound
-- Prefix-11 exclusion, case 1111111511 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=248059. (D_11-177147)*n <= 248059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>248059. -/
theorem prefix11_excl_1111111511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 248059) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 248059 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 248059 R n hRn hbound
-- Prefix-11 exclusion, case 1111111512 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=264443. (D_11-177147)*n <= 264443 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>264443. -/
theorem prefix11_excl_1111111512 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 264443) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 264443 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 264443 R n hRn hbound
-- Prefix-11 exclusion, case 1111111521 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=289019. (D_11-177147)*n <= 289019 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>289019. -/
theorem prefix11_excl_1111111521 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 289019) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 289019 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 289019 R n hRn hbound
-- Prefix-11 exclusion, case 1111112111 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=183419. (D_11-177147)*n <= 183419 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>183419. -/
theorem prefix11_excl_1111112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 183419) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 183419 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 183419 R n hRn hbound
-- Prefix-11 exclusion, case 1111112112 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=185467. (D_11-177147)*n <= 185467 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>185467. -/
theorem prefix11_excl_1111112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 185467) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 185467 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 185467 R n hRn hbound
-- Prefix-11 exclusion, case 1111112113 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=189563. (D_11-177147)*n <= 189563 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>189563. -/
theorem prefix11_excl_1111112113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 189563) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 189563 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 189563 R n hRn hbound
-- Prefix-11 exclusion, case 1111112114 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=197755. (D_11-177147)*n <= 197755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>197755. -/
theorem prefix11_excl_1111112114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 197755) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 197755 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 197755 R n hRn hbound
-- Prefix-11 exclusion, case 1111112115 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=214139. (D_11-177147)*n <= 214139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>214139. -/
theorem prefix11_excl_1111112115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 214139) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 214139 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 214139 R n hRn hbound
-- Prefix-11 exclusion, case 1111112121 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=188539. (D_11-177147)*n <= 188539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>188539. -/
theorem prefix11_excl_1111112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 188539) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 188539 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 188539 R n hRn hbound
-- Prefix-11 exclusion, case 1111112122 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=192635. (D_11-177147)*n <= 192635 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>192635. -/
theorem prefix11_excl_1111112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 192635) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 192635 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 192635 R n hRn hbound
-- Prefix-11 exclusion, case 1111112123 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=200827. (D_11-177147)*n <= 200827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>200827. -/
theorem prefix11_excl_1111112123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 200827) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 200827 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 200827 R n hRn hbound
-- Prefix-11 exclusion, case 1111112124 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=217211. (D_11-177147)*n <= 217211 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217211. -/
theorem prefix11_excl_1111112124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 217211) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217211 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 217211 R n hRn hbound
-- Prefix-11 exclusion, case 1111112131 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=198779. (D_11-177147)*n <= 198779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>198779. -/
theorem prefix11_excl_1111112131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 198779) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 198779 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 198779 R n hRn hbound
-- Prefix-11 exclusion, case 1111112132 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=206971. (D_11-177147)*n <= 206971 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>206971. -/
theorem prefix11_excl_1111112132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 206971) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 206971 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 206971 R n hRn hbound
-- Prefix-11 exclusion, case 1111112133 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=223355. (D_11-177147)*n <= 223355 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>223355. -/
theorem prefix11_excl_1111112133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 223355) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 223355 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 223355 R n hRn hbound
-- Prefix-11 exclusion, case 1111112141 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=219259. (D_11-177147)*n <= 219259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>219259. -/
theorem prefix11_excl_1111112141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 219259) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 219259 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 219259 R n hRn hbound
-- Prefix-11 exclusion, case 1111112142 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=235643. (D_11-177147)*n <= 235643 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>235643. -/
theorem prefix11_excl_1111112142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 235643) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 235643 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 235643 R n hRn hbound
-- Prefix-11 exclusion, case 1111112151 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=260219. (D_11-177147)*n <= 260219 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>260219. -/
theorem prefix11_excl_1111112151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 260219) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 260219 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 260219 R n hRn hbound
-- Prefix-11 exclusion, case 1111112211 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=193147. (D_11-177147)*n <= 193147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>193147. -/
theorem prefix11_excl_1111112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 193147) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 193147 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 193147 R n hRn hbound
-- Prefix-11 exclusion, case 1111112212 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=197243. (D_11-177147)*n <= 197243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>197243. -/
theorem prefix11_excl_1111112212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 197243) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 197243 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 197243 R n hRn hbound
-- Prefix-11 exclusion, case 1111112213 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=205435. (D_11-177147)*n <= 205435 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>205435. -/
theorem prefix11_excl_1111112213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 205435) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 205435 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 205435 R n hRn hbound
-- Prefix-11 exclusion, case 1111112214 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=221819. (D_11-177147)*n <= 221819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>221819. -/
theorem prefix11_excl_1111112214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 221819) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 221819 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 221819 R n hRn hbound
-- Prefix-11 exclusion, case 1111112221 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=203387. (D_11-177147)*n <= 203387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>203387. -/
theorem prefix11_excl_1111112221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 203387) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 203387 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 203387 R n hRn hbound
-- Prefix-11 exclusion, case 1111112222 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=211579. (D_11-177147)*n <= 211579 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>211579. -/
theorem prefix11_excl_1111112222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 211579) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 211579 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 211579 R n hRn hbound
-- Prefix-11 exclusion, case 1111112223 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=227963. (D_11-177147)*n <= 227963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>227963. -/
theorem prefix11_excl_1111112223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 227963) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 227963 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 227963 R n hRn hbound
-- Prefix-11 exclusion, case 1111112231 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=223867. (D_11-177147)*n <= 223867 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>223867. -/
theorem prefix11_excl_1111112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 223867) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 223867 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 223867 R n hRn hbound
-- Prefix-11 exclusion, case 1111112232 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=240251. (D_11-177147)*n <= 240251 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>240251. -/
theorem prefix11_excl_1111112232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 240251) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 240251 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 240251 R n hRn hbound
-- Prefix-11 exclusion, case 1111112241 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=264827. (D_11-177147)*n <= 264827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>264827. -/
theorem prefix11_excl_1111112241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 264827) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 264827 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 264827 R n hRn hbound
-- Prefix-11 exclusion, case 1111112311 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=212603. (D_11-177147)*n <= 212603 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>212603. -/
theorem prefix11_excl_1111112311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 212603) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 212603 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 212603 R n hRn hbound
-- Prefix-11 exclusion, case 1111112312 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=220795. (D_11-177147)*n <= 220795 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>220795. -/
theorem prefix11_excl_1111112312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 220795) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 220795 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 220795 R n hRn hbound
-- Prefix-11 exclusion, case 1111112313 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=237179. (D_11-177147)*n <= 237179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>237179. -/
theorem prefix11_excl_1111112313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 237179) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 237179 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 237179 R n hRn hbound
-- Prefix-11 exclusion, case 1111112321 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=233083. (D_11-177147)*n <= 233083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>233083. -/
theorem prefix11_excl_1111112321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 233083) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 233083 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 233083 R n hRn hbound
-- Prefix-11 exclusion, case 1111112322 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=249467. (D_11-177147)*n <= 249467 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>249467. -/
theorem prefix11_excl_1111112322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 249467) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 249467 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 249467 R n hRn hbound
-- Prefix-11 exclusion, case 1111112331 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=274043. (D_11-177147)*n <= 274043 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>274043. -/
theorem prefix11_excl_1111112331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 274043) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 274043 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 274043 R n hRn hbound
-- Prefix-11 exclusion, case 1111112411 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=251515. (D_11-177147)*n <= 251515 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>251515. -/
theorem prefix11_excl_1111112411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 251515) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 251515 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 251515 R n hRn hbound
-- Prefix-11 exclusion, case 1111112412 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=267899. (D_11-177147)*n <= 267899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>267899. -/
theorem prefix11_excl_1111112412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 267899) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 267899 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 267899 R n hRn hbound
-- Prefix-11 exclusion, case 1111112421 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=292475. (D_11-177147)*n <= 292475 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292475. -/
theorem prefix11_excl_1111112421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 292475) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292475 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 292475 R n hRn hbound
-- Prefix-11 exclusion, case 1111113111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=200059. (D_11-177147)*n <= 200059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>200059. -/
theorem prefix11_excl_1111113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 200059) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 200059 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 200059 R n hRn hbound
-- Prefix-11 exclusion, case 1111113112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=204155. (D_11-177147)*n <= 204155 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>204155. -/
theorem prefix11_excl_1111113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 204155) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 204155 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 204155 R n hRn hbound
-- Prefix-11 exclusion, case 1111113113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=212347. (D_11-177147)*n <= 212347 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>212347. -/
theorem prefix11_excl_1111113113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 212347) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 212347 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 212347 R n hRn hbound
-- Prefix-11 exclusion, case 1111113114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=228731. (D_11-177147)*n <= 228731 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>228731. -/
theorem prefix11_excl_1111113114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 228731) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 228731 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 228731 R n hRn hbound
-- Prefix-11 exclusion, case 1111113121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=210299. (D_11-177147)*n <= 210299 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>210299. -/
theorem prefix11_excl_1111113121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 210299) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 210299 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 210299 R n hRn hbound
-- Prefix-11 exclusion, case 1111113122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=218491. (D_11-177147)*n <= 218491 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>218491. -/
theorem prefix11_excl_1111113122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 218491) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 218491 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 218491 R n hRn hbound
-- Prefix-11 exclusion, case 1111113123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=234875. (D_11-177147)*n <= 234875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>234875. -/
theorem prefix11_excl_1111113123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 234875) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 234875 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 234875 R n hRn hbound
-- Prefix-11 exclusion, case 1111113131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=230779. (D_11-177147)*n <= 230779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>230779. -/
theorem prefix11_excl_1111113131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 230779) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 230779 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 230779 R n hRn hbound
-- Prefix-11 exclusion, case 1111113132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=247163. (D_11-177147)*n <= 247163 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>247163. -/
theorem prefix11_excl_1111113132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 247163) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 247163 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 247163 R n hRn hbound
-- Prefix-11 exclusion, case 1111113141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=271739. (D_11-177147)*n <= 271739 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>271739. -/
theorem prefix11_excl_1111113141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 271739) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 271739 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 271739 R n hRn hbound
-- Prefix-11 exclusion, case 1111113211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=219515. (D_11-177147)*n <= 219515 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>219515. -/
theorem prefix11_excl_1111113211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 219515) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 219515 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 219515 R n hRn hbound
-- Prefix-11 exclusion, case 1111113212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=227707. (D_11-177147)*n <= 227707 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>227707. -/
theorem prefix11_excl_1111113212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 227707) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 227707 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 227707 R n hRn hbound
-- Prefix-11 exclusion, case 1111113213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=244091. (D_11-177147)*n <= 244091 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>244091. -/
theorem prefix11_excl_1111113213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 244091) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 244091 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 244091 R n hRn hbound
-- Prefix-11 exclusion, case 1111113221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=239995. (D_11-177147)*n <= 239995 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>239995. -/
theorem prefix11_excl_1111113221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 239995) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 239995 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 239995 R n hRn hbound
-- Prefix-11 exclusion, case 1111113222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=256379. (D_11-177147)*n <= 256379 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>256379. -/
theorem prefix11_excl_1111113222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 256379) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 256379 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 256379 R n hRn hbound
-- Prefix-11 exclusion, case 1111113231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=280955. (D_11-177147)*n <= 280955 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>280955. -/
theorem prefix11_excl_1111113231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 280955) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 280955 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 280955 R n hRn hbound
-- Prefix-11 exclusion, case 1111113311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=258427. (D_11-177147)*n <= 258427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>258427. -/
theorem prefix11_excl_1111113311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 258427) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 258427 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 258427 R n hRn hbound
-- Prefix-11 exclusion, case 1111113312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=274811. (D_11-177147)*n <= 274811 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>274811. -/
theorem prefix11_excl_1111113312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 274811) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 274811 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 274811 R n hRn hbound
-- Prefix-11 exclusion, case 1111113321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=299387. (D_11-177147)*n <= 299387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>299387. -/
theorem prefix11_excl_1111113321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 299387) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 299387 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 299387 R n hRn hbound
-- Prefix-11 exclusion, case 1111114111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=233339. (D_11-177147)*n <= 233339 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>233339. -/
theorem prefix11_excl_1111114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 233339) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 233339 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 233339 R n hRn hbound
-- Prefix-11 exclusion, case 1111114112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=241531. (D_11-177147)*n <= 241531 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>241531. -/
theorem prefix11_excl_1111114112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 241531) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 241531 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 241531 R n hRn hbound
-- Prefix-11 exclusion, case 1111114113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=257915. (D_11-177147)*n <= 257915 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>257915. -/
theorem prefix11_excl_1111114113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 257915) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 257915 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 257915 R n hRn hbound
-- Prefix-11 exclusion, case 1111114121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=253819. (D_11-177147)*n <= 253819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>253819. -/
theorem prefix11_excl_1111114121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 253819) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 253819 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 253819 R n hRn hbound
-- Prefix-11 exclusion, case 1111114122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=270203. (D_11-177147)*n <= 270203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270203. -/
theorem prefix11_excl_1111114122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 270203) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270203 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 270203 R n hRn hbound
-- Prefix-11 exclusion, case 1111114131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=294779. (D_11-177147)*n <= 294779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>294779. -/
theorem prefix11_excl_1111114131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 294779) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 294779 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 294779 R n hRn hbound
-- Prefix-11 exclusion, case 1111114211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=272251. (D_11-177147)*n <= 272251 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>272251. -/
theorem prefix11_excl_1111114211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 272251) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 272251 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 272251 R n hRn hbound
-- Prefix-11 exclusion, case 1111114212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=288635. (D_11-177147)*n <= 288635 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>288635. -/
theorem prefix11_excl_1111114212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 288635) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 288635 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 288635 R n hRn hbound
-- Prefix-11 exclusion, case 1111114221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=313211. (D_11-177147)*n <= 313211 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313211. -/
theorem prefix11_excl_1111114221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 313211) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313211 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 313211 R n hRn hbound
-- Prefix-11 exclusion, case 1111115111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=299899. (D_11-177147)*n <= 299899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>299899. -/
theorem prefix11_excl_1111115111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 299899) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 299899 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 299899 R n hRn hbound
-- Prefix-11 exclusion, case 1111115112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=316283. (D_11-177147)*n <= 316283 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>316283. -/
theorem prefix11_excl_1111115112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 316283) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 316283 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 316283 R n hRn hbound
-- Prefix-11 exclusion, case 1111115121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=340859. (D_11-177147)*n <= 340859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>340859. -/
theorem prefix11_excl_1111115121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 340859) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 340859 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 340859 R n hRn hbound
-- Prefix-11 exclusion, case 1111121111 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=188603. (D_11-177147)*n <= 188603 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>188603. -/
theorem prefix11_excl_1111121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 188603) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 188603 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 188603 R n hRn hbound
-- Prefix-11 exclusion, case 1111121112 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=190651. (D_11-177147)*n <= 190651 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>190651. -/
theorem prefix11_excl_1111121112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 190651) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 190651 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 190651 R n hRn hbound
-- Prefix-11 exclusion, case 1111121113 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=194747. (D_11-177147)*n <= 194747 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>194747. -/
theorem prefix11_excl_1111121113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 194747) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 194747 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 194747 R n hRn hbound
-- Prefix-11 exclusion, case 1111121114 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=202939. (D_11-177147)*n <= 202939 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>202939. -/
theorem prefix11_excl_1111121114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 202939) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 202939 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 202939 R n hRn hbound
-- Prefix-11 exclusion, case 1111121115 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=219323. (D_11-177147)*n <= 219323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>219323. -/
theorem prefix11_excl_1111121115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 219323) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 219323 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 219323 R n hRn hbound
-- Prefix-11 exclusion, case 1111121121 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=193723. (D_11-177147)*n <= 193723 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>193723. -/
theorem prefix11_excl_1111121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 193723) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 193723 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 193723 R n hRn hbound
-- Prefix-11 exclusion, case 1111121122 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=197819. (D_11-177147)*n <= 197819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>197819. -/
theorem prefix11_excl_1111121122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 197819) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 197819 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 197819 R n hRn hbound
-- Prefix-11 exclusion, case 1111121123 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=206011. (D_11-177147)*n <= 206011 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>206011. -/
theorem prefix11_excl_1111121123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 206011) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 206011 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 206011 R n hRn hbound
-- Prefix-11 exclusion, case 1111121124 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=222395. (D_11-177147)*n <= 222395 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>222395. -/
theorem prefix11_excl_1111121124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 222395) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 222395 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 222395 R n hRn hbound
-- Prefix-11 exclusion, case 1111121131 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=203963. (D_11-177147)*n <= 203963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>203963. -/
theorem prefix11_excl_1111121131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 203963) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 203963 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 203963 R n hRn hbound
-- Prefix-11 exclusion, case 1111121132 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=212155. (D_11-177147)*n <= 212155 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>212155. -/
theorem prefix11_excl_1111121132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 212155) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 212155 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 212155 R n hRn hbound
-- Prefix-11 exclusion, case 1111121133 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=228539. (D_11-177147)*n <= 228539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>228539. -/
theorem prefix11_excl_1111121133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 228539) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 228539 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 228539 R n hRn hbound
-- Prefix-11 exclusion, case 1111121141 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=224443. (D_11-177147)*n <= 224443 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>224443. -/
theorem prefix11_excl_1111121141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 224443) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 224443 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 224443 R n hRn hbound
-- Prefix-11 exclusion, case 1111121142 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=240827. (D_11-177147)*n <= 240827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>240827. -/
theorem prefix11_excl_1111121142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 240827) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 240827 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 240827 R n hRn hbound
-- Prefix-11 exclusion, case 1111121151 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=265403. (D_11-177147)*n <= 265403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>265403. -/
theorem prefix11_excl_1111121151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 265403) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 265403 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 265403 R n hRn hbound
-- Prefix-11 exclusion, case 1111121211 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=198331. (D_11-177147)*n <= 198331 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>198331. -/
theorem prefix11_excl_1111121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 198331) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 198331 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 198331 R n hRn hbound
-- Prefix-11 exclusion, case 1111121212 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=202427. (D_11-177147)*n <= 202427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>202427. -/
theorem prefix11_excl_1111121212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 202427) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 202427 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 202427 R n hRn hbound
-- Prefix-11 exclusion, case 1111121213 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=210619. (D_11-177147)*n <= 210619 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>210619. -/
theorem prefix11_excl_1111121213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 210619) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 210619 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 210619 R n hRn hbound
-- Prefix-11 exclusion, case 1111121214 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=227003. (D_11-177147)*n <= 227003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>227003. -/
theorem prefix11_excl_1111121214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 227003) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 227003 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 227003 R n hRn hbound
-- Prefix-11 exclusion, case 1111121221 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=208571. (D_11-177147)*n <= 208571 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>208571. -/
theorem prefix11_excl_1111121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 208571) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 208571 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 208571 R n hRn hbound
-- Prefix-11 exclusion, case 1111121222 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=216763. (D_11-177147)*n <= 216763 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>216763. -/
theorem prefix11_excl_1111121222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 216763) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 216763 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 216763 R n hRn hbound
-- Prefix-11 exclusion, case 1111121223 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=233147. (D_11-177147)*n <= 233147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>233147. -/
theorem prefix11_excl_1111121223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 233147) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 233147 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 233147 R n hRn hbound
-- Prefix-11 exclusion, case 1111121231 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=229051. (D_11-177147)*n <= 229051 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>229051. -/
theorem prefix11_excl_1111121231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 229051) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 229051 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 229051 R n hRn hbound
-- Prefix-11 exclusion, case 1111121232 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=245435. (D_11-177147)*n <= 245435 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>245435. -/
theorem prefix11_excl_1111121232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 245435) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 245435 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 245435 R n hRn hbound
-- Prefix-11 exclusion, case 1111121241 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=270011. (D_11-177147)*n <= 270011 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270011. -/
theorem prefix11_excl_1111121241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 270011) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270011 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 270011 R n hRn hbound
-- Prefix-11 exclusion, case 1111121311 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=217787. (D_11-177147)*n <= 217787 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217787. -/
theorem prefix11_excl_1111121311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 217787) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217787 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 217787 R n hRn hbound
-- Prefix-11 exclusion, case 1111121312 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=225979. (D_11-177147)*n <= 225979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>225979. -/
theorem prefix11_excl_1111121312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 225979) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 225979 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 225979 R n hRn hbound
-- Prefix-11 exclusion, case 1111121313 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=242363. (D_11-177147)*n <= 242363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>242363. -/
theorem prefix11_excl_1111121313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 242363) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 242363 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 242363 R n hRn hbound
-- Prefix-11 exclusion, case 1111121321 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=238267. (D_11-177147)*n <= 238267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>238267. -/
theorem prefix11_excl_1111121321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 238267) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 238267 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 238267 R n hRn hbound
-- Prefix-11 exclusion, case 1111121322 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=254651. (D_11-177147)*n <= 254651 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254651. -/
theorem prefix11_excl_1111121322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 254651) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254651 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 254651 R n hRn hbound
-- Prefix-11 exclusion, case 1111121331 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=279227. (D_11-177147)*n <= 279227 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>279227. -/
theorem prefix11_excl_1111121331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 279227) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 279227 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 279227 R n hRn hbound
-- Prefix-11 exclusion, case 1111121411 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=256699. (D_11-177147)*n <= 256699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>256699. -/
theorem prefix11_excl_1111121411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 256699) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 256699 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 256699 R n hRn hbound
-- Prefix-11 exclusion, case 1111121412 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=273083. (D_11-177147)*n <= 273083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>273083. -/
theorem prefix11_excl_1111121412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 273083) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 273083 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 273083 R n hRn hbound
-- Prefix-11 exclusion, case 1111121421 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=297659. (D_11-177147)*n <= 297659 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>297659. -/
theorem prefix11_excl_1111121421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 297659) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 297659 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 297659 R n hRn hbound
-- Prefix-11 exclusion, case 1111122111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=205243. (D_11-177147)*n <= 205243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>205243. -/
theorem prefix11_excl_1111122111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 205243) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 205243 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 205243 R n hRn hbound
-- Prefix-11 exclusion, case 1111122112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=209339. (D_11-177147)*n <= 209339 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>209339. -/
theorem prefix11_excl_1111122112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 209339) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 209339 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 209339 R n hRn hbound
-- Prefix-11 exclusion, case 1111122113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=217531. (D_11-177147)*n <= 217531 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217531. -/
theorem prefix11_excl_1111122113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 217531) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217531 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 217531 R n hRn hbound
-- Prefix-11 exclusion, case 1111122114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=233915. (D_11-177147)*n <= 233915 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>233915. -/
theorem prefix11_excl_1111122114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 233915) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 233915 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 233915 R n hRn hbound
-- Prefix-11 exclusion, case 1111122121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=215483. (D_11-177147)*n <= 215483 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>215483. -/
theorem prefix11_excl_1111122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 215483) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 215483 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 215483 R n hRn hbound
-- Prefix-11 exclusion, case 1111122122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=223675. (D_11-177147)*n <= 223675 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>223675. -/
theorem prefix11_excl_1111122122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 223675) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 223675 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 223675 R n hRn hbound
-- Prefix-11 exclusion, case 1111122123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=240059. (D_11-177147)*n <= 240059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>240059. -/
theorem prefix11_excl_1111122123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 240059) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 240059 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 240059 R n hRn hbound
-- Prefix-11 exclusion, case 1111122131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=235963. (D_11-177147)*n <= 235963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>235963. -/
theorem prefix11_excl_1111122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 235963) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 235963 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 235963 R n hRn hbound
-- Prefix-11 exclusion, case 1111122132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=252347. (D_11-177147)*n <= 252347 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>252347. -/
theorem prefix11_excl_1111122132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 252347) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 252347 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 252347 R n hRn hbound
-- Prefix-11 exclusion, case 1111122141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=276923. (D_11-177147)*n <= 276923 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>276923. -/
theorem prefix11_excl_1111122141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 276923) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 276923 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 276923 R n hRn hbound
-- Prefix-11 exclusion, case 1111122211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=224699. (D_11-177147)*n <= 224699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>224699. -/
theorem prefix11_excl_1111122211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 224699) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 224699 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 224699 R n hRn hbound
-- Prefix-11 exclusion, case 1111122212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=232891. (D_11-177147)*n <= 232891 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>232891. -/
theorem prefix11_excl_1111122212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 232891) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 232891 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 232891 R n hRn hbound
-- Prefix-11 exclusion, case 1111122213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=249275. (D_11-177147)*n <= 249275 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>249275. -/
theorem prefix11_excl_1111122213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 249275) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 249275 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 249275 R n hRn hbound
-- Prefix-11 exclusion, case 1111122221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=245179. (D_11-177147)*n <= 245179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>245179. -/
theorem prefix11_excl_1111122221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 245179) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 245179 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 245179 R n hRn hbound
-- Prefix-11 exclusion, case 1111122222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=261563. (D_11-177147)*n <= 261563 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>261563. -/
theorem prefix11_excl_1111122222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 261563) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 261563 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 261563 R n hRn hbound
-- Prefix-11 exclusion, case 1111122231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=286139. (D_11-177147)*n <= 286139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>286139. -/
theorem prefix11_excl_1111122231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 286139) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 286139 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 286139 R n hRn hbound
-- Prefix-11 exclusion, case 1111122311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=263611. (D_11-177147)*n <= 263611 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>263611. -/
theorem prefix11_excl_1111122311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 263611) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 263611 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 263611 R n hRn hbound
-- Prefix-11 exclusion, case 1111122312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=279995. (D_11-177147)*n <= 279995 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>279995. -/
theorem prefix11_excl_1111122312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 279995) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 279995 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 279995 R n hRn hbound
-- Prefix-11 exclusion, case 1111122321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=304571. (D_11-177147)*n <= 304571 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304571. -/
theorem prefix11_excl_1111122321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 304571) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304571 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 304571 R n hRn hbound
-- Prefix-11 exclusion, case 1111123111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=238523. (D_11-177147)*n <= 238523 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>238523. -/
theorem prefix11_excl_1111123111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 238523) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 238523 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 238523 R n hRn hbound
-- Prefix-11 exclusion, case 1111123112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=246715. (D_11-177147)*n <= 246715 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>246715. -/
theorem prefix11_excl_1111123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 246715) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 246715 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 246715 R n hRn hbound
-- Prefix-11 exclusion, case 1111123113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=263099. (D_11-177147)*n <= 263099 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>263099. -/
theorem prefix11_excl_1111123113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 263099) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 263099 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 263099 R n hRn hbound
-- Prefix-11 exclusion, case 1111123121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=259003. (D_11-177147)*n <= 259003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>259003. -/
theorem prefix11_excl_1111123121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 259003) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 259003 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 259003 R n hRn hbound
-- Prefix-11 exclusion, case 1111123122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=275387. (D_11-177147)*n <= 275387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>275387. -/
theorem prefix11_excl_1111123122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 275387) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 275387 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 275387 R n hRn hbound
-- Prefix-11 exclusion, case 1111123131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=299963. (D_11-177147)*n <= 299963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>299963. -/
theorem prefix11_excl_1111123131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 299963) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 299963 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 299963 R n hRn hbound
-- Prefix-11 exclusion, case 1111123211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=277435. (D_11-177147)*n <= 277435 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>277435. -/
theorem prefix11_excl_1111123211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 277435) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 277435 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 277435 R n hRn hbound
-- Prefix-11 exclusion, case 1111123212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=293819. (D_11-177147)*n <= 293819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>293819. -/
theorem prefix11_excl_1111123212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 293819) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 293819 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 293819 R n hRn hbound
-- Prefix-11 exclusion, case 1111123221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=318395. (D_11-177147)*n <= 318395 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>318395. -/
theorem prefix11_excl_1111123221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 318395) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 318395 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 318395 R n hRn hbound
-- Prefix-11 exclusion, case 1111124111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=305083. (D_11-177147)*n <= 305083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>305083. -/
theorem prefix11_excl_1111124111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 305083) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 305083 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 305083 R n hRn hbound
-- Prefix-11 exclusion, case 1111124112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=321467. (D_11-177147)*n <= 321467 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>321467. -/
theorem prefix11_excl_1111124112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 321467) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 321467 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 321467 R n hRn hbound
-- Prefix-11 exclusion, case 1111124121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=346043. (D_11-177147)*n <= 346043 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>346043. -/
theorem prefix11_excl_1111124121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 346043) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 346043 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 346043 R n hRn hbound
-- Prefix-11 exclusion, case 1111131111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=215611. (D_11-177147)*n <= 215611 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>215611. -/
theorem prefix11_excl_1111131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 215611) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 215611 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 215611 R n hRn hbound
-- Prefix-11 exclusion, case 1111131112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=219707. (D_11-177147)*n <= 219707 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>219707. -/
theorem prefix11_excl_1111131112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 219707) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 219707 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 219707 R n hRn hbound
-- Prefix-11 exclusion, case 1111131113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=227899. (D_11-177147)*n <= 227899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>227899. -/
theorem prefix11_excl_1111131113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 227899) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 227899 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 227899 R n hRn hbound
-- Prefix-11 exclusion, case 1111131114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=244283. (D_11-177147)*n <= 244283 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>244283. -/
theorem prefix11_excl_1111131114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 244283) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 244283 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 244283 R n hRn hbound
-- Prefix-11 exclusion, case 1111131121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=225851. (D_11-177147)*n <= 225851 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>225851. -/
theorem prefix11_excl_1111131121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 225851) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 225851 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 225851 R n hRn hbound
-- Prefix-11 exclusion, case 1111131122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=234043. (D_11-177147)*n <= 234043 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>234043. -/
theorem prefix11_excl_1111131122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 234043) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 234043 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 234043 R n hRn hbound
-- Prefix-11 exclusion, case 1111131123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=250427. (D_11-177147)*n <= 250427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>250427. -/
theorem prefix11_excl_1111131123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 250427) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 250427 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 250427 R n hRn hbound
-- Prefix-11 exclusion, case 1111131131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=246331. (D_11-177147)*n <= 246331 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>246331. -/
theorem prefix11_excl_1111131131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 246331) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 246331 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 246331 R n hRn hbound
-- Prefix-11 exclusion, case 1111131132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=262715. (D_11-177147)*n <= 262715 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>262715. -/
theorem prefix11_excl_1111131132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 262715) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 262715 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 262715 R n hRn hbound
-- Prefix-11 exclusion, case 1111131141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=287291. (D_11-177147)*n <= 287291 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287291. -/
theorem prefix11_excl_1111131141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 287291) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287291 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 287291 R n hRn hbound
-- Prefix-11 exclusion, case 1111131211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=235067. (D_11-177147)*n <= 235067 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>235067. -/
theorem prefix11_excl_1111131211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 235067) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 235067 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 235067 R n hRn hbound
-- Prefix-11 exclusion, case 1111131212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=243259. (D_11-177147)*n <= 243259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>243259. -/
theorem prefix11_excl_1111131212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 243259) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 243259 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 243259 R n hRn hbound
-- Prefix-11 exclusion, case 1111131213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=259643. (D_11-177147)*n <= 259643 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>259643. -/
theorem prefix11_excl_1111131213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 259643) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 259643 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 259643 R n hRn hbound
-- Prefix-11 exclusion, case 1111131221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=255547. (D_11-177147)*n <= 255547 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>255547. -/
theorem prefix11_excl_1111131221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 255547) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 255547 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 255547 R n hRn hbound
-- Prefix-11 exclusion, case 1111131222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=271931. (D_11-177147)*n <= 271931 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>271931. -/
theorem prefix11_excl_1111131222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 271931) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 271931 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 271931 R n hRn hbound
-- Prefix-11 exclusion, case 1111131231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=296507. (D_11-177147)*n <= 296507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296507. -/
theorem prefix11_excl_1111131231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 296507) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296507 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 296507 R n hRn hbound
-- Prefix-11 exclusion, case 1111131311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=273979. (D_11-177147)*n <= 273979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>273979. -/
theorem prefix11_excl_1111131311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 273979) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 273979 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 273979 R n hRn hbound
-- Prefix-11 exclusion, case 1111131312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=290363. (D_11-177147)*n <= 290363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>290363. -/
theorem prefix11_excl_1111131312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 290363) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 290363 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 290363 R n hRn hbound
-- Prefix-11 exclusion, case 1111131321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=314939. (D_11-177147)*n <= 314939 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>314939. -/
theorem prefix11_excl_1111131321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 314939) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 314939 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 314939 R n hRn hbound
-- Prefix-11 exclusion, case 1111132111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=248891. (D_11-177147)*n <= 248891 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>248891. -/
theorem prefix11_excl_1111132111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 248891) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 248891 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 248891 R n hRn hbound
-- Prefix-11 exclusion, case 1111132112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=257083. (D_11-177147)*n <= 257083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>257083. -/
theorem prefix11_excl_1111132112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 257083) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 257083 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 257083 R n hRn hbound
-- Prefix-11 exclusion, case 1111132113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=273467. (D_11-177147)*n <= 273467 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>273467. -/
theorem prefix11_excl_1111132113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 273467) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 273467 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 273467 R n hRn hbound
-- Prefix-11 exclusion, case 1111132121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=269371. (D_11-177147)*n <= 269371 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269371. -/
theorem prefix11_excl_1111132121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 269371) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269371 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 269371 R n hRn hbound
-- Prefix-11 exclusion, case 1111132122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=285755. (D_11-177147)*n <= 285755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>285755. -/
theorem prefix11_excl_1111132122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 285755) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 285755 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 285755 R n hRn hbound
-- Prefix-11 exclusion, case 1111132131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=310331. (D_11-177147)*n <= 310331 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>310331. -/
theorem prefix11_excl_1111132131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 310331) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 310331 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 310331 R n hRn hbound
-- Prefix-11 exclusion, case 1111132211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=287803. (D_11-177147)*n <= 287803 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287803. -/
theorem prefix11_excl_1111132211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 287803) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287803 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 287803 R n hRn hbound
-- Prefix-11 exclusion, case 1111132212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=304187. (D_11-177147)*n <= 304187 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304187. -/
theorem prefix11_excl_1111132212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 304187) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304187 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 304187 R n hRn hbound
-- Prefix-11 exclusion, case 1111132221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=328763. (D_11-177147)*n <= 328763 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>328763. -/
theorem prefix11_excl_1111132221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 328763) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 328763 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 328763 R n hRn hbound
-- Prefix-11 exclusion, case 1111133111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=315451. (D_11-177147)*n <= 315451 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>315451. -/
theorem prefix11_excl_1111133111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 315451) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 315451 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 315451 R n hRn hbound
-- Prefix-11 exclusion, case 1111133112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=331835. (D_11-177147)*n <= 331835 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>331835. -/
theorem prefix11_excl_1111133112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 331835) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 331835 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 331835 R n hRn hbound
-- Prefix-11 exclusion, case 1111133121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=356411. (D_11-177147)*n <= 356411 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>356411. -/
theorem prefix11_excl_1111133121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 356411) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 356411 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 356411 R n hRn hbound
-- Prefix-11 exclusion, case 1111141111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=269627. (D_11-177147)*n <= 269627 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269627. -/
theorem prefix11_excl_1111141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 269627) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269627 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 269627 R n hRn hbound
-- Prefix-11 exclusion, case 1111141112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=277819. (D_11-177147)*n <= 277819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>277819. -/
theorem prefix11_excl_1111141112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 277819) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 277819 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 277819 R n hRn hbound
-- Prefix-11 exclusion, case 1111141113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=294203. (D_11-177147)*n <= 294203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>294203. -/
theorem prefix11_excl_1111141113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 294203) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 294203 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 294203 R n hRn hbound
-- Prefix-11 exclusion, case 1111141121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=290107. (D_11-177147)*n <= 290107 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>290107. -/
theorem prefix11_excl_1111141121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 290107) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 290107 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 290107 R n hRn hbound
-- Prefix-11 exclusion, case 1111141122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=306491. (D_11-177147)*n <= 306491 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306491. -/
theorem prefix11_excl_1111141122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 306491) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306491 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 306491 R n hRn hbound
-- Prefix-11 exclusion, case 1111141131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=331067. (D_11-177147)*n <= 331067 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>331067. -/
theorem prefix11_excl_1111141131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 331067) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 331067 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 331067 R n hRn hbound
-- Prefix-11 exclusion, case 1111141211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=308539. (D_11-177147)*n <= 308539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308539. -/
theorem prefix11_excl_1111141211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 308539) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308539 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 308539 R n hRn hbound
-- Prefix-11 exclusion, case 1111141212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=324923. (D_11-177147)*n <= 324923 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324923. -/
theorem prefix11_excl_1111141212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 324923) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324923 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 324923 R n hRn hbound
-- Prefix-11 exclusion, case 1111141221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=349499. (D_11-177147)*n <= 349499 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>349499. -/
theorem prefix11_excl_1111141221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 349499) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 349499 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 349499 R n hRn hbound
-- Prefix-11 exclusion, case 1111142111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=336187. (D_11-177147)*n <= 336187 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>336187. -/
theorem prefix11_excl_1111142111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 336187) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 336187 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 336187 R n hRn hbound
-- Prefix-11 exclusion, case 1111142112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=352571. (D_11-177147)*n <= 352571 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>352571. -/
theorem prefix11_excl_1111142112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 352571) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 352571 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 352571 R n hRn hbound
-- Prefix-11 exclusion, case 1111142121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=377147. (D_11-177147)*n <= 377147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>377147. -/
theorem prefix11_excl_1111142121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 377147) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 377147 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 377147 R n hRn hbound
-- Prefix-11 exclusion, case 1111211111 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=196379. (D_11-177147)*n <= 196379 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>196379. -/
theorem prefix11_excl_1111211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 196379) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 196379 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 196379 R n hRn hbound
-- Prefix-11 exclusion, case 1111211112 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=198427. (D_11-177147)*n <= 198427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>198427. -/
theorem prefix11_excl_1111211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 198427) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 198427 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 198427 R n hRn hbound
-- Prefix-11 exclusion, case 1111211113 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=202523. (D_11-177147)*n <= 202523 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>202523. -/
theorem prefix11_excl_1111211113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 202523) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 202523 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 202523 R n hRn hbound
-- Prefix-11 exclusion, case 1111211114 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=210715. (D_11-177147)*n <= 210715 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>210715. -/
theorem prefix11_excl_1111211114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 210715) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 210715 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 210715 R n hRn hbound
-- Prefix-11 exclusion, case 1111211115 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=227099. (D_11-177147)*n <= 227099 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>227099. -/
theorem prefix11_excl_1111211115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 227099) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 227099 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 227099 R n hRn hbound
-- Prefix-11 exclusion, case 1111211121 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=201499. (D_11-177147)*n <= 201499 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>201499. -/
theorem prefix11_excl_1111211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 201499) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 201499 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 201499 R n hRn hbound
-- Prefix-11 exclusion, case 1111211122 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=205595. (D_11-177147)*n <= 205595 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>205595. -/
theorem prefix11_excl_1111211122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 205595) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 205595 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 205595 R n hRn hbound
-- Prefix-11 exclusion, case 1111211123 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=213787. (D_11-177147)*n <= 213787 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>213787. -/
theorem prefix11_excl_1111211123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 213787) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 213787 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 213787 R n hRn hbound
-- Prefix-11 exclusion, case 1111211124 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=230171. (D_11-177147)*n <= 230171 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>230171. -/
theorem prefix11_excl_1111211124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 230171) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 230171 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 230171 R n hRn hbound
-- Prefix-11 exclusion, case 1111211131 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=211739. (D_11-177147)*n <= 211739 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>211739. -/
theorem prefix11_excl_1111211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 211739) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 211739 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 211739 R n hRn hbound
-- Prefix-11 exclusion, case 1111211132 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=219931. (D_11-177147)*n <= 219931 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>219931. -/
theorem prefix11_excl_1111211132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 219931) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 219931 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 219931 R n hRn hbound
-- Prefix-11 exclusion, case 1111211133 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=236315. (D_11-177147)*n <= 236315 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>236315. -/
theorem prefix11_excl_1111211133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 236315) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 236315 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 236315 R n hRn hbound
-- Prefix-11 exclusion, case 1111211141 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=232219. (D_11-177147)*n <= 232219 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>232219. -/
theorem prefix11_excl_1111211141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 232219) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 232219 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 232219 R n hRn hbound
-- Prefix-11 exclusion, case 1111211142 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=248603. (D_11-177147)*n <= 248603 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>248603. -/
theorem prefix11_excl_1111211142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 248603) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 248603 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 248603 R n hRn hbound
-- Prefix-11 exclusion, case 1111211151 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=273179. (D_11-177147)*n <= 273179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>273179. -/
theorem prefix11_excl_1111211151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 273179) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 273179 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 273179 R n hRn hbound
-- Prefix-11 exclusion, case 1111211211 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=206107. (D_11-177147)*n <= 206107 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>206107. -/
theorem prefix11_excl_1111211211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 206107) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 206107 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 206107 R n hRn hbound
-- Prefix-11 exclusion, case 1111211212 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=210203. (D_11-177147)*n <= 210203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>210203. -/
theorem prefix11_excl_1111211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 210203) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 210203 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 210203 R n hRn hbound
-- Prefix-11 exclusion, case 1111211213 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=218395. (D_11-177147)*n <= 218395 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>218395. -/
theorem prefix11_excl_1111211213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 218395) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 218395 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 218395 R n hRn hbound
-- Prefix-11 exclusion, case 1111211214 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=234779. (D_11-177147)*n <= 234779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>234779. -/
theorem prefix11_excl_1111211214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 234779) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 234779 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 234779 R n hRn hbound
-- Prefix-11 exclusion, case 1111211221 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=216347. (D_11-177147)*n <= 216347 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>216347. -/
theorem prefix11_excl_1111211221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 216347) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 216347 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 216347 R n hRn hbound
-- Prefix-11 exclusion, case 1111211222 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=224539. (D_11-177147)*n <= 224539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>224539. -/
theorem prefix11_excl_1111211222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 224539) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 224539 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 224539 R n hRn hbound
-- Prefix-11 exclusion, case 1111211223 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=240923. (D_11-177147)*n <= 240923 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>240923. -/
theorem prefix11_excl_1111211223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 240923) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 240923 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 240923 R n hRn hbound
-- Prefix-11 exclusion, case 1111211231 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=236827. (D_11-177147)*n <= 236827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>236827. -/
theorem prefix11_excl_1111211231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 236827) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 236827 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 236827 R n hRn hbound
-- Prefix-11 exclusion, case 1111211232 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=253211. (D_11-177147)*n <= 253211 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>253211. -/
theorem prefix11_excl_1111211232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 253211) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 253211 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 253211 R n hRn hbound
-- Prefix-11 exclusion, case 1111211241 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=277787. (D_11-177147)*n <= 277787 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>277787. -/
theorem prefix11_excl_1111211241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 277787) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 277787 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 277787 R n hRn hbound
-- Prefix-11 exclusion, case 1111211311 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=225563. (D_11-177147)*n <= 225563 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>225563. -/
theorem prefix11_excl_1111211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 225563) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 225563 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 225563 R n hRn hbound
-- Prefix-11 exclusion, case 1111211312 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=233755. (D_11-177147)*n <= 233755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>233755. -/
theorem prefix11_excl_1111211312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 233755) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 233755 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 233755 R n hRn hbound
-- Prefix-11 exclusion, case 1111211313 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=250139. (D_11-177147)*n <= 250139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>250139. -/
theorem prefix11_excl_1111211313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 250139) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 250139 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 250139 R n hRn hbound
-- Prefix-11 exclusion, case 1111211321 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=246043. (D_11-177147)*n <= 246043 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>246043. -/
theorem prefix11_excl_1111211321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 246043) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 246043 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 246043 R n hRn hbound
-- Prefix-11 exclusion, case 1111211322 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=262427. (D_11-177147)*n <= 262427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>262427. -/
theorem prefix11_excl_1111211322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 262427) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 262427 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 262427 R n hRn hbound
-- Prefix-11 exclusion, case 1111211331 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=287003. (D_11-177147)*n <= 287003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287003. -/
theorem prefix11_excl_1111211331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 287003) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287003 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 287003 R n hRn hbound
-- Prefix-11 exclusion, case 1111211411 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=264475. (D_11-177147)*n <= 264475 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>264475. -/
theorem prefix11_excl_1111211411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 264475) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 264475 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 264475 R n hRn hbound
-- Prefix-11 exclusion, case 1111211412 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=280859. (D_11-177147)*n <= 280859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>280859. -/
theorem prefix11_excl_1111211412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 280859) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 280859 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 280859 R n hRn hbound
-- Prefix-11 exclusion, case 1111211421 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=305435. (D_11-177147)*n <= 305435 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>305435. -/
theorem prefix11_excl_1111211421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 305435) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 305435 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 305435 R n hRn hbound
-- Prefix-11 exclusion, case 1111212111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=213019. (D_11-177147)*n <= 213019 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>213019. -/
theorem prefix11_excl_1111212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 213019) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 213019 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 213019 R n hRn hbound
-- Prefix-11 exclusion, case 1111212112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=217115. (D_11-177147)*n <= 217115 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217115. -/
theorem prefix11_excl_1111212112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 217115) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217115 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 217115 R n hRn hbound
-- Prefix-11 exclusion, case 1111212113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=225307. (D_11-177147)*n <= 225307 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>225307. -/
theorem prefix11_excl_1111212113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 225307) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 225307 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 225307 R n hRn hbound
-- Prefix-11 exclusion, case 1111212114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=241691. (D_11-177147)*n <= 241691 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>241691. -/
theorem prefix11_excl_1111212114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 241691) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 241691 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 241691 R n hRn hbound
-- Prefix-11 exclusion, case 1111212121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=223259. (D_11-177147)*n <= 223259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>223259. -/
theorem prefix11_excl_1111212121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 223259) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 223259 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 223259 R n hRn hbound
-- Prefix-11 exclusion, case 1111212122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=231451. (D_11-177147)*n <= 231451 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>231451. -/
theorem prefix11_excl_1111212122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 231451) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 231451 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 231451 R n hRn hbound
-- Prefix-11 exclusion, case 1111212123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=247835. (D_11-177147)*n <= 247835 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>247835. -/
theorem prefix11_excl_1111212123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 247835) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 247835 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 247835 R n hRn hbound
-- Prefix-11 exclusion, case 1111212131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=243739. (D_11-177147)*n <= 243739 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>243739. -/
theorem prefix11_excl_1111212131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 243739) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 243739 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 243739 R n hRn hbound
-- Prefix-11 exclusion, case 1111212132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=260123. (D_11-177147)*n <= 260123 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>260123. -/
theorem prefix11_excl_1111212132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 260123) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 260123 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 260123 R n hRn hbound
-- Prefix-11 exclusion, case 1111212141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=284699. (D_11-177147)*n <= 284699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>284699. -/
theorem prefix11_excl_1111212141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 284699) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 284699 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 284699 R n hRn hbound
-- Prefix-11 exclusion, case 1111212211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=232475. (D_11-177147)*n <= 232475 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>232475. -/
theorem prefix11_excl_1111212211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 232475) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 232475 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 232475 R n hRn hbound
-- Prefix-11 exclusion, case 1111212212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=240667. (D_11-177147)*n <= 240667 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>240667. -/
theorem prefix11_excl_1111212212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 240667) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 240667 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 240667 R n hRn hbound
-- Prefix-11 exclusion, case 1111212213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=257051. (D_11-177147)*n <= 257051 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>257051. -/
theorem prefix11_excl_1111212213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 257051) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 257051 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 257051 R n hRn hbound
-- Prefix-11 exclusion, case 1111212221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=252955. (D_11-177147)*n <= 252955 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>252955. -/
theorem prefix11_excl_1111212221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 252955) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 252955 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 252955 R n hRn hbound
-- Prefix-11 exclusion, case 1111212222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=269339. (D_11-177147)*n <= 269339 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269339. -/
theorem prefix11_excl_1111212222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 269339) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269339 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 269339 R n hRn hbound
-- Prefix-11 exclusion, case 1111212231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=293915. (D_11-177147)*n <= 293915 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>293915. -/
theorem prefix11_excl_1111212231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 293915) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 293915 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 293915 R n hRn hbound
-- Prefix-11 exclusion, case 1111212311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=271387. (D_11-177147)*n <= 271387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>271387. -/
theorem prefix11_excl_1111212311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 271387) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 271387 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 271387 R n hRn hbound
-- Prefix-11 exclusion, case 1111212312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=287771. (D_11-177147)*n <= 287771 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287771. -/
theorem prefix11_excl_1111212312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 287771) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287771 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 287771 R n hRn hbound
-- Prefix-11 exclusion, case 1111212321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=312347. (D_11-177147)*n <= 312347 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312347. -/
theorem prefix11_excl_1111212321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 312347) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312347 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 312347 R n hRn hbound
-- Prefix-11 exclusion, case 1111213111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=246299. (D_11-177147)*n <= 246299 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>246299. -/
theorem prefix11_excl_1111213111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 246299) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 246299 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 246299 R n hRn hbound
-- Prefix-11 exclusion, case 1111213112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=254491. (D_11-177147)*n <= 254491 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254491. -/
theorem prefix11_excl_1111213112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 254491) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254491 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 254491 R n hRn hbound
-- Prefix-11 exclusion, case 1111213113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=270875. (D_11-177147)*n <= 270875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270875. -/
theorem prefix11_excl_1111213113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 270875) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270875 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 270875 R n hRn hbound
-- Prefix-11 exclusion, case 1111213121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=266779. (D_11-177147)*n <= 266779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>266779. -/
theorem prefix11_excl_1111213121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 266779) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 266779 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 266779 R n hRn hbound
-- Prefix-11 exclusion, case 1111213122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=283163. (D_11-177147)*n <= 283163 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>283163. -/
theorem prefix11_excl_1111213122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 283163) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 283163 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 283163 R n hRn hbound
-- Prefix-11 exclusion, case 1111213131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=307739. (D_11-177147)*n <= 307739 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>307739. -/
theorem prefix11_excl_1111213131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 307739) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 307739 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 307739 R n hRn hbound
-- Prefix-11 exclusion, case 1111213211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=285211. (D_11-177147)*n <= 285211 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>285211. -/
theorem prefix11_excl_1111213211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 285211) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 285211 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 285211 R n hRn hbound
-- Prefix-11 exclusion, case 1111213212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=301595. (D_11-177147)*n <= 301595 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301595. -/
theorem prefix11_excl_1111213212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 301595) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301595 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 301595 R n hRn hbound
-- Prefix-11 exclusion, case 1111213221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=326171. (D_11-177147)*n <= 326171 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>326171. -/
theorem prefix11_excl_1111213221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 326171) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 326171 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 326171 R n hRn hbound
-- Prefix-11 exclusion, case 1111214111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=312859. (D_11-177147)*n <= 312859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312859. -/
theorem prefix11_excl_1111214111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 312859) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312859 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 312859 R n hRn hbound
-- Prefix-11 exclusion, case 1111214112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=329243. (D_11-177147)*n <= 329243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>329243. -/
theorem prefix11_excl_1111214112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 329243) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 329243 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 329243 R n hRn hbound
-- Prefix-11 exclusion, case 1111214121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=353819. (D_11-177147)*n <= 353819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>353819. -/
theorem prefix11_excl_1111214121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 353819) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 353819 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 353819 R n hRn hbound
-- Prefix-11 exclusion, case 1111221111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=223387. (D_11-177147)*n <= 223387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>223387. -/
theorem prefix11_excl_1111221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 223387) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 223387 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 223387 R n hRn hbound
-- Prefix-11 exclusion, case 1111221112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=227483. (D_11-177147)*n <= 227483 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>227483. -/
theorem prefix11_excl_1111221112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 227483) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 227483 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 227483 R n hRn hbound
-- Prefix-11 exclusion, case 1111221113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=235675. (D_11-177147)*n <= 235675 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>235675. -/
theorem prefix11_excl_1111221113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 235675) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 235675 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 235675 R n hRn hbound
-- Prefix-11 exclusion, case 1111221114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=252059. (D_11-177147)*n <= 252059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>252059. -/
theorem prefix11_excl_1111221114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 252059) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 252059 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 252059 R n hRn hbound
-- Prefix-11 exclusion, case 1111221121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=233627. (D_11-177147)*n <= 233627 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>233627. -/
theorem prefix11_excl_1111221121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 233627) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 233627 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 233627 R n hRn hbound
-- Prefix-11 exclusion, case 1111221122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=241819. (D_11-177147)*n <= 241819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>241819. -/
theorem prefix11_excl_1111221122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 241819) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 241819 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 241819 R n hRn hbound
-- Prefix-11 exclusion, case 1111221123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=258203. (D_11-177147)*n <= 258203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>258203. -/
theorem prefix11_excl_1111221123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 258203) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 258203 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 258203 R n hRn hbound
-- Prefix-11 exclusion, case 1111221131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=254107. (D_11-177147)*n <= 254107 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254107. -/
theorem prefix11_excl_1111221131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 254107) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254107 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 254107 R n hRn hbound
-- Prefix-11 exclusion, case 1111221132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=270491. (D_11-177147)*n <= 270491 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270491. -/
theorem prefix11_excl_1111221132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 270491) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270491 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 270491 R n hRn hbound
-- Prefix-11 exclusion, case 1111221141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=295067. (D_11-177147)*n <= 295067 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>295067. -/
theorem prefix11_excl_1111221141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 295067) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 295067 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 295067 R n hRn hbound
-- Prefix-11 exclusion, case 1111221211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=242843. (D_11-177147)*n <= 242843 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>242843. -/
theorem prefix11_excl_1111221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 242843) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 242843 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 242843 R n hRn hbound
-- Prefix-11 exclusion, case 1111221212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=251035. (D_11-177147)*n <= 251035 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>251035. -/
theorem prefix11_excl_1111221212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 251035) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 251035 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 251035 R n hRn hbound
-- Prefix-11 exclusion, case 1111221213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=267419. (D_11-177147)*n <= 267419 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>267419. -/
theorem prefix11_excl_1111221213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 267419) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 267419 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 267419 R n hRn hbound
-- Prefix-11 exclusion, case 1111221221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=263323. (D_11-177147)*n <= 263323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>263323. -/
theorem prefix11_excl_1111221221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 263323) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 263323 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 263323 R n hRn hbound
-- Prefix-11 exclusion, case 1111221222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=279707. (D_11-177147)*n <= 279707 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>279707. -/
theorem prefix11_excl_1111221222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 279707) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 279707 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 279707 R n hRn hbound
-- Prefix-11 exclusion, case 1111221231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=304283. (D_11-177147)*n <= 304283 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304283. -/
theorem prefix11_excl_1111221231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 304283) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304283 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 304283 R n hRn hbound
-- Prefix-11 exclusion, case 1111221311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=281755. (D_11-177147)*n <= 281755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>281755. -/
theorem prefix11_excl_1111221311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 281755) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 281755 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 281755 R n hRn hbound
-- Prefix-11 exclusion, case 1111221312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=298139. (D_11-177147)*n <= 298139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>298139. -/
theorem prefix11_excl_1111221312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 298139) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 298139 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 298139 R n hRn hbound
-- Prefix-11 exclusion, case 1111221321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=322715. (D_11-177147)*n <= 322715 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322715. -/
theorem prefix11_excl_1111221321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 322715) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322715 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 322715 R n hRn hbound
-- Prefix-11 exclusion, case 1111222111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=256667. (D_11-177147)*n <= 256667 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>256667. -/
theorem prefix11_excl_1111222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 256667) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 256667 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 256667 R n hRn hbound
-- Prefix-11 exclusion, case 1111222112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=264859. (D_11-177147)*n <= 264859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>264859. -/
theorem prefix11_excl_1111222112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 264859) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 264859 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 264859 R n hRn hbound
-- Prefix-11 exclusion, case 1111222113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=281243. (D_11-177147)*n <= 281243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>281243. -/
theorem prefix11_excl_1111222113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 281243) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 281243 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 281243 R n hRn hbound
-- Prefix-11 exclusion, case 1111222121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=277147. (D_11-177147)*n <= 277147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>277147. -/
theorem prefix11_excl_1111222121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 277147) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 277147 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 277147 R n hRn hbound
-- Prefix-11 exclusion, case 1111222122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=293531. (D_11-177147)*n <= 293531 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>293531. -/
theorem prefix11_excl_1111222122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 293531) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 293531 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 293531 R n hRn hbound
-- Prefix-11 exclusion, case 1111222131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=318107. (D_11-177147)*n <= 318107 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>318107. -/
theorem prefix11_excl_1111222131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 318107) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 318107 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 318107 R n hRn hbound
-- Prefix-11 exclusion, case 1111222211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=295579. (D_11-177147)*n <= 295579 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>295579. -/
theorem prefix11_excl_1111222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 295579) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 295579 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 295579 R n hRn hbound
-- Prefix-11 exclusion, case 1111222212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=311963. (D_11-177147)*n <= 311963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>311963. -/
theorem prefix11_excl_1111222212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 311963) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 311963 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 311963 R n hRn hbound
-- Prefix-11 exclusion, case 1111222221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=336539. (D_11-177147)*n <= 336539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>336539. -/
theorem prefix11_excl_1111222221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 336539) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 336539 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 336539 R n hRn hbound
-- Prefix-11 exclusion, case 1111223111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=323227. (D_11-177147)*n <= 323227 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>323227. -/
theorem prefix11_excl_1111223111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 323227) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 323227 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 323227 R n hRn hbound
-- Prefix-11 exclusion, case 1111223112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=339611. (D_11-177147)*n <= 339611 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>339611. -/
theorem prefix11_excl_1111223112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 339611) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 339611 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 339611 R n hRn hbound
-- Prefix-11 exclusion, case 1111223121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=364187. (D_11-177147)*n <= 364187 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>364187. -/
theorem prefix11_excl_1111223121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 364187) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 364187 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 364187 R n hRn hbound
-- Prefix-11 exclusion, case 1111231111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=277403. (D_11-177147)*n <= 277403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>277403. -/
theorem prefix11_excl_1111231111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 277403) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 277403 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 277403 R n hRn hbound
-- Prefix-11 exclusion, case 1111231112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=285595. (D_11-177147)*n <= 285595 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>285595. -/
theorem prefix11_excl_1111231112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 285595) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 285595 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 285595 R n hRn hbound
-- Prefix-11 exclusion, case 1111231113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=301979. (D_11-177147)*n <= 301979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301979. -/
theorem prefix11_excl_1111231113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 301979) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301979 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 301979 R n hRn hbound
-- Prefix-11 exclusion, case 1111231121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=297883. (D_11-177147)*n <= 297883 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>297883. -/
theorem prefix11_excl_1111231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 297883) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 297883 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 297883 R n hRn hbound
-- Prefix-11 exclusion, case 1111231122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=314267. (D_11-177147)*n <= 314267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>314267. -/
theorem prefix11_excl_1111231122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 314267) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 314267 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 314267 R n hRn hbound
-- Prefix-11 exclusion, case 1111231131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=338843. (D_11-177147)*n <= 338843 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>338843. -/
theorem prefix11_excl_1111231131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 338843) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 338843 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 338843 R n hRn hbound
-- Prefix-11 exclusion, case 1111231211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=316315. (D_11-177147)*n <= 316315 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>316315. -/
theorem prefix11_excl_1111231211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 316315) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 316315 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 316315 R n hRn hbound
-- Prefix-11 exclusion, case 1111231212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=332699. (D_11-177147)*n <= 332699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>332699. -/
theorem prefix11_excl_1111231212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 332699) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 332699 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 332699 R n hRn hbound
-- Prefix-11 exclusion, case 1111231221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=357275. (D_11-177147)*n <= 357275 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>357275. -/
theorem prefix11_excl_1111231221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 357275) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 357275 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 357275 R n hRn hbound
-- Prefix-11 exclusion, case 1111232111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=343963. (D_11-177147)*n <= 343963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>343963. -/
theorem prefix11_excl_1111232111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 343963) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 343963 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 343963 R n hRn hbound
-- Prefix-11 exclusion, case 1111232112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=360347. (D_11-177147)*n <= 360347 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>360347. -/
theorem prefix11_excl_1111232112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 360347) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 360347 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 360347 R n hRn hbound
-- Prefix-11 exclusion, case 1111232121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=384923. (D_11-177147)*n <= 384923 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>384923. -/
theorem prefix11_excl_1111232121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 384923) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 384923 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 384923 R n hRn hbound
-- Prefix-11 exclusion, case 1111311111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=238939. (D_11-177147)*n <= 238939 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>238939. -/
theorem prefix11_excl_1111311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 238939) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 238939 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 238939 R n hRn hbound
-- Prefix-11 exclusion, case 1111311112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=243035. (D_11-177147)*n <= 243035 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>243035. -/
theorem prefix11_excl_1111311112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 243035) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 243035 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 243035 R n hRn hbound
-- Prefix-11 exclusion, case 1111311113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=251227. (D_11-177147)*n <= 251227 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>251227. -/
theorem prefix11_excl_1111311113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 251227) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 251227 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 251227 R n hRn hbound
-- Prefix-11 exclusion, case 1111311114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=267611. (D_11-177147)*n <= 267611 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>267611. -/
theorem prefix11_excl_1111311114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 267611) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 267611 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 267611 R n hRn hbound
-- Prefix-11 exclusion, case 1111311121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=249179. (D_11-177147)*n <= 249179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>249179. -/
theorem prefix11_excl_1111311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 249179) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 249179 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 249179 R n hRn hbound
-- Prefix-11 exclusion, case 1111311122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=257371. (D_11-177147)*n <= 257371 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>257371. -/
theorem prefix11_excl_1111311122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 257371) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 257371 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 257371 R n hRn hbound
-- Prefix-11 exclusion, case 1111311123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=273755. (D_11-177147)*n <= 273755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>273755. -/
theorem prefix11_excl_1111311123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 273755) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 273755 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 273755 R n hRn hbound
-- Prefix-11 exclusion, case 1111311131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=269659. (D_11-177147)*n <= 269659 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269659. -/
theorem prefix11_excl_1111311131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 269659) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269659 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 269659 R n hRn hbound
-- Prefix-11 exclusion, case 1111311132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=286043. (D_11-177147)*n <= 286043 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>286043. -/
theorem prefix11_excl_1111311132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 286043) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 286043 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 286043 R n hRn hbound
-- Prefix-11 exclusion, case 1111311141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=310619. (D_11-177147)*n <= 310619 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>310619. -/
theorem prefix11_excl_1111311141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 310619) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 310619 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 310619 R n hRn hbound
-- Prefix-11 exclusion, case 1111311211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=258395. (D_11-177147)*n <= 258395 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>258395. -/
theorem prefix11_excl_1111311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 258395) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 258395 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 258395 R n hRn hbound
-- Prefix-11 exclusion, case 1111311212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=266587. (D_11-177147)*n <= 266587 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>266587. -/
theorem prefix11_excl_1111311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 266587) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 266587 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 266587 R n hRn hbound
-- Prefix-11 exclusion, case 1111311213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=282971. (D_11-177147)*n <= 282971 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>282971. -/
theorem prefix11_excl_1111311213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 282971) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 282971 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 282971 R n hRn hbound
-- Prefix-11 exclusion, case 1111311221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=278875. (D_11-177147)*n <= 278875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>278875. -/
theorem prefix11_excl_1111311221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 278875) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 278875 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 278875 R n hRn hbound
-- Prefix-11 exclusion, case 1111311222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=295259. (D_11-177147)*n <= 295259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>295259. -/
theorem prefix11_excl_1111311222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 295259) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 295259 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 295259 R n hRn hbound
-- Prefix-11 exclusion, case 1111311231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=319835. (D_11-177147)*n <= 319835 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>319835. -/
theorem prefix11_excl_1111311231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 319835) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 319835 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 319835 R n hRn hbound
-- Prefix-11 exclusion, case 1111311311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=297307. (D_11-177147)*n <= 297307 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>297307. -/
theorem prefix11_excl_1111311311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 297307) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 297307 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 297307 R n hRn hbound
-- Prefix-11 exclusion, case 1111311312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=313691. (D_11-177147)*n <= 313691 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313691. -/
theorem prefix11_excl_1111311312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 313691) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313691 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 313691 R n hRn hbound
-- Prefix-11 exclusion, case 1111311321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=338267. (D_11-177147)*n <= 338267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>338267. -/
theorem prefix11_excl_1111311321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 338267) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 338267 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 338267 R n hRn hbound
-- Prefix-11 exclusion, case 1111312111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=272219. (D_11-177147)*n <= 272219 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>272219. -/
theorem prefix11_excl_1111312111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 272219) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 272219 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 272219 R n hRn hbound
-- Prefix-11 exclusion, case 1111312112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=280411. (D_11-177147)*n <= 280411 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>280411. -/
theorem prefix11_excl_1111312112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 280411) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 280411 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 280411 R n hRn hbound
-- Prefix-11 exclusion, case 1111312113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=296795. (D_11-177147)*n <= 296795 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296795. -/
theorem prefix11_excl_1111312113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 296795) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296795 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 296795 R n hRn hbound
-- Prefix-11 exclusion, case 1111312121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=292699. (D_11-177147)*n <= 292699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292699. -/
theorem prefix11_excl_1111312121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 292699) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292699 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 292699 R n hRn hbound
-- Prefix-11 exclusion, case 1111312122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=309083. (D_11-177147)*n <= 309083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>309083. -/
theorem prefix11_excl_1111312122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 309083) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 309083 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 309083 R n hRn hbound
-- Prefix-11 exclusion, case 1111312131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=333659. (D_11-177147)*n <= 333659 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>333659. -/
theorem prefix11_excl_1111312131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 333659) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 333659 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 333659 R n hRn hbound
-- Prefix-11 exclusion, case 1111312211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=311131. (D_11-177147)*n <= 311131 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>311131. -/
theorem prefix11_excl_1111312211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 311131) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 311131 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 311131 R n hRn hbound
-- Prefix-11 exclusion, case 1111312212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=327515. (D_11-177147)*n <= 327515 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327515. -/
theorem prefix11_excl_1111312212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 327515) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327515 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 327515 R n hRn hbound
-- Prefix-11 exclusion, case 1111312221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=352091. (D_11-177147)*n <= 352091 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>352091. -/
theorem prefix11_excl_1111312221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 352091) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 352091 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 352091 R n hRn hbound
-- Prefix-11 exclusion, case 1111313111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=338779. (D_11-177147)*n <= 338779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>338779. -/
theorem prefix11_excl_1111313111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 338779) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 338779 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 338779 R n hRn hbound
-- Prefix-11 exclusion, case 1111313112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=355163. (D_11-177147)*n <= 355163 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>355163. -/
theorem prefix11_excl_1111313112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 355163) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 355163 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 355163 R n hRn hbound
-- Prefix-11 exclusion, case 1111313121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=379739. (D_11-177147)*n <= 379739 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>379739. -/
theorem prefix11_excl_1111313121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 379739) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 379739 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 379739 R n hRn hbound
-- Prefix-11 exclusion, case 1111321111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=292955. (D_11-177147)*n <= 292955 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292955. -/
theorem prefix11_excl_1111321111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 292955) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292955 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 292955 R n hRn hbound
-- Prefix-11 exclusion, case 1111321112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=301147. (D_11-177147)*n <= 301147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301147. -/
theorem prefix11_excl_1111321112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 301147) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301147 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 301147 R n hRn hbound
-- Prefix-11 exclusion, case 1111321113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=317531. (D_11-177147)*n <= 317531 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>317531. -/
theorem prefix11_excl_1111321113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 317531) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 317531 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 317531 R n hRn hbound
-- Prefix-11 exclusion, case 1111321121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=313435. (D_11-177147)*n <= 313435 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313435. -/
theorem prefix11_excl_1111321121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 313435) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313435 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 313435 R n hRn hbound
-- Prefix-11 exclusion, case 1111321122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=329819. (D_11-177147)*n <= 329819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>329819. -/
theorem prefix11_excl_1111321122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 329819) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 329819 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 329819 R n hRn hbound
-- Prefix-11 exclusion, case 1111321131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=354395. (D_11-177147)*n <= 354395 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>354395. -/
theorem prefix11_excl_1111321131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 354395) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 354395 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 354395 R n hRn hbound
-- Prefix-11 exclusion, case 1111321211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=331867. (D_11-177147)*n <= 331867 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>331867. -/
theorem prefix11_excl_1111321211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 331867) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 331867 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 331867 R n hRn hbound
-- Prefix-11 exclusion, case 1111321212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=348251. (D_11-177147)*n <= 348251 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348251. -/
theorem prefix11_excl_1111321212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 348251) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348251 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 348251 R n hRn hbound
-- Prefix-11 exclusion, case 1111321221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=372827. (D_11-177147)*n <= 372827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>372827. -/
theorem prefix11_excl_1111321221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 372827) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 372827 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 372827 R n hRn hbound
-- Prefix-11 exclusion, case 1111322111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=359515. (D_11-177147)*n <= 359515 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>359515. -/
theorem prefix11_excl_1111322111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 359515) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 359515 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 359515 R n hRn hbound
-- Prefix-11 exclusion, case 1111322112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=375899. (D_11-177147)*n <= 375899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>375899. -/
theorem prefix11_excl_1111322112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 375899) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 375899 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 375899 R n hRn hbound
-- Prefix-11 exclusion, case 1111322121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=400475. (D_11-177147)*n <= 400475 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>400475. -/
theorem prefix11_excl_1111322121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 400475) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 400475 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 400475 R n hRn hbound
-- Prefix-11 exclusion, case 1112111111 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=208043. (D_11-177147)*n <= 208043 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>208043. -/
theorem prefix11_excl_1112111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 208043) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 208043 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 208043 R n hRn hbound
-- Prefix-11 exclusion, case 1112111112 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=210091. (D_11-177147)*n <= 210091 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>210091. -/
theorem prefix11_excl_1112111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 210091) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 210091 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 210091 R n hRn hbound
-- Prefix-11 exclusion, case 1112111113 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=214187. (D_11-177147)*n <= 214187 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>214187. -/
theorem prefix11_excl_1112111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 214187) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 214187 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 214187 R n hRn hbound
-- Prefix-11 exclusion, case 1112111114 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=222379. (D_11-177147)*n <= 222379 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>222379. -/
theorem prefix11_excl_1112111114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 222379) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 222379 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 222379 R n hRn hbound
-- Prefix-11 exclusion, case 1112111115 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=238763. (D_11-177147)*n <= 238763 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>238763. -/
theorem prefix11_excl_1112111115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 238763) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 238763 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 238763 R n hRn hbound
-- Prefix-11 exclusion, case 1112111121 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=213163. (D_11-177147)*n <= 213163 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>213163. -/
theorem prefix11_excl_1112111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 213163) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 213163 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 213163 R n hRn hbound
-- Prefix-11 exclusion, case 1112111122 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=217259. (D_11-177147)*n <= 217259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217259. -/
theorem prefix11_excl_1112111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 217259) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217259 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 217259 R n hRn hbound
-- Prefix-11 exclusion, case 1112111123 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=225451. (D_11-177147)*n <= 225451 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>225451. -/
theorem prefix11_excl_1112111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 225451) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 225451 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 225451 R n hRn hbound
-- Prefix-11 exclusion, case 1112111124 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=241835. (D_11-177147)*n <= 241835 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>241835. -/
theorem prefix11_excl_1112111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 241835) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 241835 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 241835 R n hRn hbound
-- Prefix-11 exclusion, case 1112111131 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=223403. (D_11-177147)*n <= 223403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>223403. -/
theorem prefix11_excl_1112111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 223403) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 223403 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 223403 R n hRn hbound
-- Prefix-11 exclusion, case 1112111132 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=231595. (D_11-177147)*n <= 231595 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>231595. -/
theorem prefix11_excl_1112111132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 231595) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 231595 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 231595 R n hRn hbound
-- Prefix-11 exclusion, case 1112111133 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=247979. (D_11-177147)*n <= 247979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>247979. -/
theorem prefix11_excl_1112111133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 247979) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 247979 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 247979 R n hRn hbound
-- Prefix-11 exclusion, case 1112111141 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=243883. (D_11-177147)*n <= 243883 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>243883. -/
theorem prefix11_excl_1112111141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 243883) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 243883 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 243883 R n hRn hbound
-- Prefix-11 exclusion, case 1112111142 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=260267. (D_11-177147)*n <= 260267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>260267. -/
theorem prefix11_excl_1112111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 260267) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 260267 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 260267 R n hRn hbound
-- Prefix-11 exclusion, case 1112111151 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=284843. (D_11-177147)*n <= 284843 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>284843. -/
theorem prefix11_excl_1112111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 284843) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 284843 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 284843 R n hRn hbound
-- Prefix-11 exclusion, case 1112111211 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=217771. (D_11-177147)*n <= 217771 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>217771. -/
theorem prefix11_excl_1112111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 217771) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 217771 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 217771 R n hRn hbound
-- Prefix-11 exclusion, case 1112111212 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=221867. (D_11-177147)*n <= 221867 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>221867. -/
theorem prefix11_excl_1112111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 221867) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 221867 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 221867 R n hRn hbound
-- Prefix-11 exclusion, case 1112111213 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=230059. (D_11-177147)*n <= 230059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>230059. -/
theorem prefix11_excl_1112111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 230059) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 230059 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 230059 R n hRn hbound
-- Prefix-11 exclusion, case 1112111214 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=246443. (D_11-177147)*n <= 246443 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>246443. -/
theorem prefix11_excl_1112111214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 246443) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 246443 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 246443 R n hRn hbound
-- Prefix-11 exclusion, case 1112111221 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=228011. (D_11-177147)*n <= 228011 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>228011. -/
theorem prefix11_excl_1112111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 228011) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 228011 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 228011 R n hRn hbound
-- Prefix-11 exclusion, case 1112111222 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=236203. (D_11-177147)*n <= 236203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>236203. -/
theorem prefix11_excl_1112111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 236203) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 236203 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 236203 R n hRn hbound
-- Prefix-11 exclusion, case 1112111223 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=252587. (D_11-177147)*n <= 252587 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>252587. -/
theorem prefix11_excl_1112111223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 252587) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 252587 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 252587 R n hRn hbound
-- Prefix-11 exclusion, case 1112111231 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=248491. (D_11-177147)*n <= 248491 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>248491. -/
theorem prefix11_excl_1112111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 248491) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 248491 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 248491 R n hRn hbound
-- Prefix-11 exclusion, case 1112111232 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=264875. (D_11-177147)*n <= 264875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>264875. -/
theorem prefix11_excl_1112111232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 264875) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 264875 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 264875 R n hRn hbound
-- Prefix-11 exclusion, case 1112111241 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=289451. (D_11-177147)*n <= 289451 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>289451. -/
theorem prefix11_excl_1112111241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 289451) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 289451 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 289451 R n hRn hbound
-- Prefix-11 exclusion, case 1112111311 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=237227. (D_11-177147)*n <= 237227 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>237227. -/
theorem prefix11_excl_1112111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 237227) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 237227 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 237227 R n hRn hbound
-- Prefix-11 exclusion, case 1112111312 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=245419. (D_11-177147)*n <= 245419 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>245419. -/
theorem prefix11_excl_1112111312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 245419) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 245419 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 245419 R n hRn hbound
-- Prefix-11 exclusion, case 1112111313 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=261803. (D_11-177147)*n <= 261803 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>261803. -/
theorem prefix11_excl_1112111313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 261803) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 261803 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 261803 R n hRn hbound
-- Prefix-11 exclusion, case 1112111321 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=257707. (D_11-177147)*n <= 257707 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>257707. -/
theorem prefix11_excl_1112111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 257707) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 257707 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 257707 R n hRn hbound
-- Prefix-11 exclusion, case 1112111322 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=274091. (D_11-177147)*n <= 274091 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>274091. -/
theorem prefix11_excl_1112111322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 274091) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 274091 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 274091 R n hRn hbound
-- Prefix-11 exclusion, case 1112111331 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=298667. (D_11-177147)*n <= 298667 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>298667. -/
theorem prefix11_excl_1112111331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 298667) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 298667 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 298667 R n hRn hbound
-- Prefix-11 exclusion, case 1112111411 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=276139. (D_11-177147)*n <= 276139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>276139. -/
theorem prefix11_excl_1112111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 276139) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 276139 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 276139 R n hRn hbound
-- Prefix-11 exclusion, case 1112111412 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=292523. (D_11-177147)*n <= 292523 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292523. -/
theorem prefix11_excl_1112111412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 292523) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292523 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 292523 R n hRn hbound
-- Prefix-11 exclusion, case 1112111421 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=317099. (D_11-177147)*n <= 317099 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>317099. -/
theorem prefix11_excl_1112111421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 317099) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 317099 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 317099 R n hRn hbound
-- Prefix-11 exclusion, case 1112112111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=224683. (D_11-177147)*n <= 224683 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>224683. -/
theorem prefix11_excl_1112112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 224683) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 224683 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 224683 R n hRn hbound
-- Prefix-11 exclusion, case 1112112112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=228779. (D_11-177147)*n <= 228779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>228779. -/
theorem prefix11_excl_1112112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 228779) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 228779 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 228779 R n hRn hbound
-- Prefix-11 exclusion, case 1112112113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=236971. (D_11-177147)*n <= 236971 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>236971. -/
theorem prefix11_excl_1112112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 236971) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 236971 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 236971 R n hRn hbound
-- Prefix-11 exclusion, case 1112112114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=253355. (D_11-177147)*n <= 253355 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>253355. -/
theorem prefix11_excl_1112112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 253355) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 253355 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 253355 R n hRn hbound
-- Prefix-11 exclusion, case 1112112121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=234923. (D_11-177147)*n <= 234923 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>234923. -/
theorem prefix11_excl_1112112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 234923) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 234923 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 234923 R n hRn hbound
-- Prefix-11 exclusion, case 1112112122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=243115. (D_11-177147)*n <= 243115 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>243115. -/
theorem prefix11_excl_1112112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 243115) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 243115 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 243115 R n hRn hbound
-- Prefix-11 exclusion, case 1112112123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=259499. (D_11-177147)*n <= 259499 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>259499. -/
theorem prefix11_excl_1112112123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 259499) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 259499 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 259499 R n hRn hbound
-- Prefix-11 exclusion, case 1112112131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=255403. (D_11-177147)*n <= 255403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>255403. -/
theorem prefix11_excl_1112112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 255403) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 255403 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 255403 R n hRn hbound
-- Prefix-11 exclusion, case 1112112132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=271787. (D_11-177147)*n <= 271787 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>271787. -/
theorem prefix11_excl_1112112132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 271787) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 271787 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 271787 R n hRn hbound
-- Prefix-11 exclusion, case 1112112141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=296363. (D_11-177147)*n <= 296363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296363. -/
theorem prefix11_excl_1112112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 296363) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296363 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 296363 R n hRn hbound
-- Prefix-11 exclusion, case 1112112211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=244139. (D_11-177147)*n <= 244139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>244139. -/
theorem prefix11_excl_1112112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 244139) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 244139 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 244139 R n hRn hbound
-- Prefix-11 exclusion, case 1112112212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=252331. (D_11-177147)*n <= 252331 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>252331. -/
theorem prefix11_excl_1112112212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 252331) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 252331 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 252331 R n hRn hbound
-- Prefix-11 exclusion, case 1112112213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=268715. (D_11-177147)*n <= 268715 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>268715. -/
theorem prefix11_excl_1112112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 268715) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 268715 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 268715 R n hRn hbound
-- Prefix-11 exclusion, case 1112112221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=264619. (D_11-177147)*n <= 264619 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>264619. -/
theorem prefix11_excl_1112112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 264619) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 264619 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 264619 R n hRn hbound
-- Prefix-11 exclusion, case 1112112222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=281003. (D_11-177147)*n <= 281003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>281003. -/
theorem prefix11_excl_1112112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 281003) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 281003 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 281003 R n hRn hbound
-- Prefix-11 exclusion, case 1112112231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=305579. (D_11-177147)*n <= 305579 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>305579. -/
theorem prefix11_excl_1112112231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 305579) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 305579 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 305579 R n hRn hbound
-- Prefix-11 exclusion, case 1112112311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=283051. (D_11-177147)*n <= 283051 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>283051. -/
theorem prefix11_excl_1112112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 283051) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 283051 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 283051 R n hRn hbound
-- Prefix-11 exclusion, case 1112112312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=299435. (D_11-177147)*n <= 299435 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>299435. -/
theorem prefix11_excl_1112112312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 299435) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 299435 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 299435 R n hRn hbound
-- Prefix-11 exclusion, case 1112112321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=324011. (D_11-177147)*n <= 324011 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324011. -/
theorem prefix11_excl_1112112321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 324011) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324011 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 324011 R n hRn hbound
-- Prefix-11 exclusion, case 1112113111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=257963. (D_11-177147)*n <= 257963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>257963. -/
theorem prefix11_excl_1112113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 257963) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 257963 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 257963 R n hRn hbound
-- Prefix-11 exclusion, case 1112113112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=266155. (D_11-177147)*n <= 266155 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>266155. -/
theorem prefix11_excl_1112113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 266155) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 266155 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 266155 R n hRn hbound
-- Prefix-11 exclusion, case 1112113113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=282539. (D_11-177147)*n <= 282539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>282539. -/
theorem prefix11_excl_1112113113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 282539) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 282539 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 282539 R n hRn hbound
-- Prefix-11 exclusion, case 1112113121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=278443. (D_11-177147)*n <= 278443 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>278443. -/
theorem prefix11_excl_1112113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 278443) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 278443 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 278443 R n hRn hbound
-- Prefix-11 exclusion, case 1112113122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=294827. (D_11-177147)*n <= 294827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>294827. -/
theorem prefix11_excl_1112113122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 294827) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 294827 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 294827 R n hRn hbound
-- Prefix-11 exclusion, case 1112113131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=319403. (D_11-177147)*n <= 319403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>319403. -/
theorem prefix11_excl_1112113131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 319403) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 319403 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 319403 R n hRn hbound
-- Prefix-11 exclusion, case 1112113211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=296875. (D_11-177147)*n <= 296875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296875. -/
theorem prefix11_excl_1112113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 296875) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296875 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 296875 R n hRn hbound
-- Prefix-11 exclusion, case 1112113212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=313259. (D_11-177147)*n <= 313259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313259. -/
theorem prefix11_excl_1112113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 313259) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313259 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 313259 R n hRn hbound
-- Prefix-11 exclusion, case 1112113221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=337835. (D_11-177147)*n <= 337835 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>337835. -/
theorem prefix11_excl_1112113221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 337835) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 337835 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 337835 R n hRn hbound
-- Prefix-11 exclusion, case 1112114111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=324523. (D_11-177147)*n <= 324523 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324523. -/
theorem prefix11_excl_1112114111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 324523) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324523 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 324523 R n hRn hbound
-- Prefix-11 exclusion, case 1112114112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=340907. (D_11-177147)*n <= 340907 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>340907. -/
theorem prefix11_excl_1112114112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 340907) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 340907 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 340907 R n hRn hbound
-- Prefix-11 exclusion, case 1112114121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=365483. (D_11-177147)*n <= 365483 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>365483. -/
theorem prefix11_excl_1112114121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 365483) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 365483 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 365483 R n hRn hbound
-- Prefix-11 exclusion, case 1112121111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=235051. (D_11-177147)*n <= 235051 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>235051. -/
theorem prefix11_excl_1112121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 235051) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 235051 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 235051 R n hRn hbound
-- Prefix-11 exclusion, case 1112121112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=239147. (D_11-177147)*n <= 239147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>239147. -/
theorem prefix11_excl_1112121112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 239147) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 239147 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 239147 R n hRn hbound
-- Prefix-11 exclusion, case 1112121113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=247339. (D_11-177147)*n <= 247339 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>247339. -/
theorem prefix11_excl_1112121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 247339) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 247339 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 247339 R n hRn hbound
-- Prefix-11 exclusion, case 1112121114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=263723. (D_11-177147)*n <= 263723 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>263723. -/
theorem prefix11_excl_1112121114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 263723) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 263723 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 263723 R n hRn hbound
-- Prefix-11 exclusion, case 1112121121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=245291. (D_11-177147)*n <= 245291 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>245291. -/
theorem prefix11_excl_1112121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 245291) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 245291 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 245291 R n hRn hbound
-- Prefix-11 exclusion, case 1112121122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=253483. (D_11-177147)*n <= 253483 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>253483. -/
theorem prefix11_excl_1112121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 253483) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 253483 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 253483 R n hRn hbound
-- Prefix-11 exclusion, case 1112121123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=269867. (D_11-177147)*n <= 269867 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269867. -/
theorem prefix11_excl_1112121123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 269867) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269867 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 269867 R n hRn hbound
-- Prefix-11 exclusion, case 1112121131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=265771. (D_11-177147)*n <= 265771 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>265771. -/
theorem prefix11_excl_1112121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 265771) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 265771 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 265771 R n hRn hbound
-- Prefix-11 exclusion, case 1112121132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=282155. (D_11-177147)*n <= 282155 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>282155. -/
theorem prefix11_excl_1112121132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 282155) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 282155 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 282155 R n hRn hbound
-- Prefix-11 exclusion, case 1112121141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=306731. (D_11-177147)*n <= 306731 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306731. -/
theorem prefix11_excl_1112121141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 306731) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306731 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 306731 R n hRn hbound
-- Prefix-11 exclusion, case 1112121211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=254507. (D_11-177147)*n <= 254507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254507. -/
theorem prefix11_excl_1112121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 254507) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254507 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 254507 R n hRn hbound
-- Prefix-11 exclusion, case 1112121212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=262699. (D_11-177147)*n <= 262699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>262699. -/
theorem prefix11_excl_1112121212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 262699) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 262699 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 262699 R n hRn hbound
-- Prefix-11 exclusion, case 1112121213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=279083. (D_11-177147)*n <= 279083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>279083. -/
theorem prefix11_excl_1112121213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 279083) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 279083 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 279083 R n hRn hbound
-- Prefix-11 exclusion, case 1112121221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=274987. (D_11-177147)*n <= 274987 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>274987. -/
theorem prefix11_excl_1112121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 274987) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 274987 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 274987 R n hRn hbound
-- Prefix-11 exclusion, case 1112121222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=291371. (D_11-177147)*n <= 291371 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>291371. -/
theorem prefix11_excl_1112121222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 291371) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 291371 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 291371 R n hRn hbound
-- Prefix-11 exclusion, case 1112121231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=315947. (D_11-177147)*n <= 315947 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>315947. -/
theorem prefix11_excl_1112121231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 315947) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 315947 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 315947 R n hRn hbound
-- Prefix-11 exclusion, case 1112121311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=293419. (D_11-177147)*n <= 293419 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>293419. -/
theorem prefix11_excl_1112121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 293419) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 293419 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 293419 R n hRn hbound
-- Prefix-11 exclusion, case 1112121312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=309803. (D_11-177147)*n <= 309803 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>309803. -/
theorem prefix11_excl_1112121312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 309803) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 309803 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 309803 R n hRn hbound
-- Prefix-11 exclusion, case 1112121321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=334379. (D_11-177147)*n <= 334379 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>334379. -/
theorem prefix11_excl_1112121321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 334379) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 334379 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 334379 R n hRn hbound
-- Prefix-11 exclusion, case 1112122111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=268331. (D_11-177147)*n <= 268331 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>268331. -/
theorem prefix11_excl_1112122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 268331) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 268331 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 268331 R n hRn hbound
-- Prefix-11 exclusion, case 1112122112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=276523. (D_11-177147)*n <= 276523 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>276523. -/
theorem prefix11_excl_1112122112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 276523) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 276523 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 276523 R n hRn hbound
-- Prefix-11 exclusion, case 1112122113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=292907. (D_11-177147)*n <= 292907 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292907. -/
theorem prefix11_excl_1112122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 292907) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292907 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 292907 R n hRn hbound
-- Prefix-11 exclusion, case 1112122121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=288811. (D_11-177147)*n <= 288811 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>288811. -/
theorem prefix11_excl_1112122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 288811) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 288811 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 288811 R n hRn hbound
-- Prefix-11 exclusion, case 1112122122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=305195. (D_11-177147)*n <= 305195 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>305195. -/
theorem prefix11_excl_1112122122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 305195) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 305195 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 305195 R n hRn hbound
-- Prefix-11 exclusion, case 1112122131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=329771. (D_11-177147)*n <= 329771 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>329771. -/
theorem prefix11_excl_1112122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 329771) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 329771 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 329771 R n hRn hbound
-- Prefix-11 exclusion, case 1112122211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=307243. (D_11-177147)*n <= 307243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>307243. -/
theorem prefix11_excl_1112122211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 307243) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 307243 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 307243 R n hRn hbound
-- Prefix-11 exclusion, case 1112122212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=323627. (D_11-177147)*n <= 323627 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>323627. -/
theorem prefix11_excl_1112122212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 323627) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 323627 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 323627 R n hRn hbound
-- Prefix-11 exclusion, case 1112122221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=348203. (D_11-177147)*n <= 348203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348203. -/
theorem prefix11_excl_1112122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 348203) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348203 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 348203 R n hRn hbound
-- Prefix-11 exclusion, case 1112123111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=334891. (D_11-177147)*n <= 334891 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>334891. -/
theorem prefix11_excl_1112123111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 334891) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 334891 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 334891 R n hRn hbound
-- Prefix-11 exclusion, case 1112123112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=351275. (D_11-177147)*n <= 351275 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>351275. -/
theorem prefix11_excl_1112123112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 351275) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 351275 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 351275 R n hRn hbound
-- Prefix-11 exclusion, case 1112123121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=375851. (D_11-177147)*n <= 375851 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>375851. -/
theorem prefix11_excl_1112123121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 375851) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 375851 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 375851 R n hRn hbound
-- Prefix-11 exclusion, case 1112131111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=289067. (D_11-177147)*n <= 289067 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>289067. -/
theorem prefix11_excl_1112131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 289067) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 289067 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 289067 R n hRn hbound
-- Prefix-11 exclusion, case 1112131112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=297259. (D_11-177147)*n <= 297259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>297259. -/
theorem prefix11_excl_1112131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 297259) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 297259 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 297259 R n hRn hbound
-- Prefix-11 exclusion, case 1112131113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=313643. (D_11-177147)*n <= 313643 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313643. -/
theorem prefix11_excl_1112131113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 313643) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313643 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 313643 R n hRn hbound
-- Prefix-11 exclusion, case 1112131121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=309547. (D_11-177147)*n <= 309547 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>309547. -/
theorem prefix11_excl_1112131121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 309547) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 309547 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 309547 R n hRn hbound
-- Prefix-11 exclusion, case 1112131122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=325931. (D_11-177147)*n <= 325931 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>325931. -/
theorem prefix11_excl_1112131122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 325931) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 325931 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 325931 R n hRn hbound
-- Prefix-11 exclusion, case 1112131131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=350507. (D_11-177147)*n <= 350507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>350507. -/
theorem prefix11_excl_1112131131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 350507) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 350507 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 350507 R n hRn hbound
-- Prefix-11 exclusion, case 1112131211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=327979. (D_11-177147)*n <= 327979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327979. -/
theorem prefix11_excl_1112131211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 327979) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327979 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 327979 R n hRn hbound
-- Prefix-11 exclusion, case 1112131212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=344363. (D_11-177147)*n <= 344363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>344363. -/
theorem prefix11_excl_1112131212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 344363) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 344363 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 344363 R n hRn hbound
-- Prefix-11 exclusion, case 1112131221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=368939. (D_11-177147)*n <= 368939 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>368939. -/
theorem prefix11_excl_1112131221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 368939) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 368939 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 368939 R n hRn hbound
-- Prefix-11 exclusion, case 1112132111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=355627. (D_11-177147)*n <= 355627 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>355627. -/
theorem prefix11_excl_1112132111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 355627) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 355627 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 355627 R n hRn hbound
-- Prefix-11 exclusion, case 1112132112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=372011. (D_11-177147)*n <= 372011 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>372011. -/
theorem prefix11_excl_1112132112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 372011) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 372011 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 372011 R n hRn hbound
-- Prefix-11 exclusion, case 1112132121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=396587. (D_11-177147)*n <= 396587 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>396587. -/
theorem prefix11_excl_1112132121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 396587) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 396587 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 396587 R n hRn hbound
-- Prefix-11 exclusion, case 1112211111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=250603. (D_11-177147)*n <= 250603 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>250603. -/
theorem prefix11_excl_1112211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 250603) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 250603 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 250603 R n hRn hbound
-- Prefix-11 exclusion, case 1112211112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=254699. (D_11-177147)*n <= 254699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254699. -/
theorem prefix11_excl_1112211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 254699) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254699 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 254699 R n hRn hbound
-- Prefix-11 exclusion, case 1112211113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=262891. (D_11-177147)*n <= 262891 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>262891. -/
theorem prefix11_excl_1112211113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 262891) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 262891 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 262891 R n hRn hbound
-- Prefix-11 exclusion, case 1112211114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=279275. (D_11-177147)*n <= 279275 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>279275. -/
theorem prefix11_excl_1112211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 279275) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 279275 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 279275 R n hRn hbound
-- Prefix-11 exclusion, case 1112211121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=260843. (D_11-177147)*n <= 260843 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>260843. -/
theorem prefix11_excl_1112211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 260843) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 260843 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 260843 R n hRn hbound
-- Prefix-11 exclusion, case 1112211122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=269035. (D_11-177147)*n <= 269035 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269035. -/
theorem prefix11_excl_1112211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 269035) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269035 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 269035 R n hRn hbound
-- Prefix-11 exclusion, case 1112211123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=285419. (D_11-177147)*n <= 285419 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>285419. -/
theorem prefix11_excl_1112211123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 285419) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 285419 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 285419 R n hRn hbound
-- Prefix-11 exclusion, case 1112211131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=281323. (D_11-177147)*n <= 281323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>281323. -/
theorem prefix11_excl_1112211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 281323) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 281323 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 281323 R n hRn hbound
-- Prefix-11 exclusion, case 1112211132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=297707. (D_11-177147)*n <= 297707 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>297707. -/
theorem prefix11_excl_1112211132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 297707) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 297707 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 297707 R n hRn hbound
-- Prefix-11 exclusion, case 1112211141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=322283. (D_11-177147)*n <= 322283 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322283. -/
theorem prefix11_excl_1112211141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 322283) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322283 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 322283 R n hRn hbound
-- Prefix-11 exclusion, case 1112211211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=270059. (D_11-177147)*n <= 270059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270059. -/
theorem prefix11_excl_1112211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 270059) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270059 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 270059 R n hRn hbound
-- Prefix-11 exclusion, case 1112211212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=278251. (D_11-177147)*n <= 278251 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>278251. -/
theorem prefix11_excl_1112211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 278251) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 278251 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 278251 R n hRn hbound
-- Prefix-11 exclusion, case 1112211213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=294635. (D_11-177147)*n <= 294635 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>294635. -/
theorem prefix11_excl_1112211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 294635) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 294635 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 294635 R n hRn hbound
-- Prefix-11 exclusion, case 1112211221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=290539. (D_11-177147)*n <= 290539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>290539. -/
theorem prefix11_excl_1112211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 290539) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 290539 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 290539 R n hRn hbound
-- Prefix-11 exclusion, case 1112211222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=306923. (D_11-177147)*n <= 306923 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306923. -/
theorem prefix11_excl_1112211222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 306923) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306923 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 306923 R n hRn hbound
-- Prefix-11 exclusion, case 1112211231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=331499. (D_11-177147)*n <= 331499 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>331499. -/
theorem prefix11_excl_1112211231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 331499) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 331499 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 331499 R n hRn hbound
-- Prefix-11 exclusion, case 1112211311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=308971. (D_11-177147)*n <= 308971 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308971. -/
theorem prefix11_excl_1112211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 308971) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308971 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 308971 R n hRn hbound
-- Prefix-11 exclusion, case 1112211312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=325355. (D_11-177147)*n <= 325355 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>325355. -/
theorem prefix11_excl_1112211312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 325355) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 325355 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 325355 R n hRn hbound
-- Prefix-11 exclusion, case 1112211321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=349931. (D_11-177147)*n <= 349931 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>349931. -/
theorem prefix11_excl_1112211321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 349931) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 349931 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 349931 R n hRn hbound
-- Prefix-11 exclusion, case 1112212111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=283883. (D_11-177147)*n <= 283883 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>283883. -/
theorem prefix11_excl_1112212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 283883) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 283883 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 283883 R n hRn hbound
-- Prefix-11 exclusion, case 1112212112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=292075. (D_11-177147)*n <= 292075 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292075. -/
theorem prefix11_excl_1112212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 292075) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292075 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 292075 R n hRn hbound
-- Prefix-11 exclusion, case 1112212113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=308459. (D_11-177147)*n <= 308459 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308459. -/
theorem prefix11_excl_1112212113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 308459) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308459 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 308459 R n hRn hbound
-- Prefix-11 exclusion, case 1112212121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=304363. (D_11-177147)*n <= 304363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304363. -/
theorem prefix11_excl_1112212121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 304363) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304363 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 304363 R n hRn hbound
-- Prefix-11 exclusion, case 1112212122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=320747. (D_11-177147)*n <= 320747 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>320747. -/
theorem prefix11_excl_1112212122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 320747) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 320747 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 320747 R n hRn hbound
-- Prefix-11 exclusion, case 1112212131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=345323. (D_11-177147)*n <= 345323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>345323. -/
theorem prefix11_excl_1112212131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 345323) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 345323 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 345323 R n hRn hbound
-- Prefix-11 exclusion, case 1112212211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=322795. (D_11-177147)*n <= 322795 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322795. -/
theorem prefix11_excl_1112212211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 322795) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322795 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 322795 R n hRn hbound
-- Prefix-11 exclusion, case 1112212212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=339179. (D_11-177147)*n <= 339179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>339179. -/
theorem prefix11_excl_1112212212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 339179) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 339179 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 339179 R n hRn hbound
-- Prefix-11 exclusion, case 1112212221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=363755. (D_11-177147)*n <= 363755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>363755. -/
theorem prefix11_excl_1112212221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 363755) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 363755 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 363755 R n hRn hbound
-- Prefix-11 exclusion, case 1112213111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=350443. (D_11-177147)*n <= 350443 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>350443. -/
theorem prefix11_excl_1112213111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 350443) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 350443 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 350443 R n hRn hbound
-- Prefix-11 exclusion, case 1112213112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=366827. (D_11-177147)*n <= 366827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>366827. -/
theorem prefix11_excl_1112213112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 366827) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 366827 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 366827 R n hRn hbound
-- Prefix-11 exclusion, case 1112213121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=391403. (D_11-177147)*n <= 391403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>391403. -/
theorem prefix11_excl_1112213121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 391403) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 391403 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 391403 R n hRn hbound
-- Prefix-11 exclusion, case 1112221111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=304619. (D_11-177147)*n <= 304619 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304619. -/
theorem prefix11_excl_1112221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 304619) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304619 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 304619 R n hRn hbound
-- Prefix-11 exclusion, case 1112221112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=312811. (D_11-177147)*n <= 312811 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312811. -/
theorem prefix11_excl_1112221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 312811) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312811 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 312811 R n hRn hbound
-- Prefix-11 exclusion, case 1112221113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=329195. (D_11-177147)*n <= 329195 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>329195. -/
theorem prefix11_excl_1112221113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 329195) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 329195 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 329195 R n hRn hbound
-- Prefix-11 exclusion, case 1112221121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=325099. (D_11-177147)*n <= 325099 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>325099. -/
theorem prefix11_excl_1112221121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 325099) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 325099 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 325099 R n hRn hbound
-- Prefix-11 exclusion, case 1112221122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=341483. (D_11-177147)*n <= 341483 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>341483. -/
theorem prefix11_excl_1112221122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 341483) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 341483 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 341483 R n hRn hbound
-- Prefix-11 exclusion, case 1112221131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=366059. (D_11-177147)*n <= 366059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>366059. -/
theorem prefix11_excl_1112221131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 366059) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 366059 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 366059 R n hRn hbound
-- Prefix-11 exclusion, case 1112221211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=343531. (D_11-177147)*n <= 343531 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>343531. -/
theorem prefix11_excl_1112221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 343531) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 343531 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 343531 R n hRn hbound
-- Prefix-11 exclusion, case 1112221212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=359915. (D_11-177147)*n <= 359915 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>359915. -/
theorem prefix11_excl_1112221212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 359915) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 359915 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 359915 R n hRn hbound
-- Prefix-11 exclusion, case 1112221221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=384491. (D_11-177147)*n <= 384491 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>384491. -/
theorem prefix11_excl_1112221221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 384491) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 384491 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 384491 R n hRn hbound
-- Prefix-11 exclusion, case 1112222111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=371179. (D_11-177147)*n <= 371179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>371179. -/
theorem prefix11_excl_1112222111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 371179) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 371179 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 371179 R n hRn hbound
-- Prefix-11 exclusion, case 1112222112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=387563. (D_11-177147)*n <= 387563 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>387563. -/
theorem prefix11_excl_1112222112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 387563) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 387563 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 387563 R n hRn hbound
-- Prefix-11 exclusion, case 1112222121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=412139. (D_11-177147)*n <= 412139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>412139. -/
theorem prefix11_excl_1112222121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 412139) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 412139 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 412139 R n hRn hbound
-- Prefix-11 exclusion, case 1113111111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=273931. (D_11-177147)*n <= 273931 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>273931. -/
theorem prefix11_excl_1113111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 273931) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 273931 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 273931 R n hRn hbound
-- Prefix-11 exclusion, case 1113111112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=278027. (D_11-177147)*n <= 278027 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>278027. -/
theorem prefix11_excl_1113111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 278027) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 278027 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 278027 R n hRn hbound
-- Prefix-11 exclusion, case 1113111113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=286219. (D_11-177147)*n <= 286219 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>286219. -/
theorem prefix11_excl_1113111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 286219) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 286219 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 286219 R n hRn hbound
-- Prefix-11 exclusion, case 1113111114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=302603. (D_11-177147)*n <= 302603 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>302603. -/
theorem prefix11_excl_1113111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 302603) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 302603 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 302603 R n hRn hbound
-- Prefix-11 exclusion, case 1113111121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=284171. (D_11-177147)*n <= 284171 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>284171. -/
theorem prefix11_excl_1113111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 284171) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 284171 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 284171 R n hRn hbound
-- Prefix-11 exclusion, case 1113111122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=292363. (D_11-177147)*n <= 292363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292363. -/
theorem prefix11_excl_1113111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 292363) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292363 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 292363 R n hRn hbound
-- Prefix-11 exclusion, case 1113111123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=308747. (D_11-177147)*n <= 308747 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308747. -/
theorem prefix11_excl_1113111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 308747) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308747 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 308747 R n hRn hbound
-- Prefix-11 exclusion, case 1113111131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=304651. (D_11-177147)*n <= 304651 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304651. -/
theorem prefix11_excl_1113111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 304651) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304651 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 304651 R n hRn hbound
-- Prefix-11 exclusion, case 1113111132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=321035. (D_11-177147)*n <= 321035 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>321035. -/
theorem prefix11_excl_1113111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 321035) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 321035 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 321035 R n hRn hbound
-- Prefix-11 exclusion, case 1113111141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=345611. (D_11-177147)*n <= 345611 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>345611. -/
theorem prefix11_excl_1113111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 345611) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 345611 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 345611 R n hRn hbound
-- Prefix-11 exclusion, case 1113111211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=293387. (D_11-177147)*n <= 293387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>293387. -/
theorem prefix11_excl_1113111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 293387) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 293387 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 293387 R n hRn hbound
-- Prefix-11 exclusion, case 1113111212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=301579. (D_11-177147)*n <= 301579 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301579. -/
theorem prefix11_excl_1113111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 301579) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301579 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 301579 R n hRn hbound
-- Prefix-11 exclusion, case 1113111213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=317963. (D_11-177147)*n <= 317963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>317963. -/
theorem prefix11_excl_1113111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 317963) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 317963 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 317963 R n hRn hbound
-- Prefix-11 exclusion, case 1113111221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=313867. (D_11-177147)*n <= 313867 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313867. -/
theorem prefix11_excl_1113111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 313867) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313867 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 313867 R n hRn hbound
-- Prefix-11 exclusion, case 1113111222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=330251. (D_11-177147)*n <= 330251 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>330251. -/
theorem prefix11_excl_1113111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 330251) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 330251 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 330251 R n hRn hbound
-- Prefix-11 exclusion, case 1113111231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=354827. (D_11-177147)*n <= 354827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>354827. -/
theorem prefix11_excl_1113111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 354827) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 354827 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 354827 R n hRn hbound
-- Prefix-11 exclusion, case 1113111311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=332299. (D_11-177147)*n <= 332299 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>332299. -/
theorem prefix11_excl_1113111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 332299) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 332299 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 332299 R n hRn hbound
-- Prefix-11 exclusion, case 1113111312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=348683. (D_11-177147)*n <= 348683 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348683. -/
theorem prefix11_excl_1113111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 348683) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348683 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 348683 R n hRn hbound
-- Prefix-11 exclusion, case 1113111321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=373259. (D_11-177147)*n <= 373259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>373259. -/
theorem prefix11_excl_1113111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 373259) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 373259 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 373259 R n hRn hbound
-- Prefix-11 exclusion, case 1113112111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=307211. (D_11-177147)*n <= 307211 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>307211. -/
theorem prefix11_excl_1113112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 307211) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 307211 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 307211 R n hRn hbound
-- Prefix-11 exclusion, case 1113112112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=315403. (D_11-177147)*n <= 315403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>315403. -/
theorem prefix11_excl_1113112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 315403) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 315403 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 315403 R n hRn hbound
-- Prefix-11 exclusion, case 1113112113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=331787. (D_11-177147)*n <= 331787 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>331787. -/
theorem prefix11_excl_1113112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 331787) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 331787 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 331787 R n hRn hbound
-- Prefix-11 exclusion, case 1113112121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=327691. (D_11-177147)*n <= 327691 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327691. -/
theorem prefix11_excl_1113112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 327691) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327691 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 327691 R n hRn hbound
-- Prefix-11 exclusion, case 1113112122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=344075. (D_11-177147)*n <= 344075 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>344075. -/
theorem prefix11_excl_1113112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 344075) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 344075 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 344075 R n hRn hbound
-- Prefix-11 exclusion, case 1113112131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=368651. (D_11-177147)*n <= 368651 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>368651. -/
theorem prefix11_excl_1113112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 368651) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 368651 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 368651 R n hRn hbound
-- Prefix-11 exclusion, case 1113112211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=346123. (D_11-177147)*n <= 346123 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>346123. -/
theorem prefix11_excl_1113112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 346123) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 346123 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 346123 R n hRn hbound
-- Prefix-11 exclusion, case 1113112212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=362507. (D_11-177147)*n <= 362507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>362507. -/
theorem prefix11_excl_1113112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 362507) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 362507 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 362507 R n hRn hbound
-- Prefix-11 exclusion, case 1113112221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=387083. (D_11-177147)*n <= 387083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>387083. -/
theorem prefix11_excl_1113112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 387083) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 387083 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 387083 R n hRn hbound
-- Prefix-11 exclusion, case 1113113111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=373771. (D_11-177147)*n <= 373771 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>373771. -/
theorem prefix11_excl_1113113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 373771) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 373771 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 373771 R n hRn hbound
-- Prefix-11 exclusion, case 1113113112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=390155. (D_11-177147)*n <= 390155 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>390155. -/
theorem prefix11_excl_1113113112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 390155) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 390155 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 390155 R n hRn hbound
-- Prefix-11 exclusion, case 1113113121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=414731. (D_11-177147)*n <= 414731 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>414731. -/
theorem prefix11_excl_1113113121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 414731) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 414731 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 414731 R n hRn hbound
-- Prefix-11 exclusion, case 1113121111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=327947. (D_11-177147)*n <= 327947 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327947. -/
theorem prefix11_excl_1113121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 327947) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327947 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 327947 R n hRn hbound
-- Prefix-11 exclusion, case 1113121112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=336139. (D_11-177147)*n <= 336139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>336139. -/
theorem prefix11_excl_1113121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 336139) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 336139 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 336139 R n hRn hbound
-- Prefix-11 exclusion, case 1113121113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=352523. (D_11-177147)*n <= 352523 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>352523. -/
theorem prefix11_excl_1113121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 352523) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 352523 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 352523 R n hRn hbound
-- Prefix-11 exclusion, case 1113121121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=348427. (D_11-177147)*n <= 348427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348427. -/
theorem prefix11_excl_1113121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 348427) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348427 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 348427 R n hRn hbound
-- Prefix-11 exclusion, case 1113121122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=364811. (D_11-177147)*n <= 364811 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>364811. -/
theorem prefix11_excl_1113121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 364811) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 364811 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 364811 R n hRn hbound
-- Prefix-11 exclusion, case 1113121131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=389387. (D_11-177147)*n <= 389387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>389387. -/
theorem prefix11_excl_1113121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 389387) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 389387 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 389387 R n hRn hbound
-- Prefix-11 exclusion, case 1113121211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=366859. (D_11-177147)*n <= 366859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>366859. -/
theorem prefix11_excl_1113121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 366859) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 366859 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 366859 R n hRn hbound
-- Prefix-11 exclusion, case 1113121212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=383243. (D_11-177147)*n <= 383243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>383243. -/
theorem prefix11_excl_1113121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 383243) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 383243 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 383243 R n hRn hbound
-- Prefix-11 exclusion, case 1113121221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=407819. (D_11-177147)*n <= 407819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>407819. -/
theorem prefix11_excl_1113121221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 407819) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 407819 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 407819 R n hRn hbound
-- Prefix-11 exclusion, case 1113122111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=394507. (D_11-177147)*n <= 394507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>394507. -/
theorem prefix11_excl_1113122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 394507) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 394507 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 394507 R n hRn hbound
-- Prefix-11 exclusion, case 1113122112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=410891. (D_11-177147)*n <= 410891 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>410891. -/
theorem prefix11_excl_1113122112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 410891) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 410891 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 410891 R n hRn hbound
-- Prefix-11 exclusion, case 1113122121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=435467. (D_11-177147)*n <= 435467 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>435467. -/
theorem prefix11_excl_1113122121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 435467) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 435467 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 435467 R n hRn hbound
-- Prefix-11 exclusion, case 1121111111 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=225539. (D_11-177147)*n <= 225539 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>225539. -/
theorem prefix11_excl_1121111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 225539) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 225539 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 225539 R n hRn hbound
-- Prefix-11 exclusion, case 1121111112 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=227587. (D_11-177147)*n <= 227587 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>227587. -/
theorem prefix11_excl_1121111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 227587) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 227587 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 227587 R n hRn hbound
-- Prefix-11 exclusion, case 1121111113 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=231683. (D_11-177147)*n <= 231683 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>231683. -/
theorem prefix11_excl_1121111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 231683) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 231683 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 231683 R n hRn hbound
-- Prefix-11 exclusion, case 1121111114 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=239875. (D_11-177147)*n <= 239875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>239875. -/
theorem prefix11_excl_1121111114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 239875) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 239875 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 239875 R n hRn hbound
-- Prefix-11 exclusion, case 1121111115 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=256259. (D_11-177147)*n <= 256259 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>256259. -/
theorem prefix11_excl_1121111115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 256259) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 256259 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 256259 R n hRn hbound
-- Prefix-11 exclusion, case 1121111121 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=230659. (D_11-177147)*n <= 230659 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>230659. -/
theorem prefix11_excl_1121111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 230659) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 230659 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 230659 R n hRn hbound
-- Prefix-11 exclusion, case 1121111122 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=234755. (D_11-177147)*n <= 234755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>234755. -/
theorem prefix11_excl_1121111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 234755) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 234755 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 234755 R n hRn hbound
-- Prefix-11 exclusion, case 1121111123 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=242947. (D_11-177147)*n <= 242947 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>242947. -/
theorem prefix11_excl_1121111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 242947) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 242947 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 242947 R n hRn hbound
-- Prefix-11 exclusion, case 1121111124 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=259331. (D_11-177147)*n <= 259331 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>259331. -/
theorem prefix11_excl_1121111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 259331) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 259331 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 259331 R n hRn hbound
-- Prefix-11 exclusion, case 1121111131 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=240899. (D_11-177147)*n <= 240899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>240899. -/
theorem prefix11_excl_1121111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 240899) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 240899 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 240899 R n hRn hbound
-- Prefix-11 exclusion, case 1121111132 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=249091. (D_11-177147)*n <= 249091 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>249091. -/
theorem prefix11_excl_1121111132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 249091) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 249091 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 249091 R n hRn hbound
-- Prefix-11 exclusion, case 1121111133 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=265475. (D_11-177147)*n <= 265475 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>265475. -/
theorem prefix11_excl_1121111133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 265475) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 265475 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 265475 R n hRn hbound
-- Prefix-11 exclusion, case 1121111141 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=261379. (D_11-177147)*n <= 261379 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>261379. -/
theorem prefix11_excl_1121111141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 261379) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 261379 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 261379 R n hRn hbound
-- Prefix-11 exclusion, case 1121111142 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=277763. (D_11-177147)*n <= 277763 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>277763. -/
theorem prefix11_excl_1121111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 277763) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 277763 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 277763 R n hRn hbound
-- Prefix-11 exclusion, case 1121111151 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=302339. (D_11-177147)*n <= 302339 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>302339. -/
theorem prefix11_excl_1121111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 302339) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 302339 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 302339 R n hRn hbound
-- Prefix-11 exclusion, case 1121111211 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=235267. (D_11-177147)*n <= 235267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>235267. -/
theorem prefix11_excl_1121111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 235267) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 235267 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 235267 R n hRn hbound
-- Prefix-11 exclusion, case 1121111212 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=239363. (D_11-177147)*n <= 239363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>239363. -/
theorem prefix11_excl_1121111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 239363) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 239363 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 239363 R n hRn hbound
-- Prefix-11 exclusion, case 1121111213 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=247555. (D_11-177147)*n <= 247555 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>247555. -/
theorem prefix11_excl_1121111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 247555) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 247555 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 247555 R n hRn hbound
-- Prefix-11 exclusion, case 1121111214 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=263939. (D_11-177147)*n <= 263939 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>263939. -/
theorem prefix11_excl_1121111214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 263939) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 263939 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 263939 R n hRn hbound
-- Prefix-11 exclusion, case 1121111221 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=245507. (D_11-177147)*n <= 245507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>245507. -/
theorem prefix11_excl_1121111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 245507) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 245507 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 245507 R n hRn hbound
-- Prefix-11 exclusion, case 1121111222 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=253699. (D_11-177147)*n <= 253699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>253699. -/
theorem prefix11_excl_1121111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 253699) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 253699 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 253699 R n hRn hbound
-- Prefix-11 exclusion, case 1121111223 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=270083. (D_11-177147)*n <= 270083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270083. -/
theorem prefix11_excl_1121111223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 270083) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270083 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 270083 R n hRn hbound
-- Prefix-11 exclusion, case 1121111231 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=265987. (D_11-177147)*n <= 265987 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>265987. -/
theorem prefix11_excl_1121111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 265987) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 265987 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 265987 R n hRn hbound
-- Prefix-11 exclusion, case 1121111232 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=282371. (D_11-177147)*n <= 282371 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>282371. -/
theorem prefix11_excl_1121111232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 282371) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 282371 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 282371 R n hRn hbound
-- Prefix-11 exclusion, case 1121111241 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=306947. (D_11-177147)*n <= 306947 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306947. -/
theorem prefix11_excl_1121111241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 306947) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306947 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 306947 R n hRn hbound
-- Prefix-11 exclusion, case 1121111311 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=254723. (D_11-177147)*n <= 254723 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254723. -/
theorem prefix11_excl_1121111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 254723) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254723 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 254723 R n hRn hbound
-- Prefix-11 exclusion, case 1121111312 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=262915. (D_11-177147)*n <= 262915 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>262915. -/
theorem prefix11_excl_1121111312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 262915) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 262915 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 262915 R n hRn hbound
-- Prefix-11 exclusion, case 1121111313 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=279299. (D_11-177147)*n <= 279299 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>279299. -/
theorem prefix11_excl_1121111313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 279299) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 279299 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 279299 R n hRn hbound
-- Prefix-11 exclusion, case 1121111321 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=275203. (D_11-177147)*n <= 275203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>275203. -/
theorem prefix11_excl_1121111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 275203) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 275203 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 275203 R n hRn hbound
-- Prefix-11 exclusion, case 1121111322 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=291587. (D_11-177147)*n <= 291587 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>291587. -/
theorem prefix11_excl_1121111322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 291587) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 291587 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 291587 R n hRn hbound
-- Prefix-11 exclusion, case 1121111331 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=316163. (D_11-177147)*n <= 316163 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>316163. -/
theorem prefix11_excl_1121111331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 316163) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 316163 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 316163 R n hRn hbound
-- Prefix-11 exclusion, case 1121111411 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=293635. (D_11-177147)*n <= 293635 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>293635. -/
theorem prefix11_excl_1121111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 293635) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 293635 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 293635 R n hRn hbound
-- Prefix-11 exclusion, case 1121111412 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=310019. (D_11-177147)*n <= 310019 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>310019. -/
theorem prefix11_excl_1121111412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 310019) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 310019 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 310019 R n hRn hbound
-- Prefix-11 exclusion, case 1121111421 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=334595. (D_11-177147)*n <= 334595 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>334595. -/
theorem prefix11_excl_1121111421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 334595) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 334595 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 334595 R n hRn hbound
-- Prefix-11 exclusion, case 1121112111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=242179. (D_11-177147)*n <= 242179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>242179. -/
theorem prefix11_excl_1121112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 242179) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 242179 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 242179 R n hRn hbound
-- Prefix-11 exclusion, case 1121112112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=246275. (D_11-177147)*n <= 246275 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>246275. -/
theorem prefix11_excl_1121112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 246275) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 246275 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 246275 R n hRn hbound
-- Prefix-11 exclusion, case 1121112113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=254467. (D_11-177147)*n <= 254467 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>254467. -/
theorem prefix11_excl_1121112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 254467) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 254467 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 254467 R n hRn hbound
-- Prefix-11 exclusion, case 1121112114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=270851. (D_11-177147)*n <= 270851 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270851. -/
theorem prefix11_excl_1121112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 270851) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270851 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 270851 R n hRn hbound
-- Prefix-11 exclusion, case 1121112121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=252419. (D_11-177147)*n <= 252419 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>252419. -/
theorem prefix11_excl_1121112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 252419) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 252419 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 252419 R n hRn hbound
-- Prefix-11 exclusion, case 1121112122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=260611. (D_11-177147)*n <= 260611 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>260611. -/
theorem prefix11_excl_1121112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 260611) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 260611 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 260611 R n hRn hbound
-- Prefix-11 exclusion, case 1121112123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=276995. (D_11-177147)*n <= 276995 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>276995. -/
theorem prefix11_excl_1121112123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 276995) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 276995 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 276995 R n hRn hbound
-- Prefix-11 exclusion, case 1121112131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=272899. (D_11-177147)*n <= 272899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>272899. -/
theorem prefix11_excl_1121112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 272899) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 272899 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 272899 R n hRn hbound
-- Prefix-11 exclusion, case 1121112132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=289283. (D_11-177147)*n <= 289283 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>289283. -/
theorem prefix11_excl_1121112132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 289283) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 289283 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 289283 R n hRn hbound
-- Prefix-11 exclusion, case 1121112141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=313859. (D_11-177147)*n <= 313859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313859. -/
theorem prefix11_excl_1121112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 313859) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313859 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 313859 R n hRn hbound
-- Prefix-11 exclusion, case 1121112211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=261635. (D_11-177147)*n <= 261635 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>261635. -/
theorem prefix11_excl_1121112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 261635) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 261635 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 261635 R n hRn hbound
-- Prefix-11 exclusion, case 1121112212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=269827. (D_11-177147)*n <= 269827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269827. -/
theorem prefix11_excl_1121112212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 269827) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269827 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 269827 R n hRn hbound
-- Prefix-11 exclusion, case 1121112213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=286211. (D_11-177147)*n <= 286211 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>286211. -/
theorem prefix11_excl_1121112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 286211) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 286211 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 286211 R n hRn hbound
-- Prefix-11 exclusion, case 1121112221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=282115. (D_11-177147)*n <= 282115 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>282115. -/
theorem prefix11_excl_1121112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 282115) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 282115 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 282115 R n hRn hbound
-- Prefix-11 exclusion, case 1121112222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=298499. (D_11-177147)*n <= 298499 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>298499. -/
theorem prefix11_excl_1121112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 298499) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 298499 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 298499 R n hRn hbound
-- Prefix-11 exclusion, case 1121112231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=323075. (D_11-177147)*n <= 323075 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>323075. -/
theorem prefix11_excl_1121112231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 323075) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 323075 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 323075 R n hRn hbound
-- Prefix-11 exclusion, case 1121112311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=300547. (D_11-177147)*n <= 300547 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>300547. -/
theorem prefix11_excl_1121112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 300547) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 300547 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 300547 R n hRn hbound
-- Prefix-11 exclusion, case 1121112312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=316931. (D_11-177147)*n <= 316931 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>316931. -/
theorem prefix11_excl_1121112312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 316931) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 316931 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 316931 R n hRn hbound
-- Prefix-11 exclusion, case 1121112321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=341507. (D_11-177147)*n <= 341507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>341507. -/
theorem prefix11_excl_1121112321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 341507) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 341507 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 341507 R n hRn hbound
-- Prefix-11 exclusion, case 1121113111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=275459. (D_11-177147)*n <= 275459 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>275459. -/
theorem prefix11_excl_1121113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 275459) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 275459 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 275459 R n hRn hbound
-- Prefix-11 exclusion, case 1121113112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=283651. (D_11-177147)*n <= 283651 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>283651. -/
theorem prefix11_excl_1121113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 283651) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 283651 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 283651 R n hRn hbound
-- Prefix-11 exclusion, case 1121113113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=300035. (D_11-177147)*n <= 300035 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>300035. -/
theorem prefix11_excl_1121113113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 300035) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 300035 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 300035 R n hRn hbound
-- Prefix-11 exclusion, case 1121113121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=295939. (D_11-177147)*n <= 295939 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>295939. -/
theorem prefix11_excl_1121113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 295939) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 295939 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 295939 R n hRn hbound
-- Prefix-11 exclusion, case 1121113122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=312323. (D_11-177147)*n <= 312323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312323. -/
theorem prefix11_excl_1121113122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 312323) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312323 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 312323 R n hRn hbound
-- Prefix-11 exclusion, case 1121113131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=336899. (D_11-177147)*n <= 336899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>336899. -/
theorem prefix11_excl_1121113131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 336899) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 336899 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 336899 R n hRn hbound
-- Prefix-11 exclusion, case 1121113211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=314371. (D_11-177147)*n <= 314371 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>314371. -/
theorem prefix11_excl_1121113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 314371) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 314371 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 314371 R n hRn hbound
-- Prefix-11 exclusion, case 1121113212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=330755. (D_11-177147)*n <= 330755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>330755. -/
theorem prefix11_excl_1121113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 330755) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 330755 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 330755 R n hRn hbound
-- Prefix-11 exclusion, case 1121113221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=355331. (D_11-177147)*n <= 355331 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>355331. -/
theorem prefix11_excl_1121113221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 355331) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 355331 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 355331 R n hRn hbound
-- Prefix-11 exclusion, case 1121114111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=342019. (D_11-177147)*n <= 342019 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>342019. -/
theorem prefix11_excl_1121114111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 342019) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 342019 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 342019 R n hRn hbound
-- Prefix-11 exclusion, case 1121114112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=358403. (D_11-177147)*n <= 358403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>358403. -/
theorem prefix11_excl_1121114112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 358403) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 358403 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 358403 R n hRn hbound
-- Prefix-11 exclusion, case 1121114121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=382979. (D_11-177147)*n <= 382979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>382979. -/
theorem prefix11_excl_1121114121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 382979) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 382979 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 382979 R n hRn hbound
-- Prefix-11 exclusion, case 1121121111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=252547. (D_11-177147)*n <= 252547 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>252547. -/
theorem prefix11_excl_1121121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 252547) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 252547 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 252547 R n hRn hbound
-- Prefix-11 exclusion, case 1121121112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=256643. (D_11-177147)*n <= 256643 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>256643. -/
theorem prefix11_excl_1121121112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 256643) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 256643 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 256643 R n hRn hbound
-- Prefix-11 exclusion, case 1121121113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=264835. (D_11-177147)*n <= 264835 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>264835. -/
theorem prefix11_excl_1121121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 264835) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 264835 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 264835 R n hRn hbound
-- Prefix-11 exclusion, case 1121121114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=281219. (D_11-177147)*n <= 281219 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>281219. -/
theorem prefix11_excl_1121121114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 281219) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 281219 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 281219 R n hRn hbound
-- Prefix-11 exclusion, case 1121121121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=262787. (D_11-177147)*n <= 262787 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>262787. -/
theorem prefix11_excl_1121121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 262787) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 262787 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 262787 R n hRn hbound
-- Prefix-11 exclusion, case 1121121122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=270979. (D_11-177147)*n <= 270979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>270979. -/
theorem prefix11_excl_1121121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 270979) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 270979 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 270979 R n hRn hbound
-- Prefix-11 exclusion, case 1121121123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=287363. (D_11-177147)*n <= 287363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287363. -/
theorem prefix11_excl_1121121123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 287363) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287363 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 287363 R n hRn hbound
-- Prefix-11 exclusion, case 1121121131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=283267. (D_11-177147)*n <= 283267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>283267. -/
theorem prefix11_excl_1121121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 283267) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 283267 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 283267 R n hRn hbound
-- Prefix-11 exclusion, case 1121121132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=299651. (D_11-177147)*n <= 299651 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>299651. -/
theorem prefix11_excl_1121121132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 299651) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 299651 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 299651 R n hRn hbound
-- Prefix-11 exclusion, case 1121121141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=324227. (D_11-177147)*n <= 324227 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324227. -/
theorem prefix11_excl_1121121141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 324227) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324227 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 324227 R n hRn hbound
-- Prefix-11 exclusion, case 1121121211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=272003. (D_11-177147)*n <= 272003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>272003. -/
theorem prefix11_excl_1121121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 272003) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 272003 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 272003 R n hRn hbound
-- Prefix-11 exclusion, case 1121121212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=280195. (D_11-177147)*n <= 280195 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>280195. -/
theorem prefix11_excl_1121121212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 280195) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 280195 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 280195 R n hRn hbound
-- Prefix-11 exclusion, case 1121121213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=296579. (D_11-177147)*n <= 296579 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296579. -/
theorem prefix11_excl_1121121213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 296579) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296579 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 296579 R n hRn hbound
-- Prefix-11 exclusion, case 1121121221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=292483. (D_11-177147)*n <= 292483 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292483. -/
theorem prefix11_excl_1121121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 292483) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292483 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 292483 R n hRn hbound
-- Prefix-11 exclusion, case 1121121222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=308867. (D_11-177147)*n <= 308867 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308867. -/
theorem prefix11_excl_1121121222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 308867) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308867 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 308867 R n hRn hbound
-- Prefix-11 exclusion, case 1121121231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=333443. (D_11-177147)*n <= 333443 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>333443. -/
theorem prefix11_excl_1121121231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 333443) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 333443 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 333443 R n hRn hbound
-- Prefix-11 exclusion, case 1121121311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=310915. (D_11-177147)*n <= 310915 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>310915. -/
theorem prefix11_excl_1121121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 310915) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 310915 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 310915 R n hRn hbound
-- Prefix-11 exclusion, case 1121121312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=327299. (D_11-177147)*n <= 327299 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327299. -/
theorem prefix11_excl_1121121312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 327299) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327299 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 327299 R n hRn hbound
-- Prefix-11 exclusion, case 1121121321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=351875. (D_11-177147)*n <= 351875 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>351875. -/
theorem prefix11_excl_1121121321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 351875) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 351875 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 351875 R n hRn hbound
-- Prefix-11 exclusion, case 1121122111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=285827. (D_11-177147)*n <= 285827 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>285827. -/
theorem prefix11_excl_1121122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 285827) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 285827 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 285827 R n hRn hbound
-- Prefix-11 exclusion, case 1121122112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=294019. (D_11-177147)*n <= 294019 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>294019. -/
theorem prefix11_excl_1121122112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 294019) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 294019 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 294019 R n hRn hbound
-- Prefix-11 exclusion, case 1121122113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=310403. (D_11-177147)*n <= 310403 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>310403. -/
theorem prefix11_excl_1121122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 310403) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 310403 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 310403 R n hRn hbound
-- Prefix-11 exclusion, case 1121122121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=306307. (D_11-177147)*n <= 306307 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306307. -/
theorem prefix11_excl_1121122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 306307) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306307 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 306307 R n hRn hbound
-- Prefix-11 exclusion, case 1121122122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=322691. (D_11-177147)*n <= 322691 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322691. -/
theorem prefix11_excl_1121122122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 322691) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322691 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 322691 R n hRn hbound
-- Prefix-11 exclusion, case 1121122131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=347267. (D_11-177147)*n <= 347267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>347267. -/
theorem prefix11_excl_1121122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 347267) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 347267 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 347267 R n hRn hbound
-- Prefix-11 exclusion, case 1121122211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=324739. (D_11-177147)*n <= 324739 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324739. -/
theorem prefix11_excl_1121122211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 324739) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324739 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 324739 R n hRn hbound
-- Prefix-11 exclusion, case 1121122212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=341123. (D_11-177147)*n <= 341123 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>341123. -/
theorem prefix11_excl_1121122212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 341123) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 341123 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 341123 R n hRn hbound
-- Prefix-11 exclusion, case 1121122221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=365699. (D_11-177147)*n <= 365699 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>365699. -/
theorem prefix11_excl_1121122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 365699) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 365699 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 365699 R n hRn hbound
-- Prefix-11 exclusion, case 1121123111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=352387. (D_11-177147)*n <= 352387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>352387. -/
theorem prefix11_excl_1121123111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 352387) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 352387 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 352387 R n hRn hbound
-- Prefix-11 exclusion, case 1121123112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=368771. (D_11-177147)*n <= 368771 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>368771. -/
theorem prefix11_excl_1121123112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 368771) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 368771 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 368771 R n hRn hbound
-- Prefix-11 exclusion, case 1121123121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=393347. (D_11-177147)*n <= 393347 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>393347. -/
theorem prefix11_excl_1121123121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 393347) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 393347 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 393347 R n hRn hbound
-- Prefix-11 exclusion, case 1121131111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=306563. (D_11-177147)*n <= 306563 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306563. -/
theorem prefix11_excl_1121131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 306563) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306563 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 306563 R n hRn hbound
-- Prefix-11 exclusion, case 1121131112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=314755. (D_11-177147)*n <= 314755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>314755. -/
theorem prefix11_excl_1121131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 314755) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 314755 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 314755 R n hRn hbound
-- Prefix-11 exclusion, case 1121131113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=331139. (D_11-177147)*n <= 331139 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>331139. -/
theorem prefix11_excl_1121131113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 331139) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 331139 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 331139 R n hRn hbound
-- Prefix-11 exclusion, case 1121131121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=327043. (D_11-177147)*n <= 327043 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327043. -/
theorem prefix11_excl_1121131121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 327043) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327043 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 327043 R n hRn hbound
-- Prefix-11 exclusion, case 1121131122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=343427. (D_11-177147)*n <= 343427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>343427. -/
theorem prefix11_excl_1121131122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 343427) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 343427 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 343427 R n hRn hbound
-- Prefix-11 exclusion, case 1121131131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=368003. (D_11-177147)*n <= 368003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>368003. -/
theorem prefix11_excl_1121131131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 368003) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 368003 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 368003 R n hRn hbound
-- Prefix-11 exclusion, case 1121131211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=345475. (D_11-177147)*n <= 345475 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>345475. -/
theorem prefix11_excl_1121131211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 345475) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 345475 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 345475 R n hRn hbound
-- Prefix-11 exclusion, case 1121131212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=361859. (D_11-177147)*n <= 361859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>361859. -/
theorem prefix11_excl_1121131212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 361859) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 361859 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 361859 R n hRn hbound
-- Prefix-11 exclusion, case 1121131221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=386435. (D_11-177147)*n <= 386435 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>386435. -/
theorem prefix11_excl_1121131221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 386435) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 386435 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 386435 R n hRn hbound
-- Prefix-11 exclusion, case 1121132111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=373123. (D_11-177147)*n <= 373123 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>373123. -/
theorem prefix11_excl_1121132111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 373123) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 373123 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 373123 R n hRn hbound
-- Prefix-11 exclusion, case 1121132112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=389507. (D_11-177147)*n <= 389507 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>389507. -/
theorem prefix11_excl_1121132112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 389507) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 389507 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 389507 R n hRn hbound
-- Prefix-11 exclusion, case 1121132121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=414083. (D_11-177147)*n <= 414083 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>414083. -/
theorem prefix11_excl_1121132121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 414083) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 414083 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 414083 R n hRn hbound
-- Prefix-11 exclusion, case 1121211111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=268099. (D_11-177147)*n <= 268099 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>268099. -/
theorem prefix11_excl_1121211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 268099) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 268099 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 268099 R n hRn hbound
-- Prefix-11 exclusion, case 1121211112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=272195. (D_11-177147)*n <= 272195 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>272195. -/
theorem prefix11_excl_1121211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 272195) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 272195 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 272195 R n hRn hbound
-- Prefix-11 exclusion, case 1121211113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=280387. (D_11-177147)*n <= 280387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>280387. -/
theorem prefix11_excl_1121211113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 280387) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 280387 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 280387 R n hRn hbound
-- Prefix-11 exclusion, case 1121211114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=296771. (D_11-177147)*n <= 296771 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296771. -/
theorem prefix11_excl_1121211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 296771) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296771 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 296771 R n hRn hbound
-- Prefix-11 exclusion, case 1121211121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=278339. (D_11-177147)*n <= 278339 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>278339. -/
theorem prefix11_excl_1121211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 278339) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 278339 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 278339 R n hRn hbound
-- Prefix-11 exclusion, case 1121211122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=286531. (D_11-177147)*n <= 286531 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>286531. -/
theorem prefix11_excl_1121211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 286531) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 286531 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 286531 R n hRn hbound
-- Prefix-11 exclusion, case 1121211123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=302915. (D_11-177147)*n <= 302915 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>302915. -/
theorem prefix11_excl_1121211123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 302915) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 302915 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 302915 R n hRn hbound
-- Prefix-11 exclusion, case 1121211131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=298819. (D_11-177147)*n <= 298819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>298819. -/
theorem prefix11_excl_1121211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 298819) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 298819 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 298819 R n hRn hbound
-- Prefix-11 exclusion, case 1121211132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=315203. (D_11-177147)*n <= 315203 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>315203. -/
theorem prefix11_excl_1121211132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 315203) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 315203 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 315203 R n hRn hbound
-- Prefix-11 exclusion, case 1121211141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=339779. (D_11-177147)*n <= 339779 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>339779. -/
theorem prefix11_excl_1121211141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 339779) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 339779 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 339779 R n hRn hbound
-- Prefix-11 exclusion, case 1121211211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=287555. (D_11-177147)*n <= 287555 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287555. -/
theorem prefix11_excl_1121211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 287555) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287555 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 287555 R n hRn hbound
-- Prefix-11 exclusion, case 1121211212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=295747. (D_11-177147)*n <= 295747 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>295747. -/
theorem prefix11_excl_1121211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 295747) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 295747 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 295747 R n hRn hbound
-- Prefix-11 exclusion, case 1121211213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=312131. (D_11-177147)*n <= 312131 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312131. -/
theorem prefix11_excl_1121211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 312131) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312131 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 312131 R n hRn hbound
-- Prefix-11 exclusion, case 1121211221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=308035. (D_11-177147)*n <= 308035 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308035. -/
theorem prefix11_excl_1121211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 308035) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308035 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 308035 R n hRn hbound
-- Prefix-11 exclusion, case 1121211222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=324419. (D_11-177147)*n <= 324419 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324419. -/
theorem prefix11_excl_1121211222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 324419) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324419 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 324419 R n hRn hbound
-- Prefix-11 exclusion, case 1121211231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=348995. (D_11-177147)*n <= 348995 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348995. -/
theorem prefix11_excl_1121211231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 348995) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348995 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 348995 R n hRn hbound
-- Prefix-11 exclusion, case 1121211311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=326467. (D_11-177147)*n <= 326467 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>326467. -/
theorem prefix11_excl_1121211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 326467) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 326467 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 326467 R n hRn hbound
-- Prefix-11 exclusion, case 1121211312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=342851. (D_11-177147)*n <= 342851 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>342851. -/
theorem prefix11_excl_1121211312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 342851) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 342851 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 342851 R n hRn hbound
-- Prefix-11 exclusion, case 1121211321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=367427. (D_11-177147)*n <= 367427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>367427. -/
theorem prefix11_excl_1121211321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 367427) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 367427 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 367427 R n hRn hbound
-- Prefix-11 exclusion, case 1121212111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=301379. (D_11-177147)*n <= 301379 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301379. -/
theorem prefix11_excl_1121212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 301379) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301379 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 301379 R n hRn hbound
-- Prefix-11 exclusion, case 1121212112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=309571. (D_11-177147)*n <= 309571 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>309571. -/
theorem prefix11_excl_1121212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 309571) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 309571 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 309571 R n hRn hbound
-- Prefix-11 exclusion, case 1121212113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=325955. (D_11-177147)*n <= 325955 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>325955. -/
theorem prefix11_excl_1121212113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 325955) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 325955 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 325955 R n hRn hbound
-- Prefix-11 exclusion, case 1121212121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=321859. (D_11-177147)*n <= 321859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>321859. -/
theorem prefix11_excl_1121212121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 321859) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 321859 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 321859 R n hRn hbound
-- Prefix-11 exclusion, case 1121212122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=338243. (D_11-177147)*n <= 338243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>338243. -/
theorem prefix11_excl_1121212122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 338243) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 338243 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 338243 R n hRn hbound
-- Prefix-11 exclusion, case 1121212131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=362819. (D_11-177147)*n <= 362819 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>362819. -/
theorem prefix11_excl_1121212131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 362819) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 362819 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 362819 R n hRn hbound
-- Prefix-11 exclusion, case 1121212211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=340291. (D_11-177147)*n <= 340291 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>340291. -/
theorem prefix11_excl_1121212211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 340291) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 340291 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 340291 R n hRn hbound
-- Prefix-11 exclusion, case 1121212212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=356675. (D_11-177147)*n <= 356675 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>356675. -/
theorem prefix11_excl_1121212212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 356675) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 356675 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 356675 R n hRn hbound
-- Prefix-11 exclusion, case 1121212221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=381251. (D_11-177147)*n <= 381251 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>381251. -/
theorem prefix11_excl_1121212221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 381251) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 381251 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 381251 R n hRn hbound
-- Prefix-11 exclusion, case 1121213111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=367939. (D_11-177147)*n <= 367939 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>367939. -/
theorem prefix11_excl_1121213111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 367939) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 367939 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 367939 R n hRn hbound
-- Prefix-11 exclusion, case 1121213112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=384323. (D_11-177147)*n <= 384323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>384323. -/
theorem prefix11_excl_1121213112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 384323) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 384323 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 384323 R n hRn hbound
-- Prefix-11 exclusion, case 1121213121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=408899. (D_11-177147)*n <= 408899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>408899. -/
theorem prefix11_excl_1121213121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 408899) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 408899 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 408899 R n hRn hbound
-- Prefix-11 exclusion, case 1121221111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=322115. (D_11-177147)*n <= 322115 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322115. -/
theorem prefix11_excl_1121221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 322115) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322115 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 322115 R n hRn hbound
-- Prefix-11 exclusion, case 1121221112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=330307. (D_11-177147)*n <= 330307 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>330307. -/
theorem prefix11_excl_1121221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 330307) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 330307 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 330307 R n hRn hbound
-- Prefix-11 exclusion, case 1121221113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=346691. (D_11-177147)*n <= 346691 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>346691. -/
theorem prefix11_excl_1121221113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 346691) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 346691 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 346691 R n hRn hbound
-- Prefix-11 exclusion, case 1121221121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=342595. (D_11-177147)*n <= 342595 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>342595. -/
theorem prefix11_excl_1121221121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 342595) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 342595 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 342595 R n hRn hbound
-- Prefix-11 exclusion, case 1121221122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=358979. (D_11-177147)*n <= 358979 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>358979. -/
theorem prefix11_excl_1121221122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 358979) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 358979 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 358979 R n hRn hbound
-- Prefix-11 exclusion, case 1121221131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=383555. (D_11-177147)*n <= 383555 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>383555. -/
theorem prefix11_excl_1121221131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 383555) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 383555 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 383555 R n hRn hbound
-- Prefix-11 exclusion, case 1121221211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=361027. (D_11-177147)*n <= 361027 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>361027. -/
theorem prefix11_excl_1121221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 361027) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 361027 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 361027 R n hRn hbound
-- Prefix-11 exclusion, case 1121221212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=377411. (D_11-177147)*n <= 377411 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>377411. -/
theorem prefix11_excl_1121221212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 377411) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 377411 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 377411 R n hRn hbound
-- Prefix-11 exclusion, case 1121221221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=401987. (D_11-177147)*n <= 401987 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>401987. -/
theorem prefix11_excl_1121221221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 401987) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 401987 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 401987 R n hRn hbound
-- Prefix-11 exclusion, case 1121222111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=388675. (D_11-177147)*n <= 388675 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>388675. -/
theorem prefix11_excl_1121222111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 388675) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 388675 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 388675 R n hRn hbound
-- Prefix-11 exclusion, case 1121222112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=405059. (D_11-177147)*n <= 405059 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>405059. -/
theorem prefix11_excl_1121222112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 405059) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 405059 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 405059 R n hRn hbound
-- Prefix-11 exclusion, case 1121222121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=429635. (D_11-177147)*n <= 429635 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>429635. -/
theorem prefix11_excl_1121222121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 429635) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 429635 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 429635 R n hRn hbound
-- Prefix-11 exclusion, case 1122111111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=291427. (D_11-177147)*n <= 291427 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>291427. -/
theorem prefix11_excl_1122111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 291427) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 291427 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 291427 R n hRn hbound
-- Prefix-11 exclusion, case 1122111112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=295523. (D_11-177147)*n <= 295523 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>295523. -/
theorem prefix11_excl_1122111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 295523) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 295523 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 295523 R n hRn hbound
-- Prefix-11 exclusion, case 1122111113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=303715. (D_11-177147)*n <= 303715 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>303715. -/
theorem prefix11_excl_1122111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 303715) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 303715 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 303715 R n hRn hbound
-- Prefix-11 exclusion, case 1122111114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=320099. (D_11-177147)*n <= 320099 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>320099. -/
theorem prefix11_excl_1122111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 320099) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 320099 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 320099 R n hRn hbound
-- Prefix-11 exclusion, case 1122111121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=301667. (D_11-177147)*n <= 301667 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301667. -/
theorem prefix11_excl_1122111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 301667) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301667 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 301667 R n hRn hbound
-- Prefix-11 exclusion, case 1122111122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=309859. (D_11-177147)*n <= 309859 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>309859. -/
theorem prefix11_excl_1122111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 309859) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 309859 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 309859 R n hRn hbound
-- Prefix-11 exclusion, case 1122111123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=326243. (D_11-177147)*n <= 326243 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>326243. -/
theorem prefix11_excl_1122111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 326243) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 326243 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 326243 R n hRn hbound
-- Prefix-11 exclusion, case 1122111131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=322147. (D_11-177147)*n <= 322147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322147. -/
theorem prefix11_excl_1122111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 322147) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322147 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 322147 R n hRn hbound
-- Prefix-11 exclusion, case 1122111132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=338531. (D_11-177147)*n <= 338531 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>338531. -/
theorem prefix11_excl_1122111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 338531) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 338531 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 338531 R n hRn hbound
-- Prefix-11 exclusion, case 1122111141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=363107. (D_11-177147)*n <= 363107 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>363107. -/
theorem prefix11_excl_1122111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 363107) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 363107 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 363107 R n hRn hbound
-- Prefix-11 exclusion, case 1122111211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=310883. (D_11-177147)*n <= 310883 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>310883. -/
theorem prefix11_excl_1122111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 310883) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 310883 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 310883 R n hRn hbound
-- Prefix-11 exclusion, case 1122111212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=319075. (D_11-177147)*n <= 319075 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>319075. -/
theorem prefix11_excl_1122111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 319075) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 319075 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 319075 R n hRn hbound
-- Prefix-11 exclusion, case 1122111213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=335459. (D_11-177147)*n <= 335459 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>335459. -/
theorem prefix11_excl_1122111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 335459) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 335459 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 335459 R n hRn hbound
-- Prefix-11 exclusion, case 1122111221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=331363. (D_11-177147)*n <= 331363 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>331363. -/
theorem prefix11_excl_1122111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 331363) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 331363 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 331363 R n hRn hbound
-- Prefix-11 exclusion, case 1122111222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=347747. (D_11-177147)*n <= 347747 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>347747. -/
theorem prefix11_excl_1122111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 347747) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 347747 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 347747 R n hRn hbound
-- Prefix-11 exclusion, case 1122111231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=372323. (D_11-177147)*n <= 372323 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>372323. -/
theorem prefix11_excl_1122111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 372323) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 372323 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 372323 R n hRn hbound
-- Prefix-11 exclusion, case 1122111311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=349795. (D_11-177147)*n <= 349795 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>349795. -/
theorem prefix11_excl_1122111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 349795) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 349795 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 349795 R n hRn hbound
-- Prefix-11 exclusion, case 1122111312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=366179. (D_11-177147)*n <= 366179 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>366179. -/
theorem prefix11_excl_1122111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 366179) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 366179 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 366179 R n hRn hbound
-- Prefix-11 exclusion, case 1122111321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=390755. (D_11-177147)*n <= 390755 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>390755. -/
theorem prefix11_excl_1122111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 390755) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 390755 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 390755 R n hRn hbound
-- Prefix-11 exclusion, case 1122112111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=324707. (D_11-177147)*n <= 324707 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324707. -/
theorem prefix11_excl_1122112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 324707) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324707 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 324707 R n hRn hbound
-- Prefix-11 exclusion, case 1122112112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=332899. (D_11-177147)*n <= 332899 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>332899. -/
theorem prefix11_excl_1122112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 332899) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 332899 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 332899 R n hRn hbound
-- Prefix-11 exclusion, case 1122112113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=349283. (D_11-177147)*n <= 349283 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>349283. -/
theorem prefix11_excl_1122112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 349283) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 349283 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 349283 R n hRn hbound
-- Prefix-11 exclusion, case 1122112121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=345187. (D_11-177147)*n <= 345187 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>345187. -/
theorem prefix11_excl_1122112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 345187) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 345187 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 345187 R n hRn hbound
-- Prefix-11 exclusion, case 1122112122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=361571. (D_11-177147)*n <= 361571 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>361571. -/
theorem prefix11_excl_1122112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 361571) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 361571 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 361571 R n hRn hbound
-- Prefix-11 exclusion, case 1122112131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=386147. (D_11-177147)*n <= 386147 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>386147. -/
theorem prefix11_excl_1122112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 386147) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 386147 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 386147 R n hRn hbound
-- Prefix-11 exclusion, case 1122112211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=363619. (D_11-177147)*n <= 363619 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>363619. -/
theorem prefix11_excl_1122112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 363619) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 363619 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 363619 R n hRn hbound
-- Prefix-11 exclusion, case 1122112212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=380003. (D_11-177147)*n <= 380003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>380003. -/
theorem prefix11_excl_1122112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 380003) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 380003 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 380003 R n hRn hbound
-- Prefix-11 exclusion, case 1122112221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=404579. (D_11-177147)*n <= 404579 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>404579. -/
theorem prefix11_excl_1122112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 404579) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 404579 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 404579 R n hRn hbound
-- Prefix-11 exclusion, case 1122113111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=391267. (D_11-177147)*n <= 391267 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>391267. -/
theorem prefix11_excl_1122113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 391267) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 391267 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 391267 R n hRn hbound
-- Prefix-11 exclusion, case 1122113112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=407651. (D_11-177147)*n <= 407651 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>407651. -/
theorem prefix11_excl_1122113112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 407651) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 407651 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 407651 R n hRn hbound
-- Prefix-11 exclusion, case 1122113121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=432227. (D_11-177147)*n <= 432227 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>432227. -/
theorem prefix11_excl_1122113121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 432227) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 432227 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 432227 R n hRn hbound
-- Prefix-11 exclusion, case 1122121111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=345443. (D_11-177147)*n <= 345443 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>345443. -/
theorem prefix11_excl_1122121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 345443) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 345443 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 345443 R n hRn hbound
-- Prefix-11 exclusion, case 1122121112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=353635. (D_11-177147)*n <= 353635 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>353635. -/
theorem prefix11_excl_1122121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 353635) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 353635 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 353635 R n hRn hbound
-- Prefix-11 exclusion, case 1122121113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=370019. (D_11-177147)*n <= 370019 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>370019. -/
theorem prefix11_excl_1122121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 370019) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 370019 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 370019 R n hRn hbound
-- Prefix-11 exclusion, case 1122121121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=365923. (D_11-177147)*n <= 365923 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>365923. -/
theorem prefix11_excl_1122121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 365923) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 365923 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 365923 R n hRn hbound
-- Prefix-11 exclusion, case 1122121122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=382307. (D_11-177147)*n <= 382307 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>382307. -/
theorem prefix11_excl_1122121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 382307) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 382307 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 382307 R n hRn hbound
-- Prefix-11 exclusion, case 1122121131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=406883. (D_11-177147)*n <= 406883 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>406883. -/
theorem prefix11_excl_1122121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 406883) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 406883 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 406883 R n hRn hbound
-- Prefix-11 exclusion, case 1122121211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=384355. (D_11-177147)*n <= 384355 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>384355. -/
theorem prefix11_excl_1122121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 384355) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 384355 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 384355 R n hRn hbound
-- Prefix-11 exclusion, case 1122121212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=400739. (D_11-177147)*n <= 400739 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>400739. -/
theorem prefix11_excl_1122121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 400739) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 400739 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 400739 R n hRn hbound
-- Prefix-11 exclusion, case 1122121221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=425315. (D_11-177147)*n <= 425315 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>425315. -/
theorem prefix11_excl_1122121221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 425315) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 425315 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 425315 R n hRn hbound
-- Prefix-11 exclusion, case 1122122111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=412003. (D_11-177147)*n <= 412003 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>412003. -/
theorem prefix11_excl_1122122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 412003) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 412003 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 412003 R n hRn hbound
-- Prefix-11 exclusion, case 1122122112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=428387. (D_11-177147)*n <= 428387 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>428387. -/
theorem prefix11_excl_1122122112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 428387) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 428387 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 428387 R n hRn hbound
-- Prefix-11 exclusion, case 1122122121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=452963. (D_11-177147)*n <= 452963 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>452963. -/
theorem prefix11_excl_1122122121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 452963) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 452963 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 452963 R n hRn hbound
-- Prefix-11 exclusion, case 1211111111 with a11>=8 (run 708): P_11=177147, D_11=2^(11+a)>=524288, S_11=251783. (D_11-177147)*n <= 251783 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>251783. -/
theorem prefix11_excl_1211111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (11 + a) - 177147) * n <= 251783) := by
  have hD : (524288 : Nat) <= 2 ^ (11 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (11 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 11 + a)
  have hd : 347141 <= 2 ^ (11 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (11 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 251783 < (2 ^ (11 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (11 + a)) 251783 R n hRn hbound
-- Prefix-11 exclusion, case 1211111112 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=253831. (D_11-177147)*n <= 253831 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>253831. -/
theorem prefix11_excl_1211111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 253831) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 253831 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 253831 R n hRn hbound
-- Prefix-11 exclusion, case 1211111113 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=257927. (D_11-177147)*n <= 257927 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>257927. -/
theorem prefix11_excl_1211111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 257927) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 257927 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 257927 R n hRn hbound
-- Prefix-11 exclusion, case 1211111114 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=266119. (D_11-177147)*n <= 266119 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>266119. -/
theorem prefix11_excl_1211111114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 266119) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 266119 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 266119 R n hRn hbound
-- Prefix-11 exclusion, case 1211111115 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=282503. (D_11-177147)*n <= 282503 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>282503. -/
theorem prefix11_excl_1211111115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 282503) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 282503 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 282503 R n hRn hbound
-- Prefix-11 exclusion, case 1211111121 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=256903. (D_11-177147)*n <= 256903 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>256903. -/
theorem prefix11_excl_1211111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 256903) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 256903 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 256903 R n hRn hbound
-- Prefix-11 exclusion, case 1211111122 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=260999. (D_11-177147)*n <= 260999 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>260999. -/
theorem prefix11_excl_1211111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 260999) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 260999 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 260999 R n hRn hbound
-- Prefix-11 exclusion, case 1211111123 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=269191. (D_11-177147)*n <= 269191 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>269191. -/
theorem prefix11_excl_1211111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 269191) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 269191 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 269191 R n hRn hbound
-- Prefix-11 exclusion, case 1211111124 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=285575. (D_11-177147)*n <= 285575 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>285575. -/
theorem prefix11_excl_1211111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 285575) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 285575 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 285575 R n hRn hbound
-- Prefix-11 exclusion, case 1211111131 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=267143. (D_11-177147)*n <= 267143 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>267143. -/
theorem prefix11_excl_1211111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 267143) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 267143 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 267143 R n hRn hbound
-- Prefix-11 exclusion, case 1211111132 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=275335. (D_11-177147)*n <= 275335 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>275335. -/
theorem prefix11_excl_1211111132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 275335) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 275335 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 275335 R n hRn hbound
-- Prefix-11 exclusion, case 1211111133 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=291719. (D_11-177147)*n <= 291719 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>291719. -/
theorem prefix11_excl_1211111133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 291719) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 291719 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 291719 R n hRn hbound
-- Prefix-11 exclusion, case 1211111141 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=287623. (D_11-177147)*n <= 287623 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287623. -/
theorem prefix11_excl_1211111141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 287623) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287623 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 287623 R n hRn hbound
-- Prefix-11 exclusion, case 1211111142 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=304007. (D_11-177147)*n <= 304007 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304007. -/
theorem prefix11_excl_1211111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 304007) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304007 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 304007 R n hRn hbound
-- Prefix-11 exclusion, case 1211111151 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=328583. (D_11-177147)*n <= 328583 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>328583. -/
theorem prefix11_excl_1211111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 328583) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 328583 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 328583 R n hRn hbound
-- Prefix-11 exclusion, case 1211111211 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=261511. (D_11-177147)*n <= 261511 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>261511. -/
theorem prefix11_excl_1211111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 261511) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 261511 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 261511 R n hRn hbound
-- Prefix-11 exclusion, case 1211111212 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=265607. (D_11-177147)*n <= 265607 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>265607. -/
theorem prefix11_excl_1211111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 265607) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 265607 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 265607 R n hRn hbound
-- Prefix-11 exclusion, case 1211111213 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=273799. (D_11-177147)*n <= 273799 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>273799. -/
theorem prefix11_excl_1211111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 273799) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 273799 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 273799 R n hRn hbound
-- Prefix-11 exclusion, case 1211111214 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=290183. (D_11-177147)*n <= 290183 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>290183. -/
theorem prefix11_excl_1211111214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 290183) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 290183 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 290183 R n hRn hbound
-- Prefix-11 exclusion, case 1211111221 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=271751. (D_11-177147)*n <= 271751 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>271751. -/
theorem prefix11_excl_1211111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 271751) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 271751 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 271751 R n hRn hbound
-- Prefix-11 exclusion, case 1211111222 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=279943. (D_11-177147)*n <= 279943 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>279943. -/
theorem prefix11_excl_1211111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 279943) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 279943 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 279943 R n hRn hbound
-- Prefix-11 exclusion, case 1211111223 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=296327. (D_11-177147)*n <= 296327 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296327. -/
theorem prefix11_excl_1211111223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 296327) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296327 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 296327 R n hRn hbound
-- Prefix-11 exclusion, case 1211111231 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=292231. (D_11-177147)*n <= 292231 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>292231. -/
theorem prefix11_excl_1211111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 292231) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 292231 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 292231 R n hRn hbound
-- Prefix-11 exclusion, case 1211111232 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=308615. (D_11-177147)*n <= 308615 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308615. -/
theorem prefix11_excl_1211111232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 308615) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308615 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 308615 R n hRn hbound
-- Prefix-11 exclusion, case 1211111241 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=333191. (D_11-177147)*n <= 333191 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>333191. -/
theorem prefix11_excl_1211111241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 333191) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 333191 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 333191 R n hRn hbound
-- Prefix-11 exclusion, case 1211111311 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=280967. (D_11-177147)*n <= 280967 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>280967. -/
theorem prefix11_excl_1211111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 280967) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 280967 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 280967 R n hRn hbound
-- Prefix-11 exclusion, case 1211111312 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=289159. (D_11-177147)*n <= 289159 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>289159. -/
theorem prefix11_excl_1211111312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 289159) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 289159 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 289159 R n hRn hbound
-- Prefix-11 exclusion, case 1211111313 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=305543. (D_11-177147)*n <= 305543 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>305543. -/
theorem prefix11_excl_1211111313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 305543) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 305543 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 305543 R n hRn hbound
-- Prefix-11 exclusion, case 1211111321 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=301447. (D_11-177147)*n <= 301447 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301447. -/
theorem prefix11_excl_1211111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 301447) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301447 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 301447 R n hRn hbound
-- Prefix-11 exclusion, case 1211111322 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=317831. (D_11-177147)*n <= 317831 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>317831. -/
theorem prefix11_excl_1211111322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 317831) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 317831 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 317831 R n hRn hbound
-- Prefix-11 exclusion, case 1211111331 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=342407. (D_11-177147)*n <= 342407 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>342407. -/
theorem prefix11_excl_1211111331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 342407) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 342407 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 342407 R n hRn hbound
-- Prefix-11 exclusion, case 1211111411 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=319879. (D_11-177147)*n <= 319879 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>319879. -/
theorem prefix11_excl_1211111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 319879) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 319879 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 319879 R n hRn hbound
-- Prefix-11 exclusion, case 1211111412 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=336263. (D_11-177147)*n <= 336263 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>336263. -/
theorem prefix11_excl_1211111412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 336263) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 336263 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 336263 R n hRn hbound
-- Prefix-11 exclusion, case 1211111421 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=360839. (D_11-177147)*n <= 360839 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>360839. -/
theorem prefix11_excl_1211111421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 360839) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 360839 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 360839 R n hRn hbound
-- Prefix-11 exclusion, case 1211112111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=268423. (D_11-177147)*n <= 268423 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>268423. -/
theorem prefix11_excl_1211112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 268423) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 268423 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 268423 R n hRn hbound
-- Prefix-11 exclusion, case 1211112112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=272519. (D_11-177147)*n <= 272519 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>272519. -/
theorem prefix11_excl_1211112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 272519) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 272519 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 272519 R n hRn hbound
-- Prefix-11 exclusion, case 1211112113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=280711. (D_11-177147)*n <= 280711 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>280711. -/
theorem prefix11_excl_1211112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 280711) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 280711 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 280711 R n hRn hbound
-- Prefix-11 exclusion, case 1211112114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=297095. (D_11-177147)*n <= 297095 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>297095. -/
theorem prefix11_excl_1211112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 297095) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 297095 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 297095 R n hRn hbound
-- Prefix-11 exclusion, case 1211112121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=278663. (D_11-177147)*n <= 278663 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>278663. -/
theorem prefix11_excl_1211112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 278663) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 278663 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 278663 R n hRn hbound
-- Prefix-11 exclusion, case 1211112122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=286855. (D_11-177147)*n <= 286855 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>286855. -/
theorem prefix11_excl_1211112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 286855) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 286855 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 286855 R n hRn hbound
-- Prefix-11 exclusion, case 1211112123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=303239. (D_11-177147)*n <= 303239 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>303239. -/
theorem prefix11_excl_1211112123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 303239) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 303239 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 303239 R n hRn hbound
-- Prefix-11 exclusion, case 1211112131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=299143. (D_11-177147)*n <= 299143 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>299143. -/
theorem prefix11_excl_1211112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 299143) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 299143 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 299143 R n hRn hbound
-- Prefix-11 exclusion, case 1211112132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=315527. (D_11-177147)*n <= 315527 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>315527. -/
theorem prefix11_excl_1211112132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 315527) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 315527 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 315527 R n hRn hbound
-- Prefix-11 exclusion, case 1211112141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=340103. (D_11-177147)*n <= 340103 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>340103. -/
theorem prefix11_excl_1211112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 340103) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 340103 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 340103 R n hRn hbound
-- Prefix-11 exclusion, case 1211112211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=287879. (D_11-177147)*n <= 287879 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>287879. -/
theorem prefix11_excl_1211112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 287879) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 287879 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 287879 R n hRn hbound
-- Prefix-11 exclusion, case 1211112212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=296071. (D_11-177147)*n <= 296071 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>296071. -/
theorem prefix11_excl_1211112212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 296071) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 296071 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 296071 R n hRn hbound
-- Prefix-11 exclusion, case 1211112213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=312455. (D_11-177147)*n <= 312455 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312455. -/
theorem prefix11_excl_1211112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 312455) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312455 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 312455 R n hRn hbound
-- Prefix-11 exclusion, case 1211112221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=308359. (D_11-177147)*n <= 308359 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>308359. -/
theorem prefix11_excl_1211112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 308359) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 308359 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 308359 R n hRn hbound
-- Prefix-11 exclusion, case 1211112222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=324743. (D_11-177147)*n <= 324743 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>324743. -/
theorem prefix11_excl_1211112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 324743) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 324743 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 324743 R n hRn hbound
-- Prefix-11 exclusion, case 1211112231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=349319. (D_11-177147)*n <= 349319 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>349319. -/
theorem prefix11_excl_1211112231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 349319) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 349319 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 349319 R n hRn hbound
-- Prefix-11 exclusion, case 1211112311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=326791. (D_11-177147)*n <= 326791 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>326791. -/
theorem prefix11_excl_1211112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 326791) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 326791 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 326791 R n hRn hbound
-- Prefix-11 exclusion, case 1211112312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=343175. (D_11-177147)*n <= 343175 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>343175. -/
theorem prefix11_excl_1211112312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 343175) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 343175 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 343175 R n hRn hbound
-- Prefix-11 exclusion, case 1211112321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=367751. (D_11-177147)*n <= 367751 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>367751. -/
theorem prefix11_excl_1211112321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 367751) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 367751 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 367751 R n hRn hbound
-- Prefix-11 exclusion, case 1211113111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=301703. (D_11-177147)*n <= 301703 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>301703. -/
theorem prefix11_excl_1211113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 301703) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 301703 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 301703 R n hRn hbound
-- Prefix-11 exclusion, case 1211113112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=309895. (D_11-177147)*n <= 309895 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>309895. -/
theorem prefix11_excl_1211113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 309895) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 309895 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 309895 R n hRn hbound
-- Prefix-11 exclusion, case 1211113113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=326279. (D_11-177147)*n <= 326279 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>326279. -/
theorem prefix11_excl_1211113113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 326279) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 326279 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 326279 R n hRn hbound
-- Prefix-11 exclusion, case 1211113121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=322183. (D_11-177147)*n <= 322183 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322183. -/
theorem prefix11_excl_1211113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 322183) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322183 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 322183 R n hRn hbound
-- Prefix-11 exclusion, case 1211113122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=338567. (D_11-177147)*n <= 338567 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>338567. -/
theorem prefix11_excl_1211113122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 338567) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 338567 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 338567 R n hRn hbound
-- Prefix-11 exclusion, case 1211113131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=363143. (D_11-177147)*n <= 363143 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>363143. -/
theorem prefix11_excl_1211113131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 363143) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 363143 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 363143 R n hRn hbound
-- Prefix-11 exclusion, case 1211113211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=340615. (D_11-177147)*n <= 340615 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>340615. -/
theorem prefix11_excl_1211113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 340615) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 340615 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 340615 R n hRn hbound
-- Prefix-11 exclusion, case 1211113212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=356999. (D_11-177147)*n <= 356999 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>356999. -/
theorem prefix11_excl_1211113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 356999) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 356999 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 356999 R n hRn hbound
-- Prefix-11 exclusion, case 1211113221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=381575. (D_11-177147)*n <= 381575 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>381575. -/
theorem prefix11_excl_1211113221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 381575) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 381575 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 381575 R n hRn hbound
-- Prefix-11 exclusion, case 1211114111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=368263. (D_11-177147)*n <= 368263 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>368263. -/
theorem prefix11_excl_1211114111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 368263) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 368263 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 368263 R n hRn hbound
-- Prefix-11 exclusion, case 1211114112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=384647. (D_11-177147)*n <= 384647 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>384647. -/
theorem prefix11_excl_1211114112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 384647) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 384647 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 384647 R n hRn hbound
-- Prefix-11 exclusion, case 1211114121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=409223. (D_11-177147)*n <= 409223 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>409223. -/
theorem prefix11_excl_1211114121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 409223) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 409223 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 409223 R n hRn hbound
-- Prefix-11 exclusion, case 1211121111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=278791. (D_11-177147)*n <= 278791 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>278791. -/
theorem prefix11_excl_1211121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 278791) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 278791 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 278791 R n hRn hbound
-- Prefix-11 exclusion, case 1211121112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=282887. (D_11-177147)*n <= 282887 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>282887. -/
theorem prefix11_excl_1211121112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 282887) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 282887 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 282887 R n hRn hbound
-- Prefix-11 exclusion, case 1211121113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=291079. (D_11-177147)*n <= 291079 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>291079. -/
theorem prefix11_excl_1211121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 291079) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 291079 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 291079 R n hRn hbound
-- Prefix-11 exclusion, case 1211121114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=307463. (D_11-177147)*n <= 307463 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>307463. -/
theorem prefix11_excl_1211121114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 307463) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 307463 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 307463 R n hRn hbound
-- Prefix-11 exclusion, case 1211121121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=289031. (D_11-177147)*n <= 289031 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>289031. -/
theorem prefix11_excl_1211121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 289031) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 289031 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 289031 R n hRn hbound
-- Prefix-11 exclusion, case 1211121122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=297223. (D_11-177147)*n <= 297223 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>297223. -/
theorem prefix11_excl_1211121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 297223) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 297223 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 297223 R n hRn hbound
-- Prefix-11 exclusion, case 1211121123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=313607. (D_11-177147)*n <= 313607 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313607. -/
theorem prefix11_excl_1211121123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 313607) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313607 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 313607 R n hRn hbound
-- Prefix-11 exclusion, case 1211121131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=309511. (D_11-177147)*n <= 309511 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>309511. -/
theorem prefix11_excl_1211121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 309511) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 309511 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 309511 R n hRn hbound
-- Prefix-11 exclusion, case 1211121132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=325895. (D_11-177147)*n <= 325895 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>325895. -/
theorem prefix11_excl_1211121132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 325895) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 325895 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 325895 R n hRn hbound
-- Prefix-11 exclusion, case 1211121141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=350471. (D_11-177147)*n <= 350471 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>350471. -/
theorem prefix11_excl_1211121141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 350471) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 350471 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 350471 R n hRn hbound
-- Prefix-11 exclusion, case 1211121211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=298247. (D_11-177147)*n <= 298247 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>298247. -/
theorem prefix11_excl_1211121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 298247) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 298247 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 298247 R n hRn hbound
-- Prefix-11 exclusion, case 1211121212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=306439. (D_11-177147)*n <= 306439 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306439. -/
theorem prefix11_excl_1211121212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 306439) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306439 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 306439 R n hRn hbound
-- Prefix-11 exclusion, case 1211121213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=322823. (D_11-177147)*n <= 322823 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>322823. -/
theorem prefix11_excl_1211121213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 322823) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 322823 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 322823 R n hRn hbound
-- Prefix-11 exclusion, case 1211121221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=318727. (D_11-177147)*n <= 318727 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>318727. -/
theorem prefix11_excl_1211121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 318727) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 318727 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 318727 R n hRn hbound
-- Prefix-11 exclusion, case 1211121222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=335111. (D_11-177147)*n <= 335111 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>335111. -/
theorem prefix11_excl_1211121222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 335111) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 335111 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 335111 R n hRn hbound
-- Prefix-11 exclusion, case 1211121231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=359687. (D_11-177147)*n <= 359687 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>359687. -/
theorem prefix11_excl_1211121231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 359687) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 359687 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 359687 R n hRn hbound
-- Prefix-11 exclusion, case 1211121311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=337159. (D_11-177147)*n <= 337159 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>337159. -/
theorem prefix11_excl_1211121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 337159) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 337159 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 337159 R n hRn hbound
-- Prefix-11 exclusion, case 1211121312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=353543. (D_11-177147)*n <= 353543 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>353543. -/
theorem prefix11_excl_1211121312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 353543) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 353543 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 353543 R n hRn hbound
-- Prefix-11 exclusion, case 1211121321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=378119. (D_11-177147)*n <= 378119 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>378119. -/
theorem prefix11_excl_1211121321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 378119) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 378119 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 378119 R n hRn hbound
-- Prefix-11 exclusion, case 1211122111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=312071. (D_11-177147)*n <= 312071 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312071. -/
theorem prefix11_excl_1211122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 312071) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312071 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 312071 R n hRn hbound
-- Prefix-11 exclusion, case 1211122112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=320263. (D_11-177147)*n <= 320263 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>320263. -/
theorem prefix11_excl_1211122112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 320263) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 320263 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 320263 R n hRn hbound
-- Prefix-11 exclusion, case 1211122113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=336647. (D_11-177147)*n <= 336647 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>336647. -/
theorem prefix11_excl_1211122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 336647) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 336647 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 336647 R n hRn hbound
-- Prefix-11 exclusion, case 1211122121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=332551. (D_11-177147)*n <= 332551 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>332551. -/
theorem prefix11_excl_1211122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 332551) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 332551 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 332551 R n hRn hbound
-- Prefix-11 exclusion, case 1211122122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=348935. (D_11-177147)*n <= 348935 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348935. -/
theorem prefix11_excl_1211122122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 348935) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348935 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 348935 R n hRn hbound
-- Prefix-11 exclusion, case 1211122131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=373511. (D_11-177147)*n <= 373511 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>373511. -/
theorem prefix11_excl_1211122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 373511) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 373511 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 373511 R n hRn hbound
-- Prefix-11 exclusion, case 1211122211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=350983. (D_11-177147)*n <= 350983 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>350983. -/
theorem prefix11_excl_1211122211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 350983) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 350983 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 350983 R n hRn hbound
-- Prefix-11 exclusion, case 1211122212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=367367. (D_11-177147)*n <= 367367 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>367367. -/
theorem prefix11_excl_1211122212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 367367) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 367367 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 367367 R n hRn hbound
-- Prefix-11 exclusion, case 1211122221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=391943. (D_11-177147)*n <= 391943 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>391943. -/
theorem prefix11_excl_1211122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 391943) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 391943 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 391943 R n hRn hbound
-- Prefix-11 exclusion, case 1211123111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=378631. (D_11-177147)*n <= 378631 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>378631. -/
theorem prefix11_excl_1211123111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 378631) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 378631 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 378631 R n hRn hbound
-- Prefix-11 exclusion, case 1211123112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=395015. (D_11-177147)*n <= 395015 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>395015. -/
theorem prefix11_excl_1211123112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 395015) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 395015 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 395015 R n hRn hbound
-- Prefix-11 exclusion, case 1211123121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=419591. (D_11-177147)*n <= 419591 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>419591. -/
theorem prefix11_excl_1211123121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 419591) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 419591 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 419591 R n hRn hbound
-- Prefix-11 exclusion, case 1211131111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=332807. (D_11-177147)*n <= 332807 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>332807. -/
theorem prefix11_excl_1211131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 332807) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 332807 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 332807 R n hRn hbound
-- Prefix-11 exclusion, case 1211131112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=340999. (D_11-177147)*n <= 340999 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>340999. -/
theorem prefix11_excl_1211131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 340999) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 340999 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 340999 R n hRn hbound
-- Prefix-11 exclusion, case 1211131113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=357383. (D_11-177147)*n <= 357383 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>357383. -/
theorem prefix11_excl_1211131113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 357383) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 357383 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 357383 R n hRn hbound
-- Prefix-11 exclusion, case 1211131121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=353287. (D_11-177147)*n <= 353287 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>353287. -/
theorem prefix11_excl_1211131121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 353287) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 353287 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 353287 R n hRn hbound
-- Prefix-11 exclusion, case 1211131122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=369671. (D_11-177147)*n <= 369671 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>369671. -/
theorem prefix11_excl_1211131122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 369671) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 369671 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 369671 R n hRn hbound
-- Prefix-11 exclusion, case 1211131131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=394247. (D_11-177147)*n <= 394247 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>394247. -/
theorem prefix11_excl_1211131131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 394247) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 394247 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 394247 R n hRn hbound
-- Prefix-11 exclusion, case 1211131211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=371719. (D_11-177147)*n <= 371719 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>371719. -/
theorem prefix11_excl_1211131211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 371719) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 371719 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 371719 R n hRn hbound
-- Prefix-11 exclusion, case 1211131212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=388103. (D_11-177147)*n <= 388103 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>388103. -/
theorem prefix11_excl_1211131212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 388103) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 388103 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 388103 R n hRn hbound
-- Prefix-11 exclusion, case 1211131221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=412679. (D_11-177147)*n <= 412679 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>412679. -/
theorem prefix11_excl_1211131221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 412679) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 412679 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 412679 R n hRn hbound
-- Prefix-11 exclusion, case 1211132111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=399367. (D_11-177147)*n <= 399367 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>399367. -/
theorem prefix11_excl_1211132111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 399367) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 399367 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 399367 R n hRn hbound
-- Prefix-11 exclusion, case 1211132112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=415751. (D_11-177147)*n <= 415751 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>415751. -/
theorem prefix11_excl_1211132112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 415751) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 415751 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 415751 R n hRn hbound
-- Prefix-11 exclusion, case 1211132121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=440327. (D_11-177147)*n <= 440327 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>440327. -/
theorem prefix11_excl_1211132121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 440327) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 440327 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 440327 R n hRn hbound
-- Prefix-11 exclusion, case 1211211111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=294343. (D_11-177147)*n <= 294343 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>294343. -/
theorem prefix11_excl_1211211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 294343) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 294343 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 294343 R n hRn hbound
-- Prefix-11 exclusion, case 1211211112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=298439. (D_11-177147)*n <= 298439 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>298439. -/
theorem prefix11_excl_1211211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 298439) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 298439 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 298439 R n hRn hbound
-- Prefix-11 exclusion, case 1211211113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=306631. (D_11-177147)*n <= 306631 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>306631. -/
theorem prefix11_excl_1211211113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 306631) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 306631 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 306631 R n hRn hbound
-- Prefix-11 exclusion, case 1211211114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=323015. (D_11-177147)*n <= 323015 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>323015. -/
theorem prefix11_excl_1211211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 323015) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 323015 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 323015 R n hRn hbound
-- Prefix-11 exclusion, case 1211211121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=304583. (D_11-177147)*n <= 304583 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>304583. -/
theorem prefix11_excl_1211211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 304583) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 304583 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 304583 R n hRn hbound
-- Prefix-11 exclusion, case 1211211122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=312775. (D_11-177147)*n <= 312775 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>312775. -/
theorem prefix11_excl_1211211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 312775) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 312775 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 312775 R n hRn hbound
-- Prefix-11 exclusion, case 1211211123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=329159. (D_11-177147)*n <= 329159 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>329159. -/
theorem prefix11_excl_1211211123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 329159) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 329159 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 329159 R n hRn hbound
-- Prefix-11 exclusion, case 1211211131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=325063. (D_11-177147)*n <= 325063 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>325063. -/
theorem prefix11_excl_1211211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 325063) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 325063 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 325063 R n hRn hbound
-- Prefix-11 exclusion, case 1211211132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=341447. (D_11-177147)*n <= 341447 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>341447. -/
theorem prefix11_excl_1211211132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 341447) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 341447 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 341447 R n hRn hbound
-- Prefix-11 exclusion, case 1211211141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=366023. (D_11-177147)*n <= 366023 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>366023. -/
theorem prefix11_excl_1211211141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 366023) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 366023 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 366023 R n hRn hbound
-- Prefix-11 exclusion, case 1211211211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=313799. (D_11-177147)*n <= 313799 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>313799. -/
theorem prefix11_excl_1211211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 313799) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 313799 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 313799 R n hRn hbound
-- Prefix-11 exclusion, case 1211211212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=321991. (D_11-177147)*n <= 321991 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>321991. -/
theorem prefix11_excl_1211211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 321991) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 321991 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 321991 R n hRn hbound
-- Prefix-11 exclusion, case 1211211213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=338375. (D_11-177147)*n <= 338375 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>338375. -/
theorem prefix11_excl_1211211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 338375) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 338375 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 338375 R n hRn hbound
-- Prefix-11 exclusion, case 1211211221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=334279. (D_11-177147)*n <= 334279 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>334279. -/
theorem prefix11_excl_1211211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 334279) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 334279 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 334279 R n hRn hbound
-- Prefix-11 exclusion, case 1211211222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=350663. (D_11-177147)*n <= 350663 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>350663. -/
theorem prefix11_excl_1211211222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 350663) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 350663 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 350663 R n hRn hbound
-- Prefix-11 exclusion, case 1211211231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=375239. (D_11-177147)*n <= 375239 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>375239. -/
theorem prefix11_excl_1211211231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 375239) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 375239 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 375239 R n hRn hbound
-- Prefix-11 exclusion, case 1211211311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=352711. (D_11-177147)*n <= 352711 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>352711. -/
theorem prefix11_excl_1211211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 352711) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 352711 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 352711 R n hRn hbound
-- Prefix-11 exclusion, case 1211211312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=369095. (D_11-177147)*n <= 369095 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>369095. -/
theorem prefix11_excl_1211211312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 369095) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 369095 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 369095 R n hRn hbound
-- Prefix-11 exclusion, case 1211211321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=393671. (D_11-177147)*n <= 393671 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>393671. -/
theorem prefix11_excl_1211211321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 393671) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 393671 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 393671 R n hRn hbound
-- Prefix-11 exclusion, case 1211212111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=327623. (D_11-177147)*n <= 327623 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327623. -/
theorem prefix11_excl_1211212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 327623) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327623 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 327623 R n hRn hbound
-- Prefix-11 exclusion, case 1211212112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=335815. (D_11-177147)*n <= 335815 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>335815. -/
theorem prefix11_excl_1211212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 335815) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 335815 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 335815 R n hRn hbound
-- Prefix-11 exclusion, case 1211212113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=352199. (D_11-177147)*n <= 352199 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>352199. -/
theorem prefix11_excl_1211212113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 352199) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 352199 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 352199 R n hRn hbound
-- Prefix-11 exclusion, case 1211212121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=348103. (D_11-177147)*n <= 348103 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348103. -/
theorem prefix11_excl_1211212121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 348103) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348103 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 348103 R n hRn hbound
-- Prefix-11 exclusion, case 1211212122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=364487. (D_11-177147)*n <= 364487 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>364487. -/
theorem prefix11_excl_1211212122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 364487) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 364487 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 364487 R n hRn hbound
-- Prefix-11 exclusion, case 1211212131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=389063. (D_11-177147)*n <= 389063 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>389063. -/
theorem prefix11_excl_1211212131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 389063) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 389063 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 389063 R n hRn hbound
-- Prefix-11 exclusion, case 1211212211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=366535. (D_11-177147)*n <= 366535 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>366535. -/
theorem prefix11_excl_1211212211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 366535) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 366535 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 366535 R n hRn hbound
-- Prefix-11 exclusion, case 1211212212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=382919. (D_11-177147)*n <= 382919 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>382919. -/
theorem prefix11_excl_1211212212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 382919) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 382919 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 382919 R n hRn hbound
-- Prefix-11 exclusion, case 1211212221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=407495. (D_11-177147)*n <= 407495 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>407495. -/
theorem prefix11_excl_1211212221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 407495) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 407495 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 407495 R n hRn hbound
-- Prefix-11 exclusion, case 1211213111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=394183. (D_11-177147)*n <= 394183 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>394183. -/
theorem prefix11_excl_1211213111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 394183) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 394183 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 394183 R n hRn hbound
-- Prefix-11 exclusion, case 1211213112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=410567. (D_11-177147)*n <= 410567 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>410567. -/
theorem prefix11_excl_1211213112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 410567) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 410567 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 410567 R n hRn hbound
-- Prefix-11 exclusion, case 1211213121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=435143. (D_11-177147)*n <= 435143 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>435143. -/
theorem prefix11_excl_1211213121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 435143) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 435143 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 435143 R n hRn hbound
-- Prefix-11 exclusion, case 1211221111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=348359. (D_11-177147)*n <= 348359 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348359. -/
theorem prefix11_excl_1211221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 348359) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348359 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 348359 R n hRn hbound
-- Prefix-11 exclusion, case 1211221112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=356551. (D_11-177147)*n <= 356551 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>356551. -/
theorem prefix11_excl_1211221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 356551) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 356551 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 356551 R n hRn hbound
-- Prefix-11 exclusion, case 1211221113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=372935. (D_11-177147)*n <= 372935 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>372935. -/
theorem prefix11_excl_1211221113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 372935) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 372935 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 372935 R n hRn hbound
-- Prefix-11 exclusion, case 1211221121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=368839. (D_11-177147)*n <= 368839 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>368839. -/
theorem prefix11_excl_1211221121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 368839) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 368839 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 368839 R n hRn hbound
-- Prefix-11 exclusion, case 1211221122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=385223. (D_11-177147)*n <= 385223 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>385223. -/
theorem prefix11_excl_1211221122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 385223) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 385223 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 385223 R n hRn hbound
-- Prefix-11 exclusion, case 1211221131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=409799. (D_11-177147)*n <= 409799 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>409799. -/
theorem prefix11_excl_1211221131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 409799) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 409799 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 409799 R n hRn hbound
-- Prefix-11 exclusion, case 1211221211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=387271. (D_11-177147)*n <= 387271 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>387271. -/
theorem prefix11_excl_1211221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 387271) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 387271 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 387271 R n hRn hbound
-- Prefix-11 exclusion, case 1211221212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=403655. (D_11-177147)*n <= 403655 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>403655. -/
theorem prefix11_excl_1211221212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 403655) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 403655 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 403655 R n hRn hbound
-- Prefix-11 exclusion, case 1211221221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=428231. (D_11-177147)*n <= 428231 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>428231. -/
theorem prefix11_excl_1211221221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 428231) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 428231 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 428231 R n hRn hbound
-- Prefix-11 exclusion, case 1211222111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=414919. (D_11-177147)*n <= 414919 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>414919. -/
theorem prefix11_excl_1211222111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 414919) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 414919 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 414919 R n hRn hbound
-- Prefix-11 exclusion, case 1211222112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=431303. (D_11-177147)*n <= 431303 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>431303. -/
theorem prefix11_excl_1211222112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 431303) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 431303 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 431303 R n hRn hbound
-- Prefix-11 exclusion, case 1211222121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=455879. (D_11-177147)*n <= 455879 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>455879. -/
theorem prefix11_excl_1211222121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 455879) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 455879 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 455879 R n hRn hbound
-- Prefix-11 exclusion, case 1212111111 with a11>=7 (run 708): P_11=177147, D_11=2^(12+a)>=524288, S_11=317671. (D_11-177147)*n <= 317671 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>317671. -/
theorem prefix11_excl_1212111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (12 + a) - 177147) * n <= 317671) := by
  have hD : (524288 : Nat) <= 2 ^ (12 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (12 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 12 + a)
  have hd : 347141 <= 2 ^ (12 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (12 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 317671 < (2 ^ (12 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (12 + a)) 317671 R n hRn hbound
-- Prefix-11 exclusion, case 1212111112 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=321767. (D_11-177147)*n <= 321767 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>321767. -/
theorem prefix11_excl_1212111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 321767) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 321767 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 321767 R n hRn hbound
-- Prefix-11 exclusion, case 1212111113 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=329959. (D_11-177147)*n <= 329959 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>329959. -/
theorem prefix11_excl_1212111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 329959) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 329959 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 329959 R n hRn hbound
-- Prefix-11 exclusion, case 1212111114 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=346343. (D_11-177147)*n <= 346343 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>346343. -/
theorem prefix11_excl_1212111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 346343) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 346343 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 346343 R n hRn hbound
-- Prefix-11 exclusion, case 1212111121 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=327911. (D_11-177147)*n <= 327911 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>327911. -/
theorem prefix11_excl_1212111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 327911) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 327911 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 327911 R n hRn hbound
-- Prefix-11 exclusion, case 1212111122 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=336103. (D_11-177147)*n <= 336103 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>336103. -/
theorem prefix11_excl_1212111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 336103) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 336103 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 336103 R n hRn hbound
-- Prefix-11 exclusion, case 1212111123 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=352487. (D_11-177147)*n <= 352487 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>352487. -/
theorem prefix11_excl_1212111123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 352487) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 352487 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 352487 R n hRn hbound
-- Prefix-11 exclusion, case 1212111131 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=348391. (D_11-177147)*n <= 348391 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>348391. -/
theorem prefix11_excl_1212111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 348391) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 348391 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 348391 R n hRn hbound
-- Prefix-11 exclusion, case 1212111132 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=364775. (D_11-177147)*n <= 364775 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>364775. -/
theorem prefix11_excl_1212111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 364775) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 364775 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 364775 R n hRn hbound
-- Prefix-11 exclusion, case 1212111141 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=389351. (D_11-177147)*n <= 389351 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>389351. -/
theorem prefix11_excl_1212111141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 389351) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 389351 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 389351 R n hRn hbound
-- Prefix-11 exclusion, case 1212111211 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=337127. (D_11-177147)*n <= 337127 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>337127. -/
theorem prefix11_excl_1212111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 337127) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 337127 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 337127 R n hRn hbound
-- Prefix-11 exclusion, case 1212111212 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=345319. (D_11-177147)*n <= 345319 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>345319. -/
theorem prefix11_excl_1212111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 345319) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 345319 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 345319 R n hRn hbound
-- Prefix-11 exclusion, case 1212111213 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=361703. (D_11-177147)*n <= 361703 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>361703. -/
theorem prefix11_excl_1212111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 361703) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 361703 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 361703 R n hRn hbound
-- Prefix-11 exclusion, case 1212111221 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=357607. (D_11-177147)*n <= 357607 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>357607. -/
theorem prefix11_excl_1212111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 357607) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 357607 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 357607 R n hRn hbound
-- Prefix-11 exclusion, case 1212111222 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=373991. (D_11-177147)*n <= 373991 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>373991. -/
theorem prefix11_excl_1212111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 373991) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 373991 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 373991 R n hRn hbound
-- Prefix-11 exclusion, case 1212111231 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=398567. (D_11-177147)*n <= 398567 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>398567. -/
theorem prefix11_excl_1212111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 398567) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 398567 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 398567 R n hRn hbound
-- Prefix-11 exclusion, case 1212111311 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=376039. (D_11-177147)*n <= 376039 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>376039. -/
theorem prefix11_excl_1212111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 376039) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 376039 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 376039 R n hRn hbound
-- Prefix-11 exclusion, case 1212111312 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=392423. (D_11-177147)*n <= 392423 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>392423. -/
theorem prefix11_excl_1212111312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 392423) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 392423 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 392423 R n hRn hbound
-- Prefix-11 exclusion, case 1212111321 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=416999. (D_11-177147)*n <= 416999 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>416999. -/
theorem prefix11_excl_1212111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 416999) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 416999 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 416999 R n hRn hbound
-- Prefix-11 exclusion, case 1212112111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=350951. (D_11-177147)*n <= 350951 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>350951. -/
theorem prefix11_excl_1212112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 350951) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 350951 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 350951 R n hRn hbound
-- Prefix-11 exclusion, case 1212112112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=359143. (D_11-177147)*n <= 359143 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>359143. -/
theorem prefix11_excl_1212112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 359143) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 359143 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 359143 R n hRn hbound
-- Prefix-11 exclusion, case 1212112113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=375527. (D_11-177147)*n <= 375527 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>375527. -/
theorem prefix11_excl_1212112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 375527) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 375527 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 375527 R n hRn hbound
-- Prefix-11 exclusion, case 1212112121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=371431. (D_11-177147)*n <= 371431 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>371431. -/
theorem prefix11_excl_1212112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 371431) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 371431 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 371431 R n hRn hbound
-- Prefix-11 exclusion, case 1212112122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=387815. (D_11-177147)*n <= 387815 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>387815. -/
theorem prefix11_excl_1212112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 387815) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 387815 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 387815 R n hRn hbound
-- Prefix-11 exclusion, case 1212112131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=412391. (D_11-177147)*n <= 412391 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>412391. -/
theorem prefix11_excl_1212112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 412391) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 412391 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 412391 R n hRn hbound
-- Prefix-11 exclusion, case 1212112211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=389863. (D_11-177147)*n <= 389863 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>389863. -/
theorem prefix11_excl_1212112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 389863) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 389863 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 389863 R n hRn hbound
-- Prefix-11 exclusion, case 1212112212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=406247. (D_11-177147)*n <= 406247 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>406247. -/
theorem prefix11_excl_1212112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 406247) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 406247 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 406247 R n hRn hbound
-- Prefix-11 exclusion, case 1212112221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=430823. (D_11-177147)*n <= 430823 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>430823. -/
theorem prefix11_excl_1212112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 430823) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 430823 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 430823 R n hRn hbound
-- Prefix-11 exclusion, case 1212113111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=417511. (D_11-177147)*n <= 417511 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>417511. -/
theorem prefix11_excl_1212113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 417511) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 417511 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 417511 R n hRn hbound
-- Prefix-11 exclusion, case 1212113112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=433895. (D_11-177147)*n <= 433895 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>433895. -/
theorem prefix11_excl_1212113112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 433895) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 433895 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 433895 R n hRn hbound
-- Prefix-11 exclusion, case 1212113121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=458471. (D_11-177147)*n <= 458471 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>458471. -/
theorem prefix11_excl_1212113121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 458471) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 458471 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 458471 R n hRn hbound
-- Prefix-11 exclusion, case 1212121111 with a11>=6 (run 708): P_11=177147, D_11=2^(13+a)>=524288, S_11=371687. (D_11-177147)*n <= 371687 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>371687. -/
theorem prefix11_excl_1212121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (13 + a) - 177147) * n <= 371687) := by
  have hD : (524288 : Nat) <= 2 ^ (13 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (13 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 13 + a)
  have hd : 347141 <= 2 ^ (13 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (13 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 371687 < (2 ^ (13 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (13 + a)) 371687 R n hRn hbound
-- Prefix-11 exclusion, case 1212121112 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=379879. (D_11-177147)*n <= 379879 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>379879. -/
theorem prefix11_excl_1212121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 379879) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 379879 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 379879 R n hRn hbound
-- Prefix-11 exclusion, case 1212121113 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=396263. (D_11-177147)*n <= 396263 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>396263. -/
theorem prefix11_excl_1212121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 396263) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 396263 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 396263 R n hRn hbound
-- Prefix-11 exclusion, case 1212121121 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=392167. (D_11-177147)*n <= 392167 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>392167. -/
theorem prefix11_excl_1212121121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 392167) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 392167 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 392167 R n hRn hbound
-- Prefix-11 exclusion, case 1212121122 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=408551. (D_11-177147)*n <= 408551 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>408551. -/
theorem prefix11_excl_1212121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 408551) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 408551 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 408551 R n hRn hbound
-- Prefix-11 exclusion, case 1212121131 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=433127. (D_11-177147)*n <= 433127 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>433127. -/
theorem prefix11_excl_1212121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 433127) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 433127 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 433127 R n hRn hbound
-- Prefix-11 exclusion, case 1212121211 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=410599. (D_11-177147)*n <= 410599 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>410599. -/
theorem prefix11_excl_1212121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 410599) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 410599 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 410599 R n hRn hbound
-- Prefix-11 exclusion, case 1212121212 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=426983. (D_11-177147)*n <= 426983 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>426983. -/
theorem prefix11_excl_1212121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 426983) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 426983 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 426983 R n hRn hbound
-- Prefix-11 exclusion, case 1212121221 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=451559. (D_11-177147)*n <= 451559 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>451559. -/
theorem prefix11_excl_1212121221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 451559) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 451559 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 451559 R n hRn hbound
-- Prefix-11 exclusion, case 1212122111 with a11>=5 (run 708): P_11=177147, D_11=2^(14+a)>=524288, S_11=438247. (D_11-177147)*n <= 438247 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>438247. -/
theorem prefix11_excl_1212122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (14 + a) - 177147) * n <= 438247) := by
  have hD : (524288 : Nat) <= 2 ^ (14 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (14 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 14 + a)
  have hd : 347141 <= 2 ^ (14 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (14 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 438247 < (2 ^ (14 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (14 + a)) 438247 R n hRn hbound
-- Prefix-11 exclusion, case 1212122112 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=454631. (D_11-177147)*n <= 454631 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>454631. -/
theorem prefix11_excl_1212122112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 454631) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 454631 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 454631 R n hRn hbound
-- Prefix-11 exclusion, case 1212122121 with a11>=4 (run 708): P_11=177147, D_11=2^(15+a)>=524288, S_11=479207. (D_11-177147)*n <= 479207 impossible for n>=2 since D_11-177147>=347141 and 347141*2=694282>479207. -/
theorem prefix11_excl_1212122121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (15 + a) - 177147) * n <= 479207) := by
  have hD : (524288 : Nat) <= 2 ^ (15 + a) := by
    calc (524288 : Nat) = 2 ^ 19 := by decide
    _ <= 2 ^ (15 + a) := Nat.pow_le_pow_right (by omega) (by omega : 19 <= 15 + a)
  have hd : 347141 <= 2 ^ (15 + a) - 177147 := by omega
  have hdiff : 347141 * R <= (2 ^ (15 + a) - 177147) * R := Nat.mul_le_mul_right R hd
  have hbound : 479207 < (2 ^ (15 + a) - 177147) * R := by omega
  exact fullU_exclusion 177147 (2 ^ (15 + a)) 479207 R n hRn hbound
-- Prefix-11 residual (run 708): surviving prefixes have A_11 in (11, 12, 13, 14, 15, 16, 17), D_11 < 177147 = P_11: no eligible bound at prefix 11. Residual count in run 708 census: 2856 of 3230. -/
theorem prefix11_residual (A : Nat) (hA : A = 11 ∨ A = 12 ∨ A = 13 ∨ A = 14 ∨ A = 15 ∨ A = 16 ∨ A = 17) : 2 ^ A < 177147 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
