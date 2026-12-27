-- PrefixResidue717.lean -- run 717: m=42 pinning + prefix-20 case split of the a_1=1 residual + exact-branch mechanism theorems (step-1 descent).
import CollatzModular.PrefixResidue716
namespace CollatzLab
theorem t_form_72945992754341572806 (x : Nat) : x = 72945992754341572806 * (x / 72945992754341572806) + x % 72945992754341572806 :=
  (Nat.div_add_mod x 72945992754341572806).symm
theorem pin42_t_form (x G : Nat)
    (hpin : G % 109418989131512359209 = (2 ^ (x % 72945992754341572806)) % 109418989131512359209) :
    G % 109418989131512359209 = (2 ^ (x % 72945992754341572806)) % 109418989131512359209 ∧ x = 72945992754341572806 * (x / 72945992754341572806) + x % 72945992754341572806 :=
  ⟨hpin, t_form_72945992754341572806 x⟩
theorem gap_ratio40 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 40 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 39 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 39 <= y)
  have h2 : (3 : Nat) ^ 39 = 4052555153018976267 := by decide
  have h10 : 4052555153018976267 <= 3 ^ y := by omega
  rw [h]; omega
theorem a1_ge_two_of_not_cross1 (a : Nat) (h : 3 <= 2 ^ a) : 2 <= a := by
  cases a with
  | zero => simp at h
  | succ a => cases a with
    | zero => simp at h
    | succ a => omega
theorem descent_at_step1 (n a : Nat) (hn : 1 < n) (ha : 2 <= a) : (3 * n + 1) / 2 ^ a < n := by
  have hpow : (4 : Nat) <= 2 ^ a := by
    calc (4 : Nat) = 2 ^ 2 := by decide
    _ <= 2 ^ a := Nat.pow_le_pow_right (by omega) ha
  have hmul : 3 * n + 1 < 2 ^ a * n := by
    have h1 : 4 * n <= 2 ^ a * n := Nat.mul_le_mul_right n hpow
    omega
  exact Nat.div_lt_of_lt_mul hmul
-- Prefix-20 exclusion, case 1111111111111117314 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=5171780497. (D_20-3486784401)*n <= 5171780497 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5171780497. -/
theorem prefix20_excl_1111111111111117314 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 5171780497) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5171780497 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 5171780497 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111111125314 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=4329282449. (D_20-3486784401)*n <= 4329282449 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4329282449. -/
theorem prefix20_excl_1111111111111125314 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 4329282449) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4329282449 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 4329282449 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111111253141 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5287402385. (D_20-3486784401)*n <= 5287402385 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5287402385. -/
theorem prefix20_excl_1111111111111253141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5287402385) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5287402385 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5287402385 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111111311431 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3713981329. (D_20-3486784401)*n <= 3713981329 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3713981329. -/
theorem prefix20_excl_1111111111111311431 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3713981329) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3713981329 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3713981329 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111111411121 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3572489105. (D_20-3486784401)*n <= 3572489105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3572489105. -/
theorem prefix20_excl_1111111111111411121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3572489105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3572489105 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3572489105 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111112111431 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3600382865. (D_20-3486784401)*n <= 3600382865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3600382865. -/
theorem prefix20_excl_1111111111112111431 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3600382865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3600382865 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3600382865 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111112211121 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=3529636753. (D_20-3486784401)*n <= 3529636753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3529636753. -/
theorem prefix20_excl_1111111111112211121 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 3529636753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3529636753 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 3529636753 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111113242212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4692720529. (D_20-3486784401)*n <= 4692720529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4692720529. -/
theorem prefix20_excl_1111111111113242212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4692720529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4692720529 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4692720529 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111114111213 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3648895889. (D_20-3486784401)*n <= 3648895889 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3648895889. -/
theorem prefix20_excl_1111111111114111213 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3648895889) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3648895889 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3648895889 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111115221221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4461476753. (D_20-3486784401)*n <= 4461476753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4461476753. -/
theorem prefix20_excl_1111111111115221221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4461476753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4461476753 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4461476753 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111121114312 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3724290961. (D_20-3486784401)*n <= 3724290961 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3724290961. -/
theorem prefix20_excl_1111111111121114312 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3724290961) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3724290961 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3724290961 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111121242212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4089752465. (D_20-3486784401)*n <= 4089752465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4089752465. -/
theorem prefix20_excl_1111111111121242212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4089752465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4089752465 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4089752465 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111121311111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=3576933265. (D_20-3486784401)*n <= 3576933265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3576933265. -/
theorem prefix20_excl_1111111111121311111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 3576933265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3576933265 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 3576933265 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111122111213 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3567840145. (D_20-3486784401)*n <= 3567840145 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3567840145. -/
theorem prefix20_excl_1111111111122111213 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3567840145) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3567840145 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3567840145 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111123221221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3974130577. (D_20-3486784401)*n <= 3974130577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3974130577. -/
theorem prefix20_excl_1111111111123221221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3974130577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3974130577 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3974130577 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111131113111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3614329745. (D_20-3486784401)*n <= 3614329745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3614329745. -/
theorem prefix20_excl_1111111111131113111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3614329745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3614329745 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3614329745 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111132422121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5564124049. (D_20-3486784401)*n <= 5564124049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5564124049. -/
theorem prefix20_excl_1111111111132422121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5564124049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5564124049 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5564124049 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111133213112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4415998865. (D_20-3486784401)*n <= 4415998865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4415998865. -/
theorem prefix20_excl_1111111111133213112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4415998865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4415998865 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4415998865 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111141112131 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3763506065. (D_20-3486784401)*n <= 3763506065 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3763506065. -/
theorem prefix20_excl_1111111111141112131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3763506065) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3763506065 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3763506065 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111151111121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3894086545. (D_20-3486784401)*n <= 3894086545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3894086545. -/
theorem prefix20_excl_1111111111151111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3894086545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3894086545 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3894086545 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111211113111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=3550557073. (D_20-3486784401)*n <= 3550557073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3550557073. -/
theorem prefix20_excl_1111111111211113111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 3550557073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3550557073 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 3550557073 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111211143121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3910153105. (D_20-3486784401)*n <= 3910153105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3910153105. -/
theorem prefix20_excl_1111111111211143121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3910153105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3910153105 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3910153105 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111211313213 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=3872961425. (D_20-3486784401)*n <= 3872961425 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3872961425. -/
theorem prefix20_excl_1111111111211313213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 3872961425) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3872961425 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 3872961425 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111212422121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4525454225. (D_20-3486784401)*n <= 4525454225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4525454225. -/
theorem prefix20_excl_1111111111212422121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4525454225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4525454225 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4525454225 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111213213112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3951391633. (D_20-3486784401)*n <= 3951391633 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3951391633. -/
theorem prefix20_excl_1111111111213213112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3951391633) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3951391633 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3951391633 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111215121412 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5636387729. (D_20-3486784401)*n <= 5636387729 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5636387729. -/
theorem prefix20_excl_1111111111215121412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5636387729) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5636387729 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5636387729 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111221112131 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3625145233. (D_20-3486784401)*n <= 3625145233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3625145233. -/
theorem prefix20_excl_1111111111221112131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3625145233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3625145233 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3625145233 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111222311141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4199207825. (D_20-3486784401)*n <= 4199207825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4199207825. -/
theorem prefix20_excl_1111111111222311141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4199207825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4199207825 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4199207825 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111231111121 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3690435473. (D_20-3486784401)*n <= 3690435473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3690435473. -/
theorem prefix20_excl_1111111111231111121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3690435473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3690435473 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3690435473 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111232212212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4352021393. (D_20-3486784401)*n <= 4352021393 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4352021393. -/
theorem prefix20_excl_1111111111232212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4352021393) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4352021393 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4352021393 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111311131112 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3694879633. (D_20-3486784401)*n <= 3694879633 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3694879633. -/
theorem prefix20_excl_1111111111311131112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3694879633) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3694879633 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3694879633 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111311322311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4459357073. (D_20-3486784401)*n <= 4459357073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4459357073. -/
theorem prefix20_excl_1111111111311322311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4459357073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4459357073 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4459357073 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111332131124 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=5954347921. (D_20-3486784401)*n <= 5954347921 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5954347921. -/
theorem prefix20_excl_1111111111332131124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 5954347921) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5954347921 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 5954347921 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111411121314 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4170302353. (D_20-3486784401)*n <= 4170302353 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4170302353. -/
theorem prefix20_excl_1111111111411121314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4170302353) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4170302353 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4170302353 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111421211131 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4267328401. (D_20-3486784401)*n <= 4267328401 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4267328401. -/
theorem prefix20_excl_1111111111421211131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4267328401) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4267328401 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4267328401 R n hRn hbound
-- Prefix-20 exclusion, case 1111111111511111211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4114514833. (D_20-3486784401)*n <= 4114514833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4114514833. -/
theorem prefix20_excl_1111111111511111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4114514833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4114514833 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4114514833 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112111131112 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3590832017. (D_20-3486784401)*n <= 3590832017 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3590832017. -/
theorem prefix20_excl_1111111112111131112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3590832017) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3590832017 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3590832017 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112111212121 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3594469265. (D_20-3486784401)*n <= 3594469265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3594469265. -/
theorem prefix20_excl_1111111112111212121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3594469265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3594469265 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3594469265 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112111322311 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3973070737. (D_20-3486784401)*n <= 3973070737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3973070737. -/
theorem prefix20_excl_1111111112111322311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3973070737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3973070737 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3973070737 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112112131232 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=3894640529. (D_20-3486784401)*n <= 3894640529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3894640529. -/
theorem prefix20_excl_1111111112112131232 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 3894640529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3894640529 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 3894640529 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112113132131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4200267665. (D_20-3486784401)*n <= 4200267665 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4200267665. -/
theorem prefix20_excl_1111111112113132131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4200267665) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4200267665 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4200267665 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112121121132 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3672694673. (D_20-3486784401)*n <= 3672694673 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3672694673. -/
theorem prefix20_excl_1111111112121121132 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3672694673) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3672694673 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3672694673 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112121531211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6215557009. (D_20-3486784401)*n <= 6215557009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6215557009. -/
theorem prefix20_excl_1111111112121531211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6215557009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6215557009 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6215557009 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112124221211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5179006865. (D_20-3486784401)*n <= 5179006865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5179006865. -/
theorem prefix20_excl_1111111112124221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5179006865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5179006865 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5179006865 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112131212111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3855425425. (D_20-3486784401)*n <= 3855425425 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3855425425. -/
theorem prefix20_excl_1111111112131212111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3855425425) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3855425425 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3855425425 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112132131124 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=4720566161. (D_20-3486784401)*n <= 4720566161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4720566161. -/
theorem prefix20_excl_1111111112132131124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 4720566161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4720566161 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 4720566161 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112211121314 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=3828543377. (D_20-3486784401)*n <= 3828543377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3828543377. -/
theorem prefix20_excl_1111111112211121314 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 3828543377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3828543377 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 3828543377 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112211221152 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4171362193. (D_20-3486784401)*n <= 4171362193 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4171362193. -/
theorem prefix20_excl_1111111112211221152 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4171362193) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4171362193 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4171362193 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112212112211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3765071761. (D_20-3486784401)*n <= 3765071761 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3765071761. -/
theorem prefix20_excl_1111111112212112211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3765071761) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3765071761 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3765071761 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112221211131 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3877056401. (D_20-3486784401)*n <= 3877056401 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3877056401. -/
theorem prefix20_excl_1111111112221211131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3877056401) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3877056401 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3877056401 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112223111412 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4823854993. (D_20-3486784401)*n <= 4823854993 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4823854993. -/
theorem prefix20_excl_1111111112223111412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4823854993) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4823854993 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4823854993 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112311111211 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3800649617. (D_20-3486784401)*n <= 3800649617 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3800649617. -/
theorem prefix20_excl_1111111112311111211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3800649617) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3800649617 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3800649617 R n hRn hbound
-- Prefix-20 exclusion, case 1111111112312221112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4344795025. (D_20-3486784401)*n <= 4344795025 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4344795025. -/
theorem prefix20_excl_1111111112312221112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4344795025) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4344795025 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4344795025 R n hRn hbound
-- Prefix-20 exclusion, case 1111111113111114131 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3909093265. (D_20-3486784401)*n <= 3909093265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3909093265. -/
theorem prefix20_excl_1111111113111114131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3909093265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3909093265 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3909093265 R n hRn hbound
-- Prefix-20 exclusion, case 1111111113113223112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5214078865. (D_20-3486784401)*n <= 5214078865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5214078865. -/
theorem prefix20_excl_1111111113113223112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5214078865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5214078865 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5214078865 R n hRn hbound
-- Prefix-20 exclusion, case 1111111113121113412 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4561586065. (D_20-3486784401)*n <= 4561586065 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4561586065. -/
theorem prefix20_excl_1111111113121113412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4561586065) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4561586065 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4561586065 R n hRn hbound
-- Prefix-20 exclusion, case 1111111113131112211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4121741201. (D_20-3486784401)*n <= 4121741201 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4121741201. -/
theorem prefix20_excl_1111111113131112211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4121741201) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4121741201 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4121741201 R n hRn hbound
-- Prefix-20 exclusion, case 1111111113211311111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4082526097. (D_20-3486784401)*n <= 4082526097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4082526097. -/
theorem prefix20_excl_1111111113211311111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4082526097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4082526097 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4082526097 R n hRn hbound
-- Prefix-20 exclusion, case 1111111113232311111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7072507793. (D_20-3486784401)*n <= 7072507793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7072507793. -/
theorem prefix20_excl_1111111113232311111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7072507793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7072507793 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7072507793 R n hRn hbound
-- Prefix-20 exclusion, case 1111111114111213141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4780496785. (D_20-3486784401)*n <= 4780496785 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4780496785. -/
theorem prefix20_excl_1111111114111213141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4780496785) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4780496785 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4780496785 R n hRn hbound
-- Prefix-20 exclusion, case 1111111114212111311 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4724709265. (D_20-3486784401)*n <= 4724709265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4724709265. -/
theorem prefix20_excl_1111111114212111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4724709265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4724709265 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4724709265 R n hRn hbound
-- Prefix-20 exclusion, case 1111111115111112113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4495488913. (D_20-3486784401)*n <= 4495488913 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4495488913. -/
theorem prefix20_excl_1111111115111112113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4495488913) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4495488913 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4495488913 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121111114131 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3697938833. (D_20-3486784401)*n <= 3697938833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3697938833. -/
theorem prefix20_excl_1111111121111114131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3697938833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3697938833 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3697938833 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121111153221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4846064017. (D_20-3486784401)*n <= 4846064017 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4846064017. -/
theorem prefix20_excl_1111111121111153221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4846064017) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4846064017 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4846064017 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121111311121 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3651244433. (D_20-3486784401)*n <= 3651244433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3651244433. -/
theorem prefix20_excl_1111111121111311121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3651244433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3651244433 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3651244433 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121113223112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4350431633. (D_20-3486784401)*n <= 4350431633 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4350431633. -/
theorem prefix20_excl_1111111121113223112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4350431633) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4350431633 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4350431633 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121121113412 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4024185233. (D_20-3486784401)*n <= 4024185233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4024185233. -/
theorem prefix20_excl_1111111121121113412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4024185233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4024185233 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4024185233 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121121312322 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4367004049. (D_20-3486784401)*n <= 4367004049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4367004049. -/
theorem prefix20_excl_1111111121121312322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4367004049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4367004049 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4367004049 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121122411211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4464030097. (D_20-3486784401)*n <= 4464030097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4464030097. -/
theorem prefix20_excl_1111111121122411211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4464030097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4464030097 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4464030097 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121131112211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3804262801. (D_20-3486784401)*n <= 3804262801 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3804262801. -/
theorem prefix20_excl_1111111121131112211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3804262801) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3804262801 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3804262801 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121211151221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4395909521. (D_20-3486784401)*n <= 4395909521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4395909521. -/
theorem prefix20_excl_1111111121211151221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4395909521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4395909521 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4395909521 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121211311111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3784655249. (D_20-3486784401)*n <= 3784655249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3784655249. -/
theorem prefix20_excl_1111111121211311111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3784655249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3784655249 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3784655249 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121215312111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7848378769. (D_20-3486784401)*n <= 7848378769 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7848378769. -/
theorem prefix20_excl_1111111121215312111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7848378769) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7848378769 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7848378769 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121232311111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5279646097. (D_20-3486784401)*n <= 5279646097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5279646097. -/
theorem prefix20_excl_1111111121232311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5279646097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5279646097 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5279646097 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121242212111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6159335825. (D_20-3486784401)*n <= 6159335825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6159335825. -/
theorem prefix20_excl_1111111121242212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6159335825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6159335825 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6159335825 R n hRn hbound
-- Prefix-20 exclusion, case 1111111121411141321 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6526820753. (D_20-3486784401)*n <= 6526820753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6526820753. -/
theorem prefix20_excl_1111111121411141321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6526820753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6526820753 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6526820753 R n hRn hbound
-- Prefix-20 exclusion, case 1111111122111213141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4133640593. (D_20-3486784401)*n <= 4133640593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4133640593. -/
theorem prefix20_excl_1111111122111213141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4133640593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4133640593 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4133640593 R n hRn hbound
-- Prefix-20 exclusion, case 1111111122113121221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4170832273. (D_20-3486784401)*n <= 4170832273 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4170832273. -/
theorem prefix20_excl_1111111122113121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4170832273) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4170832273 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4170832273 R n hRn hbound
-- Prefix-20 exclusion, case 1111111122121122111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3920992657. (D_20-3486784401)*n <= 3920992657 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3920992657. -/
theorem prefix20_excl_1111111122121122111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3920992657) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3920992657 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3920992657 R n hRn hbound
-- Prefix-20 exclusion, case 1111111122131222311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5628631441. (D_20-3486784401)*n <= 5628631441 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5628631441. -/
theorem prefix20_excl_1111111122131222311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5628631441) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5628631441 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5628631441 R n hRn hbound
-- Prefix-20 exclusion, case 1111111122212111311 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4105746833. (D_20-3486784401)*n <= 4105746833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4105746833. -/
theorem prefix20_excl_1111111122212111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4105746833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4105746833 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4105746833 R n hRn hbound
-- Prefix-20 exclusion, case 1111111122312411111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6875806097. (D_20-3486784401)*n <= 6875806097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6875806097. -/
theorem prefix20_excl_1111111122312411111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6875806097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6875806097 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6875806097 R n hRn hbound
-- Prefix-20 exclusion, case 1111111123111112113 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3991136657. (D_20-3486784401)*n <= 3991136657 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3991136657. -/
theorem prefix20_excl_1111111123111112113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3991136657) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3991136657 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3991136657 R n hRn hbound
-- Prefix-20 exclusion, case 1111111123112313112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5541915025. (D_20-3486784401)*n <= 5541915025 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5541915025. -/
theorem prefix20_excl_1111111123112313112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5541915025) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5541915025 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5541915025 R n hRn hbound
-- Prefix-20 exclusion, case 1111111123214122111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8110647697. (D_20-3486784401)*n <= 8110647697 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8110647697. -/
theorem prefix20_excl_1111111123214122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8110647697) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8110647697 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8110647697 R n hRn hbound
-- Prefix-20 exclusion, case 1111111131111141314 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=4657118609. (D_20-3486784401)*n <= 4657118609 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4657118609. -/
theorem prefix20_excl_1111111131111141314 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 4657118609) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4657118609 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 4657118609 R n hRn hbound
-- Prefix-20 exclusion, case 1111111131111312151 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4582735249. (D_20-3486784401)*n <= 4582735249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4582735249. -/
theorem prefix20_excl_1111111131111312151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4582735249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4582735249 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4582735249 R n hRn hbound
-- Prefix-20 exclusion, case 1111111131115112222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5962104209. (D_20-3486784401)*n <= 5962104209 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5962104209. -/
theorem prefix20_excl_1111111131115112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5962104209) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5962104209 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5962104209 R n hRn hbound
-- Prefix-20 exclusion, case 1111111131121324121 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6920224145. (D_20-3486784401)*n <= 6920224145 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6920224145. -/
theorem prefix20_excl_1111111131121324121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6920224145) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6920224145 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6920224145 R n hRn hbound
-- Prefix-20 exclusion, case 1111111131211134121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5367422353. (D_20-3486784401)*n <= 5367422353 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5367422353. -/
theorem prefix20_excl_1111111131211134121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5367422353) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5367422353 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5367422353 R n hRn hbound
-- Prefix-20 exclusion, case 1111111131311122112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4506328465. (D_20-3486784401)*n <= 4506328465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4506328465. -/
theorem prefix20_excl_1111111131311122112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4506328465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4506328465 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4506328465 R n hRn hbound
-- Prefix-20 exclusion, case 1111111131341121131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9009896849. (D_20-3486784401)*n <= 9009896849 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9009896849. -/
theorem prefix20_excl_1111111131341121131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9009896849) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9009896849 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9009896849 R n hRn hbound
-- Prefix-20 exclusion, case 1111111132113111116 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=4917267857. (D_20-3486784401)*n <= 4917267857 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4917267857. -/
theorem prefix20_excl_1111111132113111116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 4917267857) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4917267857 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 4917267857 R n hRn hbound
-- Prefix-20 exclusion, case 1111111132121132311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5759765905. (D_20-3486784401)*n <= 5759765905 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5759765905. -/
theorem prefix20_excl_1111111132121132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5759765905) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5759765905 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5759765905 R n hRn hbound
-- Prefix-20 exclusion, case 1111111132211212151 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5875387793. (D_20-3486784401)*n <= 5875387793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5875387793. -/
theorem prefix20_excl_1111111132211212151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5875387793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5875387793 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5875387793 R n hRn hbound
-- Prefix-20 exclusion, case 1111111141111131111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4279227793. (D_20-3486784401)*n <= 4279227793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4279227793. -/
theorem prefix20_excl_1111111141111131111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4279227793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4279227793 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4279227793 R n hRn hbound
-- Prefix-20 exclusion, case 1111111141211121422 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5699835281. (D_20-3486784401)*n <= 5699835281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5699835281. -/
theorem prefix20_excl_1111111141211121422 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5699835281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5699835281 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5699835281 R n hRn hbound
-- Prefix-20 exclusion, case 1111111142121113111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5410780561. (D_20-3486784401)*n <= 5410780561 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5410780561. -/
theorem prefix20_excl_1111111142121113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5410780561) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5410780561 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5410780561 R n hRn hbound
-- Prefix-20 exclusion, case 1111111142211311212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6715766161. (D_20-3486784401)*n <= 6715766161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6715766161. -/
theorem prefix20_excl_1111111142211311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6715766161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6715766161 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6715766161 R n hRn hbound
-- Prefix-20 exclusion, case 1111111143212111112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7942321553. (D_20-3486784401)*n <= 7942321553 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7942321553. -/
theorem prefix20_excl_1111111143212111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7942321553) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7942321553 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7942321553 R n hRn hbound
-- Prefix-20 exclusion, case 1111111151111121132 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5134058897. (D_20-3486784401)*n <= 5134058897 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5134058897. -/
theorem prefix20_excl_1111111151111121132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5134058897) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5134058897 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5134058897 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211111141314 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4071951505. (D_20-3486784401)*n <= 4071951505 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4071951505. -/
theorem prefix20_excl_1111111211111141314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4071951505) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4071951505 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4071951505 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211111211121 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=3647769745. (D_20-3486784401)*n <= 3647769745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3647769745. -/
theorem prefix20_excl_1111111211111211121 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 3647769745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3647769745 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 3647769745 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211111312151 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4034759825. (D_20-3486784401)*n <= 4034759825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4034759825. -/
theorem prefix20_excl_1111111211111312151 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4034759825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4034759825 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4034759825 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211112123314 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=4493200529. (D_20-3486784401)*n <= 4493200529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4493200529. -/
theorem prefix20_excl_1111111211112123314 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 4493200529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4493200529 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 4493200529 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211113111211 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3741863057. (D_20-3486784401)*n <= 3741863057 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3741863057. -/
theorem prefix20_excl_1111111211113111211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3741863057) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3741863057 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3741863057 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211115112222 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4724444305. (D_20-3486784401)*n <= 4724444305 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4724444305. -/
theorem prefix20_excl_1111111211115112222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4724444305) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4724444305 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4724444305 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211121131152 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4204145809. (D_20-3486784401)*n <= 4204145809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4204145809. -/
theorem prefix20_excl_1111111211121131152 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4204145809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4204145809 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4204145809 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211121324121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5203504273. (D_20-3486784401)*n <= 5203504273 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5203504273. -/
theorem prefix20_excl_1111111211121324121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5203504273) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5203504273 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5203504273 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211211134121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4427103377. (D_20-3486784401)*n <= 4427103377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4427103377. -/
theorem prefix20_excl_1111111211211134121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4427103377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4427103377 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4427103377 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211211214131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4233051281. (D_20-3486784401)*n <= 4233051281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4233051281. -/
theorem prefix20_excl_1111111211211214131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4233051281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4233051281 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4233051281 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211212141412 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5538036881. (D_20-3486784401)*n <= 5538036881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5538036881. -/
theorem prefix20_excl_1111111211212141412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5538036881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5538036881 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5538036881 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211224112111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5019761809. (D_20-3486784401)*n <= 5019761809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5019761809. -/
theorem prefix20_excl_1111111211224112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5019761809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5019761809 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5019761809 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211311122112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3996556433. (D_20-3486784401)*n <= 3996556433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3996556433. -/
theorem prefix20_excl_1111111211311122112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3996556433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3996556433 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3996556433 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211312111141 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4138048657. (D_20-3486784401)*n <= 4138048657 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4138048657. -/
theorem prefix20_excl_1111111211312111141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4138048657) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4138048657 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4138048657 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211341121131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6248340625. (D_20-3486784401)*n <= 6248340625 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6248340625. -/
theorem prefix20_excl_1111111211341121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6248340625) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6248340625 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6248340625 R n hRn hbound
-- Prefix-20 exclusion, case 1111111211412321123 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7512087697. (D_20-3486784401)*n <= 7512087697 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7512087697. -/
theorem prefix20_excl_1111111211412321123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7512087697) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7512087697 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7512087697 R n hRn hbound
-- Prefix-20 exclusion, case 1111111212111111311 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3769455761. (D_20-3486784401)*n <= 3769455761 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3769455761. -/
theorem prefix20_excl_1111111212111111311 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3769455761) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3769455761 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3769455761 R n hRn hbound
-- Prefix-20 exclusion, case 1111111212112231141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4813280401. (D_20-3486784401)*n <= 4813280401 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4813280401. -/
theorem prefix20_excl_1111111212112231141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4813280401) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4813280401 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4813280401 R n hRn hbound
-- Prefix-20 exclusion, case 1111111212113111116 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4202026129. (D_20-3486784401)*n <= 4202026129 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4202026129. -/
theorem prefix20_excl_1111111212113111116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4202026129) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4202026129 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4202026129 R n hRn hbound
-- Prefix-20 exclusion, case 1111111212121132311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4623275153. (D_20-3486784401)*n <= 4623275153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4623275153. -/
theorem prefix20_excl_1111111212121132311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4623275153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4623275153 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4623275153 R n hRn hbound
-- Prefix-20 exclusion, case 1111111212211212151 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4681086097. (D_20-3486784401)*n <= 4681086097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4681086097. -/
theorem prefix20_excl_1111111212211212151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4681086097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4681086097 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4681086097 R n hRn hbound
-- Prefix-20 exclusion, case 1111111212231212222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6060455057. (D_20-3486784401)*n <= 6060455057 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6060455057. -/
theorem prefix20_excl_1111111212231212222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6060455057) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6060455057 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6060455057 R n hRn hbound
-- Prefix-20 exclusion, case 1111111212323111115 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7249818769. (D_20-3486784401)*n <= 7249818769 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7249818769. -/
theorem prefix20_excl_1111111212323111115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7249818769) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7249818769 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7249818769 R n hRn hbound
-- Prefix-20 exclusion, case 1111111213112221242 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6378415249. (D_20-3486784401)*n <= 6378415249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6378415249. -/
theorem prefix20_excl_1111111213112221242 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6378415249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6378415249 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6378415249 R n hRn hbound
-- Prefix-20 exclusion, case 1111111213311211212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5494678673. (D_20-3486784401)*n <= 5494678673 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5494678673. -/
theorem prefix20_excl_1111111213311211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5494678673) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5494678673 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5494678673 R n hRn hbound
-- Prefix-20 exclusion, case 1111111214221114111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7815595153. (D_20-3486784401)*n <= 7815595153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7815595153. -/
theorem prefix20_excl_1111111214221114111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7815595153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7815595153 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7815595153 R n hRn hbound
-- Prefix-20 exclusion, case 1111111221111131111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3883006097. (D_20-3486784401)*n <= 3883006097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3883006097. -/
theorem prefix20_excl_1111111221111131111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3883006097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3883006097 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3883006097 R n hRn hbound
-- Prefix-20 exclusion, case 1111111221112131412 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4725504145. (D_20-3486784401)*n <= 4725504145 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4725504145. -/
theorem prefix20_excl_1111111221112131412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4725504145) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4725504145 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4725504145 R n hRn hbound
-- Prefix-20 exclusion, case 1111111221211121422 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4593309841. (D_20-3486784401)*n <= 4593309841 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4593309841. -/
theorem prefix20_excl_1111111221211121422 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4593309841) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4593309841 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4593309841 R n hRn hbound
-- Prefix-20 exclusion, case 1111111221212112311 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4399257745. (D_20-3486784401)*n <= 4399257745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4399257745. -/
theorem prefix20_excl_1111111221212112311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4399257745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4399257745 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4399257745 R n hRn hbound
-- Prefix-20 exclusion, case 1111111221312223112 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7236425873. (D_20-3486784401)*n <= 7236425873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7236425873. -/
theorem prefix20_excl_1111111221312223112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7236425873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7236425873 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7236425873 R n hRn hbound
-- Prefix-20 exclusion, case 1111111222111114311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4754409617. (D_20-3486784401)*n <= 4754409617 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4754409617. -/
theorem prefix20_excl_1111111222111114311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4754409617) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4754409617 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4754409617 R n hRn hbound
-- Prefix-20 exclusion, case 1111111222121113111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4448782481. (D_20-3486784401)*n <= 4448782481 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4448782481. -/
theorem prefix20_excl_1111111222121113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4448782481) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4448782481 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4448782481 R n hRn hbound
-- Prefix-20 exclusion, case 1111111222211311212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5101275281. (D_20-3486784401)*n <= 5101275281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5101275281. -/
theorem prefix20_excl_1111111222211311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5101275281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5101275281 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5101275281 R n hRn hbound
-- Prefix-20 exclusion, case 1111111223212111112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5714552977. (D_20-3486784401)*n <= 5714552977 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5714552977. -/
theorem prefix20_excl_1111111223212111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5714552977) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5714552977 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5714552977 R n hRn hbound
-- Prefix-20 exclusion, case 1111111231111121132 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4310421649. (D_20-3486784401)*n <= 4310421649 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4310421649. -/
theorem prefix20_excl_1111111231111121132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4310421649) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4310421649 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4310421649 R n hRn hbound
-- Prefix-20 exclusion, case 1111111231112114311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5726982289. (D_20-3486784401)*n <= 5726982289 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5726982289. -/
theorem prefix20_excl_1111111231112114311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5726982289) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5726982289 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5726982289 R n hRn hbound
-- Prefix-20 exclusion, case 1111111231212211131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5342924945. (D_20-3486784401)*n <= 5342924945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5342924945. -/
theorem prefix20_excl_1111111231212211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5342924945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5342924945 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5342924945 R n hRn hbound
-- Prefix-20 exclusion, case 1111111232111121111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4744605841. (D_20-3486784401)*n <= 4744605841 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4744605841. -/
theorem prefix20_excl_1111111232111121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4744605841) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4744605841 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4744605841 R n hRn hbound
-- Prefix-20 exclusion, case 1111111233121211111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7108374673. (D_20-3486784401)*n <= 7108374673 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7108374673. -/
theorem prefix20_excl_1111111233121211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7108374673) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7108374673 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7108374673 R n hRn hbound
-- Prefix-20 exclusion, case 1111111242111311121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7040254097. (D_20-3486784401)*n <= 7040254097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7040254097. -/
theorem prefix20_excl_1111111242111311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7040254097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7040254097 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7040254097 R n hRn hbound
-- Prefix-20 exclusion, case 1111111311111111112 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=3892833937. (D_20-3486784401)*n <= 3892833937 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3892833937. -/
theorem prefix20_excl_1111111311111111112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 3892833937) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3892833937 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 3892833937 R n hRn hbound
-- Prefix-20 exclusion, case 1111111311112211314 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4399787665. (D_20-3486784401)*n <= 4399787665 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4399787665. -/
theorem prefix20_excl_1111111311112211314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4399787665) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4399787665 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4399787665 R n hRn hbound
-- Prefix-20 exclusion, case 1111111311113121511 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5399146129. (D_20-3486784401)*n <= 5399146129 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5399146129. -/
theorem prefix20_excl_1111111311113121511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5399146129) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5399146129 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5399146129 R n hRn hbound
-- Prefix-20 exclusion, case 1111111311121122151 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4746653329. (D_20-3486784401)*n <= 4746653329 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4746653329. -/
theorem prefix20_excl_1111111311121122151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4746653329) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4746653329 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4746653329 R n hRn hbound
-- Prefix-20 exclusion, case 1111111311131223211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6051638929. (D_20-3486784401)*n <= 6051638929 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6051638929. -/
theorem prefix20_excl_1111111311131223211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6051638929) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6051638929 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6051638929 R n hRn hbound
-- Prefix-20 exclusion, case 1111111311511121212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7141953169. (D_20-3486784401)*n <= 7141953169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7141953169. -/
theorem prefix20_excl_1111111311511121212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7141953169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7141953169 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7141953169 R n hRn hbound
-- Prefix-20 exclusion, case 1111111312111341211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6576176785. (D_20-3486784401)*n <= 6576176785 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6576176785. -/
theorem prefix20_excl_1111111312111341211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6576176785) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6576176785 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6576176785 R n hRn hbound
-- Prefix-20 exclusion, case 1111111313111221121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5083209361. (D_20-3486784401)*n <= 5083209361 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5083209361. -/
theorem prefix20_excl_1111111313111221121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5083209361) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5083209361 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5083209361 R n hRn hbound
-- Prefix-20 exclusion, case 1111111313131131111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7170858641. (D_20-3486784401)*n <= 7170858641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7170858641. -/
theorem prefix20_excl_1111111313131131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7170858641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7170858641 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7170858641 R n hRn hbound
-- Prefix-20 exclusion, case 1111111321111232222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5863753361. (D_20-3486784401)*n <= 5863753361 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5863753361. -/
theorem prefix20_excl_1111111321111232222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5863753361) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5863753361 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5863753361 R n hRn hbound
-- Prefix-20 exclusion, case 1111111321131111162 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6706251409. (D_20-3486784401)*n <= 6706251409 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6706251409. -/
theorem prefix20_excl_1111111321131111162 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6706251409) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6706251409 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6706251409 R n hRn hbound
-- Prefix-20 exclusion, case 1111111323111111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5675361937. (D_20-3486784401)*n <= 5675361937 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5675361937. -/
theorem prefix20_excl_1111111323111111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5675361937) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5675361937 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5675361937 R n hRn hbound
-- Prefix-20 exclusion, case 1111111341211112213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8651396753. (D_20-3486784401)*n <= 8651396753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8651396753. -/
theorem prefix20_excl_1111111341211112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8651396753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8651396753 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8651396753 R n hRn hbound
-- Prefix-20 exclusion, case 1111111411111311116 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5212320401. (D_20-3486784401)*n <= 5212320401 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5212320401. -/
theorem prefix20_excl_1111111411111311116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5212320401) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5212320401 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5212320401 R n hRn hbound
-- Prefix-20 exclusion, case 1111111411311142111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8012296849. (D_20-3486784401)*n <= 8012296849 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8012296849. -/
theorem prefix20_excl_1111111411311142111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8012296849) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8012296849 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8012296849 R n hRn hbound
-- Prefix-20 exclusion, case 1111111421211131115 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7446520465. (D_20-3486784401)*n <= 7446520465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7446520465. -/
theorem prefix20_excl_1111111421211131115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7446520465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7446520465 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7446520465 R n hRn hbound
-- Prefix-20 exclusion, case 1111111422113112122 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8867127953. (D_20-3486784401)*n <= 8867127953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8867127953. -/
theorem prefix20_excl_1111111422113112122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8867127953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8867127953 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8867127953 R n hRn hbound
-- Prefix-20 exclusion, case 1111111431111132112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7925580433. (D_20-3486784401)*n <= 7925580433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7925580433. -/
theorem prefix20_excl_1111111431111132112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7925580433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7925580433 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7925580433 R n hRn hbound
-- Prefix-20 exclusion, case 1111111511111211322 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6226131601. (D_20-3486784401)*n <= 6226131601 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6226131601. -/
theorem prefix20_excl_1111111511111211322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6226131601) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6226131601 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6226131601 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111111111112 with a20>=12 (run 717): P_20=3486784401, D_20=2^(21+a)>=8589934592, S_20=3689809169. (D_20-3486784401)*n <= 3689809169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3689809169. -/
theorem prefix20_excl_1111112111111111112 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (21 + a) - 3486784401) * n <= 3689809169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (21 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (21 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 21 + a)
  have hd : 5103150191 <= 2 ^ (21 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (21 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3689809169 < (2 ^ (21 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (21 + a)) 3689809169 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111111413141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4632970513. (D_20-3486784401)*n <= 4632970513 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4632970513. -/
theorem prefix20_excl_1111112111111413141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4632970513) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4632970513 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4632970513 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111112211314 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=3943286033. (D_20-3486784401)*n <= 3943286033 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3943286033. -/
theorem prefix20_excl_1111112111112211314 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 3943286033) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3943286033 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 3943286033 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111113121511 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4442965265. (D_20-3486784401)*n <= 4442965265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4442965265. -/
theorem prefix20_excl_1111112111113121511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4442965265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4442965265 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4442965265 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111121122151 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4116718865. (D_20-3486784401)*n <= 4116718865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4116718865. -/
theorem prefix20_excl_1111112111121122151 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4116718865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4116718865 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4116718865 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111122111121 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=3818366225. (D_20-3486784401)*n <= 3818366225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3818366225. -/
theorem prefix20_excl_1111112111122111121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 3818366225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3818366225 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 3818366225 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111131223211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4769211665. (D_20-3486784401)*n <= 4769211665 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4769211665. -/
theorem prefix20_excl_1111112111131223211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4769211665) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4769211665 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4769211665 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111213241211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6330299665. (D_20-3486784401)*n <= 6330299665 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6330299665. -/
theorem prefix20_excl_1111112111213241211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6330299665) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6330299665 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6330299665 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111221114212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4335629585. (D_20-3486784401)*n <= 4335629585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4335629585. -/
theorem prefix20_excl_1111112111221114212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4335629585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4335629585 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4335629585 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111311313112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4661875985. (D_20-3486784401)*n <= 4661875985 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4661875985. -/
theorem prefix20_excl_1111112111311313112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4661875985) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4661875985 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4661875985 R n hRn hbound
-- Prefix-20 exclusion, case 1111112111511121212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5314368785. (D_20-3486784401)*n <= 5314368785 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5314368785. -/
theorem prefix20_excl_1111112111511121212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5314368785) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5314368785 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5314368785 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112111341211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5031480593. (D_20-3486784401)*n <= 5031480593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5031480593. -/
theorem prefix20_excl_1111112112111341211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5031480593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5031480593 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5031480593 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112112312152 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6068030737. (D_20-3486784401)*n <= 6068030737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6068030737. -/
theorem prefix20_excl_1111112112112312152 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6068030737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6068030737 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6068030737 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112116112221 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7753026833. (D_20-3486784401)*n <= 7753026833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7753026833. -/
theorem prefix20_excl_1111112112116112221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7753026833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7753026833 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7753026833 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112121414122 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7637404945. (D_20-3486784401)*n <= 7637404945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7637404945. -/
theorem prefix20_excl_1111112112121414122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7637404945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7637404945 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7637404945 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112122211511 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5415537937. (D_20-3486784401)*n <= 5415537937 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5415537937. -/
theorem prefix20_excl_1111112112122211511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5415537937) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5415537937 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5415537937 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112132111131 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4513205521. (D_20-3486784401)*n <= 4513205521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4513205521. -/
theorem prefix20_excl_1111112112132111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4513205521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4513205521 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4513205521 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112211122114 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4205554961. (D_20-3486784401)*n <= 4205554961 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4205554961. -/
theorem prefix20_excl_1111112112211122114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4205554961) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4205554961 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4205554961 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112221222111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4839451921. (D_20-3486784401)*n <= 4839451921 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4839451921. -/
theorem prefix20_excl_1111112112221222111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4839451921) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4839451921 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4839451921 R n hRn hbound
-- Prefix-20 exclusion, case 1111112112311112333 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=5894597905. (D_20-3486784401)*n <= 5894597905 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5894597905. -/
theorem prefix20_excl_1111112112311112333 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 5894597905) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5894597905 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 5894597905 R n hRn hbound
-- Prefix-20 exclusion, case 1111112113111221121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4284996881. (D_20-3486784401)*n <= 4284996881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4284996881. -/
theorem prefix20_excl_1111112113111221121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4284996881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4284996881 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4284996881 R n hRn hbound
-- Prefix-20 exclusion, case 1111112113131131111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5328821521. (D_20-3486784401)*n <= 5328821521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5328821521. -/
theorem prefix20_excl_1111112113131131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5328821521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5328821521 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5328821521 R n hRn hbound
-- Prefix-20 exclusion, case 1111112113411211311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7897554193. (D_20-3486784401)*n <= 7897554193 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7897554193. -/
theorem prefix20_excl_1111112113411211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7897554193) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7897554193 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7897554193 R n hRn hbound
-- Prefix-20 exclusion, case 1111112114112111223 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5155388689. (D_20-3486784401)*n <= 5155388689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5155388689. -/
theorem prefix20_excl_1111112114112111223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5155388689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5155388689 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5155388689 R n hRn hbound
-- Prefix-20 exclusion, case 1111112121111113113 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3944345873. (D_20-3486784401)*n <= 3944345873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3944345873. -/
theorem prefix20_excl_1111112121111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3944345873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3944345873 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3944345873 R n hRn hbound
-- Prefix-20 exclusion, case 1111112121111232222 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4675268881. (D_20-3486784401)*n <= 4675268881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4675268881. -/
theorem prefix20_excl_1111112121111232222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4675268881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4675268881 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4675268881 R n hRn hbound
-- Prefix-20 exclusion, case 1111112121121112121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4026413329. (D_20-3486784401)*n <= 4026413329 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4026413329. -/
theorem prefix20_excl_1111112121121112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4026413329) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4026413329 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4026413329 R n hRn hbound
-- Prefix-20 exclusion, case 1111112121131111162 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5096517905. (D_20-3486784401)*n <= 5096517905 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5096517905. -/
theorem prefix20_excl_1111112121131111162 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5096517905) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5096517905 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5096517905 R n hRn hbound
-- Prefix-20 exclusion, case 1111112121211323112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5459955985. (D_20-3486784401)*n <= 5459955985 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5459955985. -/
theorem prefix20_excl_1111112121211323112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5459955985) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5459955985 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5459955985 R n hRn hbound
-- Prefix-20 exclusion, case 1111112122112121511 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5546672401. (D_20-3486784401)*n <= 5546672401 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5546672401. -/
theorem prefix20_excl_1111112122112121511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5546672401) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5546672401 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5546672401 R n hRn hbound
-- Prefix-20 exclusion, case 1111112122212121131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5162615057. (D_20-3486784401)*n <= 5162615057 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5162615057. -/
theorem prefix20_excl_1111112122212121131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5162615057) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5162615057 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5162615057 R n hRn hbound
-- Prefix-20 exclusion, case 1111112122312122221 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7884161297. (D_20-3486784401)*n <= 7884161297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7884161297. -/
theorem prefix20_excl_1111112122312122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7884161297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7884161297 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7884161297 R n hRn hbound
-- Prefix-20 exclusion, case 1111112123111111111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4581073169. (D_20-3486784401)*n <= 4581073169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4581073169. -/
theorem prefix20_excl_1111112123111111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4581073169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4581073169 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4581073169 R n hRn hbound
-- Prefix-20 exclusion, case 1111112131214111121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6597675281. (D_20-3486784401)*n <= 6597675281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6597675281. -/
theorem prefix20_excl_1111112131214111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6597675281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6597675281 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6597675281 R n hRn hbound
-- Prefix-20 exclusion, case 1111112132222112211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8418912529. (D_20-3486784401)*n <= 8418912529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8418912529. -/
theorem prefix20_excl_1111112132222112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8418912529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8418912529 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8418912529 R n hRn hbound
-- Prefix-20 exclusion, case 1111112141211112213 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6069090577. (D_20-3486784401)*n <= 6069090577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6069090577. -/
theorem prefix20_excl_1111112141211112213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6069090577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6069090577 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6069090577 R n hRn hbound
-- Prefix-20 exclusion, case 1111112151111112112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6548150545. (D_20-3486784401)*n <= 6548150545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6548150545. -/
theorem prefix20_excl_1111112151111112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6548150545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6548150545 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6548150545 R n hRn hbound
-- Prefix-20 exclusion, case 1111112211111311116 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4349552401. (D_20-3486784401)*n <= 4349552401 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4349552401. -/
theorem prefix20_excl_1111112211111311116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4349552401) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4349552401 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4349552401 R n hRn hbound
-- Prefix-20 exclusion, case 1111112211112611111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6728279825. (D_20-3486784401)*n <= 6728279825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6728279825. -/
theorem prefix20_excl_1111112211112611111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6728279825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6728279825 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6728279825 R n hRn hbound
-- Prefix-20 exclusion, case 1111112211121314121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5613299473. (D_20-3486784401)*n <= 5613299473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5613299473. -/
theorem prefix20_excl_1111112211121314121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5613299473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5613299473 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5613299473 R n hRn hbound
-- Prefix-20 exclusion, case 1111112211221311131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5097047825. (D_20-3486784401)*n <= 5097047825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5097047825. -/
theorem prefix20_excl_1111112211221311131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5097047825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5097047825 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5097047825 R n hRn hbound
-- Prefix-20 exclusion, case 1111112211311142111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5749540625. (D_20-3486784401)*n <= 5749540625 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5749540625. -/
theorem prefix20_excl_1111112211311142111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5749540625) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5749540625 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5749540625 R n hRn hbound
-- Prefix-20 exclusion, case 1111112213112322111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7963121425. (D_20-3486784401)*n <= 7963121425 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7963121425. -/
theorem prefix20_excl_1111112213112322111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7963121425) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7963121425 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7963121425 R n hRn hbound
-- Prefix-20 exclusion, case 1111112221111143112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5656657681. (D_20-3486784401)*n <= 5656657681 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5656657681. -/
theorem prefix20_excl_1111112221111143112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5656657681) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5656657681 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5656657681 R n hRn hbound
-- Prefix-20 exclusion, case 1111112221211131115 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5466652433. (D_20-3486784401)*n <= 5466652433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5466652433. -/
theorem prefix20_excl_1111112221211131115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5466652433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5466652433 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5466652433 R n hRn hbound
-- Prefix-20 exclusion, case 1111112222113112122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6176956177. (D_20-3486784401)*n <= 6176956177 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6176956177. -/
theorem prefix20_excl_1111112222113112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6176956177) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6176956177 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6176956177 R n hRn hbound
-- Prefix-20 exclusion, case 1111112222211211421 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7556325137. (D_20-3486784401)*n <= 7556325137 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7556325137. -/
theorem prefix20_excl_1111112222211211421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7556325137) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7556325137 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7556325137 R n hRn hbound
-- Prefix-20 exclusion, case 1111112231111132112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5706182417. (D_20-3486784401)*n <= 5706182417 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5706182417. -/
theorem prefix20_excl_1111112231111132112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5706182417) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5706182417 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5706182417 R n hRn hbound
-- Prefix-20 exclusion, case 1111112232121111121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6895546129. (D_20-3486784401)*n <= 6895546129 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6895546129. -/
theorem prefix20_excl_1111112232121111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6895546129) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6895546129 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6895546129 R n hRn hbound
-- Prefix-20 exclusion, case 1111112311111211322 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4856458001. (D_20-3486784401)*n <= 4856458001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4856458001. -/
theorem prefix20_excl_1111112311111211322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4856458001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4856458001 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4856458001 R n hRn hbound
-- Prefix-20 exclusion, case 1111112311113112211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5199276817. (D_20-3486784401)*n <= 5199276817 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5199276817. -/
theorem prefix20_excl_1111112311113112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5199276817) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5199276817 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5199276817 R n hRn hbound
-- Prefix-20 exclusion, case 1111112311211211223 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5352090385. (D_20-3486784401)*n <= 5352090385 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5352090385. -/
theorem prefix20_excl_1111112311211211223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5352090385) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5352090385 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5352090385 R n hRn hbound
-- Prefix-20 exclusion, case 1111112312112211111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5592632081. (D_20-3486784401)*n <= 5592632081 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5592632081. -/
theorem prefix20_excl_1111112312112211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5592632081) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5592632081 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5592632081 R n hRn hbound
-- Prefix-20 exclusion, case 1111112313111321132 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9399241489. (D_20-3486784401)*n <= 9399241489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9399241489. -/
theorem prefix20_excl_1111112313111321132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9399241489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9399241489 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9399241489 R n hRn hbound
-- Prefix-20 exclusion, case 1111112321111211111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5390293777. (D_20-3486784401)*n <= 5390293777 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5390293777. -/
theorem prefix20_excl_1111112321111211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5390293777) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5390293777 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5390293777 R n hRn hbound
-- Prefix-20 exclusion, case 1111112331212111111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8986278673. (D_20-3486784401)*n <= 8986278673 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8986278673. -/
theorem prefix20_excl_1111112331212111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8986278673) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8986278673 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8986278673 R n hRn hbound
-- Prefix-20 exclusion, case 1111112411112221212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7092777745. (D_20-3486784401)*n <= 7092777745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7092777745. -/
theorem prefix20_excl_1111112411112221212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7092777745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7092777745 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7092777745 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111111111124 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4129413137. (D_20-3486784401)*n <= 4129413137 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4129413137. -/
theorem prefix20_excl_1111113111111111124 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4129413137) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4129413137 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4129413137 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111111212111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4172470289. (D_20-3486784401)*n <= 4172470289 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4172470289. -/
theorem prefix20_excl_1111113111111212111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4172470289) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4172470289 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4172470289 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111113131111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4629092369. (D_20-3486784401)*n <= 4629092369 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4629092369. -/
theorem prefix20_excl_1111113111113131111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4629092369) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4629092369 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4629092369 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111121121116 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4513470481. (D_20-3486784401)*n <= 4513470481 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4513470481. -/
theorem prefix20_excl_1111113111121121116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4513470481) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4513470481 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4513470481 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111131215113 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7429068817. (D_20-3486784401)*n <= 7429068817 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7429068817. -/
theorem prefix20_excl_1111113111131215113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7429068817) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7429068817 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7429068817 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111211221511 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5645023249. (D_20-3486784401)*n <= 5645023249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5645023249. -/
theorem prefix20_excl_1111113111211221511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5645023249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5645023249 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5645023249 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111223112112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5607831569. (D_20-3486784401)*n <= 5607831569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5607831569. -/
theorem prefix20_excl_1111113111223112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5607831569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5607831569 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5607831569 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111231141122 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7024392209. (D_20-3486784401)*n <= 7024392209 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7024392209. -/
theorem prefix20_excl_1111113111231141122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7024392209) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7024392209 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7024392209 R n hRn hbound
-- Prefix-20 exclusion, case 1111113111312232111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7602501649. (D_20-3486784401)*n <= 7602501649 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7602501649. -/
theorem prefix20_excl_1111113111312232111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7602501649) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7602501649 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7602501649 R n hRn hbound
-- Prefix-20 exclusion, case 1111113113111212111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5118461969. (D_20-3486784401)*n <= 5118461969 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5118461969. -/
theorem prefix20_excl_1111113113111212111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5118461969) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5118461969 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5118461969 R n hRn hbound
-- Prefix-20 exclusion, case 1111113121111223123 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5630570513. (D_20-3486784401)*n <= 5630570513 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5630570513. -/
theorem prefix20_excl_1111113121111223123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5630570513) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5630570513 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5630570513 R n hRn hbound
-- Prefix-20 exclusion, case 1111113121212212211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5977436177. (D_20-3486784401)*n <= 5977436177 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5977436177. -/
theorem prefix20_excl_1111113121212212211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5977436177) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5977436177 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5977436177 R n hRn hbound
-- Prefix-20 exclusion, case 1111113131112211211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5948530705. (D_20-3486784401)*n <= 5948530705 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5948530705. -/
theorem prefix20_excl_1111113131112211211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5948530705) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5948530705 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5948530705 R n hRn hbound
-- Prefix-20 exclusion, case 1111113131122111112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6157131793. (D_20-3486784401)*n <= 6157131793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6157131793. -/
theorem prefix20_excl_1111113131122111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6157131793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6157131793 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6157131793 R n hRn hbound
-- Prefix-20 exclusion, case 1111113141113211121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9954443281. (D_20-3486784401)*n <= 9954443281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9954443281. -/
theorem prefix20_excl_1111113141113211121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9954443281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9954443281 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9954443281 R n hRn hbound
-- Prefix-20 exclusion, case 1111113211112322221 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7589108753. (D_20-3486784401)*n <= 7589108753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7589108753. -/
theorem prefix20_excl_1111113211112322221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7589108753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7589108753 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7589108753 R n hRn hbound
-- Prefix-20 exclusion, case 1111113311111221122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6261384209. (D_20-3486784401)*n <= 6261384209 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6261384209. -/
theorem prefix20_excl_1111113311111221122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6261384209) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6261384209 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6261384209 R n hRn hbound
-- Prefix-20 exclusion, case 1111114111111211111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4994072081. (D_20-3486784401)*n <= 4994072081 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4994072081. -/
theorem prefix20_excl_1111114111111211111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4994072081) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4994072081 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4994072081 R n hRn hbound
-- Prefix-20 exclusion, case 1111114111112122113 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5389450769. (D_20-3486784401)*n <= 5389450769 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5389450769. -/
theorem prefix20_excl_1111114111112122113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5389450769) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5389450769 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5389450769 R n hRn hbound
-- Prefix-20 exclusion, case 1111114121212111113 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6892727825. (D_20-3486784401)*n <= 6892727825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6892727825. -/
theorem prefix20_excl_1111114121212111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6892727825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6892727825 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6892727825 R n hRn hbound
-- Prefix-20 exclusion, case 1111114122111112242 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8581770769. (D_20-3486784401)*n <= 8581770769 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8581770769. -/
theorem prefix20_excl_1111114122111112242 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8581770769) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8581770769 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8581770769 R n hRn hbound
-- Prefix-20 exclusion, case 1111114131112111411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8713965073. (D_20-3486784401)*n <= 8713965073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8713965073. -/
theorem prefix20_excl_1111114131112111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8713965073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8713965073 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8713965073 R n hRn hbound
-- Prefix-20 exclusion, case 1111114221131121221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12094170641. (D_20-3486784401)*n <= 12094170641 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12094170641. -/
theorem prefix20_excl_1111114221131121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12094170641) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12094170641 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12094170641 R n hRn hbound
-- Prefix-20 exclusion, case 1111115111112113222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8132676113. (D_20-3486784401)*n <= 8132676113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8132676113. -/
theorem prefix20_excl_1111115111112113222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8132676113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8132676113 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8132676113 R n hRn hbound
-- Prefix-20 exclusion, case 1111115111123121213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=10891414033. (D_20-3486784401)*n <= 10891414033 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10891414033. -/
theorem prefix20_excl_1111115111123121213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10891414033) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10891414033 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10891414033 R n hRn hbound
-- Prefix-20 exclusion, case 1111115112111121323 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9322039825. (D_20-3486784401)*n <= 9322039825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9322039825. -/
theorem prefix20_excl_1111115112111121323 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9322039825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9322039825 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9322039825 R n hRn hbound
-- Prefix-20 exclusion, case 1111115121112211232 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11064846865. (D_20-3486784401)*n <= 11064846865 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11064846865. -/
theorem prefix20_excl_1111115121112211232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11064846865) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11064846865 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11064846865 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111111111124 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=3808098769. (D_20-3486784401)*n <= 3808098769 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3808098769. -/
theorem prefix20_excl_1111121111111111124 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 3808098769) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3808098769 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 3808098769 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111111212111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=3829627345. (D_20-3486784401)*n <= 3829627345 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3829627345. -/
theorem prefix20_excl_1111121111111212111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 3829627345) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3829627345 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 3829627345 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111111441112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4784814545. (D_20-3486784401)*n <= 4784814545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4784814545. -/
theorem prefix20_excl_1111121111111441112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4784814545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4784814545 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4784814545 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111112212114 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=3960912337. (D_20-3486784401)*n <= 3960912337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3960912337. -/
theorem prefix20_excl_1111121111112212114 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 3960912337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3960912337 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 3960912337 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111113131111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4057938385. (D_20-3486784401)*n <= 4057938385 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4057938385. -/
theorem prefix20_excl_1111121111113131111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4057938385) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4057938385 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4057938385 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111114131411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5474499025. (D_20-3486784401)*n <= 5474499025 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5474499025. -/
theorem prefix20_excl_1111121111114131411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5474499025) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5474499025 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5474499025 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111121121116 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4000127441. (D_20-3486784401)*n <= 4000127441 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4000127441. -/
theorem prefix20_excl_1111121111121121116 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4000127441) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4000127441 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4000127441 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111122113141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4305754577. (D_20-3486784401)*n <= 4305754577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4305754577. -/
theorem prefix20_excl_1111121111122113141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4305754577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4305754577 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4305754577 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111131215113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5457926609. (D_20-3486784401)*n <= 5457926609 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5457926609. -/
theorem prefix20_excl_1111121111131215113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5457926609) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5457926609 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5457926609 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111133122312 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6069180881. (D_20-3486784401)*n <= 6069180881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6069180881. -/
theorem prefix20_excl_1111121111133122312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6069180881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6069180881 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6069180881 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111211112231 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=3969198545. (D_20-3486784401)*n <= 3969198545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3969198545. -/
theorem prefix20_excl_1111121111211112231 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 3969198545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3969198545 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 3969198545 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111211221511 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4565903825. (D_20-3486784401)*n <= 4565903825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4565903825. -/
theorem prefix20_excl_1111121111211221511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4565903825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4565903825 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4565903825 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111213311323 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6213708241. (D_20-3486784401)*n <= 6213708241 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6213708241. -/
theorem prefix20_excl_1111121111213311323 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6213708241) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6213708241 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6213708241 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111221111213 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4017711569. (D_20-3486784401)*n <= 4017711569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4017711569. -/
theorem prefix20_excl_1111121111221111213 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4017711569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4017711569 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4017711569 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111223112112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4547307985. (D_20-3486784401)*n <= 4547307985 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4547307985. -/
theorem prefix20_excl_1111121111223112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4547307985) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4547307985 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4547307985 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111231141122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5255588305. (D_20-3486784401)*n <= 5255588305 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5255588305. -/
theorem prefix20_excl_1111121111231141122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5255588305) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5255588305 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5255588305 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111312232111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5544643025. (D_20-3486784401)*n <= 5544643025 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5544643025. -/
theorem prefix20_excl_1111121111312232111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5544643025) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5544643025 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5544643025 R n hRn hbound
-- Prefix-20 exclusion, case 1111121111322141121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6387141073. (D_20-3486784401)*n <= 6387141073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6387141073. -/
theorem prefix20_excl_1111121111322141121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6387141073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6387141073 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6387141073 R n hRn hbound
-- Prefix-20 exclusion, case 1111121112111311321 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4243800529. (D_20-3486784401)*n <= 4243800529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4243800529. -/
theorem prefix20_excl_1111121112111311321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4243800529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4243800529 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4243800529 R n hRn hbound
-- Prefix-20 exclusion, case 1111121112211142121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4894269905. (D_20-3486784401)*n <= 4894269905 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4894269905. -/
theorem prefix20_excl_1111121112211142121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4894269905) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4894269905 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4894269905 R n hRn hbound
-- Prefix-20 exclusion, case 1111121113111212111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4302623185. (D_20-3486784401)*n <= 4302623185 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4302623185. -/
theorem prefix20_excl_1111121113111212111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4302623185) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4302623185 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4302623185 R n hRn hbound
-- Prefix-20 exclusion, case 1111121113113131122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5517857233. (D_20-3486784401)*n <= 5517857233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5517857233. -/
theorem prefix20_excl_1111121113113131122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5517857233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5517857233 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5517857233 R n hRn hbound
-- Prefix-20 exclusion, case 1111121115111212123 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6765031889. (D_20-3486784401)*n <= 6765031889 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6765031889. -/
theorem prefix20_excl_1111121115111212123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6765031889) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6765031889 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6765031889 R n hRn hbound
-- Prefix-20 exclusion, case 1111121121111112111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=3987138001. (D_20-3486784401)*n <= 3987138001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>3987138001. -/
theorem prefix20_excl_1111121121111112111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 3987138001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 3987138001 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 3987138001 R n hRn hbound
-- Prefix-20 exclusion, case 1111121121111223123 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4558677457. (D_20-3486784401)*n <= 4558677457 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4558677457. -/
theorem prefix20_excl_1111121121111223123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4558677457) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4558677457 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4558677457 R n hRn hbound
-- Prefix-20 exclusion, case 1111121121113412111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5938046417. (D_20-3486784401)*n <= 5938046417 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5938046417. -/
theorem prefix20_excl_1111121121113412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5938046417) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5938046417 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5938046417 R n hRn hbound
-- Prefix-20 exclusion, case 1111121121121111112 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4077594065. (D_20-3486784401)*n <= 4077594065 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4077594065. -/
theorem prefix20_excl_1111121121121111112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4077594065) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4077594065 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4077594065 R n hRn hbound
-- Prefix-20 exclusion, case 1111121121212212211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4732110289. (D_20-3486784401)*n <= 4732110289 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4732110289. -/
theorem prefix20_excl_1111121121212212211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4732110289) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4732110289 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4732110289 R n hRn hbound
-- Prefix-20 exclusion, case 1111121121222115111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6648350161. (D_20-3486784401)*n <= 6648350161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6648350161. -/
theorem prefix20_excl_1111121121222115111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6648350161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6648350161 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6648350161 R n hRn hbound
-- Prefix-20 exclusion, case 1111121121321111311 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5093524945. (D_20-3486784401)*n <= 5093524945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5093524945. -/
theorem prefix20_excl_1111121121321111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5093524945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5093524945 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5093524945 R n hRn hbound
-- Prefix-20 exclusion, case 1111121122112112211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4490556881. (D_20-3486784401)*n <= 4490556881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4490556881. -/
theorem prefix20_excl_1111121122112112211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4490556881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4490556881 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4490556881 R n hRn hbound
-- Prefix-20 exclusion, case 1111121122212221111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5582894545. (D_20-3486784401)*n <= 5582894545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5582894545. -/
theorem prefix20_excl_1111121122212221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5582894545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5582894545 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5582894545 R n hRn hbound
-- Prefix-20 exclusion, case 1111121131111412221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5865782737. (D_20-3486784401)*n <= 5865782737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5865782737. -/
theorem prefix20_excl_1111121131111412221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5865782737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5865782737 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5865782737 R n hRn hbound
-- Prefix-20 exclusion, case 1111121131112211211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4717657553. (D_20-3486784401)*n <= 4717657553 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4717657553. -/
theorem prefix20_excl_1111121131112211211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4717657553) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4717657553 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4717657553 R n hRn hbound
-- Prefix-20 exclusion, case 1111121131122111112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4821958097. (D_20-3486784401)*n <= 4821958097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4821958097. -/
theorem prefix20_excl_1111121131122111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4821958097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4821958097 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4821958097 R n hRn hbound
-- Prefix-20 exclusion, case 1111121131311311113 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6518275537. (D_20-3486784401)*n <= 6518275537 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6518275537. -/
theorem prefix20_excl_1111121131311311113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6518275537) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6518275537 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6518275537 R n hRn hbound
-- Prefix-20 exclusion, case 1111121132111331111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6654516689. (D_20-3486784401)*n <= 6654516689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6654516689. -/
theorem prefix20_excl_1111121132111331111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6654516689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6654516689 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6654516689 R n hRn hbound
-- Prefix-20 exclusion, case 1111121132132112114 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8607948241. (D_20-3486784401)*n <= 8607948241 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8607948241. -/
theorem prefix20_excl_1111121132132112114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8607948241) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8607948241 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8607948241 R n hRn hbound
-- Prefix-20 exclusion, case 1111121141113211121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6720613841. (D_20-3486784401)*n <= 6720613841 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6720613841. -/
theorem prefix20_excl_1111121141113211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6720613841) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6720613841 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6720613841 R n hRn hbound
-- Prefix-20 exclusion, case 1111121141121112231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6258126289. (D_20-3486784401)*n <= 6258126289 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6258126289. -/
theorem prefix20_excl_1111121141121112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6258126289) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6258126289 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6258126289 R n hRn hbound
-- Prefix-20 exclusion, case 1111121211112322221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5537946577. (D_20-3486784401)*n <= 5537946577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5537946577. -/
theorem prefix20_excl_1111121211112322221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5537946577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5537946577 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5537946577 R n hRn hbound
-- Prefix-20 exclusion, case 1111121211211121211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4313005009. (D_20-3486784401)*n <= 4313005009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4313005009. -/
theorem prefix20_excl_1111121211211121211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4313005009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4313005009 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4313005009 R n hRn hbound
-- Prefix-20 exclusion, case 1111121211221211212 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4712020945. (D_20-3486784401)*n <= 4712020945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4712020945. -/
theorem prefix20_excl_1111121211221211212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4712020945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4712020945 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4712020945 R n hRn hbound
-- Prefix-20 exclusion, case 1111121212113231121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6714977233. (D_20-3486784401)*n <= 6714977233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6714977233. -/
theorem prefix20_excl_1111121212113231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6714977233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6714977233 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6714977233 R n hRn hbound
-- Prefix-20 exclusion, case 1111121212131114111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5872479185. (D_20-3486784401)*n <= 5872479185 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5872479185. -/
theorem prefix20_excl_1111121212131114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5872479185) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5872479185 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5872479185 R n hRn hbound
-- Prefix-20 exclusion, case 1111121221114212131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7613166545. (D_20-3486784401)*n <= 7613166545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7613166545. -/
theorem prefix20_excl_1111121221114212131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7613166545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7613166545 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7613166545 R n hRn hbound
-- Prefix-20 exclusion, case 1111121221121215111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6845051857. (D_20-3486784401)*n <= 6845051857 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6845051857. -/
theorem prefix20_excl_1111121221121215111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6845051857) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6845051857 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6845051857 R n hRn hbound
-- Prefix-20 exclusion, case 1111121221211111144 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5350061009. (D_20-3486784401)*n <= 5350061009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5350061009. -/
theorem prefix20_excl_1111121221211111144 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5350061009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5350061009 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5350061009 R n hRn hbound
-- Prefix-20 exclusion, case 1111121221331122121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10487526353. (D_20-3486784401)*n <= 10487526353 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10487526353. -/
theorem prefix20_excl_1111121221331122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10487526353) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10487526353 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10487526353 R n hRn hbound
-- Prefix-20 exclusion, case 1111121222121211311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6134748113. (D_20-3486784401)*n <= 6134748113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6134748113. -/
theorem prefix20_excl_1111121222121211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6134748113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6134748113 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6134748113 R n hRn hbound
-- Prefix-20 exclusion, case 1111121222211111312 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5829120977. (D_20-3486784401)*n <= 5829120977 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5829120977. -/
theorem prefix20_excl_1111121222211111312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5829120977) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5829120977 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5829120977 R n hRn hbound
-- Prefix-20 exclusion, case 1111121231111111111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5136606161. (D_20-3486784401)*n <= 5136606161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5136606161. -/
theorem prefix20_excl_1111121231111111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5136606161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5136606161 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5136606161 R n hRn hbound
-- Prefix-20 exclusion, case 1111121231231111112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8311137233. (D_20-3486784401)*n <= 8311137233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8311137233. -/
theorem prefix20_excl_1111121231231111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8311137233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8311137233 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8311137233 R n hRn hbound
-- Prefix-20 exclusion, case 1111121241131112111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9595503569. (D_20-3486784401)*n <= 9595503569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9595503569. -/
theorem prefix20_excl_1111121241131112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9595503569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9595503569 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9595503569 R n hRn hbound
-- Prefix-20 exclusion, case 1111121311111221122 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4874084305. (D_20-3486784401)*n <= 4874084305 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4874084305. -/
theorem prefix20_excl_1111121311111221122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4874084305) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4874084305 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4874084305 R n hRn hbound
-- Prefix-20 exclusion, case 1111121311131131133 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7192977361. (D_20-3486784401)*n <= 7192977361 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7192977361. -/
theorem prefix20_excl_1111121311131131133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7192977361) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7192977361 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7192977361 R n hRn hbound
-- Prefix-20 exclusion, case 1111121311313112212 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8613584849. (D_20-3486784401)*n <= 8613584849 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8613584849. -/
theorem prefix20_excl_1111121311313112212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8613584849) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8613584849 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8613584849 R n hRn hbound
-- Prefix-20 exclusion, case 1111121311411211221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8151097297. (D_20-3486784401)*n <= 8151097297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8151097297. -/
theorem prefix20_excl_1111121311411211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8151097297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8151097297 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8151097297 R n hRn hbound
-- Prefix-20 exclusion, case 1111121312112111231 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5677367249. (D_20-3486784401)*n <= 5677367249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5677367249. -/
theorem prefix20_excl_1111121312112111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5677367249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5677367249 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5677367249 R n hRn hbound
-- Prefix-20 exclusion, case 1111121312141111211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8287338449. (D_20-3486784401)*n <= 8287338449 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8287338449. -/
theorem prefix20_excl_1111121312141111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8287338449) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8287338449 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8287338449 R n hRn hbound
-- Prefix-20 exclusion, case 1111121321213121112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8584679377. (D_20-3486784401)*n <= 8584679377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8584679377. -/
theorem prefix20_excl_1111121321213121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8584679377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8584679377 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8584679377 R n hRn hbound
-- Prefix-20 exclusion, case 1111121322221122111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=11153412049. (D_20-3486784401)*n <= 11153412049 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11153412049. -/
theorem prefix20_excl_1111121322221122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 11153412049) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11153412049 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 11153412049 R n hRn hbound
-- Prefix-20 exclusion, case 1111121411112112121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6170879953. (D_20-3486784401)*n <= 6170879953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6170879953. -/
theorem prefix20_excl_1111121411112112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6170879953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6170879953 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6170879953 R n hRn hbound
-- Prefix-20 exclusion, case 1111121412111122131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7628679121. (D_20-3486784401)*n <= 7628679121 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7628679121. -/
theorem prefix20_excl_1111121412111122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7628679121) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7628679121 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7628679121 R n hRn hbound
-- Prefix-20 exclusion, case 1111122111111111321 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4247702737. (D_20-3486784401)*n <= 4247702737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4247702737. -/
theorem prefix20_excl_1111122111111111321 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4247702737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4247702737 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4247702737 R n hRn hbound
-- Prefix-20 exclusion, case 1111122111111211111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=4240428241. (D_20-3486784401)*n <= 4240428241 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4240428241. -/
theorem prefix20_excl_1111122111111211111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 4240428241) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4240428241 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 4240428241 R n hRn hbound
-- Prefix-20 exclusion, case 1111122111112122113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4438117585. (D_20-3486784401)*n <= 4438117585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4438117585. -/
theorem prefix20_excl_1111122111112122113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4438117585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4438117585 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4438117585 R n hRn hbound
-- Prefix-20 exclusion, case 1111122111113111161 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5049371857. (D_20-3486784401)*n <= 5049371857 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5049371857. -/
theorem prefix20_excl_1111122111113111161 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5049371857) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5049371857 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5049371857 R n hRn hbound
-- Prefix-20 exclusion, case 1111122111211212211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4588907729. (D_20-3486784401)*n <= 4588907729 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4588907729. -/
theorem prefix20_excl_1111122111211212211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4588907729) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4588907729 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4588907729 R n hRn hbound
-- Prefix-20 exclusion, case 1111122111412211213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7254666449. (D_20-3486784401)*n <= 7254666449 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7254666449. -/
theorem prefix20_excl_1111122111412211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7254666449) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7254666449 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7254666449 R n hRn hbound
-- Prefix-20 exclusion, case 1111122112122121131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5383904465. (D_20-3486784401)*n <= 5383904465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5383904465. -/
theorem prefix20_excl_1111122112122121131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5383904465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5383904465 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5383904465 R n hRn hbound
-- Prefix-20 exclusion, case 1111122112213111311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6036397265. (D_20-3486784401)*n <= 6036397265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6036397265. -/
theorem prefix20_excl_1111122112213111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6036397265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6036397265 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6036397265 R n hRn hbound
-- Prefix-20 exclusion, case 1111122113111421111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7015136465. (D_20-3486784401)*n <= 7015136465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7015136465. -/
theorem prefix20_excl_1111122113111421111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7015136465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7015136465 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7015136465 R n hRn hbound
-- Prefix-20 exclusion, case 1111122113221111122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6515457233. (D_20-3486784401)*n <= 6515457233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6515457233. -/
theorem prefix20_excl_1111122113221111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6515457233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6515457233 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6515457233 R n hRn hbound
-- Prefix-20 exclusion, case 1111122121124111121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6818964689. (D_20-3486784401)*n <= 6818964689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6818964689. -/
theorem prefix20_excl_1111122121124111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6818964689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6818964689 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6818964689 R n hRn hbound
-- Prefix-20 exclusion, case 1111122121212111113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5189756113. (D_20-3486784401)*n <= 5189756113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5189756113. -/
theorem prefix20_excl_1111122121212111113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5189756113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5189756113 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5189756113 R n hRn hbound
-- Prefix-20 exclusion, case 1111122122111112242 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6034277585. (D_20-3486784401)*n <= 6034277585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6034277585. -/
theorem prefix20_excl_1111122122111112242 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6034277585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6034277585 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6034277585 R n hRn hbound
-- Prefix-20 exclusion, case 1111122131112111411 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6100374737. (D_20-3486784401)*n <= 6100374737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6100374737. -/
theorem prefix20_excl_1111122131112111411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6100374737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6100374737 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6100374737 R n hRn hbound
-- Prefix-20 exclusion, case 1111122132111131111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6887085265. (D_20-3486784401)*n <= 6887085265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6887085265. -/
theorem prefix20_excl_1111122132111131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6887085265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6887085265 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6887085265 R n hRn hbound
-- Prefix-20 exclusion, case 1111122211122114111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6167531729. (D_20-3486784401)*n <= 6167531729 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6167531729. -/
theorem prefix20_excl_1111122211122114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6167531729) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6167531729 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6167531729 R n hRn hbound
-- Prefix-20 exclusion, case 1111122212221312121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10520309969. (D_20-3486784401)*n <= 10520309969 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10520309969. -/
theorem prefix20_excl_1111122212221312121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10520309969) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10520309969 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10520309969 R n hRn hbound
-- Prefix-20 exclusion, case 1111122221131121221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7790477521. (D_20-3486784401)*n <= 7790477521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7790477521. -/
theorem prefix20_excl_1111122221131121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7790477521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7790477521 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7790477521 R n hRn hbound
-- Prefix-20 exclusion, case 1111122311111321121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6950099153. (D_20-3486784401)*n <= 6950099153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6950099153. -/
theorem prefix20_excl_1111122311111321121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6950099153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6950099153 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6950099153 R n hRn hbound
-- Prefix-20 exclusion, case 1111122311311111124 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8255084753. (D_20-3486784401)*n <= 8255084753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8255084753. -/
theorem prefix20_excl_1111122311311111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8255084753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8255084753 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8255084753 R n hRn hbound
-- Prefix-20 exclusion, case 1111122312131111131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9750075601. (D_20-3486784401)*n <= 9750075601 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9750075601. -/
theorem prefix20_excl_1111122312131111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9750075601) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9750075601 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9750075601 R n hRn hbound
-- Prefix-20 exclusion, case 1111122321211111212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8734144721. (D_20-3486784401)*n <= 8734144721 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8734144721. -/
theorem prefix20_excl_1111122321211111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8734144721) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8734144721 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8734144721 R n hRn hbound
-- Prefix-20 exclusion, case 1111123111111223111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5615678161. (D_20-3486784401)*n <= 5615678161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5615678161. -/
theorem prefix20_excl_1111123111111223111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5615678161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5615678161 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5615678161 R n hRn hbound
-- Prefix-20 exclusion, case 1111123111112113222 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5809730257. (D_20-3486784401)*n <= 5809730257 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5809730257. -/
theorem prefix20_excl_1111123111112113222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5809730257) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5809730257 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5809730257 R n hRn hbound
-- Prefix-20 exclusion, case 1111123111123121213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7189099217. (D_20-3486784401)*n <= 7189099217 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7189099217. -/
theorem prefix20_excl_1111123111123121213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7189099217) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7189099217 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7189099217 R n hRn hbound
-- Prefix-20 exclusion, case 1111123111222114113 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8989717201. (D_20-3486784401)*n <= 8989717201 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8989717201. -/
theorem prefix20_excl_1111123111222114113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8989717201) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8989717201 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8989717201 R n hRn hbound
-- Prefix-20 exclusion, case 1111123112111121323 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6404412113. (D_20-3486784401)*n <= 6404412113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6404412113. -/
theorem prefix20_excl_1111123112111121323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6404412113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6404412113 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6404412113 R n hRn hbound
-- Prefix-20 exclusion, case 1111123121112211232 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7275815633. (D_20-3486784401)*n <= 7275815633 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7275815633. -/
theorem prefix20_excl_1111123121112211232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7275815633) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7275815633 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7275815633 R n hRn hbound
-- Prefix-20 exclusion, case 1111123211111122211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6495271633. (D_20-3486784401)*n <= 6495271633 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6495271633. -/
theorem prefix20_excl_1111123211111122211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6495271633) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6495271633 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6495271633 R n hRn hbound
-- Prefix-20 exclusion, case 1111124111112311112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8016084689. (D_20-3486784401)*n <= 8016084689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8016084689. -/
theorem prefix20_excl_1111124111112311112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8016084689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8016084689 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8016084689 R n hRn hbound
-- Prefix-20 exclusion, case 1111124112111223112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10279190225. (D_20-3486784401)*n <= 10279190225 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10279190225. -/
theorem prefix20_excl_1111124112111223112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10279190225) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10279190225 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10279190225 R n hRn hbound
-- Prefix-20 exclusion, case 1111131111111211251 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4778997329. (D_20-3486784401)*n <= 4778997329 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4778997329. -/
theorem prefix20_excl_1111131111111211251 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4778997329) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4778997329 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4778997329 R n hRn hbound
-- Prefix-20 exclusion, case 1111131111112121111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4523701841. (D_20-3486784401)*n <= 4523701841 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4523701841. -/
theorem prefix20_excl_1111131111112121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4523701841) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4523701841 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4523701841 R n hRn hbound
-- Prefix-20 exclusion, case 1111131111113113322 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5889930833. (D_20-3486784401)*n <= 5889930833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5889930833. -/
theorem prefix20_excl_1111131111113113322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5889930833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5889930833 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5889930833 R n hRn hbound
-- Prefix-20 exclusion, case 1111131111131311114 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5468681809. (D_20-3486784401)*n <= 5468681809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5468681809. -/
theorem prefix20_excl_1111131111131311114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5468681809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5468681809 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5468681809 R n hRn hbound
-- Prefix-20 exclusion, case 1111131111212124111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5757736529. (D_20-3486784401)*n <= 5757736529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5757736529. -/
theorem prefix20_excl_1111131111212124111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5757736529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5757736529 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5757736529 R n hRn hbound
-- Prefix-20 exclusion, case 1111131112111111131 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4670047825. (D_20-3486784401)*n <= 4670047825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4670047825. -/
theorem prefix20_excl_1111131112111111131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4670047825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4670047825 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4670047825 R n hRn hbound
-- Prefix-20 exclusion, case 1111131112112215111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6992578129. (D_20-3486784401)*n <= 6992578129 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6992578129. -/
theorem prefix20_excl_1111131112112215111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6992578129) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6992578129 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6992578129 R n hRn hbound
-- Prefix-20 exclusion, case 1111131112231121121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6802572881. (D_20-3486784401)*n <= 6802572881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6802572881. -/
theorem prefix20_excl_1111131112231121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6802572881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6802572881 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6802572881 R n hRn hbound
-- Prefix-20 exclusion, case 1111131113111312112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5976647249. (D_20-3486784401)*n <= 5976647249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5976647249. -/
theorem prefix20_excl_1111131113111312112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5976647249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5976647249 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5976647249 R n hRn hbound
-- Prefix-20 exclusion, case 1111131121112121111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5005086289. (D_20-3486784401)*n <= 5005086289 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5005086289. -/
theorem prefix20_excl_1111131121112121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5005086289) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5005086289 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5005086289 R n hRn hbound
-- Prefix-20 exclusion, case 1111131122111111135 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5801094737. (D_20-3486784401)*n <= 5801094737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5801094737. -/
theorem prefix20_excl_1111131122111111135 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5801094737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5801094737 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5801094737 R n hRn hbound
-- Prefix-20 exclusion, case 1111131122231121211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9864818257. (D_20-3486784401)*n <= 9864818257 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9864818257. -/
theorem prefix20_excl_1111131122231121211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9864818257) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9864818257 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9864818257 R n hRn hbound
-- Prefix-20 exclusion, case 1111131131112121112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6001409617. (D_20-3486784401)*n <= 6001409617 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6001409617. -/
theorem prefix20_excl_1111131131112121112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6001409617) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6001409617 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6001409617 R n hRn hbound
-- Prefix-20 exclusion, case 1111131132111111153 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7861861969. (D_20-3486784401)*n <= 7861861969 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7861861969. -/
theorem prefix20_excl_1111131132111111153 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7861861969) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7861861969 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7861861969 R n hRn hbound
-- Prefix-20 exclusion, case 1111131211111111312 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5017467473. (D_20-3486784401)*n <= 5017467473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5017467473. -/
theorem prefix20_excl_1111131211111111312 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5017467473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5017467473 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5017467473 R n hRn hbound
-- Prefix-20 exclusion, case 1111131211112231231 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7239334481. (D_20-3486784401)*n <= 7239334481 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7239334481. -/
theorem prefix20_excl_1111131211112231231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7239334481) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7239334481 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7239334481 R n hRn hbound
-- Prefix-20 exclusion, case 1111131212122122113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7759632977. (D_20-3486784401)*n <= 7759632977 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7759632977. -/
theorem prefix20_excl_1111131212122122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7759632977) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7759632977 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7759632977 R n hRn hbound
-- Prefix-20 exclusion, case 1111131212311211112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8065260113. (D_20-3486784401)*n <= 8065260113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8065260113. -/
theorem prefix20_excl_1111131212311211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8065260113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8065260113 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8065260113 R n hRn hbound
-- Prefix-20 exclusion, case 1111132112111131122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6171229265. (D_20-3486784401)*n <= 6171229265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6171229265. -/
theorem prefix20_excl_1111132112111131122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6171229265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6171229265 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6171229265 R n hRn hbound
-- Prefix-20 exclusion, case 1111132211111141111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7067395153. (D_20-3486784401)*n <= 7067395153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7067395153. -/
theorem prefix20_excl_1111132211111141111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7067395153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7067395153 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7067395153 R n hRn hbound
-- Prefix-20 exclusion, case 1111132212121131122 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10001589329. (D_20-3486784401)*n <= 10001589329 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10001589329. -/
theorem prefix20_excl_1111132212121131122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10001589329) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10001589329 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10001589329 R n hRn hbound
-- Prefix-20 exclusion, case 1111133111112211221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7782901841. (D_20-3486784401)*n <= 7782901841 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7782901841. -/
theorem prefix20_excl_1111133111112211221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7782901841) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7782901841 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7782901841 R n hRn hbound
-- Prefix-20 exclusion, case 1111141111111122223 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6109540177. (D_20-3486784401)*n <= 6109540177 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6109540177. -/
theorem prefix20_excl_1111141111111122223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6109540177) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6109540177 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6109540177 R n hRn hbound
-- Prefix-20 exclusion, case 1111141111121221134 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7414525777. (D_20-3486784401)*n <= 7414525777 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7414525777. -/
theorem prefix20_excl_1111141111121221134 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7414525777) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7414525777 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7414525777 R n hRn hbound
-- Prefix-20 exclusion, case 1111141113211211131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9504198481. (D_20-3486784401)*n <= 9504198481 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9504198481. -/
theorem prefix20_excl_1111141113211211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9504198481) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9504198481 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9504198481 R n hRn hbound
-- Prefix-20 exclusion, case 1111141211111132131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7808989009. (D_20-3486784401)*n <= 7808989009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7808989009. -/
theorem prefix20_excl_1111141211111132131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7808989009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7808989009 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7808989009 R n hRn hbound
-- Prefix-20 exclusion, case 1111141211211123112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8502720337. (D_20-3486784401)*n <= 8502720337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8502720337. -/
theorem prefix20_excl_1111141211211123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8502720337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8502720337 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8502720337 R n hRn hbound
-- Prefix-20 exclusion, case 1111141212121111131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8729917265. (D_20-3486784401)*n <= 8729917265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8729917265. -/
theorem prefix20_excl_1111141212121111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8729917265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8729917265 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8729917265 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111111111243 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4035864817. (D_20-3486784401)*n <= 4035864817 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4035864817. -/
theorem prefix20_excl_1111211111111111243 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4035864817) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4035864817 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4035864817 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111111211251 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4132890865. (D_20-3486784401)*n <= 4132890865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4132890865. -/
theorem prefix20_excl_1111211111111211251 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4132890865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4132890865 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4132890865 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111112121111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=4005243121. (D_20-3486784401)*n <= 4005243121 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4005243121. -/
theorem prefix20_excl_1111211111112121111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 4005243121) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4005243121 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 4005243121 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111112223421 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6067726577. (D_20-3486784401)*n <= 6067726577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6067726577. -/
theorem prefix20_excl_1111211111112223421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6067726577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6067726577 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6067726577 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111113113322 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4688357617. (D_20-3486784401)*n <= 4688357617 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4688357617. -/
theorem prefix20_excl_1111211111113113322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4688357617) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4688357617 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4688357617 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111122121141 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4265085169. (D_20-3486784401)*n <= 4265085169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4265085169. -/
theorem prefix20_excl_1111211111122121141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4265085169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4265085169 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4265085169 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111131311114 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4477733105. (D_20-3486784401)*n <= 4477733105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4477733105. -/
theorem prefix20_excl_1111211111131311114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4477733105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4477733105 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4477733105 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111211211161 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4391016689. (D_20-3486784401)*n <= 4391016689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4391016689. -/
theorem prefix20_excl_1111211111211211161 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4391016689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4391016689 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4391016689 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111212124111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4622260465. (D_20-3486784401)*n <= 4622260465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4622260465. -/
theorem prefix20_excl_1111211111212124111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4622260465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4622260465 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4622260465 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111213111321 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4428208369. (D_20-3486784401)*n <= 4428208369 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4428208369. -/
theorem prefix20_excl_1111211111213111321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4428208369) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4428208369 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4428208369 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111311213112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4504615153. (D_20-3486784401)*n <= 4504615153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4504615153. -/
theorem prefix20_excl_1111211111311213112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4504615153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4504615153 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4504615153 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111312151132 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7517239537. (D_20-3486784401)*n <= 7517239537 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7517239537. -/
theorem prefix20_excl_1111211111312151132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7517239537) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7517239537 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7517239537 R n hRn hbound
-- Prefix-20 exclusion, case 1111211111412111431 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6327875825. (D_20-3486784401)*n <= 6327875825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6327875825. -/
theorem prefix20_excl_1111211111412111431 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6327875825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6327875825 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6327875825 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112111111131 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4078416113. (D_20-3486784401)*n <= 4078416113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4078416113. -/
theorem prefix20_excl_1111211112111111131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4078416113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4078416113 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4078416113 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112111421122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4740002033. (D_20-3486784401)*n <= 4740002033 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4740002033. -/
theorem prefix20_excl_1111211112111421122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4740002033) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4740002033 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4740002033 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112112215111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5239681265. (D_20-3486784401)*n <= 5239681265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5239681265. -/
theorem prefix20_excl_1111211112112215111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5239681265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5239681265 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5239681265 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112122112112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4385861873. (D_20-3486784401)*n <= 4385861873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4385861873. -/
theorem prefix20_excl_1111211112122112112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4385861873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4385861873 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4385861873 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112151311121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8039657713. (D_20-3486784401)*n <= 8039657713 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8039657713. -/
theorem prefix20_excl_1111211112151311121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8039657713) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8039657713 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8039657713 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112221111121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4447310065. (D_20-3486784401)*n <= 4447310065 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4447310065. -/
theorem prefix20_excl_1111211112221111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4447310065) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4447310065 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4447310065 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112231121121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5144678641. (D_20-3486784401)*n <= 5144678641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5144678641. -/
theorem prefix20_excl_1111211112231121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5144678641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5144678641 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5144678641 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112311411222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6676861169. (D_20-3486784401)*n <= 6676861169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6676861169. -/
theorem prefix20_excl_1111211112311411222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6676861169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6676861169 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6676861169 R n hRn hbound
-- Prefix-20 exclusion, case 1111211112322111411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6602477809. (D_20-3486784401)*n <= 6602477809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6602477809. -/
theorem prefix20_excl_1111211112322111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6602477809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6602477809 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6602477809 R n hRn hbound
-- Prefix-20 exclusion, case 1111211113111312112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4731715825. (D_20-3486784401)*n <= 4731715825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4731715825. -/
theorem prefix20_excl_1111211113111312112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4731715825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4731715825 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4731715825 R n hRn hbound
-- Prefix-20 exclusion, case 1111211113122321113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7110443249. (D_20-3486784401)*n <= 7110443249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7110443249. -/
theorem prefix20_excl_1111211113122321113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7110443249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7110443249 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7110443249 R n hRn hbound
-- Prefix-20 exclusion, case 1111211114113111121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5669216497. (D_20-3486784401)*n <= 5669216497 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5669216497. -/
theorem prefix20_excl_1111211114113111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5669216497) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5669216497 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5669216497 R n hRn hbound
-- Prefix-20 exclusion, case 1111211121111211231 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4249572593. (D_20-3486784401)*n <= 4249572593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4249572593. -/
theorem prefix20_excl_1111211121111211231 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4249572593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4249572593 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4249572593 R n hRn hbound
-- Prefix-20 exclusion, case 1111211121112121111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4245935345. (D_20-3486784401)*n <= 4245935345 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4245935345. -/
theorem prefix20_excl_1111211121112121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4245935345) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4245935345 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4245935345 R n hRn hbound
-- Prefix-20 exclusion, case 1111211121113113211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4689417457. (D_20-3486784401)*n <= 4689417457 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4689417457. -/
theorem prefix20_excl_1111211121113113211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4689417457) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4689417457 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4689417457 R n hRn hbound
-- Prefix-20 exclusion, case 1111211121131311132 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5341910257. (D_20-3486784401)*n <= 5341910257 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5341910257. -/
theorem prefix20_excl_1111211121131311132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5341910257) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5341910257 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5341910257 R n hRn hbound
-- Prefix-20 exclusion, case 1111211121211211131 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4430279921. (D_20-3486784401)*n <= 4430279921 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4430279921. -/
theorem prefix20_excl_1111211121211211131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4430279921) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4430279921 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4430279921 R n hRn hbound
-- Prefix-20 exclusion, case 1111211121212125121 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7241577713. (D_20-3486784401)*n <= 7241577713 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7241577713. -/
theorem prefix20_excl_1111211121212125121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7241577713) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7241577713 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7241577713 R n hRn hbound
-- Prefix-20 exclusion, case 1111211121412111221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6089405681. (D_20-3486784401)*n <= 6089405681 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6089405681. -/
theorem prefix20_excl_1111211121412111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6089405681) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6089405681 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6089405681 R n hRn hbound
-- Prefix-20 exclusion, case 1111211122111111135 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4643939569. (D_20-3486784401)*n <= 4643939569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4643939569. -/
theorem prefix20_excl_1111211122111111135 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4643939569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4643939569 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4643939569 R n hRn hbound
-- Prefix-20 exclusion, case 1111211122231121211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6675801329. (D_20-3486784401)*n <= 6675801329 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6675801329. -/
theorem prefix20_excl_1111211122231121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6675801329) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6675801329 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6675801329 R n hRn hbound
-- Prefix-20 exclusion, case 1111211131111211225 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5154024689. (D_20-3486784401)*n <= 5154024689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5154024689. -/
theorem prefix20_excl_1111211131111211225 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5154024689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5154024689 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5154024689 R n hRn hbound
-- Prefix-20 exclusion, case 1111211131112121112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4744097009. (D_20-3486784401)*n <= 4744097009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4744097009. -/
theorem prefix20_excl_1111211131112121112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4744097009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4744097009 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4744097009 R n hRn hbound
-- Prefix-20 exclusion, case 1111211131212123132 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7648374001. (D_20-3486784401)*n <= 7648374001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7648374001. -/
theorem prefix20_excl_1111211131212123132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7648374001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7648374001 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7648374001 R n hRn hbound
-- Prefix-20 exclusion, case 1111211132111111153 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5674323185. (D_20-3486784401)*n <= 5674323185 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5674323185. -/
theorem prefix20_excl_1111211132111111153 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5674323185) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5674323185 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5674323185 R n hRn hbound
-- Prefix-20 exclusion, case 1111211141112121142 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6545726705. (D_20-3486784401)*n <= 6545726705 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6545726705. -/
theorem prefix20_excl_1111211141112121142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6545726705) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6545726705 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6545726705 R n hRn hbound
-- Prefix-20 exclusion, case 1111211142111111121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6191586545. (D_20-3486784401)*n <= 6191586545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6191586545. -/
theorem prefix20_excl_1111211142111111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6191586545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6191586545 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6191586545 R n hRn hbound
-- Prefix-20 exclusion, case 1111211211111111312 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4252125937. (D_20-3486784401)*n <= 4252125937 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4252125937. -/
theorem prefix20_excl_1111211211111111312 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4252125937) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4252125937 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4252125937 R n hRn hbound
-- Prefix-20 exclusion, case 1111211211112231231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5363059441. (D_20-3486784401)*n <= 5363059441 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5363059441. -/
theorem prefix20_excl_1111211211112231231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5363059441) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5363059441 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5363059441 R n hRn hbound
-- Prefix-20 exclusion, case 1111211211134121113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7700548337. (D_20-3486784401)*n <= 7700548337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7700548337. -/
theorem prefix20_excl_1111211211134121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7700548337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7700548337 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7700548337 R n hRn hbound
-- Prefix-20 exclusion, case 1111211211213131111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5439466225. (D_20-3486784401)*n <= 5439466225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5439466225. -/
theorem prefix20_excl_1111211211213131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5439466225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5439466225 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5439466225 R n hRn hbound
-- Prefix-20 exclusion, case 1111211211221121114 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4805569265. (D_20-3486784401)*n <= 4805569265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4805569265. -/
theorem prefix20_excl_1111211211221121114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4805569265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4805569265 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4805569265 R n hRn hbound
-- Prefix-20 exclusion, case 1111211211323112111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7262726897. (D_20-3486784401)*n <= 7262726897 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7262726897. -/
theorem prefix20_excl_1111211211323112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7262726897) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7262726897 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7262726897 R n hRn hbound
-- Prefix-20 exclusion, case 1111211212122122113 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5623208689. (D_20-3486784401)*n <= 5623208689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5623208689. -/
theorem prefix20_excl_1111211212122122113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5623208689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5623208689 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5623208689 R n hRn hbound
-- Prefix-20 exclusion, case 1111211212311211112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5776022257. (D_20-3486784401)*n <= 5776022257 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5776022257. -/
theorem prefix20_excl_1111211212311211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5776022257) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5776022257 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5776022257 R n hRn hbound
-- Prefix-20 exclusion, case 1111211213114111211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7134771953. (D_20-3486784401)*n <= 7134771953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7134771953. -/
theorem prefix20_excl_1111211213114111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7134771953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7134771953 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7134771953 R n hRn hbound
-- Prefix-20 exclusion, case 1111211213221112142 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8365374193. (D_20-3486784401)*n <= 8365374193 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8365374193. -/
theorem prefix20_excl_1111211213221112142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8365374193) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8365374193 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8365374193 R n hRn hbound
-- Prefix-20 exclusion, case 1111211221113121215 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6364537585. (D_20-3486784401)*n <= 6364537585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6364537585. -/
theorem prefix20_excl_1111211221113121215 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6364537585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6364537585 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6364537585 R n hRn hbound
-- Prefix-20 exclusion, case 1111211221121122112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5059551985. (D_20-3486784401)*n <= 5059551985 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5059551985. -/
theorem prefix20_excl_1111211221121122112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5059551985) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5059551985 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5059551985 R n hRn hbound
-- Prefix-20 exclusion, case 1111211311122112116 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6406835953. (D_20-3486784401)*n <= 6406835953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6406835953. -/
theorem prefix20_excl_1111211311122112116 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6406835953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6406835953 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6406835953 R n hRn hbound
-- Prefix-20 exclusion, case 1111211311133113111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8628702961. (D_20-3486784401)*n <= 8628702961 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8628702961. -/
theorem prefix20_excl_1111211311133113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8628702961) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8628702961 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8628702961 R n hRn hbound
-- Prefix-20 exclusion, case 1111211311221111121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5523099377. (D_20-3486784401)*n <= 5523099377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5523099377. -/
theorem prefix20_excl_1111211311221111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5523099377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5523099377 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5523099377 R n hRn hbound
-- Prefix-20 exclusion, case 1111211321113311111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8372600561. (D_20-3486784401)*n <= 8372600561 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8372600561. -/
theorem prefix20_excl_1111211321113311111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8372600561) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8372600561 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8372600561 R n hRn hbound
-- Prefix-20 exclusion, case 1111211321121111211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5963955953. (D_20-3486784401)*n <= 5963955953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5963955953. -/
theorem prefix20_excl_1111211321121111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5963955953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5963955953 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5963955953 R n hRn hbound
-- Prefix-20 exclusion, case 1111211411132111213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8874399473. (D_20-3486784401)*n <= 8874399473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8874399473. -/
theorem prefix20_excl_1111211411132111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8874399473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8874399473 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8874399473 R n hRn hbound
-- Prefix-20 exclusion, case 1111211411221221221 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10179385073. (D_20-3486784401)*n <= 10179385073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10179385073. -/
theorem prefix20_excl_1111211411221221221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10179385073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10179385073 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10179385073 R n hRn hbound
-- Prefix-20 exclusion, case 1111212111111251311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6179470321. (D_20-3486784401)*n <= 6179470321 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6179470321. -/
theorem prefix20_excl_1111212111111251311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6179470321) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6179470321 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6179470321 R n hRn hbound
-- Prefix-20 exclusion, case 1111212111123222211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6831963121. (D_20-3486784401)*n <= 6831963121 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6831963121. -/
theorem prefix20_excl_1111212111123222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6831963121) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6831963121 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6831963121 R n hRn hbound
-- Prefix-20 exclusion, case 1111212111131113231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5526977521. (D_20-3486784401)*n <= 5526977521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5526977521. -/
theorem prefix20_excl_1111212111131113231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5526977521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5526977521 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5526977521 R n hRn hbound
-- Prefix-20 exclusion, case 1111212111411121111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5670493169. (D_20-3486784401)*n <= 5670493169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5670493169. -/
theorem prefix20_excl_1111212111411121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5670493169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5670493169 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5670493169 R n hRn hbound
-- Prefix-20 exclusion, case 1111212112111131122 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4829006833. (D_20-3486784401)*n <= 4829006833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4829006833. -/
theorem prefix20_excl_1111212112111131122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4829006833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4829006833 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4829006833 R n hRn hbound
-- Prefix-20 exclusion, case 1111212112112131132 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5440261105. (D_20-3486784401)*n <= 5440261105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5440261105. -/
theorem prefix20_excl_1111212112112131132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5440261105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5440261105 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5440261105 R n hRn hbound
-- Prefix-20 exclusion, case 1111212112212112124 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5861510129. (D_20-3486784401)*n <= 5861510129 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5861510129. -/
theorem prefix20_excl_1111212112212112124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5861510129) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5861510129 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5861510129 R n hRn hbound
-- Prefix-20 exclusion, case 1111212113121114123 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7571172337. (D_20-3486784401)*n <= 7571172337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7571172337. -/
theorem prefix20_excl_1111212113121114123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7571172337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7571172337 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7571172337 R n hRn hbound
-- Prefix-20 exclusion, case 1111212121111311111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4969993201. (D_20-3486784401)*n <= 4969993201 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4969993201. -/
theorem prefix20_excl_1111212121111311111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4969993201) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4969993201 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4969993201 R n hRn hbound
-- Prefix-20 exclusion, case 1111212121311141113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7602197489. (D_20-3486784401)*n <= 7602197489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7602197489. -/
theorem prefix20_excl_1111212121311141113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7602197489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7602197489 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7602197489 R n hRn hbound
-- Prefix-20 exclusion, case 1111212131211131211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7036421105. (D_20-3486784401)*n <= 7036421105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7036421105. -/
theorem prefix20_excl_1111212131211131211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7036421105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7036421105 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7036421105 R n hRn hbound
-- Prefix-20 exclusion, case 1111212211111141111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5277089777. (D_20-3486784401)*n <= 5277089777 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5277089777. -/
theorem prefix20_excl_1111212211111141111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5277089777) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5277089777 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5277089777 R n hRn hbound
-- Prefix-20 exclusion, case 1111212211112124112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6223888369. (D_20-3486784401)*n <= 6223888369 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6223888369. -/
theorem prefix20_excl_1111212211112124112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6223888369) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6223888369 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6223888369 R n hRn hbound
-- Prefix-20 exclusion, case 1111212212111111442 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7355441137. (D_20-3486784401)*n <= 7355441137 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7355441137. -/
theorem prefix20_excl_1111212212111111442 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7355441137) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7355441137 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7355441137 R n hRn hbound
-- Prefix-20 exclusion, case 1111212212121131122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6744186865. (D_20-3486784401)*n <= 6744186865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6744186865. -/
theorem prefix20_excl_1111212212121131122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6744186865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6744186865 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6744186865 R n hRn hbound
-- Prefix-20 exclusion, case 1111212222111113122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7268724721. (D_20-3486784401)*n <= 7268724721 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7268724721. -/
theorem prefix20_excl_1111212222111113122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7268724721) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7268724721 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7268724721 R n hRn hbound
-- Prefix-20 exclusion, case 1111212311111111111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5969905649. (D_20-3486784401)*n <= 5969905649 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5969905649. -/
theorem prefix20_excl_1111212311111111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5969905649) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5969905649 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5969905649 R n hRn hbound
-- Prefix-20 exclusion, case 1111213111112211221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5634843121. (D_20-3486784401)*n <= 5634843121 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5634843121. -/
theorem prefix20_excl_1111213111112211221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5634843121) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5634843121 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5634843121 R n hRn hbound
-- Prefix-20 exclusion, case 1111213111122111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5638480369. (D_20-3486784401)*n <= 5638480369 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5638480369. -/
theorem prefix20_excl_1111213111122111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5638480369) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5638480369 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5638480369 R n hRn hbound
-- Prefix-20 exclusion, case 1111213111213221121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8203575793. (D_20-3486784401)*n <= 8203575793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8203575793. -/
theorem prefix20_excl_1111213111213221121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8203575793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8203575793 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8203575793 R n hRn hbound
-- Prefix-20 exclusion, case 1111213113131122121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=11713855985. (D_20-3486784401)*n <= 11713855985 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11713855985. -/
theorem prefix20_excl_1111213113131122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 11713855985) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11713855985 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 11713855985 R n hRn hbound
-- Prefix-20 exclusion, case 1111213121113211232 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9248412145. (D_20-3486784401)*n <= 9248412145 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9248412145. -/
theorem prefix20_excl_1111213121113211232 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9248412145) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9248412145 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9248412145 R n hRn hbound
-- Prefix-20 exclusion, case 1111213122112122131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9364034033. (D_20-3486784401)*n <= 9364034033 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9364034033. -/
theorem prefix20_excl_1111213122112122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9364034033) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9364034033 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9364034033 R n hRn hbound
-- Prefix-20 exclusion, case 1111213211111311212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6991473137. (D_20-3486784401)*n <= 6991473137 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6991473137. -/
theorem prefix20_excl_1111213211111311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6991473137) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6991473137 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6991473137 R n hRn hbound
-- Prefix-20 exclusion, case 1111213221121311112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10728950257. (D_20-3486784401)*n <= 10728950257 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10728950257. -/
theorem prefix20_excl_1111213221121311112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10728950257) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10728950257 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10728950257 R n hRn hbound
-- Prefix-20 exclusion, case 1111214111131211221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9377426929. (D_20-3486784401)*n <= 9377426929 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9377426929. -/
theorem prefix20_excl_1111214111131211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9377426929) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9377426929 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9377426929 R n hRn hbound
-- Prefix-20 exclusion, case 1111214111211222131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9757437425. (D_20-3486784401)*n <= 9757437425 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9757437425. -/
theorem prefix20_excl_1111214111211222131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9757437425) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9757437425 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9757437425 R n hRn hbound
-- Prefix-20 exclusion, case 1111221111111122223 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4798162289. (D_20-3486784401)*n <= 4798162289 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4798162289. -/
theorem prefix20_excl_1111221111111122223 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4798162289) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4798162289 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4798162289 R n hRn hbound
-- Prefix-20 exclusion, case 1111221111111231121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4805436785. (D_20-3486784401)*n <= 4805436785 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4805436785. -/
theorem prefix20_excl_1111221111111231121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4805436785) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4805436785 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4805436785 R n hRn hbound
-- Prefix-20 exclusion, case 1111221111112111113 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4634027377. (D_20-3486784401)*n <= 4634027377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4634027377. -/
theorem prefix20_excl_1111221111112111113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4634027377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4634027377 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4634027377 R n hRn hbound
-- Prefix-20 exclusion, case 1111221111121221134 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5450655089. (D_20-3486784401)*n <= 5450655089 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5450655089. -/
theorem prefix20_excl_1111221111121221134 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5450655089) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5450655089 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5450655089 R n hRn hbound
-- Prefix-20 exclusion, case 1111221111212313131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7193462129. (D_20-3486784401)*n <= 7193462129 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7193462129. -/
theorem prefix20_excl_1111221111212313131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7193462129) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7193462129 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7193462129 R n hRn hbound
-- Prefix-20 exclusion, case 1111221111222211121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5620041073. (D_20-3486784401)*n <= 5620041073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5620041073. -/
theorem prefix20_excl_1111221111222211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5620041073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5620041073 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5620041073 R n hRn hbound
-- Prefix-20 exclusion, case 1111221112142111111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7317370225. (D_20-3486784401)*n <= 7317370225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7317370225. -/
theorem prefix20_excl_1111221112142111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7317370225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7317370225 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7317370225 R n hRn hbound
-- Prefix-20 exclusion, case 1111221113211211131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6495491441. (D_20-3486784401)*n <= 6495491441 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6495491441. -/
theorem prefix20_excl_1111221113211211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6495491441) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6495491441 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6495491441 R n hRn hbound
-- Prefix-20 exclusion, case 1111221131114211111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8913530225. (D_20-3486784401)*n <= 8913530225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8913530225. -/
theorem prefix20_excl_1111221131114211111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8913530225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8913530225 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8913530225 R n hRn hbound
-- Prefix-20 exclusion, case 1111221211111132131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5647886705. (D_20-3486784401)*n <= 5647886705 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5647886705. -/
theorem prefix20_excl_1111221211111132131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5647886705) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5647886705 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5647886705 R n hRn hbound
-- Prefix-20 exclusion, case 1111221211211123112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5994752369. (D_20-3486784401)*n <= 5994752369 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5994752369. -/
theorem prefix20_excl_1111221211211123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5994752369) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5994752369 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5994752369 R n hRn hbound
-- Prefix-20 exclusion, case 1111221211241111214 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9558796657. (D_20-3486784401)*n <= 9558796657 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9558796657. -/
theorem prefix20_excl_1111221211241111214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9558796657) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9558796657 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9558796657 R n hRn hbound
-- Prefix-20 exclusion, case 1111221212121111131 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6108350833. (D_20-3486784401)*n <= 6108350833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6108350833. -/
theorem prefix20_excl_1111221212121111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6108350833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6108350833 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6108350833 R n hRn hbound
-- Prefix-20 exclusion, case 1111221213212211112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10384722289. (D_20-3486784401)*n <= 10384722289 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10384722289. -/
theorem prefix20_excl_1111221213212211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10384722289) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10384722289 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10384722289 R n hRn hbound
-- Prefix-20 exclusion, case 1111221221111122421 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7844895089. (D_20-3486784401)*n <= 7844895089 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7844895089. -/
theorem prefix20_excl_1111221221111122421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7844895089) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7844895089 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7844895089 R n hRn hbound
-- Prefix-20 exclusion, case 1111221311121114111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7541387633. (D_20-3486784401)*n <= 7541387633 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7541387633. -/
theorem prefix20_excl_1111221311121114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7541387633) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7541387633 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7541387633 R n hRn hbound
-- Prefix-20 exclusion, case 1111221312212112121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10341364081. (D_20-3486784401)*n <= 10341364081 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10341364081. -/
theorem prefix20_excl_1111221312212112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10341364081) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10341364081 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10341364081 R n hRn hbound
-- Prefix-20 exclusion, case 1111221321111311111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8654344561. (D_20-3486784401)*n <= 8654344561 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8654344561. -/
theorem prefix20_excl_1111221321111311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8654344561) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8654344561 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8654344561 R n hRn hbound
-- Prefix-20 exclusion, case 1111222111112221411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7012273009. (D_20-3486784401)*n <= 7012273009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7012273009. -/
theorem prefix20_excl_1111222111112221411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7012273009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7012273009 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7012273009 R n hRn hbound
-- Prefix-20 exclusion, case 1111222111213112111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6762433393. (D_20-3486784401)*n <= 6762433393 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6762433393. -/
theorem prefix20_excl_1111222111213112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6762433393) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6762433393 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6762433393 R n hRn hbound
-- Prefix-20 exclusion, case 1111222112111412111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7606954865. (D_20-3486784401)*n <= 7606954865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7606954865. -/
theorem prefix20_excl_1111222112111412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7606954865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7606954865 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7606954865 R n hRn hbound
-- Prefix-20 exclusion, case 1111222112221113121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8449452913. (D_20-3486784401)*n <= 8449452913 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8449452913. -/
theorem prefix20_excl_1111222112221113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8449452913) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8449452913 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8449452913 R n hRn hbound
-- Prefix-20 exclusion, case 1111222211311212213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11016065905. (D_20-3486784401)*n <= 11016065905 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11016065905. -/
theorem prefix20_excl_1111222211311212213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11016065905) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11016065905 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11016065905 R n hRn hbound
-- Prefix-20 exclusion, case 1111222221211211211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=10152948593. (D_20-3486784401)*n <= 10152948593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10152948593. -/
theorem prefix20_excl_1111222221211211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10152948593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10152948593 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10152948593 R n hRn hbound
-- Prefix-20 exclusion, case 1111223111113211214 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9755498353. (D_20-3486784401)*n <= 9755498353 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9755498353. -/
theorem prefix20_excl_1111223111113211214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9755498353) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9755498353 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9755498353 R n hRn hbound
-- Prefix-20 exclusion, case 1111223112112122113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9871120241. (D_20-3486784401)*n <= 9871120241 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9871120241. -/
theorem prefix20_excl_1111223112112122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9871120241) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9871120241 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9871120241 R n hRn hbound
-- Prefix-20 exclusion, case 1111231111111111311 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5833989745. (D_20-3486784401)*n <= 5833989745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5833989745. -/
theorem prefix20_excl_1111231111111111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5833989745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5833989745 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5833989745 R n hRn hbound
-- Prefix-20 exclusion, case 1111231111121132221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7239638641. (D_20-3486784401)*n <= 7239638641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7239638641. -/
theorem prefix20_excl_1111231111121132221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7239638641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7239638641 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7239638641 R n hRn hbound
-- Prefix-20 exclusion, case 1111231111211212122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6549954161. (D_20-3486784401)*n <= 6549954161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6549954161. -/
theorem prefix20_excl_1111231111211212122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6549954161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6549954161 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6549954161 R n hRn hbound
-- Prefix-20 exclusion, case 1111231111231212132 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=10113998449. (D_20-3486784401)*n <= 10113998449 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10113998449. -/
theorem prefix20_excl_1111231111231212132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10113998449) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10113998449 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10113998449 R n hRn hbound
-- Prefix-20 exclusion, case 1111231112213112113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9444933233. (D_20-3486784401)*n <= 9444933233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9444933233. -/
theorem prefix20_excl_1111231112213112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9444933233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9444933233 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9444933233 R n hRn hbound
-- Prefix-20 exclusion, case 1111231112311211312 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10056187505. (D_20-3486784401)*n <= 10056187505 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10056187505. -/
theorem prefix20_excl_1111231112311211312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10056187505) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10056187505 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10056187505 R n hRn hbound
-- Prefix-20 exclusion, case 1111231113221113113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=12550536817. (D_20-3486784401)*n <= 12550536817 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12550536817. -/
theorem prefix20_excl_1111231113221113113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 12550536817) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12550536817 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 12550536817 R n hRn hbound
-- Prefix-20 exclusion, case 1111231121111213231 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8400096881. (D_20-3486784401)*n <= 8400096881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8400096881. -/
theorem prefix20_excl_1111231121111213231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8400096881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8400096881 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8400096881 R n hRn hbound
-- Prefix-20 exclusion, case 1111231121131221222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11158834801. (D_20-3486784401)*n <= 11158834801 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11158834801. -/
theorem prefix20_excl_1111231121131221222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11158834801) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11158834801 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11158834801 R n hRn hbound
-- Prefix-20 exclusion, case 1111231211122112321 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9707202161. (D_20-3486784401)*n <= 9707202161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9707202161. -/
theorem prefix20_excl_1111231211122112321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9707202161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9707202161 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9707202161 R n hRn hbound
-- Prefix-20 exclusion, case 1111232111111222111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8066624113. (D_20-3486784401)*n <= 8066624113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8066624113. -/
theorem prefix20_excl_1111232111111222111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8066624113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8066624113 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8066624113 R n hRn hbound
-- Prefix-20 exclusion, case 1111232111131121111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=9080531569. (D_20-3486784401)*n <= 9080531569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9080531569. -/
theorem prefix20_excl_1111232111131121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 9080531569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9080531569 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 9080531569 R n hRn hbound
-- Prefix-20 exclusion, case 1111232111222111211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=10251299441. (D_20-3486784401)*n <= 10251299441 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10251299441. -/
theorem prefix20_excl_1111232111222111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10251299441) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10251299441 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10251299441 R n hRn hbound
-- Prefix-20 exclusion, case 1111311111111121512 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5253694385. (D_20-3486784401)*n <= 5253694385 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5253694385. -/
theorem prefix20_excl_1111311111111121512 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5253694385) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5253694385 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5253694385 R n hRn hbound
-- Prefix-20 exclusion, case 1111311111112112511 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5559321521. (D_20-3486784401)*n <= 5559321521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5559321521. -/
theorem prefix20_excl_1111311111112112511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5559321521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5559321521 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5559321521 R n hRn hbound
-- Prefix-20 exclusion, case 1111311111114321211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7900857265. (D_20-3486784401)*n <= 7900857265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7900857265. -/
theorem prefix20_excl_1111311111114321211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7900857265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7900857265 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7900857265 R n hRn hbound
-- Prefix-20 exclusion, case 1111311111121211111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5050549169. (D_20-3486784401)*n <= 5050549169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5050549169. -/
theorem prefix20_excl_1111311111121211111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5050549169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5050549169 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5050549169 R n hRn hbound
-- Prefix-20 exclusion, case 1111311111211111221 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5058028465. (D_20-3486784401)*n <= 5058028465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5058028465. -/
theorem prefix20_excl_1111311111211111221 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5058028465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5058028465 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5058028465 R n hRn hbound
-- Prefix-20 exclusion, case 1111311112114111321 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6856020913. (D_20-3486784401)*n <= 6856020913 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6856020913. -/
theorem prefix20_excl_1111311112114111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6856020913) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6856020913 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6856020913 R n hRn hbound
-- Prefix-20 exclusion, case 1111311112121241112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7161648049. (D_20-3486784401)*n <= 7161648049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7161648049. -/
theorem prefix20_excl_1111311112121241112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7161648049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7161648049 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7161648049 R n hRn hbound
-- Prefix-20 exclusion, case 1111311112211113141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6203528113. (D_20-3486784401)*n <= 6203528113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6203528113. -/
theorem prefix20_excl_1111311112211113141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6203528113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6203528113 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6203528113 R n hRn hbound
-- Prefix-20 exclusion, case 1111311121111111311 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5278456753. (D_20-3486784401)*n <= 5278456753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5278456753. -/
theorem prefix20_excl_1111311121111111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5278456753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5278456753 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5278456753 R n hRn hbound
-- Prefix-20 exclusion, case 1111311121121132311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6986095537. (D_20-3486784401)*n <= 6986095537 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6986095537. -/
theorem prefix20_excl_1111311121121132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6986095537) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6986095537 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6986095537 R n hRn hbound
-- Prefix-20 exclusion, case 1111311121231212222 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9860455345. (D_20-3486784401)*n <= 9860455345 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9860455345. -/
theorem prefix20_excl_1111311121231212222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9860455345) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9860455345 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9860455345 R n hRn hbound
-- Prefix-20 exclusion, case 1111311122311211212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8728902577. (D_20-3486784401)*n <= 8728902577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8728902577. -/
theorem prefix20_excl_1111311122311211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8728902577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8728902577 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8728902577 R n hRn hbound
-- Prefix-20 exclusion, case 1111311131131221111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8757808049. (D_20-3486784401)*n <= 8757808049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8757808049. -/
theorem prefix20_excl_1111311131131221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8757808049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8757808049 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8757808049 R n hRn hbound
-- Prefix-20 exclusion, case 1111311211121211112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5797791665. (D_20-3486784401)*n <= 5797791665 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5797791665. -/
theorem prefix20_excl_1111311211121211112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5797791665) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5797791665 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5797791665 R n hRn hbound
-- Prefix-20 exclusion, case 1111311211211111243 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6450284465. (D_20-3486784401)*n <= 6450284465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6450284465. -/
theorem prefix20_excl_1111311211211111243 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6450284465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6450284465 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6450284465 R n hRn hbound
-- Prefix-20 exclusion, case 1111311212211113321 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8539957169. (D_20-3486784401)*n <= 8539957169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8539957169. -/
theorem prefix20_excl_1111311212211113321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8539957169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8539957169 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8539957169 R n hRn hbound
-- Prefix-20 exclusion, case 1111311213211121121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8692770737. (D_20-3486784401)*n <= 8692770737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8692770737. -/
theorem prefix20_excl_1111311213211121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8692770737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8692770737 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8692770737 R n hRn hbound
-- Prefix-20 exclusion, case 1111311221111111351 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7495120817. (D_20-3486784401)*n <= 7495120817 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7495120817. -/
theorem prefix20_excl_1111311221111111351 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7495120817) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7495120817 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7495120817 R n hRn hbound
-- Prefix-20 exclusion, case 1111311311121211121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7325831089. (D_20-3486784401)*n <= 7325831089 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7325831089. -/
theorem prefix20_excl_1111311311121211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7325831089) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7325831089 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7325831089 R n hRn hbound
-- Prefix-20 exclusion, case 1111311311211111214 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7422857137. (D_20-3486784401)*n <= 7422857137 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7422857137. -/
theorem prefix20_excl_1111311311211111214 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7422857137) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7422857137 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7422857137 R n hRn hbound
-- Prefix-20 exclusion, case 1111312111111113124 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6051244465. (D_20-3486784401)*n <= 6051244465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6051244465. -/
theorem prefix20_excl_1111312111111113124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6051244465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6051244465 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6051244465 R n hRn hbound
-- Prefix-20 exclusion, case 1111312111121112111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5946943921. (D_20-3486784401)*n <= 5946943921 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5946943921. -/
theorem prefix20_excl_1111312111121112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5946943921) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5946943921 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5946943921 R n hRn hbound
-- Prefix-20 exclusion, case 1111312112111211243 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7794051505. (D_20-3486784401)*n <= 7794051505 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7794051505. -/
theorem prefix20_excl_1111312112111211243 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7794051505) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7794051505 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7794051505 R n hRn hbound
-- Prefix-20 exclusion, case 1111312121132111311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9664813489. (D_20-3486784401)*n <= 9664813489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9664813489. -/
theorem prefix20_excl_1111312121132111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9664813489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9664813489 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9664813489 R n hRn hbound
-- Prefix-20 exclusion, case 1111312121221221131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10432928177. (D_20-3486784401)*n <= 10432928177 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10432928177. -/
theorem prefix20_excl_1111312121221221131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10432928177) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10432928177 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10432928177 R n hRn hbound
-- Prefix-20 exclusion, case 1111321111111115112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6658620593. (D_20-3486784401)*n <= 6658620593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6658620593. -/
theorem prefix20_excl_1111321111111115112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6658620593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6658620593 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6658620593 R n hRn hbound
-- Prefix-20 exclusion, case 1111321112212114111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9632029873. (D_20-3486784401)*n <= 9632029873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9632029873. -/
theorem prefix20_excl_1111321112212114111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9632029873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9632029873 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9632029873 R n hRn hbound
-- Prefix-20 exclusion, case 1111321113111113212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8368282801. (D_20-3486784401)*n <= 8368282801 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8368282801. -/
theorem prefix20_excl_1111321113111113212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8368282801) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8368282801 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8368282801 R n hRn hbound
-- Prefix-20 exclusion, case 1111321121111311223 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8050322609. (D_20-3486784401)*n <= 8050322609 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8050322609. -/
theorem prefix20_excl_1111321121111311223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8050322609) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8050322609 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8050322609 R n hRn hbound
-- Prefix-20 exclusion, case 1111321131121311212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12056235185. (D_20-3486784401)*n <= 12056235185 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12056235185. -/
theorem prefix20_excl_1111321131121311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12056235185) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12056235185 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12056235185 R n hRn hbound
-- Prefix-20 exclusion, case 1111321211212131131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10662413489. (D_20-3486784401)*n <= 10662413489 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10662413489. -/
theorem prefix20_excl_1111321211212131131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10662413489) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10662413489 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10662413489 R n hRn hbound
-- Prefix-20 exclusion, case 1111321212111111211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=8190706865. (D_20-3486784401)*n <= 8190706865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8190706865. -/
theorem prefix20_excl_1111321212111111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 8190706865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8190706865 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 8190706865 R n hRn hbound
-- Prefix-20 exclusion, case 1111322111111411111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8924809393. (D_20-3486784401)*n <= 8924809393 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8924809393. -/
theorem prefix20_excl_1111322111111411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8924809393) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8924809393 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8924809393 R n hRn hbound
-- Prefix-20 exclusion, case 1111322111221112113 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9633089713. (D_20-3486784401)*n <= 9633089713 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9633089713. -/
theorem prefix20_excl_1111322111221112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9633089713) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9633089713 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9633089713 R n hRn hbound
-- Prefix-20 exclusion, case 1111322121211311222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=14332733617. (D_20-3486784401)*n <= 14332733617 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>14332733617. -/
theorem prefix20_excl_1111322121211311222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 14332733617) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 14332733617 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 14332733617 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111111112435 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=5384146849. (D_20-3486784401)*n <= 5384146849 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5384146849. -/
theorem prefix20_excl_1112111111111112435 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 5384146849) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5384146849 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 5384146849 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111111121512 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4370239393. (D_20-3486784401)*n <= 4370239393 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4370239393. -/
theorem prefix20_excl_1112111111111121512 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4370239393) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4370239393 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4370239393 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111111221111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=4222881697. (D_20-3486784401)*n <= 4222881697 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4222881697. -/
theorem prefix20_excl_1112111111111221111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 4222881697) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4222881697 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 4222881697 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111112112511 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4523052961. (D_20-3486784401)*n <= 4523052961 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4523052961. -/
theorem prefix20_excl_1112111111112112511 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4523052961) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4523052961 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4523052961 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111113322114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5499768737. (D_20-3486784401)*n <= 5499768737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5499768737. -/
theorem prefix20_excl_1112111111113322114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5499768737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5499768737 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5499768737 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111114321211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5693820833. (D_20-3486784401)*n <= 5693820833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5693820833. -/
theorem prefix20_excl_1112111111114321211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5693820833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5693820833 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5693820833 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111121111361 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4905086881. (D_20-3486784401)*n <= 4905086881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4905086881. -/
theorem prefix20_excl_1112111111121111361 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4905086881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4905086881 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4905086881 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111121211111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=4268666785. (D_20-3486784401)*n <= 4268666785 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4268666785. -/
theorem prefix20_excl_1112111111121211111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 4268666785) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4268666785 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 4268666785 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111123111122 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4465242017. (D_20-3486784401)*n <= 4465242017 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4465242017. -/
theorem prefix20_excl_1112111111123111122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4465242017) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4465242017 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4465242017 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111131133221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5557579681. (D_20-3486784401)*n <= 5557579681 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5557579681. -/
theorem prefix20_excl_1112111111131133221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5557579681) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5557579681 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5557579681 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111211111221 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4272406433. (D_20-3486784401)*n <= 4272406433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4272406433. -/
theorem prefix20_excl_1112111111211111221 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4272406433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4272406433 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4272406433 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111222121213 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4781178785. (D_20-3486784401)*n <= 4781178785 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4781178785. -/
theorem prefix20_excl_1112111111222121213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4781178785) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4781178785 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4781178785 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111313111141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5107425185. (D_20-3486784401)*n <= 5107425185 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5107425185. -/
theorem prefix20_excl_1112111111313111141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5107425185) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5107425185 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5107425185 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111331412111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8559894433. (D_20-3486784401)*n <= 8559894433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8559894433. -/
theorem prefix20_excl_1112111111331412111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8559894433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8559894433 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8559894433 R n hRn hbound
-- Prefix-20 exclusion, case 1112111111411212212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5260238753. (D_20-3486784401)*n <= 5260238753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5260238753. -/
theorem prefix20_excl_1112111111411212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5260238753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5260238753 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5260238753 R n hRn hbound
-- Prefix-20 exclusion, case 1112111112111126212 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6282336161. (D_20-3486784401)*n <= 6282336161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6282336161. -/
theorem prefix20_excl_1112111112111126212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6282336161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6282336161 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6282336161 R n hRn hbound
-- Prefix-20 exclusion, case 1112111112112111611 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4977350561. (D_20-3486784401)*n <= 4977350561 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4977350561. -/
theorem prefix20_excl_1112111112112111611 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4977350561) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4977350561 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4977350561 R n hRn hbound
-- Prefix-20 exclusion, case 1112111112114111321 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5171402657. (D_20-3486784401)*n <= 5171402657 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5171402657. -/
theorem prefix20_excl_1112111112114111321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5171402657) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5171402657 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5171402657 R n hRn hbound
-- Prefix-20 exclusion, case 1112111112121241112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5324216225. (D_20-3486784401)*n <= 5324216225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5324216225. -/
theorem prefix20_excl_1112111112121241112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5324216225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5324216225 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5324216225 R n hRn hbound
-- Prefix-20 exclusion, case 1112111112123222121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6472341409. (D_20-3486784401)*n <= 6472341409 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6472341409. -/
theorem prefix20_excl_1112111112123222121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6472341409) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6472341409 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6472341409 R n hRn hbound
-- Prefix-20 exclusion, case 1112111112141112311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5629843361. (D_20-3486784401)*n <= 5629843361 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5629843361. -/
theorem prefix20_excl_1112111112141112311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5629843361) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5629843361 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5629843361 R n hRn hbound
-- Prefix-20 exclusion, case 1112111112211113141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4845156257. (D_20-3486784401)*n <= 4845156257 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4845156257. -/
theorem prefix20_excl_1112111112211113141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4845156257) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4845156257 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4845156257 R n hRn hbound
-- Prefix-20 exclusion, case 1112111113111131121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4737820577. (D_20-3486784401)*n <= 4737820577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4737820577. -/
theorem prefix20_excl_1112111113111131121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4737820577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4737820577 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4737820577 R n hRn hbound
-- Prefix-20 exclusion, case 1112111115212112211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9474656161. (D_20-3486784401)*n <= 9474656161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9474656161. -/
theorem prefix20_excl_1112111115212112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9474656161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9474656161 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9474656161 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121111111311 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4382620577. (D_20-3486784401)*n <= 4382620577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4382620577. -/
theorem prefix20_excl_1112111121111111311 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4382620577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4382620577 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4382620577 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121111512212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5732072353. (D_20-3486784401)*n <= 5732072353 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5732072353. -/
theorem prefix20_excl_1112111121111512212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5732072353) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5732072353 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5732072353 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121112231141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5426445217. (D_20-3486784401)*n <= 5426445217 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5426445217. -/
theorem prefix20_excl_1112111121112231141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5426445217) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5426445217 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5426445217 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121121132311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5236439969. (D_20-3486784401)*n <= 5236439969 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5236439969. -/
theorem prefix20_excl_1112111121121132311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5236439969) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5236439969 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5236439969 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121122151112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6384565153. (D_20-3486784401)*n <= 6384565153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6384565153. -/
theorem prefix20_excl_1112111121122151112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6384565153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6384565153 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6384565153 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121221121121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4868955041. (D_20-3486784401)*n <= 4868955041 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4868955041. -/
theorem prefix20_excl_1112111121221121121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4868955041) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4868955041 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4868955041 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121231212222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6673619873. (D_20-3486784401)*n <= 6673619873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6673619873. -/
theorem prefix20_excl_1112111121231212222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6673619873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6673619873 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6673619873 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121311221112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5253012385. (D_20-3486784401)*n <= 5253012385 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5253012385. -/
theorem prefix20_excl_1112111121311221112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5253012385) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5253012385 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5253012385 R n hRn hbound
-- Prefix-20 exclusion, case 1112111121323111115 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7862983585. (D_20-3486784401)*n <= 7862983585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7862983585. -/
theorem prefix20_excl_1112111121323111115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7862983585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7862983585 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7862983585 R n hRn hbound
-- Prefix-20 exclusion, case 1112111122311211212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6107843489. (D_20-3486784401)*n <= 6107843489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6107843489. -/
theorem prefix20_excl_1112111122311211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6107843489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6107843489 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6107843489 R n hRn hbound
-- Prefix-20 exclusion, case 1112111123221114111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8428759969. (D_20-3486784401)*n <= 8428759969 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8428759969. -/
theorem prefix20_excl_1112111123221114111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8428759969) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8428759969 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8428759969 R n hRn hbound
-- Prefix-20 exclusion, case 1112111131113121124 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5891052449. (D_20-3486784401)*n <= 5891052449 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5891052449. -/
theorem prefix20_excl_1112111131113121124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5891052449) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5891052449 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5891052449 R n hRn hbound
-- Prefix-20 exclusion, case 1112111131121122212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5391373217. (D_20-3486784401)*n <= 5391373217 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5391373217. -/
theorem prefix20_excl_1112111131121122212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5391373217) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5391373217 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5391373217 R n hRn hbound
-- Prefix-20 exclusion, case 1112111131131221111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6122296225. (D_20-3486784401)*n <= 6122296225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6122296225. -/
theorem prefix20_excl_1112111131131221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6122296225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6122296225 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6122296225 R n hRn hbound
-- Prefix-20 exclusion, case 1112111131211241211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7386043297. (D_20-3486784401)*n <= 7386043297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7386043297. -/
theorem prefix20_excl_1112111131211241211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7386043297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7386043297 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7386043297 R n hRn hbound
-- Prefix-20 exclusion, case 1112111131223211131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9459143585. (D_20-3486784401)*n <= 9459143585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9459143585. -/
theorem prefix20_excl_1112111131223211131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9459143585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9459143585 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9459143585 R n hRn hbound
-- Prefix-20 exclusion, case 1112111141111231321 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7894008737. (D_20-3486784401)*n <= 7894008737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7894008737. -/
theorem prefix20_excl_1112111141111231321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7894008737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7894008737 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7894008737 R n hRn hbound
-- Prefix-20 exclusion, case 1112111211111121452 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6405714337. (D_20-3486784401)*n <= 6405714337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6405714337. -/
theorem prefix20_excl_1112111211111121452 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6405714337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6405714337 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6405714337 R n hRn hbound
-- Prefix-20 exclusion, case 1112111211112112312 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4698075553. (D_20-3486784401)*n <= 4698075553 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4698075553. -/
theorem prefix20_excl_1112111211112112312 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4698075553) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4698075553 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4698075553 R n hRn hbound
-- Prefix-20 exclusion, case 1112111211121211112 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4642288033. (D_20-3486784401)*n <= 4642288033 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4642288033. -/
theorem prefix20_excl_1112111211121211112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4642288033) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4642288033 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4642288033 R n hRn hbound
-- Prefix-20 exclusion, case 1112111211123111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4951552417. (D_20-3486784401)*n <= 4951552417 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4951552417. -/
theorem prefix20_excl_1112111211123111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4951552417) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4951552417 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4951552417 R n hRn hbound
-- Prefix-20 exclusion, case 1112111211211111243 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=4968534433. (D_20-3486784401)*n <= 4968534433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4968534433. -/
theorem prefix20_excl_1112111211211111243 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 4968534433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4968534433 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 4968534433 R n hRn hbound
-- Prefix-20 exclusion, case 1112111212111124212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5666505121. (D_20-3486784401)*n <= 5666505121 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5666505121. -/
theorem prefix20_excl_1112111212111124212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5666505121) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5666505121 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5666505121 R n hRn hbound
-- Prefix-20 exclusion, case 1112111212211113321 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6013370785. (D_20-3486784401)*n <= 6013370785 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6013370785. -/
theorem prefix20_excl_1112111212211113321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6013370785) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6013370785 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6013370785 R n hRn hbound
-- Prefix-20 exclusion, case 1112111213211121121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6089777569. (D_20-3486784401)*n <= 6089777569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6089777569. -/
theorem prefix20_excl_1112111213211121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6089777569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6089777569 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6089777569 R n hRn hbound
-- Prefix-20 exclusion, case 1112111221111111351 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5490952609. (D_20-3486784401)*n <= 5490952609 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5490952609. -/
theorem prefix20_excl_1112111221111111351 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5490952609) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5490952609 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5490952609 R n hRn hbound
-- Prefix-20 exclusion, case 1112111221231211115 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8059685281. (D_20-3486784401)*n <= 8059685281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8059685281. -/
theorem prefix20_excl_1112111221231211115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8059685281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8059685281 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8059685281 R n hRn hbound
-- Prefix-20 exclusion, case 1112111222311212112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8538745249. (D_20-3486784401)*n <= 8538745249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8538745249. -/
theorem prefix20_excl_1112111222311212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8538745249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8538745249 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8538745249 R n hRn hbound
-- Prefix-20 exclusion, case 1112111311111121321 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5242172833. (D_20-3486784401)*n <= 5242172833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5242172833. -/
theorem prefix20_excl_1112111311111121321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5242172833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5242172833 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5242172833 R n hRn hbound
-- Prefix-20 exclusion, case 1112111311121211121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5406307745. (D_20-3486784401)*n <= 5406307745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5406307745. -/
theorem prefix20_excl_1112111311121211121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5406307745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5406307745 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5406307745 R n hRn hbound
-- Prefix-20 exclusion, case 1112111311211111214 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5454820769. (D_20-3486784401)*n <= 5454820769 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5454820769. -/
theorem prefix20_excl_1112111311211111214 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5454820769) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5454820769 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5454820769 R n hRn hbound
-- Prefix-20 exclusion, case 1112111312114113122 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=10191656353. (D_20-3486784401)*n <= 10191656353 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10191656353. -/
theorem prefix20_excl_1112111312114113122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10191656353) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10191656353 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10191656353 R n hRn hbound
-- Prefix-20 exclusion, case 1112111411211111322 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7232699809. (D_20-3486784401)*n <= 7232699809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7232699809. -/
theorem prefix20_excl_1112111411211111322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7232699809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7232699809 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7232699809 R n hRn hbound
-- Prefix-20 exclusion, case 1112111412211112213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9264561569. (D_20-3486784401)*n <= 9264561569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9264561569. -/
theorem prefix20_excl_1112111412211112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9264561569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9264561569 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9264561569 R n hRn hbound
-- Prefix-20 exclusion, case 1112111421111111211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7577542049. (D_20-3486784401)*n <= 7577542049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7577542049. -/
theorem prefix20_excl_1112111421111111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7577542049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7577542049 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7577542049 R n hRn hbound
-- Prefix-20 exclusion, case 1112112111111113124 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4769014433. (D_20-3486784401)*n <= 4769014433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4769014433. -/
theorem prefix20_excl_1112112111111113124 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4769014433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4769014433 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4769014433 R n hRn hbound
-- Prefix-20 exclusion, case 1112112111112431211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7222125217. (D_20-3486784401)*n <= 7222125217 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7222125217. -/
theorem prefix20_excl_1112112111112431211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7222125217) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7222125217 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7222125217 R n hRn hbound
-- Prefix-20 exclusion, case 1112112111121112111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4716864161. (D_20-3486784401)*n <= 4716864161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4716864161. -/
theorem prefix20_excl_1112112111121112111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4716864161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4716864161 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4716864161 R n hRn hbound
-- Prefix-20 exclusion, case 1112112111122312311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6569632417. (D_20-3486784401)*n <= 6569632417 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6569632417. -/
theorem prefix20_excl_1112112111122312311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6569632417) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6569632417 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6569632417 R n hRn hbound
-- Prefix-20 exclusion, case 1112112111311121124 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5438079649. (D_20-3486784401)*n <= 5438079649 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5438079649. -/
theorem prefix20_excl_1112112111311121124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5438079649) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5438079649 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5438079649 R n hRn hbound
-- Prefix-20 exclusion, case 1112112112111211243 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5640417953. (D_20-3486784401)*n <= 5640417953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5640417953. -/
theorem prefix20_excl_1112112112111211243 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5640417953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5640417953 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5640417953 R n hRn hbound
-- Prefix-20 exclusion, case 1112112112131311111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6482916001. (D_20-3486784401)*n <= 6482916001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6482916001. -/
theorem prefix20_excl_1112112112131311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6482916001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6482916001 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6482916001 R n hRn hbound
-- Prefix-20 exclusion, case 1112112112412111311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9051648673. (D_20-3486784401)*n <= 9051648673 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9051648673. -/
theorem prefix20_excl_1112112112412111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9051648673) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9051648673 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9051648673 R n hRn hbound
-- Prefix-20 exclusion, case 1112112121121411321 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7992359585. (D_20-3486784401)*n <= 7992359585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7992359585. -/
theorem prefix20_excl_1112112121121411321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7992359585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7992359585 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7992359585 R n hRn hbound
-- Prefix-20 exclusion, case 1112112121132111311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6575798945. (D_20-3486784401)*n <= 6575798945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6575798945. -/
theorem prefix20_excl_1112112121132111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6575798945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6575798945 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6575798945 R n hRn hbound
-- Prefix-20 exclusion, case 1112112121211122222 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5960497825. (D_20-3486784401)*n <= 5960497825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5960497825. -/
theorem prefix20_excl_1112112121211122222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5960497825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5960497825 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5960497825 R n hRn hbound
-- Prefix-20 exclusion, case 1112112121221221131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6959856289. (D_20-3486784401)*n <= 6959856289 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6959856289. -/
theorem prefix20_excl_1112112121221221131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6959856289) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6959856289 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6959856289 R n hRn hbound
-- Prefix-20 exclusion, case 1112112123112111122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7054858913. (D_20-3486784401)*n <= 7054858913 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7054858913. -/
theorem prefix20_excl_1112112123112111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7054858913) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7054858913 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7054858913 R n hRn hbound
-- Prefix-20 exclusion, case 1112112131111125112 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8079076001. (D_20-3486784401)*n <= 8079076001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8079076001. -/
theorem prefix20_excl_1112112131111125112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8079076001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8079076001 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8079076001 R n hRn hbound
-- Prefix-20 exclusion, case 1112112211111212122 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5350303393. (D_20-3486784401)*n <= 5350303393 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5350303393. -/
theorem prefix20_excl_1112112211111212122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5350303393) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5350303393 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5350303393 R n hRn hbound
-- Prefix-20 exclusion, case 1112112211212112233 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7307781793. (D_20-3486784401)*n <= 7307781793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7307781793. -/
theorem prefix20_excl_1112112211212112233 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7307781793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7307781793 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7307781793 R n hRn hbound
-- Prefix-20 exclusion, case 1112112211223111212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7919036065. (D_20-3486784401)*n <= 7919036065 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7919036065. -/
theorem prefix20_excl_1112112211223111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7919036065) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7919036065 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7919036065 R n hRn hbound
-- Prefix-20 exclusion, case 1112112221212211311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8658245281. (D_20-3486784401)*n <= 8658245281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8658245281. -/
theorem prefix20_excl_1112112221212211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8658245281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8658245281 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8658245281 R n hRn hbound
-- Prefix-20 exclusion, case 1112113111211111121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5726652577. (D_20-3486784401)*n <= 5726652577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5726652577. -/
theorem prefix20_excl_1112113111211111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5726652577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5726652577 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5726652577 R n hRn hbound
-- Prefix-20 exclusion, case 1112113112211111214 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6809692321. (D_20-3486784401)*n <= 6809692321 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6809692321. -/
theorem prefix20_excl_1112113112211111214 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6809692321) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6809692321 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6809692321 R n hRn hbound
-- Prefix-20 exclusion, case 1112113121111111114 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6167509153. (D_20-3486784401)*n <= 6167509153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6167509153. -/
theorem prefix20_excl_1112113121111111114 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6167509153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6167509153 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6167509153 R n hRn hbound
-- Prefix-20 exclusion, case 1112113211211112111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7236096161. (D_20-3486784401)*n <= 7236096161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7236096161. -/
theorem prefix20_excl_1112113211211112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7236096161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7236096161 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7236096161 R n hRn hbound
-- Prefix-20 exclusion, case 1112114111121111122 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7504483489. (D_20-3486784401)*n <= 7504483489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7504483489. -/
theorem prefix20_excl_1112114111121111122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7504483489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7504483489 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7504483489 R n hRn hbound
-- Prefix-20 exclusion, case 1112114121221111312 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12584137889. (D_20-3486784401)*n <= 12584137889 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12584137889. -/
theorem prefix20_excl_1112114121221111312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12584137889) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12584137889 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12584137889 R n hRn hbound
-- Prefix-20 exclusion, case 1112121111111115112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5072702497. (D_20-3486784401)*n <= 5072702497 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5072702497. -/
theorem prefix20_excl_1112121111111115112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5072702497) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5072702497 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5072702497 R n hRn hbound
-- Prefix-20 exclusion, case 1112121111113231322 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7988300833. (D_20-3486784401)*n <= 7988300833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7988300833. -/
theorem prefix20_excl_1112121111113231322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7988300833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7988300833 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7988300833 R n hRn hbound
-- Prefix-20 exclusion, case 1112121111215111131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7468002337. (D_20-3486784401)*n <= 7468002337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7468002337. -/
theorem prefix20_excl_1112121111215111131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7468002337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7468002337 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7468002337 R n hRn hbound
-- Prefix-20 exclusion, case 1112121111232222111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8772987937. (D_20-3486784401)*n <= 8772987937 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8772987937. -/
theorem prefix20_excl_1112121111232222111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8772987937) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8772987937 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8772987937 R n hRn hbound
-- Prefix-20 exclusion, case 1112121112111212222 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5407235105. (D_20-3486784401)*n <= 5407235105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5407235105. -/
theorem prefix20_excl_1112121112111212222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5407235105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5407235105 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5407235105 R n hRn hbound
-- Prefix-20 exclusion, case 1112121112112133211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6943464481. (D_20-3486784401)*n <= 6943464481 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6943464481. -/
theorem prefix20_excl_1112121112112133211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6943464481) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6943464481 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6943464481 R n hRn hbound
-- Prefix-20 exclusion, case 1112121112212114111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6559407137. (D_20-3486784401)*n <= 6559407137 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6559407137. -/
theorem prefix20_excl_1112121112212114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6559407137) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6559407137 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6559407137 R n hRn hbound
-- Prefix-20 exclusion, case 1112121112312211114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7670340641. (D_20-3486784401)*n <= 7670340641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7670340641. -/
theorem prefix20_excl_1112121112312211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7670340641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7670340641 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7670340641 R n hRn hbound
-- Prefix-20 exclusion, case 1112121113111113212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5927533601. (D_20-3486784401)*n <= 5927533601 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5927533601. -/
theorem prefix20_excl_1112121113111113212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5927533601) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5927533601 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5927533601 R n hRn hbound
-- Prefix-20 exclusion, case 1112121121111311223 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5768553505. (D_20-3486784401)*n <= 5768553505 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5768553505. -/
theorem prefix20_excl_1112121121111311223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5768553505) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5768553505 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5768553505 R n hRn hbound
-- Prefix-20 exclusion, case 1112121121221321111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7800415265. (D_20-3486784401)*n <= 7800415265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7800415265. -/
theorem prefix20_excl_1112121121221321111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7800415265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7800415265 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7800415265 R n hRn hbound
-- Prefix-20 exclusion, case 1112121122131211311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8510719009. (D_20-3486784401)*n <= 8510719009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8510719009. -/
theorem prefix20_excl_1112121122131211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8510719009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8510719009 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8510719009 R n hRn hbound
-- Prefix-20 exclusion, case 1112121131121311212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7771509793. (D_20-3486784401)*n <= 7771509793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7771509793. -/
theorem prefix20_excl_1112121131121311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7771509793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7771509793 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7771509793 R n hRn hbound
-- Prefix-20 exclusion, case 1112121132121121311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9035256865. (D_20-3486784401)*n <= 9035256865 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9035256865. -/
theorem prefix20_excl_1112121132121121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9035256865) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9035256865 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9035256865 R n hRn hbound
-- Prefix-20 exclusion, case 1112121211111211112 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5419110433. (D_20-3486784401)*n <= 5419110433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5419110433. -/
theorem prefix20_excl_1112121211111211112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5419110433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5419110433 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5419110433 R n hRn hbound
-- Prefix-20 exclusion, case 1112121211112122331 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7190220833. (D_20-3486784401)*n <= 7190220833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7190220833. -/
theorem prefix20_excl_1112121211112122331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7190220833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7190220833 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7190220833 R n hRn hbound
-- Prefix-20 exclusion, case 1112121211212131131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7074598945. (D_20-3486784401)*n <= 7074598945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7074598945. -/
theorem prefix20_excl_1112121211212131131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7074598945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7074598945 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7074598945 R n hRn hbound
-- Prefix-20 exclusion, case 1112121211312112122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7380226081. (D_20-3486784401)*n <= 7380226081 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7380226081. -/
theorem prefix20_excl_1112121211312112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7380226081) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7380226081 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7380226081 R n hRn hbound
-- Prefix-20 exclusion, case 1112121212111111211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5838745633. (D_20-3486784401)*n <= 5838745633 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5838745633. -/
theorem prefix20_excl_1112121212111111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5838745633) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5838745633 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5838745633 R n hRn hbound
-- Prefix-20 exclusion, case 1112121222111112112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7161315361. (D_20-3486784401)*n <= 7161315361 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7161315361. -/
theorem prefix20_excl_1112121222111112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7161315361) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7161315361 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7161315361 R n hRn hbound
-- Prefix-20 exclusion, case 1112121231112111121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8098816033. (D_20-3486784401)*n <= 8098816033 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8098816033. -/
theorem prefix20_excl_1112121231112111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8098816033) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8098816033 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8098816033 R n hRn hbound
-- Prefix-20 exclusion, case 1112121311111111131 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6466476065. (D_20-3486784401)*n <= 6466476065 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6466476065. -/
theorem prefix20_excl_1112121311111111131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6466476065) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6466476065 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6466476065 R n hRn hbound
-- Prefix-20 exclusion, case 1112121311231121121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10731526177. (D_20-3486784401)*n <= 10731526177 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10731526177. -/
theorem prefix20_excl_1112121311231121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10731526177) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10731526177 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10731526177 R n hRn hbound
-- Prefix-20 exclusion, case 1112122111111411111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6205796897. (D_20-3486784401)*n <= 6205796897 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6205796897. -/
theorem prefix20_excl_1112122111111411111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6205796897) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6205796897 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6205796897 R n hRn hbound
-- Prefix-20 exclusion, case 1112122111114111311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7018377761. (D_20-3486784401)*n <= 7018377761 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7018377761. -/
theorem prefix20_excl_1112122111114111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7018377761) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7018377761 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7018377761 R n hRn hbound
-- Prefix-20 exclusion, case 1112122111221112113 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6559937057. (D_20-3486784401)*n <= 6559937057 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6559937057. -/
theorem prefix20_excl_1112122111221112113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6559937057) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6559937057 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6559937057 R n hRn hbound
-- Prefix-20 exclusion, case 1112122111311321132 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=10012406305. (D_20-3486784401)*n <= 10012406305 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10012406305. -/
theorem prefix20_excl_1112122111311321132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10012406305) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10012406305 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10012406305 R n hRn hbound
-- Prefix-20 exclusion, case 1112122121121113114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7604773409. (D_20-3486784401)*n <= 7604773409 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7604773409. -/
theorem prefix20_excl_1112122121121113114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7604773409) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7604773409 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7604773409 R n hRn hbound
-- Prefix-20 exclusion, case 1112122121211311222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8909759009. (D_20-3486784401)*n <= 8909759009 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8909759009. -/
theorem prefix20_excl_1112122121211311222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8909759009) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8909759009 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8909759009 R n hRn hbound
-- Prefix-20 exclusion, case 1112122122212111111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=9599443489. (D_20-3486784401)*n <= 9599443489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9599443489. -/
theorem prefix20_excl_1112122122212111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 9599443489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9599443489 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 9599443489 R n hRn hbound
-- Prefix-20 exclusion, case 1112122212113111211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9564371489. (D_20-3486784401)*n <= 9564371489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9564371489. -/
theorem prefix20_excl_1112122212113111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9564371489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9564371489 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9564371489 R n hRn hbound
-- Prefix-20 exclusion, case 1112123121111231121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10665958945. (D_20-3486784401)*n <= 10665958945 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10665958945. -/
theorem prefix20_excl_1112123121111231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10665958945) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10665958945 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10665958945 R n hRn hbound
-- Prefix-20 exclusion, case 1112131111122112213 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6977307937. (D_20-3486784401)*n <= 6977307937 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6977307937. -/
theorem prefix20_excl_1112131111122112213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6977307937) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6977307937 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6977307937 R n hRn hbound
-- Prefix-20 exclusion, case 1112131112132211213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11635713313. (D_20-3486784401)*n <= 11635713313 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11635713313. -/
theorem prefix20_excl_1112131112132211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11635713313) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11635713313 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11635713313 R n hRn hbound
-- Prefix-20 exclusion, case 1112131122112111411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9327129889. (D_20-3486784401)*n <= 9327129889 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9327129889. -/
theorem prefix20_excl_1112131122112111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9327129889) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9327129889 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9327129889 R n hRn hbound
-- Prefix-20 exclusion, case 1112131212131121221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12707335457. (D_20-3486784401)*n <= 12707335457 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12707335457. -/
theorem prefix20_excl_1112131212131121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12707335457) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12707335457 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12707335457 R n hRn hbound
-- Prefix-20 exclusion, case 1112132111113112121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8878035233. (D_20-3486784401)*n <= 8878035233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8878035233. -/
theorem prefix20_excl_1112132111113112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8878035233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8878035233 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8878035233 R n hRn hbound
-- Prefix-20 exclusion, case 1112132111211211411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9720533281. (D_20-3486784401)*n <= 9720533281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9720533281. -/
theorem prefix20_excl_1112132111211211411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9720533281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9720533281 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9720533281 R n hRn hbound
-- Prefix-20 exclusion, case 1112132112112211232 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11678011681. (D_20-3486784401)*n <= 11678011681 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11678011681. -/
theorem prefix20_excl_1112132112112211232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11678011681) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11678011681 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11678011681 R n hRn hbound
-- Prefix-20 exclusion, case 1112132121111211131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9662722337. (D_20-3486784401)*n <= 9662722337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9662722337. -/
theorem prefix20_excl_1112132121111211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9662722337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9662722337 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9662722337 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111111112122 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5125581409. (D_20-3486784401)*n <= 5125581409 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5125581409. -/
theorem prefix20_excl_1112211111111112122 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5125581409) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5125581409 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5125581409 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111111222232 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5722286689. (D_20-3486784401)*n <= 5722286689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5722286689. -/
theorem prefix20_excl_1112211111111222232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5722286689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5722286689 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5722286689 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111113511111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7906962017. (D_20-3486784401)*n <= 7906962017 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7906962017. -/
theorem prefix20_excl_1112211111113511111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7906962017) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7906962017 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7906962017 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111121111132 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5241203297. (D_20-3486784401)*n <= 5241203297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5241203297. -/
theorem prefix20_excl_1112211111121111132 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5241203297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5241203297 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5241203297 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111211413212 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7580715617. (D_20-3486784401)*n <= 7580715617 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7580715617. -/
theorem prefix20_excl_1112211111211413212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7580715617) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7580715617 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7580715617 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111212211341 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6969461345. (D_20-3486784401)*n <= 6969461345 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6969461345. -/
theorem prefix20_excl_1112211111212211341 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6969461345) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6969461345 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6969461345 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111222111122 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5798693473. (D_20-3486784401)*n <= 5798693473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5798693473. -/
theorem prefix20_excl_1112211111222111122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5798693473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5798693473 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5798693473 R n hRn hbound
-- Prefix-20 exclusion, case 1112211111321114111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6928222817. (D_20-3486784401)*n <= 6928222817 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6928222817. -/
theorem prefix20_excl_1112211111321114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6928222817) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6928222817 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6928222817 R n hRn hbound
-- Prefix-20 exclusion, case 1112211112112114221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6593690209. (D_20-3486784401)*n <= 6593690209 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6593690209. -/
theorem prefix20_excl_1112211112112114221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6593690209) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6593690209 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6593690209 R n hRn hbound
-- Prefix-20 exclusion, case 1112211112212211121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6343850593. (D_20-3486784401)*n <= 6343850593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6343850593. -/
theorem prefix20_excl_1112211112212211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6343850593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6343850593 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6343850593 R n hRn hbound
-- Prefix-20 exclusion, case 1112211113111121111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5913303649. (D_20-3486784401)*n <= 5913303649 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5913303649. -/
theorem prefix20_excl_1112211113111121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5913303649) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5913303649 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5913303649 R n hRn hbound
-- Prefix-20 exclusion, case 1112211121112213231 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7491879521. (D_20-3486784401)*n <= 7491879521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7491879521. -/
theorem prefix20_excl_1112211121112213231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7491879521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7491879521 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7491879521 R n hRn hbound
-- Prefix-20 exclusion, case 1112211121122112231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6723764833. (D_20-3486784401)*n <= 6723764833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6723764833. -/
theorem prefix20_excl_1112211121122112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6723764833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6723764833 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6723764833 R n hRn hbound
-- Prefix-20 exclusion, case 1112211121221111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=6175572577. (D_20-3486784401)*n <= 6175572577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6175572577. -/
theorem prefix20_excl_1112211121221111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 6175572577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6175572577 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 6175572577 R n hRn hbound
-- Prefix-20 exclusion, case 1112211122132211112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9771557473. (D_20-3486784401)*n <= 9771557473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9771557473. -/
theorem prefix20_excl_1112211122132211112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9771557473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9771557473 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9771557473 R n hRn hbound
-- Prefix-20 exclusion, case 1112211131121111312 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6884864609. (D_20-3486784401)*n <= 6884864609 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6884864609. -/
theorem prefix20_excl_1112211131121111312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6884864609) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6884864609 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6884864609 R n hRn hbound
-- Prefix-20 exclusion, case 1112211132112111313 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8536715873. (D_20-3486784401)*n <= 8536715873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8536715873. -/
theorem prefix20_excl_1112211132112111313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8536715873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8536715873 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8536715873 R n hRn hbound
-- Prefix-20 exclusion, case 1112211211112111322 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6035140193. (D_20-3486784401)*n <= 6035140193 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6035140193. -/
theorem prefix20_excl_1112211211112111322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6035140193) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6035140193 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6035140193 R n hRn hbound
-- Prefix-20 exclusion, case 1112211212111131222 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6898257505. (D_20-3486784401)*n <= 6898257505 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6898257505. -/
theorem prefix20_excl_1112211212111131222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6898257505) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6898257505 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6898257505 R n hRn hbound
-- Prefix-20 exclusion, case 1112211213121112115 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9161363041. (D_20-3486784401)*n <= 9161363041 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9161363041. -/
theorem prefix20_excl_1112211213121112115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9161363041) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9161363041 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9161363041 R n hRn hbound
-- Prefix-20 exclusion, case 1112211222111212131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8422153825. (D_20-3486784401)*n <= 8422153825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8422153825. -/
theorem prefix20_excl_1112211222111212131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8422153825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8422153825 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8422153825 R n hRn hbound
-- Prefix-20 exclusion, case 1112212111111321311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6862655585. (D_20-3486784401)*n <= 6862655585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6862655585. -/
theorem prefix20_excl_1112212111111321311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6862655585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6862655585 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6862655585 R n hRn hbound
-- Prefix-20 exclusion, case 1112212111311111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=6844059745. (D_20-3486784401)*n <= 6844059745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6844059745. -/
theorem prefix20_excl_1112212111311111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 6844059745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6844059745 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 6844059745 R n hRn hbound
-- Prefix-20 exclusion, case 1112212112111231121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7382954081. (D_20-3486784401)*n <= 7382954081 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7382954081. -/
theorem prefix20_excl_1112212112111231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7382954081) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7382954081 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7382954081 R n hRn hbound
-- Prefix-20 exclusion, case 1112212112222211122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10909806689. (D_20-3486784401)*n <= 10909806689 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10909806689. -/
theorem prefix20_excl_1112212112222211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10909806689) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10909806689 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10909806689 R n hRn hbound
-- Prefix-20 exclusion, case 1112212121211111311 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7486242913. (D_20-3486784401)*n <= 7486242913 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7486242913. -/
theorem prefix20_excl_1112212121211111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7486242913) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7486242913 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7486242913 R n hRn hbound
-- Prefix-20 exclusion, case 1112212122211112311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=10054975585. (D_20-3486784401)*n <= 10054975585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10054975585. -/
theorem prefix20_excl_1112212122211112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10054975585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10054975585 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10054975585 R n hRn hbound
-- Prefix-20 exclusion, case 1112212131111111213 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8233738337. (D_20-3486784401)*n <= 8233738337 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8233738337. -/
theorem prefix20_excl_1112212131111111213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8233738337) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8233738337 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8233738337 R n hRn hbound
-- Prefix-20 exclusion, case 1112212211222112111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=10061142113. (D_20-3486784401)*n <= 10061142113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10061142113. -/
theorem prefix20_excl_1112212211222112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10061142113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10061142113 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10061142113 R n hRn hbound
-- Prefix-20 exclusion, case 1112213111211141112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9837124705. (D_20-3486784401)*n <= 9837124705 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9837124705. -/
theorem prefix20_excl_1112213111211141112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9837124705) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9837124705 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9837124705 R n hRn hbound
-- Prefix-20 exclusion, case 1112213112211222111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=12405857377. (D_20-3486784401)*n <= 12405857377 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12405857377. -/
theorem prefix20_excl_1112213112211222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 12405857377) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12405857377 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 12405857377 R n hRn hbound
-- Prefix-20 exclusion, case 1112221111112311211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7127212897. (D_20-3486784401)*n <= 7127212897 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7127212897. -/
theorem prefix20_excl_1112221111112311211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7127212897) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7127212897 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7127212897 R n hRn hbound
-- Prefix-20 exclusion, case 1112221111122214112 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9311888225. (D_20-3486784401)*n <= 9311888225 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9311888225. -/
theorem prefix20_excl_1112221111122214112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9311888225) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9311888225 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9311888225 R n hRn hbound
-- Prefix-20 exclusion, case 1112221112111222111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7453459297. (D_20-3486784401)*n <= 7453459297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7453459297. -/
theorem prefix20_excl_1112221112111222111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7453459297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7453459297 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7453459297 R n hRn hbound
-- Prefix-20 exclusion, case 1112221112222111211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9638134625. (D_20-3486784401)*n <= 9638134625 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9638134625. -/
theorem prefix20_excl_1112221112222111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9638134625) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9638134625 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9638134625 R n hRn hbound
-- Prefix-20 exclusion, case 1112221121114121112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9935475553. (D_20-3486784401)*n <= 9935475553 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9935475553. -/
theorem prefix20_excl_1112221121114121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9935475553) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9935475553 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9935475553 R n hRn hbound
-- Prefix-20 exclusion, case 1112222111132121111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=11138232161. (D_20-3486784401)*n <= 11138232161 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11138232161. -/
theorem prefix20_excl_1112222111132121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 11138232161) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11138232161 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 11138232161 R n hRn hbound
-- Prefix-20 exclusion, case 1112222121121211311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=11848535905. (D_20-3486784401)*n <= 11848535905 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11848535905. -/
theorem prefix20_excl_1112222121121211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 11848535905) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11848535905 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 11848535905 R n hRn hbound
-- Prefix-20 exclusion, case 1113111111111133213 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6196983745. (D_20-3486784401)*n <= 6196983745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6196983745. -/
theorem prefix20_excl_1113111111111133213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6196983745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6196983745 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6196983745 R n hRn hbound
-- Prefix-20 exclusion, case 1113111111111215121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6271367105. (D_20-3486784401)*n <= 6271367105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6271367105. -/
theorem prefix20_excl_1113111111111215121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6271367105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6271367105 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6271367105 R n hRn hbound
-- Prefix-20 exclusion, case 1113111111121411141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6849476545. (D_20-3486784401)*n <= 6849476545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6849476545. -/
theorem prefix20_excl_1113111111121411141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6849476545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6849476545 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6849476545 R n hRn hbound
-- Prefix-20 exclusion, case 1113111111124111221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6923859905. (D_20-3486784401)*n <= 6923859905 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6923859905. -/
theorem prefix20_excl_1113111111124111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6923859905) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6923859905 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6923859905 R n hRn hbound
-- Prefix-20 exclusion, case 1113111111143212111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10376329153. (D_20-3486784401)*n <= 10376329153 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10376329153. -/
theorem prefix20_excl_1113111111143212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10376329153) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10376329153 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10376329153 R n hRn hbound
-- Prefix-20 exclusion, case 1113111111212111111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5840820161. (D_20-3486784401)*n <= 5840820161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5840820161. -/
theorem prefix20_excl_1113111111212111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5840820161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5840820161 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5840820161 R n hRn hbound
-- Prefix-20 exclusion, case 1113111111312311112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7402919873. (D_20-3486784401)*n <= 7402919873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7402919873. -/
theorem prefix20_excl_1113111111312311112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7402919873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7402919873 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7402919873 R n hRn hbound
-- Prefix-20 exclusion, case 1113111112111112211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5860427713. (D_20-3486784401)*n <= 5860427713 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5860427713. -/
theorem prefix20_excl_1113111112111112211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5860427713) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5860427713 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5860427713 R n hRn hbound
-- Prefix-20 exclusion, case 1113111112121111232 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6225889217. (D_20-3486784401)*n <= 6225889217 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6225889217. -/
theorem prefix20_excl_1113111112121111232 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6225889217) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6225889217 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6225889217 R n hRn hbound
-- Prefix-20 exclusion, case 1113111121111124212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6892834753. (D_20-3486784401)*n <= 6892834753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6892834753. -/
theorem prefix20_excl_1113111121111124212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6892834753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6892834753 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6892834753 R n hRn hbound
-- Prefix-20 exclusion, case 1113111121112111311 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6161911745. (D_20-3486784401)*n <= 6161911745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6161911745. -/
theorem prefix20_excl_1113111121112111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6161911745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6161911745 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6161911745 R n hRn hbound
-- Prefix-20 exclusion, case 1113111121141113211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8809074625. (D_20-3486784401)*n <= 8809074625 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8809074625. -/
theorem prefix20_excl_1113111121141113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8809074625) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8809074625 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8809074625 R n hRn hbound
-- Prefix-20 exclusion, case 1113111121212411123 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=10072821697. (D_20-3486784401)*n <= 10072821697 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10072821697. -/
theorem prefix20_excl_1113111121212411123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10072821697) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10072821697 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10072821697 R n hRn hbound
-- Prefix-20 exclusion, case 1113111122111131412 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8098770881. (D_20-3486784401)*n <= 8098770881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8098770881. -/
theorem prefix20_excl_1113111122111131412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8098770881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8098770881 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8098770881 R n hRn hbound
-- Prefix-20 exclusion, case 1113111123121112211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8751263681. (D_20-3486784401)*n <= 8751263681 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8751263681. -/
theorem prefix20_excl_1113111123121112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8751263681) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8751263681 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8751263681 R n hRn hbound
-- Prefix-20 exclusion, case 1113111211111113113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6241401793. (D_20-3486784401)*n <= 6241401793 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6241401793. -/
theorem prefix20_excl_1113111211111113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6241401793) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6241401793 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6241401793 R n hRn hbound
-- Prefix-20 exclusion, case 1113111211121112121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6405536705. (D_20-3486784401)*n <= 6405536705 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6405536705. -/
theorem prefix20_excl_1113111211121112121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6405536705) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6405536705 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6405536705 R n hRn hbound
-- Prefix-20 exclusion, case 1113111211211323112 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9272622017. (D_20-3486784401)*n <= 9272622017 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9272622017. -/
theorem prefix20_excl_1113111211211323112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9272622017) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9272622017 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9272622017 R n hRn hbound
-- Prefix-20 exclusion, case 1113111212212121131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8677940161. (D_20-3486784401)*n <= 8677940161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8677940161. -/
theorem prefix20_excl_1113111212212121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8677940161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8677940161 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8677940161 R n hRn hbound
-- Prefix-20 exclusion, case 1113111311212114111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10245194689. (D_20-3486784401)*n <= 10245194689 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10245194689. -/
theorem prefix20_excl_1113111311212114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10245194689) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10245194689 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10245194689 R n hRn hbound
-- Prefix-20 exclusion, case 1113111311312211114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=12467061697. (D_20-3486784401)*n <= 12467061697 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12467061697. -/
theorem prefix20_excl_1113111311312211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 12467061697) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12467061697 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 12467061697 R n hRn hbound
-- Prefix-20 exclusion, case 1113111321112112133 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=10724254657. (D_20-3486784401)*n <= 10724254657 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10724254657. -/
theorem prefix20_excl_1113111321112112133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10724254657) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10724254657 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10724254657 R n hRn hbound
-- Prefix-20 exclusion, case 1113112111112141112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7337352641. (D_20-3486784401)*n <= 7337352641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7337352641. -/
theorem prefix20_excl_1113112111112141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7337352641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7337352641 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7337352641 R n hRn hbound
-- Prefix-20 exclusion, case 1113112111212111124 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7221730753. (D_20-3486784401)*n <= 7221730753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7221730753. -/
theorem prefix20_excl_1113112111212111124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7221730753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7221730753 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7221730753 R n hRn hbound
-- Prefix-20 exclusion, case 1113112112111112431 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8468905409. (D_20-3486784401)*n <= 8468905409 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8468905409. -/
theorem prefix20_excl_1113112112111112431 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8468905409) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8468905409 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8468905409 R n hRn hbound
-- Prefix-20 exclusion, case 1113112121112111212 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7461260737. (D_20-3486784401)*n <= 7461260737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7461260737. -/
theorem prefix20_excl_1113112121112111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7461260737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7461260737 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7461260737 R n hRn hbound
-- Prefix-20 exclusion, case 1113112211121112213 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8351163841. (D_20-3486784401)*n <= 8351163841 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8351163841. -/
theorem prefix20_excl_1113112211121112213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8351163841) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8351163841 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8351163841 R n hRn hbound
-- Prefix-20 exclusion, case 1113113112111112141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9659328961. (D_20-3486784401)*n <= 9659328961 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9659328961. -/
theorem prefix20_excl_1113113112111112141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9659328961) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9659328961 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9659328961 R n hRn hbound
-- Prefix-20 exclusion, case 1113121111111131243 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8407216321. (D_20-3486784401)*n <= 8407216321 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8407216321. -/
theorem prefix20_excl_1113121111111131243 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8407216321) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8407216321 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8407216321 R n hRn hbound
-- Prefix-20 exclusion, case 1113121111211121112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7210578113. (D_20-3486784401)*n <= 7210578113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7210578113. -/
theorem prefix20_excl_1113121111211121112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7210578113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7210578113 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7210578113 R n hRn hbound
-- Prefix-20 exclusion, case 1113121112121112111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7793938625. (D_20-3486784401)*n <= 7793938625 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7793938625. -/
theorem prefix20_excl_1113121112121112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7793938625) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7793938625 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7793938625 R n hRn hbound
-- Prefix-20 exclusion, case 1113121211121111143 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8958539969. (D_20-3486784401)*n <= 8958539969 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8958539969. -/
theorem prefix20_excl_1113121211121111143 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8958539969) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8958539969 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8958539969 R n hRn hbound
-- Prefix-20 exclusion, case 1113121211321113111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=13022263489. (D_20-3486784401)*n <= 13022263489 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>13022263489. -/
theorem prefix20_excl_1113121211321113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 13022263489) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 13022263489 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 13022263489 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111111111111 with a20>=13 (run 717): P_20=3486784401, D_20=2^(20+a)>=8589934592, S_20=4517808553. (D_20-3486784401)*n <= 4517808553 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4517808553. -/
theorem prefix20_excl_1121111111111111111 (a R n : Nat) (ha : 13 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (20 + a) - 3486784401) * n <= 4517808553) := by
  have hD : (8589934592 : Nat) <= 2 ^ (20 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (20 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 20 + a)
  have hd : 5103150191 <= 2 ^ (20 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (20 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4517808553 < (2 ^ (20 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (20 + a)) 4517808553 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111111133213 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=4841884073. (D_20-3486784401)*n <= 4841884073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4841884073. -/
theorem prefix20_excl_1121111111111133213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 4841884073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4841884073 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 4841884073 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111111215121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4879075753. (D_20-3486784401)*n <= 4879075753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4879075753. -/
theorem prefix20_excl_1121111111111215121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4879075753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4879075753 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4879075753 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111112211112 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4599318953. (D_20-3486784401)*n <= 4599318953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4599318953. -/
theorem prefix20_excl_1121111111112211112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4599318953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4599318953 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4599318953 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111113122411 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5300324777. (D_20-3486784401)*n <= 5300324777 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5300324777. -/
theorem prefix20_excl_1121111111113122411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5300324777) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5300324777 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5300324777 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111121125111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5108296105. (D_20-3486784401)*n <= 5108296105 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5108296105. -/
theorem prefix20_excl_1121111111121125111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5108296105) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5108296105 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5108296105 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111121411141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5168130473. (D_20-3486784401)*n <= 5168130473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5168130473. -/
theorem prefix20_excl_1121111111121411141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5168130473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5168130473 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5168130473 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111124111221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5205322153. (D_20-3486784401)*n <= 5205322153 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5205322153. -/
theorem prefix20_excl_1121111111124111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5205322153) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5205322153 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5205322153 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111143212111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6931556777. (D_20-3486784401)*n <= 6931556777 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6931556777. -/
theorem prefix20_excl_1121111111143212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6931556777) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6931556777 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6931556777 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111151112114 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5663762857. (D_20-3486784401)*n <= 5663762857 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5663762857. -/
theorem prefix20_excl_1121111111151112114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5663762857) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5663762857 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5663762857 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111211231232 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5271419305. (D_20-3486784401)*n <= 5271419305 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5271419305. -/
theorem prefix20_excl_1121111111211231232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5271419305) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5271419305 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5271419305 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111212111111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=4663802281. (D_20-3486784401)*n <= 4663802281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4663802281. -/
theorem prefix20_excl_1121111111212111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 4663802281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4663802281 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 4663802281 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111213211111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4973066665. (D_20-3486784401)*n <= 4973066665 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4973066665. -/
theorem prefix20_excl_1121111111213211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4973066665) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4973066665 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4973066665 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111231111222 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5021579689. (D_20-3486784401)*n <= 5021579689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5021579689. -/
theorem prefix20_excl_1121111111231111222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5021579689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5021579689 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5021579689 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111312311112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5444852137. (D_20-3486784401)*n <= 5444852137 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5444852137. -/
theorem prefix20_excl_1121111111312311112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5444852137) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5444852137 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5444852137 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111322212121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6018914729. (D_20-3486784401)*n <= 6018914729 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6018914729. -/
theorem prefix20_excl_1121111111322212121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6018914729) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6018914729 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6018914729 R n hRn hbound
-- Prefix-20 exclusion, case 1121111111511113112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6171728297. (D_20-3486784401)*n <= 6171728297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6171728297. -/
theorem prefix20_excl_1121111111511113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6171728297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6171728297 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6171728297 R n hRn hbound
-- Prefix-20 exclusion, case 1121111112111112211 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=4673606057. (D_20-3486784401)*n <= 4673606057 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4673606057. -/
theorem prefix20_excl_1121111112111112211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 4673606057) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4673606057 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 4673606057 R n hRn hbound
-- Prefix-20 exclusion, case 1121111112111321331 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5620404649. (D_20-3486784401)*n <= 5620404649 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5620404649. -/
theorem prefix20_excl_1121111112111321331 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5620404649) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5620404649 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5620404649 R n hRn hbound
-- Prefix-20 exclusion, case 1121111112121111232 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=4856336809. (D_20-3486784401)*n <= 4856336809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4856336809. -/
theorem prefix20_excl_1121111112121111232 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 4856336809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4856336809 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 4856336809 R n hRn hbound
-- Prefix-20 exclusion, case 1121111112311111111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5107790249. (D_20-3486784401)*n <= 5107790249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5107790249. -/
theorem prefix20_excl_1121111112311111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5107790249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5107790249 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5107790249 R n hRn hbound
-- Prefix-20 exclusion, case 1121111113111231141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5880553897. (D_20-3486784401)*n <= 5880553897 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5880553897. -/
theorem prefix20_excl_1121111113111231141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5880553897) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5880553897 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5880553897 R n hRn hbound
-- Prefix-20 exclusion, case 1121111113131111412 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6186181033. (D_20-3486784401)*n <= 6186181033 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6186181033. -/
theorem prefix20_excl_1121111113131111412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6186181033) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6186181033 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6186181033 R n hRn hbound
-- Prefix-20 exclusion, case 1121111113222211111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6838673833. (D_20-3486784401)*n <= 6838673833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6838673833. -/
theorem prefix20_excl_1121111113222211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6838673833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6838673833 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6838673833 R n hRn hbound
-- Prefix-20 exclusion, case 1121111115111111223 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6665241001. (D_20-3486784401)*n <= 6665241001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6665241001. -/
theorem prefix20_excl_1121111115111111223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6665241001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6665241001 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6665241001 R n hRn hbound
-- Prefix-20 exclusion, case 1121111121111124212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5189809577. (D_20-3486784401)*n <= 5189809577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5189809577. -/
theorem prefix20_excl_1121111121111124212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5189809577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5189809577 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5189809577 R n hRn hbound
-- Prefix-20 exclusion, case 1121111121112111311 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4824348073. (D_20-3486784401)*n <= 4824348073 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4824348073. -/
theorem prefix20_excl_1121111121112111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4824348073) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4824348073 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4824348073 R n hRn hbound
-- Prefix-20 exclusion, case 1121111121113231142 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=7448868265. (D_20-3486784401)*n <= 7448868265 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7448868265. -/
theorem prefix20_excl_1121111121113231142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 7448868265) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7448868265 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 7448868265 R n hRn hbound
-- Prefix-20 exclusion, case 1121111121141113211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6147929513. (D_20-3486784401)*n <= 6147929513 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6147929513. -/
theorem prefix20_excl_1121111121141113211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6147929513) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6147929513 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6147929513 R n hRn hbound
-- Prefix-20 exclusion, case 1121111121212411123 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6779803049. (D_20-3486784401)*n <= 6779803049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6779803049. -/
theorem prefix20_excl_1121111121212411123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6779803049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6779803049 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6779803049 R n hRn hbound
-- Prefix-20 exclusion, case 1121111121411123112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6969808297. (D_20-3486784401)*n <= 6969808297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6969808297. -/
theorem prefix20_excl_1121111121411123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6969808297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6969808297 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6969808297 R n hRn hbound
-- Prefix-20 exclusion, case 1121111122111131412 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5792777641. (D_20-3486784401)*n <= 5792777641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5792777641. -/
theorem prefix20_excl_1121111122111131412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5792777641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5792777641 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5792777641 R n hRn hbound
-- Prefix-20 exclusion, case 1121111123121112211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6119024041. (D_20-3486784401)*n <= 6119024041 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6119024041. -/
theorem prefix20_excl_1121111123121112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6119024041) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6119024041 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6119024041 R n hRn hbound
-- Prefix-20 exclusion, case 1121111131311133113 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9102839209. (D_20-3486784401)*n <= 9102839209 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9102839209. -/
theorem prefix20_excl_1121111131311133113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9102839209) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9102839209 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9102839209 R n hRn hbound
-- Prefix-20 exclusion, case 1121111211111113113 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=4864093097. (D_20-3486784401)*n <= 4864093097 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4864093097. -/
theorem prefix20_excl_1121111211111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 4864093097) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4864093097 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 4864093097 R n hRn hbound
-- Prefix-20 exclusion, case 1121111211111313121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5206911913. (D_20-3486784401)*n <= 5206911913 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5206911913. -/
theorem prefix20_excl_1121111211111313121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5206911913) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5206911913 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5206911913 R n hRn hbound
-- Prefix-20 exclusion, case 1121111211112421112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5975026601. (D_20-3486784401)*n <= 5975026601 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5975026601. -/
theorem prefix20_excl_1121111211112421112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5975026601) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5975026601 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5975026601 R n hRn hbound
-- Prefix-20 exclusion, case 1121111211121112121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=4946160553. (D_20-3486784401)*n <= 4946160553 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>4946160553. -/
theorem prefix20_excl_1121111211121112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 4946160553) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 4946160553 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 4946160553 R n hRn hbound
-- Prefix-20 exclusion, case 1121111211211323112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6379703209. (D_20-3486784401)*n <= 6379703209 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6379703209. -/
theorem prefix20_excl_1121111211211323112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6379703209) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6379703209 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6379703209 R n hRn hbound
-- Prefix-20 exclusion, case 1121111211311121221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5533158313. (D_20-3486784401)*n <= 5533158313 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5533158313. -/
theorem prefix20_excl_1121111211311121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5533158313) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5533158313 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5533158313 R n hRn hbound
-- Prefix-20 exclusion, case 1121111212111211314 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5467061161. (D_20-3486784401)*n <= 5467061161 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5467061161. -/
theorem prefix20_excl_1121111212111211314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5467061161) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5467061161 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5467061161 R n hRn hbound
-- Prefix-20 exclusion, case 1121111212212121131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6082362281. (D_20-3486784401)*n <= 6082362281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6082362281. -/
theorem prefix20_excl_1121111212212121131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6082362281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6082362281 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6082362281 R n hRn hbound
-- Prefix-20 exclusion, case 1121111212312122221 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8803908521. (D_20-3486784401)*n <= 8803908521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8803908521. -/
theorem prefix20_excl_1121111212312122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8803908521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8803908521 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8803908521 R n hRn hbound
-- Prefix-20 exclusion, case 1121111214111322111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9472973737. (D_20-3486784401)*n <= 9472973737 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9472973737. -/
theorem prefix20_excl_1121111214111322111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9472973737) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9472973737 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9472973737 R n hRn hbound
-- Prefix-20 exclusion, case 1121111221111333113 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8512734121. (D_20-3486784401)*n <= 8512734121 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8512734121. -/
theorem prefix20_excl_1121111221111333113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8512734121) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8512734121 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8512734121 R n hRn hbound
-- Prefix-20 exclusion, case 1121111221211124121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6860882857. (D_20-3486784401)*n <= 6860882857 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6860882857. -/
theorem prefix20_excl_1121111221211124121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6860882857) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6860882857 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6860882857 R n hRn hbound
-- Prefix-20 exclusion, case 1121111223112112122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7686808489. (D_20-3486784401)*n <= 7686808489 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7686808489. -/
theorem prefix20_excl_1121111223112112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7686808489) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7686808489 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7686808489 R n hRn hbound
-- Prefix-20 exclusion, case 1121111241111112112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7467897769. (D_20-3486784401)*n <= 7467897769 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7467897769. -/
theorem prefix20_excl_1121111241111112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7467897769) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7467897769 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7467897769 R n hRn hbound
-- Prefix-20 exclusion, case 1121111311111212222 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5713817513. (D_20-3486784401)*n <= 5713817513 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5713817513. -/
theorem prefix20_excl_1121111311111212222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5713817513) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5713817513 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5713817513 R n hRn hbound
-- Prefix-20 exclusion, case 1121111311131211241 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7630057385. (D_20-3486784401)*n <= 7630057385 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7630057385. -/
theorem prefix20_excl_1121111311131211241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7630057385) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7630057385 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7630057385 R n hRn hbound
-- Prefix-20 exclusion, case 1121111311212114111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6865989545. (D_20-3486784401)*n <= 6865989545 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6865989545. -/
theorem prefix20_excl_1121111311212114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6865989545) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6865989545 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6865989545 R n hRn hbound
-- Prefix-20 exclusion, case 1121111311312211114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7976923049. (D_20-3486784401)*n <= 7976923049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7976923049. -/
theorem prefix20_excl_1121111311312211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7976923049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7976923049 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7976923049 R n hRn hbound
-- Prefix-20 exclusion, case 1121111321112112133 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7105519529. (D_20-3486784401)*n <= 7105519529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7105519529. -/
theorem prefix20_excl_1121111321112112133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7105519529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7105519529 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7105519529 R n hRn hbound
-- Prefix-20 exclusion, case 1121112111111136122 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8327666857. (D_20-3486784401)*n <= 8327666857 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8327666857. -/
theorem prefix20_excl_1121112111111136122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8327666857) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8327666857 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8327666857 R n hRn hbound
-- Prefix-20 exclusion, case 1121112111112141112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5412068521. (D_20-3486784401)*n <= 5412068521 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5412068521. -/
theorem prefix20_excl_1121112111112141112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5412068521) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5412068521 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5412068521 R n hRn hbound
-- Prefix-20 exclusion, case 1121112111131231112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6138944681. (D_20-3486784401)*n <= 6138944681 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6138944681. -/
theorem prefix20_excl_1121112111131231112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6138944681) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6138944681 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6138944681 R n hRn hbound
-- Prefix-20 exclusion, case 1121112111212111124 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5354257577. (D_20-3486784401)*n <= 5354257577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5354257577. -/
theorem prefix20_excl_1121112111212111124 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5354257577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5354257577 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5354257577 R n hRn hbound
-- Prefix-20 exclusion, case 1121112112111112431 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5977844905. (D_20-3486784401)*n <= 5977844905 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5977844905. -/
theorem prefix20_excl_1121112112111112431 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5977844905) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5977844905 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5977844905 R n hRn hbound
-- Prefix-20 exclusion, case 1121112121112111212 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5474022569. (D_20-3486784401)*n <= 5474022569 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5474022569. -/
theorem prefix20_excl_1121112121112111212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5474022569) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5474022569 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5474022569 R n hRn hbound
-- Prefix-20 exclusion, case 1121112122111133211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7545099433. (D_20-3486784401)*n <= 7545099433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7545099433. -/
theorem prefix20_excl_1121112122111133211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7545099433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7545099433 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7545099433 R n hRn hbound
-- Prefix-20 exclusion, case 1121112123121111231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8197592233. (D_20-3486784401)*n <= 8197592233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8197592233. -/
theorem prefix20_excl_1121112123121111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8197592233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8197592233 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8197592233 R n hRn hbound
-- Prefix-20 exclusion, case 1121112132111211211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7458383017. (D_20-3486784401)*n <= 7458383017 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7458383017. -/
theorem prefix20_excl_1121112132111211211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7458383017) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7458383017 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7458383017 R n hRn hbound
-- Prefix-20 exclusion, case 1121112211111113511 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6761472169. (D_20-3486784401)*n <= 6761472169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6761472169. -/
theorem prefix20_excl_1121112211111113511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6761472169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6761472169 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6761472169 R n hRn hbound
-- Prefix-20 exclusion, case 1121112211121112213 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5918974121. (D_20-3486784401)*n <= 5918974121 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5918974121. -/
theorem prefix20_excl_1121112211121112213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5918974121) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5918974121 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5918974121 R n hRn hbound
-- Prefix-20 exclusion, case 1121112211232113121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10403946665. (D_20-3486784401)*n <= 10403946665 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10403946665. -/
theorem prefix20_excl_1121112211232113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10403946665) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10403946665 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10403946665 R n hRn hbound
-- Prefix-20 exclusion, case 1121112212111211121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6155468969. (D_20-3486784401)*n <= 6155468969 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6155468969. -/
theorem prefix20_excl_1121112212111211121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6155468969) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6155468969 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6155468969 R n hRn hbound
-- Prefix-20 exclusion, case 1121112231121211112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9206296745. (D_20-3486784401)*n <= 9206296745 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9206296745. -/
theorem prefix20_excl_1121112231121211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9206296745) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9206296745 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9206296745 R n hRn hbound
-- Prefix-20 exclusion, case 1121112311212111113 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7812475049. (D_20-3486784401)*n <= 7812475049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7812475049. -/
theorem prefix20_excl_1121112311212111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7812475049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7812475049 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7812475049 R n hRn hbound
-- Prefix-20 exclusion, case 1121112321112111411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9633712297. (D_20-3486784401)*n <= 9633712297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9633712297. -/
theorem prefix20_excl_1121112321112111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9633712297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9633712297 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9633712297 R n hRn hbound
-- Prefix-20 exclusion, case 1121113111212111211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6399623849. (D_20-3486784401)*n <= 6399623849 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6399623849. -/
theorem prefix20_excl_1121113111212111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6399623849) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6399623849 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6399623849 R n hRn hbound
-- Prefix-20 exclusion, case 1121113111241111112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9009595049. (D_20-3486784401)*n <= 9009595049 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9009595049. -/
theorem prefix20_excl_1121113111241111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9009595049) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9009595049 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9009595049 R n hRn hbound
-- Prefix-20 exclusion, case 1121113112111112141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6573056681. (D_20-3486784401)*n <= 6573056681 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6573056681. -/
theorem prefix20_excl_1121113112111112141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6573056681) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6573056681 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6573056681 R n hRn hbound
-- Prefix-20 exclusion, case 1121113112321112111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=10293961385. (D_20-3486784401)*n <= 10293961385 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10293961385. -/
theorem prefix20_excl_1121113112321112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10293961385) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10293961385 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10293961385 R n hRn hbound
-- Prefix-20 exclusion, case 1121113121112111113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6773371561. (D_20-3486784401)*n <= 6773371561 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6773371561. -/
theorem prefix20_excl_1121113121112111113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6773371561) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6773371561 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6773371561 R n hRn hbound
-- Prefix-20 exclusion, case 1121114111112133121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10600648361. (D_20-3486784401)*n <= 10600648361 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10600648361. -/
theorem prefix20_excl_1121114111112133121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10600648361) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10600648361 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10600648361 R n hRn hbound
-- Prefix-20 exclusion, case 1121114112111113222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9642528425. (D_20-3486784401)*n <= 9642528425 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9642528425. -/
theorem prefix20_excl_1121114112111113222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9642528425) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9642528425 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9642528425 R n hRn hbound
-- Prefix-20 exclusion, case 1121121111111131243 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=5947000361. (D_20-3486784401)*n <= 5947000361 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5947000361. -/
theorem prefix20_excl_1121121111111131243 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 5947000361) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5947000361 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 5947000361 R n hRn hbound
-- Prefix-20 exclusion, case 1121121111111212411 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5484512809. (D_20-3486784401)*n <= 5484512809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5484512809. -/
theorem prefix20_excl_1121121111111212411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5484512809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5484512809 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5484512809 R n hRn hbound
-- Prefix-20 exclusion, case 1121121111112132121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5581538857. (D_20-3486784401)*n <= 5581538857 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5581538857. -/
theorem prefix20_excl_1121121111112132121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5581538857) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5581538857 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5581538857 R n hRn hbound
-- Prefix-20 exclusion, case 1121121111124312111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9358231081. (D_20-3486784401)*n <= 9358231081 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9358231081. -/
theorem prefix20_excl_1121121111124312111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9358231081) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9358231081 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9358231081 R n hRn hbound
-- Prefix-20 exclusion, case 1121121111211121112 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5348681257. (D_20-3486784401)*n <= 5348681257 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5348681257. -/
theorem prefix20_excl_1121121111211121112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5348681257) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5348681257 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5348681257 R n hRn hbound
-- Prefix-20 exclusion, case 1121121111212113112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5657945641. (D_20-3486784401)*n <= 5657945641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5657945641. -/
theorem prefix20_excl_1121121111212113112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5657945641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5657945641 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5657945641 R n hRn hbound
-- Prefix-20 exclusion, case 1121121112111113124 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5744662057. (D_20-3486784401)*n <= 5744662057 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5744662057. -/
theorem prefix20_excl_1121121112111113124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5744662057) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5744662057 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5744662057 R n hRn hbound
-- Prefix-20 exclusion, case 1121121112121112111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5640361513. (D_20-3486784401)*n <= 5640361513 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5640361513. -/
theorem prefix20_excl_1121121112121112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5640361513) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5640361513 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5640361513 R n hRn hbound
-- Prefix-20 exclusion, case 1121121121112112431 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7254105641. (D_20-3486784401)*n <= 7254105641 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7254105641. -/
theorem prefix20_excl_1121121121112112431 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7254105641) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7254105641 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7254105641 R n hRn hbound
-- Prefix-20 exclusion, case 1121121121212222111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7406919209. (D_20-3486784401)*n <= 7406919209 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7406919209. -/
theorem prefix20_excl_1121121121212222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7406919209) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7406919209 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7406919209 R n hRn hbound
-- Prefix-20 exclusion, case 1121121122111125112 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8385658409. (D_20-3486784401)*n <= 8385658409 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8385658409. -/
theorem prefix20_excl_1121121122111125112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8385658409) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8385658409 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8385658409 R n hRn hbound
-- Prefix-20 exclusion, case 1121121211111112121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5722982953. (D_20-3486784401)*n <= 5722982953 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5722982953. -/
theorem prefix20_excl_1121121211111112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5722982953) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5722982953 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5722982953 R n hRn hbound
-- Prefix-20 exclusion, case 1121121211121111143 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6222662185. (D_20-3486784401)*n <= 6222662185 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6222662185. -/
theorem prefix20_excl_1121121211121111143 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6222662185) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6222662185 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6222662185 R n hRn hbound
-- Prefix-20 exclusion, case 1121121211321113111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8254523945. (D_20-3486784401)*n <= 8254523945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8254523945. -/
theorem prefix20_excl_1121121211321113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8254523945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8254523945 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8254523945 R n hRn hbound
-- Prefix-20 exclusion, case 1121121212212211311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8964827689. (D_20-3486784401)*n <= 8964827689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8964827689. -/
theorem prefix20_excl_1121121212212211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8964827689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8964827689 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8964827689 R n hRn hbound
-- Prefix-20 exclusion, case 1121121221221111132 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8225618473. (D_20-3486784401)*n <= 8225618473 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8225618473. -/
theorem prefix20_excl_1121121221221111132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8225618473) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8225618473 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8225618473 R n hRn hbound
-- Prefix-20 exclusion, case 1121121231121111221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8973113897. (D_20-3486784401)*n <= 8973113897 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8973113897. -/
theorem prefix20_excl_1121121231121111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8973113897) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8973113897 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8973113897 R n hRn hbound
-- Prefix-20 exclusion, case 1121122111112121223 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6550498345. (D_20-3486784401)*n <= 6550498345 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6550498345. -/
theorem prefix20_excl_1121122111112121223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6550498345) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6550498345 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6550498345 R n hRn hbound
-- Prefix-20 exclusion, case 1121122111212121212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6971747369. (D_20-3486784401)*n <= 6971747369 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6971747369. -/
theorem prefix20_excl_1121122111212121212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6971747369) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6971747369 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6971747369 R n hRn hbound
-- Prefix-20 exclusion, case 1121122112111111114 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6474091561. (D_20-3486784401)*n <= 6474091561 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6474091561. -/
theorem prefix20_excl_1121122112111111114 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6474091561) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6474091561 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6474091561 R n hRn hbound
-- Prefix-20 exclusion, case 1121122211111111221 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7101821993. (D_20-3486784401)*n <= 7101821993 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7101821993. -/
theorem prefix20_excl_1121122211111111221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7101821993) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7101821993 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7101821993 R n hRn hbound
-- Prefix-20 exclusion, case 1121122212122113111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=11512411177. (D_20-3486784401)*n <= 11512411177 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11512411177. -/
theorem prefix20_excl_1121122212122113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 11512411177) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11512411177 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 11512411177 R n hRn hbound
-- Prefix-20 exclusion, case 1121131111211131112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7027703593. (D_20-3486784401)*n <= 7027703593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7027703593. -/
theorem prefix20_excl_1121131111211131112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7027703593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7027703593 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7027703593 R n hRn hbound
-- Prefix-20 exclusion, case 1121131121111132111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7669886761. (D_20-3486784401)*n <= 7669886761 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7669886761. -/
theorem prefix20_excl_1121131121111132111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7669886761) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7669886761 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7669886761 R n hRn hbound
-- Prefix-20 exclusion, case 1121131122121111123 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9127685929. (D_20-3486784401)*n <= 9127685929 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9127685929. -/
theorem prefix20_excl_1121131122121111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9127685929) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9127685929 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9127685929 R n hRn hbound
-- Prefix-20 exclusion, case 1121131221111221122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9955731241. (D_20-3486784401)*n <= 9955731241 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9955731241. -/
theorem prefix20_excl_1121131221111221122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9955731241) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9955731241 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9955731241 R n hRn hbound
-- Prefix-20 exclusion, case 1121132111111121134 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8678591273. (D_20-3486784401)*n <= 8678591273 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8678591273. -/
theorem prefix20_excl_1121132111111121134 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8678591273) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8678591273 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8678591273 R n hRn hbound
-- Prefix-20 exclusion, case 1121211111111151123 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6134097001. (D_20-3486784401)*n <= 6134097001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6134097001. -/
theorem prefix20_excl_1121211111111151123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6134097001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6134097001 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6134097001 R n hRn hbound
-- Prefix-20 exclusion, case 1121211111111311113 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5589951593. (D_20-3486784401)*n <= 5589951593 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5589951593. -/
theorem prefix20_excl_1121211111111311113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5589951593) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5589951593 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5589951593 R n hRn hbound
-- Prefix-20 exclusion, case 1121211111221311121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6404555881. (D_20-3486784401)*n <= 6404555881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6404555881. -/
theorem prefix20_excl_1121211111221311121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6404555881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6404555881 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6404555881 R n hRn hbound
-- Prefix-20 exclusion, case 1121211112121123122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6699873385. (D_20-3486784401)*n <= 6699873385 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6699873385. -/
theorem prefix20_excl_1121211112121123122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6699873385) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6699873385 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6699873385 R n hRn hbound
-- Prefix-20 exclusion, case 1121211112131231111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7967667305. (D_20-3486784401)*n <= 7967667305 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7967667305. -/
theorem prefix20_excl_1121211112131231111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7967667305) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7967667305 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7967667305 R n hRn hbound
-- Prefix-20 exclusion, case 1121211121121332113 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9745546345. (D_20-3486784401)*n <= 9745546345 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9745546345. -/
theorem prefix20_excl_1121211121121332113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9745546345) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9745546345 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9745546345 R n hRn hbound
-- Prefix-20 exclusion, case 1121211121211131111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6438616169. (D_20-3486784401)*n <= 6438616169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6438616169. -/
theorem prefix20_excl_1121211121211131111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6438616169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6438616169 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6438616169 R n hRn hbound
-- Prefix-20 exclusion, case 1121211122121141111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8229936233. (D_20-3486784401)*n <= 8229936233 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8229936233. -/
theorem prefix20_excl_1121211122121141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8229936233) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8229936233 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8229936233 R n hRn hbound
-- Prefix-20 exclusion, case 1121211122211211331 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8729615465. (D_20-3486784401)*n <= 8729615465 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8729615465. -/
theorem prefix20_excl_1121211122211211331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8729615465) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8729615465 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8729615465 R n hRn hbound
-- Prefix-20 exclusion, case 1121211123122111141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10298989673. (D_20-3486784401)*n <= 10298989673 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10298989673. -/
theorem prefix20_excl_1121211123122111141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10298989673) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10298989673 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10298989673 R n hRn hbound
-- Prefix-20 exclusion, case 1121211131111132123 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7684779113. (D_20-3486784401)*n <= 7684779113 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7684779113. -/
theorem prefix20_excl_1121211131111132123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7684779113) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7684779113 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7684779113 R n hRn hbound
-- Prefix-20 exclusion, case 1121211211113112231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7177873513. (D_20-3486784401)*n <= 7177873513 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7177873513. -/
theorem prefix20_excl_1121211211113112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7177873513) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7177873513 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7177873513 R n hRn hbound
-- Prefix-20 exclusion, case 1121211211211211231 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6793816169. (D_20-3486784401)*n <= 6793816169 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6793816169. -/
theorem prefix20_excl_1121211211211211231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6793816169) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6793816169 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6793816169 R n hRn hbound
-- Prefix-20 exclusion, case 1121211212112211112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7101466729. (D_20-3486784401)*n <= 7101466729 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7101466729. -/
theorem prefix20_excl_1121211212112211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7101466729) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7101466729 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7101466729 R n hRn hbound
-- Prefix-20 exclusion, case 1121211212213211112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10225666153. (D_20-3486784401)*n <= 10225666153 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10225666153. -/
theorem prefix20_excl_1121211212213211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10225666153) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10225666153 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10225666153 R n hRn hbound
-- Prefix-20 exclusion, case 1121211213221212111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=12794398825. (D_20-3486784401)*n <= 12794398825 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12794398825. -/
theorem prefix20_excl_1121211213221212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 12794398825) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12794398825 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 12794398825 R n hRn hbound
-- Prefix-20 exclusion, case 1121211221111211111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=6865573993. (D_20-3486784401)*n <= 6865573993 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6865573993. -/
theorem prefix20_excl_1121211221111211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 6865573993) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6865573993 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 6865573993 R n hRn hbound
-- Prefix-20 exclusion, case 1121211221312113112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=11559557225. (D_20-3486784401)*n <= 11559557225 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11559557225. -/
theorem prefix20_excl_1121211221312113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 11559557225) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11559557225 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 11559557225 R n hRn hbound
-- Prefix-20 exclusion, case 1121211231212111131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10964875369. (D_20-3486784401)*n <= 10964875369 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10964875369. -/
theorem prefix20_excl_1121211231212111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10964875369) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10964875369 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10964875369 R n hRn hbound
-- Prefix-20 exclusion, case 1121211311112221313 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9876680809. (D_20-3486784401)*n <= 9876680809 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9876680809. -/
theorem prefix20_excl_1121211311112221313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9876680809) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9876680809 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9876680809 R n hRn hbound
-- Prefix-20 exclusion, case 1121211311213112121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=10182307945. (D_20-3486784401)*n <= 10182307945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10182307945. -/
theorem prefix20_excl_1121211311213112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10182307945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10182307945 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10182307945 R n hRn hbound
-- Prefix-20 exclusion, case 1121211321113111321 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=11735109737. (D_20-3486784401)*n <= 11735109737 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11735109737. -/
theorem prefix20_excl_1121211321113111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 11735109737) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11735109737 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 11735109737 R n hRn hbound
-- Prefix-20 exclusion, case 1121212111111122141 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6663211625. (D_20-3486784401)*n <= 6663211625 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6663211625. -/
theorem prefix20_excl_1121212111111122141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6663211625) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6663211625 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6663211625 R n hRn hbound
-- Prefix-20 exclusion, case 1121212111211112212 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6741641833. (D_20-3486784401)*n <= 6741641833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6741641833. -/
theorem prefix20_excl_1121212111211112212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6741641833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6741641833 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6741641833 R n hRn hbound
-- Prefix-20 exclusion, case 1121212112121311313 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9942248041. (D_20-3486784401)*n <= 9942248041 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9942248041. -/
theorem prefix20_excl_1121212112121311313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9942248041) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9942248041 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9942248041 R n hRn hbound
-- Prefix-20 exclusion, case 1121212113121121221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9595382377. (D_20-3486784401)*n <= 9595382377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9595382377. -/
theorem prefix20_excl_1121212113121121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9595382377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9595382377 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9595382377 R n hRn hbound
-- Prefix-20 exclusion, case 1121212121111112112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7048280681. (D_20-3486784401)*n <= 7048280681 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7048280681. -/
theorem prefix20_excl_1121212121111112112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7048280681) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7048280681 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7048280681 R n hRn hbound
-- Prefix-20 exclusion, case 1121212212211311111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=11625124457. (D_20-3486784401)*n <= 11625124457 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11625124457. -/
theorem prefix20_excl_1121212212211311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 11625124457) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11625124457 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 11625124457 R n hRn hbound
-- Prefix-20 exclusion, case 1121212221111121124 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9535451753. (D_20-3486784401)*n <= 9535451753 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9535451753. -/
theorem prefix20_excl_1121212221111121124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9535451753) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9535451753 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9535451753 R n hRn hbound
-- Prefix-20 exclusion, case 1121213111111111311 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7989876329. (D_20-3486784401)*n <= 7989876329 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7989876329. -/
theorem prefix20_excl_1121213111111111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7989876329) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7989876329 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7989876329 R n hRn hbound
-- Prefix-20 exclusion, case 1121221111114111111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7598857577. (D_20-3486784401)*n <= 7598857577 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7598857577. -/
theorem prefix20_excl_1121221111114111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7598857577) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7598857577 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7598857577 R n hRn hbound
-- Prefix-20 exclusion, case 1121221112211121133 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8633384297. (D_20-3486784401)*n <= 8633384297 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8633384297. -/
theorem prefix20_excl_1121221112211121133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8633384297) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8633384297 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8633384297 R n hRn hbound
-- Prefix-20 exclusion, case 1121221121111115111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8393854313. (D_20-3486784401)*n <= 8393854313 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8393854313. -/
theorem prefix20_excl_1121221121111115111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8393854313) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8393854313 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8393854313 R n hRn hbound
-- Prefix-20 exclusion, case 1121221211211131141 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10200638825. (D_20-3486784401)*n <= 10200638825 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10200638825. -/
theorem prefix20_excl_1121221211211131141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10200638825) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10200638825 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10200638825 R n hRn hbound
-- Prefix-20 exclusion, case 1121221212113112222 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=12694988137. (D_20-3486784401)*n <= 12694988137 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12694988137. -/
theorem prefix20_excl_1121221212113112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 12694988137) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12694988137 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 12694988137 R n hRn hbound
-- Prefix-20 exclusion, case 1121222111111111111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=8278485353. (D_20-3486784401)*n <= 8278485353 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8278485353. -/
theorem prefix20_excl_1121222111111111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 8278485353) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8278485353 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 8278485353 R n hRn hbound
-- Prefix-20 exclusion, case 1121222111121123112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9865046377. (D_20-3486784401)*n <= 9865046377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9865046377. -/
theorem prefix20_excl_1121222111121123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9865046377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9865046377 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9865046377 R n hRn hbound
-- Prefix-20 exclusion, case 1122111111111111221 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5913653705. (D_20-3486784401)*n <= 5913653705 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5913653705. -/
theorem prefix20_excl_1122111111111111221 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5913653705) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5913653705 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5913653705 R n hRn hbound
-- Prefix-20 exclusion, case 1122111111122121211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6321762761. (D_20-3486784401)*n <= 6321762761 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6321762761. -/
theorem prefix20_excl_1122111111122121211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6321762761) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6321762761 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6321762761 R n hRn hbound
-- Prefix-20 exclusion, case 1122111111213111133 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6782226889. (D_20-3486784401)*n <= 6782226889 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6782226889. -/
theorem prefix20_excl_1122111111213111133 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6782226889) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6782226889 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6782226889 R n hRn hbound
-- Prefix-20 exclusion, case 1122111112133121122 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9858925001. (D_20-3486784401)*n <= 9858925001 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9858925001. -/
theorem prefix20_excl_1122111112133121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9858925001) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9858925001 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9858925001 R n hRn hbound
-- Prefix-20 exclusion, case 1122111112221111221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7021756873. (D_20-3486784401)*n <= 7021756873 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7021756873. -/
theorem prefix20_excl_1122111112221111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7021756873) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7021756873 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7021756873 R n hRn hbound
-- Prefix-20 exclusion, case 1122111121211211213 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6920587721. (D_20-3486784401)*n <= 6920587721 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6920587721. -/
theorem prefix20_excl_1122111121211211213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6920587721) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6920587721 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6920587721 R n hRn hbound
-- Prefix-20 exclusion, case 1122111122112211125 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8436197833. (D_20-3486784401)*n <= 8436197833 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8436197833. -/
theorem prefix20_excl_1122111122112211125 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8436197833) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8436197833 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8436197833 R n hRn hbound
-- Prefix-20 exclusion, case 1122111123111322111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10699303369. (D_20-3486784401)*n <= 10699303369 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10699303369. -/
theorem prefix20_excl_1122111123111322111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10699303369) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10699303369 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10699303369 R n hRn hbound
-- Prefix-20 exclusion, case 1122111123221211113 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12384299465. (D_20-3486784401)*n <= 12384299465 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12384299465. -/
theorem prefix20_excl_1122111123221211113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12384299465) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12384299465 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12384299465 R n hRn hbound
-- Prefix-20 exclusion, case 1122111131111211112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7160117705. (D_20-3486784401)*n <= 7160117705 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7160117705. -/
theorem prefix20_excl_1122111131111211112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7160117705) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7160117705 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7160117705 R n hRn hbound
-- Prefix-20 exclusion, case 1122111131312112112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10612586953. (D_20-3486784401)*n <= 10612586953 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10612586953. -/
theorem prefix20_excl_1122111131312112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10612586953) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10612586953 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10612586953 R n hRn hbound
-- Prefix-20 exclusion, case 1122111211111521211 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9263183305. (D_20-3486784401)*n <= 9263183305 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9263183305. -/
theorem prefix20_excl_1122111211111521211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9263183305) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9263183305 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9263183305 R n hRn hbound
-- Prefix-20 exclusion, case 1122111211221122311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8610690505. (D_20-3486784401)*n <= 8610690505 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8610690505. -/
theorem prefix20_excl_1122111211221122311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8610690505) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8610690505 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8610690505 R n hRn hbound
-- Prefix-20 exclusion, case 1122111221121121241 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9118655945. (D_20-3486784401)*n <= 9118655945 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9118655945. -/
theorem prefix20_excl_1122111221121121241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9118655945) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9118655945 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9118655945 R n hRn hbound
-- Prefix-20 exclusion, case 1122111221211222221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10423641545. (D_20-3486784401)*n <= 10423641545 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10423641545. -/
theorem prefix20_excl_1122111221211222221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10423641545) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10423641545 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10423641545 R n hRn hbound
-- Prefix-20 exclusion, case 1122111231111221212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9828959689. (D_20-3486784401)*n <= 9828959689 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9828959689. -/
theorem prefix20_excl_1122111231111221212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9828959689) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9828959689 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9828959689 R n hRn hbound
-- Prefix-20 exclusion, case 1122111311221112111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=9240444361. (D_20-3486784401)*n <= 9240444361 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9240444361. -/
theorem prefix20_excl_1122111311221112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 9240444361) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9240444361 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 9240444361 R n hRn hbound
-- Prefix-20 exclusion, case 1122112111121113221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7443535817. (D_20-3486784401)*n <= 7443535817 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7443535817. -/
theorem prefix20_excl_1122112111121113221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7443535817) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7443535817 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7443535817 R n hRn hbound
-- Prefix-20 exclusion, case 1122112111211311125 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8632899529. (D_20-3486784401)*n <= 8632899529 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8632899529. -/
theorem prefix20_excl_1122112111211311125 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8632899529) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8632899529 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8632899529 R n hRn hbound
-- Prefix-20 exclusion, case 1122112112212111212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8575088585. (D_20-3486784401)*n <= 8575088585 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8575088585. -/
theorem prefix20_excl_1122112112212111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8575088585) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8575088585 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8575088585 R n hRn hbound
-- Prefix-20 exclusion, case 1122112113111112133 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8921954249. (D_20-3486784401)*n <= 8921954249 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8921954249. -/
theorem prefix20_excl_1122112113111112133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8921954249) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8921954249 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8921954249 R n hRn hbound
-- Prefix-20 exclusion, case 1122112121111312223 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9677735881. (D_20-3486784401)*n <= 9677735881 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9677735881. -/
theorem prefix20_excl_1122112121111312223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9677735881) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9677735881 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9677735881 R n hRn hbound
-- Prefix-20 exclusion, case 1122112121311123121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12056463305. (D_20-3486784401)*n <= 12056463305 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12056463305. -/
theorem prefix20_excl_1122112121311123121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12056463305) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12056463305 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12056463305 R n hRn hbound
-- Prefix-20 exclusion, case 1122112211112121121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8360320969. (D_20-3486784401)*n <= 8360320969 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8360320969. -/
theorem prefix20_excl_1122112211112121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8360320969) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8360320969 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8360320969 R n hRn hbound
-- Prefix-20 exclusion, case 1122112212111111123 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8878596041. (D_20-3486784401)*n <= 8878596041 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8878596041. -/
theorem prefix20_excl_1122112212111111123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8878596041) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8878596041 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8878596041 R n hRn hbound
-- Prefix-20 exclusion, case 1122112221112121311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=11158273993. (D_20-3486784401)*n <= 11158273993 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11158273993. -/
theorem prefix20_excl_1122112221112121311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 11158273993) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11158273993 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 11158273993 R n hRn hbound
-- Prefix-20 exclusion, case 1122113111122112231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10880492489. (D_20-3486784401)*n <= 10880492489 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10880492489. -/
theorem prefix20_excl_1122113111122112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10880492489) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10880492489 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10880492489 R n hRn hbound
-- Prefix-20 exclusion, case 1122121111111232111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7805119177. (D_20-3486784401)*n <= 7805119177 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7805119177. -/
theorem prefix20_excl_1122121111111232111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7805119177) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7805119177 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7805119177 R n hRn hbound
-- Prefix-20 exclusion, case 1122121111131111121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7775201993. (D_20-3486784401)*n <= 7775201993 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7775201993. -/
theorem prefix20_excl_1122121111131111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7775201993) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7775201993 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7775201993 R n hRn hbound
-- Prefix-20 exclusion, case 1122121111411111211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=9471519433. (D_20-3486784401)*n <= 9471519433 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9471519433. -/
theorem prefix20_excl_1122121111411111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 9471519433) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9471519433 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 9471519433 R n hRn hbound
-- Prefix-20 exclusion, case 1122121113111111113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8589806281. (D_20-3486784401)*n <= 8589806281 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8589806281. -/
theorem prefix20_excl_1122121113111111113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8589806281) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8589806281 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8589806281 R n hRn hbound
-- Prefix-20 exclusion, case 1122121121112311212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9599474377. (D_20-3486784401)*n <= 9599474377 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9599474377. -/
theorem prefix20_excl_1122121121112311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9599474377) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9599474377 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9599474377 R n hRn hbound
-- Prefix-20 exclusion, case 1122121212111113114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10022843081. (D_20-3486784401)*n <= 10022843081 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10022843081. -/
theorem prefix20_excl_1122121212111113114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10022843081) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10022843081 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10022843081 R n hRn hbound
-- Prefix-20 exclusion, case 1122122111122131132 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=12561610441. (D_20-3486784401)*n <= 12561610441 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12561610441. -/
theorem prefix20_excl_1122122111122131132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 12561610441) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12561610441 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 12561610441 R n hRn hbound
-- Prefix-20 exclusion, case 1122122112221121111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=13482538697. (D_20-3486784401)*n <= 13482538697 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>13482538697. -/
theorem prefix20_excl_1122122112221121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 13482538697) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 13482538697 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 13482538697 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111111132422 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=5690843317. (D_20-3486784401)*n <= 5690843317 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5690843317. -/
theorem prefix20_excl_1211111111111132422 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 5690843317) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5690843317 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 5690843317 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111111213111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5107278005. (D_20-3486784401)*n <= 5107278005 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5107278005. -/
theorem prefix20_excl_1211111111111213111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5107278005) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5107278005 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5107278005 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111111332131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5653651637. (D_20-3486784401)*n <= 5653651637 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5653651637. -/
theorem prefix20_excl_1211111111111332131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5653651637) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5653651637 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5653651637 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111112151214 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6112092341. (D_20-3486784401)*n <= 6112092341 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6112092341. -/
theorem prefix20_excl_1211111111112151214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6112092341) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6112092341 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6112092341 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111112311111 with a20>=10 (run 717): P_20=3486784401, D_20=2^(23+a)>=8589934592, S_20=5198848181. (D_20-3486784401)*n <= 5198848181 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5198848181. -/
theorem prefix20_excl_1211111111112311111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 3486784401) * n <= 5198848181) := by
  have hD : (8589934592 : Nat) <= 2 ^ (23 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 23 + a)
  have hd : 5103150191 <= 2 ^ (23 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (23 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5198848181 < (2 ^ (23 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (23 + a)) 5198848181 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111122212111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5308809397. (D_20-3486784401)*n <= 5308809397 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5308809397. -/
theorem prefix20_excl_1211111111122212111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5308809397) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5308809397 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5308809397 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111131224112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6475530421. (D_20-3486784401)*n <= 6475530421 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6475530421. -/
theorem prefix20_excl_1211111111131224112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6475530421) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6475530421 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6475530421 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111132113111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5528731829. (D_20-3486784401)*n <= 5528731829 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5528731829. -/
theorem prefix20_excl_1211111111132113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5528731829) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5528731829 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5528731829 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111212111512 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5546315957. (D_20-3486784401)*n <= 5546315957 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5546315957. -/
theorem prefix20_excl_1211111111212111512 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5546315957) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5546315957 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5546315957 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111214111413 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6545674421. (D_20-3486784401)*n <= 6545674421 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6545674421. -/
theorem prefix20_excl_1211111111214111413 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6545674421) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6545674421 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6545674421 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111241112212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6198808757. (D_20-3486784401)*n <= 6198808757 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6198808757. -/
theorem prefix20_excl_1211111111241112212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6198808757) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6198808757 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6198808757 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111311113121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5414121653. (D_20-3486784401)*n <= 5414121653 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5414121653. -/
theorem prefix20_excl_1211111111311113121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5414121653) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5414121653 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5414121653 R n hRn hbound
-- Prefix-20 exclusion, case 1211111111432121111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8788160693. (D_20-3486784401)*n <= 8788160693 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8788160693. -/
theorem prefix20_excl_1211111111432121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8788160693) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8788160693 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8788160693 R n hRn hbound
-- Prefix-20 exclusion, case 1211111112111112111 with a20>=11 (run 717): P_20=3486784401, D_20=2^(22+a)>=8589934592, S_20=5170243765. (D_20-3486784401)*n <= 5170243765 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5170243765. -/
theorem prefix20_excl_1211111112111112111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 3486784401) * n <= 5170243765) := by
  have hD : (8589934592 : Nat) <= 2 ^ (22 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 22 + a)
  have hd : 5103150191 <= 2 ^ (22 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (22 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5170243765 < (2 ^ (22 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (22 + a)) 5170243765 R n hRn hbound
-- Prefix-20 exclusion, case 1211111112112312321 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6432172213. (D_20-3486784401)*n <= 6432172213 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6432172213. -/
theorem prefix20_excl_1211111112112312321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6432172213) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6432172213 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6432172213 R n hRn hbound
-- Prefix-20 exclusion, case 1211111112113411211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6894659765. (D_20-3486784401)*n <= 6894659765 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6894659765. -/
theorem prefix20_excl_1211111112113411211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6894659765) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6894659765 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6894659765 R n hRn hbound
-- Prefix-20 exclusion, case 1211111112121111113 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5269088437. (D_20-3486784401)*n <= 5269088437 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5269088437. -/
theorem prefix20_excl_1211111112121111113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5269088437) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5269088437 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5269088437 R n hRn hbound
-- Prefix-20 exclusion, case 1211111112131122212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5936539829. (D_20-3486784401)*n <= 5936539829 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5936539829. -/
theorem prefix20_excl_1211111112131122212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5936539829) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5936539829 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5936539829 R n hRn hbound
-- Prefix-20 exclusion, case 1211111112222113112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6262786229. (D_20-3486784401)*n <= 6262786229 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6262786229. -/
theorem prefix20_excl_1211111112222113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6262786229) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6262786229 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6262786229 R n hRn hbound
-- Prefix-20 exclusion, case 1211111112321111211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6117247157. (D_20-3486784401)*n <= 6117247157 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6117247157. -/
theorem prefix20_excl_1211111112321111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6117247157) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6117247157 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6117247157 R n hRn hbound
-- Prefix-20 exclusion, case 1211111113111221111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5588662453. (D_20-3486784401)*n <= 5588662453 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5588662453. -/
theorem prefix20_excl_1211111113111221111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5588662453) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5588662453 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5588662453 R n hRn hbound
-- Prefix-20 exclusion, case 1211111113123111123 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6692321461. (D_20-3486784401)*n <= 6692321461 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6692321461. -/
theorem prefix20_excl_1211111113123111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6692321461) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6692321461 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6692321461 R n hRn hbound
-- Prefix-20 exclusion, case 1211111113313111132 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8724183221. (D_20-3486784401)*n <= 8724183221 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8724183221. -/
theorem prefix20_excl_1211111113313111132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8724183221) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8724183221 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8724183221 R n hRn hbound
-- Prefix-20 exclusion, case 1211111121111122113 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5300571317. (D_20-3486784401)*n <= 5300571317 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5300571317. -/
theorem prefix20_excl_1211111121111122113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5300571317) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5300571317 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5300571317 R n hRn hbound
-- Prefix-20 exclusion, case 1211111121121222115 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=6154390709. (D_20-3486784401)*n <= 6154390709 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6154390709. -/
theorem prefix20_excl_1211111121121222115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 6154390709) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6154390709 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 6154390709 R n hRn hbound
-- Prefix-20 exclusion, case 1211111121141121112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6191582389. (D_20-3486784401)*n <= 6191582389 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6191582389. -/
theorem prefix20_excl_1211111121141121112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6191582389) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6191582389 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6191582389 R n hRn hbound
-- Prefix-20 exclusion, case 1211111121211112322 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5675330741. (D_20-3486784401)*n <= 5675330741 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5675330741. -/
theorem prefix20_excl_1211111121211112322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5675330741) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5675330741 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5675330741 R n hRn hbound
-- Prefix-20 exclusion, case 1211111122121312313 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8215157941. (D_20-3486784401)*n <= 8215157941 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8215157941. -/
theorem prefix20_excl_1211111122121312313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8215157941) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8215157941 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8215157941 R n hRn hbound
-- Prefix-20 exclusion, case 1211111122211151212 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8330779829. (D_20-3486784401)*n <= 8330779829 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8330779829. -/
theorem prefix20_excl_1211111122211151212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8330779829) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8330779829 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8330779829 R n hRn hbound
-- Prefix-20 exclusion, case 1211111123121122111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6833765557. (D_20-3486784401)*n <= 6833765557 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6833765557. -/
theorem prefix20_excl_1211111123121122111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6833765557) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6833765557 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6833765557 R n hRn hbound
-- Prefix-20 exclusion, case 1211111131111112121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5627323573. (D_20-3486784401)*n <= 5627323573 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5627323573. -/
theorem prefix20_excl_1211111131111112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5627323573) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5627323573 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5627323573 R n hRn hbound
-- Prefix-20 exclusion, case 1211111131112311411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7345874101. (D_20-3486784401)*n <= 7345874101 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7345874101. -/
theorem prefix20_excl_1211111131112311411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7345874101) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7345874101 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7345874101 R n hRn hbound
-- Prefix-20 exclusion, case 1211111132111222313 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=8477426869. (D_20-3486784401)*n <= 8477426869 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8477426869. -/
theorem prefix20_excl_1211111132111222313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 8477426869) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8477426869 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 8477426869 R n hRn hbound
-- Prefix-20 exclusion, case 1211111141221111122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7895078069. (D_20-3486784401)*n <= 7895078069 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7895078069. -/
theorem prefix20_excl_1211111141221111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7895078069) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7895078069 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7895078069 R n hRn hbound
-- Prefix-20 exclusion, case 1211111151121111213 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8911008949. (D_20-3486784401)*n <= 8911008949 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8911008949. -/
theorem prefix20_excl_1211111151121111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8911008949) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8911008949 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8911008949 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211111114411 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5981487797. (D_20-3486784401)*n <= 5981487797 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5981487797. -/
theorem prefix20_excl_1211111211111114411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5981487797) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5981487797 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5981487797 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211111242121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6175539893. (D_20-3486784401)*n <= 6175539893 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6175539893. -/
theorem prefix20_excl_1211111211111242121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6175539893) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6175539893 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6175539893 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211113221411 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7018037941. (D_20-3486784401)*n <= 7018037941 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7018037941. -/
theorem prefix20_excl_1211111211113221411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7018037941) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7018037941 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7018037941 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211121113113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5560238773. (D_20-3486784401)*n <= 5560238773 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5560238773. -/
theorem prefix20_excl_1211111211121113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5560238773) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5560238773 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5560238773 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211131112121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=5724373685. (D_20-3486784401)*n <= 5724373685 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5724373685. -/
theorem prefix20_excl_1211111211131112121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 5724373685) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5724373685 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 5724373685 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211211311221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5886485173. (D_20-3486784401)*n <= 5886485173 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5886485173. -/
theorem prefix20_excl_1211111211211311221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5886485173) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5886485173 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5886485173 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211321321121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8455217845. (D_20-3486784401)*n <= 8455217845 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8455217845. -/
theorem prefix20_excl_1211111211321321121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8455217845) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8455217845 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8455217845 R n hRn hbound
-- Prefix-20 exclusion, case 1211111211411132111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7612719797. (D_20-3486784401)*n <= 7612719797 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7612719797. -/
theorem prefix20_excl_1211111211411132111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7612719797) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7612719797 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7612719797 R n hRn hbound
-- Prefix-20 exclusion, case 1211111212111215131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7658197685. (D_20-3486784401)*n <= 7658197685 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7658197685. -/
theorem prefix20_excl_1211111212111215131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7658197685) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7658197685 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7658197685 R n hRn hbound
-- Prefix-20 exclusion, case 1211111212124111231 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8963183285. (D_20-3486784401)*n <= 8963183285 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8963183285. -/
theorem prefix20_excl_1211111212124111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8963183285) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8963183285 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8963183285 R n hRn hbound
-- Prefix-20 exclusion, case 1211111212212111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=6126015157. (D_20-3486784401)*n <= 6126015157 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6126015157. -/
theorem prefix20_excl_1211111212212111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 6126015157) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6126015157 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 6126015157 R n hRn hbound
-- Prefix-20 exclusion, case 1211111212312311111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9115996853. (D_20-3486784401)*n <= 9115996853 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9115996853. -/
theorem prefix20_excl_1211111212312311111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9115996853) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9115996853 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9115996853 R n hRn hbound
-- Prefix-20 exclusion, case 1211111213111112211 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6165230261. (D_20-3486784401)*n <= 6165230261 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6165230261. -/
theorem prefix20_excl_1211111213111112211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6165230261) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6165230261 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6165230261 R n hRn hbound
-- Prefix-20 exclusion, case 1211111221111314122 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7482645173. (D_20-3486784401)*n <= 7482645173 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7482645173. -/
theorem prefix20_excl_1211111221111314122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7482645173) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7482645173 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7482645173 R n hRn hbound
-- Prefix-20 exclusion, case 1211111221132211111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7519836853. (D_20-3486784401)*n <= 7519836853 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7519836853. -/
theorem prefix20_excl_1211111221132211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7519836853) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7519836853 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7519836853 R n hRn hbound
-- Prefix-20 exclusion, case 1211111221311121114 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7061396149. (D_20-3486784401)*n <= 7061396149 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7061396149. -/
theorem prefix20_excl_1211111221311121114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7061396149) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7061396149 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7061396149 R n hRn hbound
-- Prefix-20 exclusion, case 1211111231211122112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7569361589. (D_20-3486784401)*n <= 7569361589 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7569361589. -/
theorem prefix20_excl_1211111231211122112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7569361589) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7569361589 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7569361589 R n hRn hbound
-- Prefix-20 exclusion, case 1211111241111123111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8853727925. (D_20-3486784401)*n <= 8853727925 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8853727925. -/
theorem prefix20_excl_1211111241111123111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8853727925) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8853727925 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8853727925 R n hRn hbound
-- Prefix-20 exclusion, case 1211111311112121241 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6756828853. (D_20-3486784401)*n <= 6756828853 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6756828853. -/
theorem prefix20_excl_1211111311112121241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6756828853) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6756828853 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6756828853 R n hRn hbound
-- Prefix-20 exclusion, case 1211111311312121231 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9094317749. (D_20-3486784401)*n <= 9094317749 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9094317749. -/
theorem prefix20_excl_1211111311312121231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9094317749) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9094317749 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9094317749 R n hRn hbound
-- Prefix-20 exclusion, case 1211111312111111113 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6344877749. (D_20-3486784401)*n <= 6344877749 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6344877749. -/
theorem prefix20_excl_1211111312111111113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6344877749) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6344877749 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6344877749 R n hRn hbound
-- Prefix-20 exclusion, case 1211111312231112213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11415234229. (D_20-3486784401)*n <= 11415234229 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11415234229. -/
theorem prefix20_excl_1211111312231112213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11415234229) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11415234229 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11415234229 R n hRn hbound
-- Prefix-20 exclusion, case 1211111322111111411 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8070100661. (D_20-3486784401)*n <= 8070100661 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8070100661. -/
theorem prefix20_excl_1211111322111111411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8070100661) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8070100661 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8070100661 R n hRn hbound
-- Prefix-20 exclusion, case 1211111411111111222 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7039717045. (D_20-3486784401)*n <= 7039717045 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7039717045. -/
theorem prefix20_excl_1211111411111111222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7039717045) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7039717045 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7039717045 R n hRn hbound
-- Prefix-20 exclusion, case 1211112111111131133 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=5686965173. (D_20-3486784401)*n <= 5686965173 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5686965173. -/
theorem prefix20_excl_1211112111111131133 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 5686965173) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5686965173 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 5686965173 R n hRn hbound
-- Prefix-20 exclusion, case 1211112111112131113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=5724156853. (D_20-3486784401)*n <= 5724156853 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5724156853. -/
theorem prefix20_excl_1211112111112131113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 5724156853) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5724156853 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 5724156853 R n hRn hbound
-- Prefix-20 exclusion, case 1211112111121513111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8486941621. (D_20-3486784401)*n <= 8486941621 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8486941621. -/
theorem prefix20_excl_1211112111121513111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8486941621) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8486941621 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8486941621 R n hRn hbound
-- Prefix-20 exclusion, case 1211112111124211122 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7487583157. (D_20-3486784401)*n <= 7487583157 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7487583157. -/
theorem prefix20_excl_1211112111124211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7487583157) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7487583157 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7487583157 R n hRn hbound
-- Prefix-20 exclusion, case 1211112111211121211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5692625845. (D_20-3486784401)*n <= 5692625845 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5692625845. -/
theorem prefix20_excl_1211112111211121211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5692625845) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5692625845 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5692625845 R n hRn hbound
-- Prefix-20 exclusion, case 1211112111212112111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5800563637. (D_20-3486784401)*n <= 5800563637 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5800563637. -/
theorem prefix20_excl_1211112111212112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5800563637) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5800563637 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5800563637 R n hRn hbound
-- Prefix-20 exclusion, case 1211112112113231121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8094598069. (D_20-3486784401)*n <= 8094598069 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8094598069. -/
theorem prefix20_excl_1211112112113231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8094598069) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8094598069 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8094598069 R n hRn hbound
-- Prefix-20 exclusion, case 1211112112211312221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7442105269. (D_20-3486784401)*n <= 7442105269 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7442105269. -/
theorem prefix20_excl_1211112112211312221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7442105269) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7442105269 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7442105269 R n hRn hbound
-- Prefix-20 exclusion, case 1211112121111121118 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=6919687093. (D_20-3486784401)*n <= 6919687093 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6919687093. -/
theorem prefix20_excl_1211112121111121118 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 6919687093) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6919687093 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 6919687093 R n hRn hbound
-- Prefix-20 exclusion, case 1211112122111121241 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7051881397. (D_20-3486784401)*n <= 7051881397 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7051881397. -/
theorem prefix20_excl_1211112122111121241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7051881397) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7051881397 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7051881397 R n hRn hbound
-- Prefix-20 exclusion, case 1211112122121211311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7514368949. (D_20-3486784401)*n <= 7514368949 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7514368949. -/
theorem prefix20_excl_1211112122121211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7514368949) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7514368949 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7514368949 R n hRn hbound
-- Prefix-20 exclusion, case 1211112131231111112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=9690758069. (D_20-3486784401)*n <= 9690758069 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9690758069. -/
theorem prefix20_excl_1211112131231111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 9690758069) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9690758069 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 9690758069 R n hRn hbound
-- Prefix-20 exclusion, case 1211112141131112111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=10975124405. (D_20-3486784401)*n <= 10975124405 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10975124405. -/
theorem prefix20_excl_1211112141131112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10975124405) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10975124405 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10975124405 R n hRn hbound
-- Prefix-20 exclusion, case 1211112211111112311 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6134036405. (D_20-3486784401)*n <= 6134036405 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6134036405. -/
theorem prefix20_excl_1211112211111112311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6134036405) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6134036405 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6134036405 R n hRn hbound
-- Prefix-20 exclusion, case 1211112212112111231 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7056988085. (D_20-3486784401)*n <= 7056988085 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7056988085. -/
theorem prefix20_excl_1211112212112111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7056988085) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7056988085 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7056988085 R n hRn hbound
-- Prefix-20 exclusion, case 1211112231121121221 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=10055255989. (D_20-3486784401)*n <= 10055255989 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10055255989. -/
theorem prefix20_excl_1211112231121121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10055255989) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10055255989 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10055255989 R n hRn hbound
-- Prefix-20 exclusion, case 1211112311112112121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7550500789. (D_20-3486784401)*n <= 7550500789 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7550500789. -/
theorem prefix20_excl_1211112311112112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7550500789) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7550500789 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7550500789 R n hRn hbound
-- Prefix-20 exclusion, case 1211112311123112113 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10040803253. (D_20-3486784401)*n <= 10040803253 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10040803253. -/
theorem prefix20_excl_1211112311123112113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10040803253) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10040803253 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10040803253 R n hRn hbound
-- Prefix-20 exclusion, case 1211112321112221112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10751106997. (D_20-3486784401)*n <= 10751106997 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10751106997. -/
theorem prefix20_excl_1211112321112221112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10751106997) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10751106997 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10751106997 R n hRn hbound
-- Prefix-20 exclusion, case 1211113111111143212 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8363563445. (D_20-3486784401)*n <= 8363563445 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8363563445. -/
theorem prefix20_excl_1211113111111143212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8363563445) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8363563445 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8363563445 R n hRn hbound
-- Prefix-20 exclusion, case 1211113112111111214 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6885145013. (D_20-3486784401)*n <= 6885145013 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6885145013. -/
theorem prefix20_excl_1211113112111111214 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6885145013) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6885145013 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6885145013 R n hRn hbound
-- Prefix-20 exclusion, case 1211113112121141111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8689809845. (D_20-3486784401)*n <= 8689809845 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8689809845. -/
theorem prefix20_excl_1211113112121141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8689809845) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8689809845 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8689809845 R n hRn hbound
-- Prefix-20 exclusion, case 1211113113122111142 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11295734197. (D_20-3486784401)*n <= 11295734197 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11295734197. -/
theorem prefix20_excl_1211113113122111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11295734197) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11295734197 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11295734197 R n hRn hbound
-- Prefix-20 exclusion, case 1211113122111112121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8140605877. (D_20-3486784401)*n <= 8140605877 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8140605877. -/
theorem prefix20_excl_1211113122111112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8140605877) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8140605877 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8140605877 R n hRn hbound
-- Prefix-20 exclusion, case 1211113211111111151 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7647093173. (D_20-3486784401)*n <= 7647093173 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7647093173. -/
theorem prefix20_excl_1211113211111111151 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7647093173) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7647093173 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7647093173 R n hRn hbound
-- Prefix-20 exclusion, case 1211113211121121332 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9988628917. (D_20-3486784401)*n <= 9988628917 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9988628917. -/
theorem prefix20_excl_1211113211121121332 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9988628917) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9988628917 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9988628917 R n hRn hbound
-- Prefix-20 exclusion, case 1211114111141212111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=13254272437. (D_20-3486784401)*n <= 13254272437 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>13254272437. -/
theorem prefix20_excl_1211114111141212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 13254272437) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 13254272437 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 13254272437 R n hRn hbound
-- Prefix-20 exclusion, case 1211121111111133221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6259088693. (D_20-3486784401)*n <= 6259088693 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6259088693. -/
theorem prefix20_excl_1211121111111133221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6259088693) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6259088693 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6259088693 R n hRn hbound
-- Prefix-20 exclusion, case 1211121111121411123 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6643146037. (D_20-3486784401)*n <= 6643146037 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6643146037. -/
theorem prefix20_excl_1211121111121411123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6643146037) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6643146037 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6643146037 R n hRn hbound
-- Prefix-20 exclusion, case 1211121111132111212 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6337518901. (D_20-3486784401)*n <= 6337518901 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6337518901. -/
theorem prefix20_excl_1211121111132111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6337518901) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6337518901 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6337518901 R n hRn hbound
-- Prefix-20 exclusion, case 1211121111211122311 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6164086069. (D_20-3486784401)*n <= 6164086069 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6164086069. -/
theorem prefix20_excl_1211121111211122311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6164086069) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6164086069 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6164086069 R n hRn hbound
-- Prefix-20 exclusion, case 1211121112111112211 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=5956087093. (D_20-3486784401)*n <= 5956087093 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>5956087093. -/
theorem prefix20_excl_1211121112111112211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 5956087093) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 5956087093 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 5956087093 R n hRn hbound
-- Prefix-20 exclusion, case 1211121112121111242 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=6556429621. (D_20-3486784401)*n <= 6556429621 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6556429621. -/
theorem prefix20_excl_1211121112121111242 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 6556429621) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6556429621 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 6556429621 R n hRn hbound
-- Prefix-20 exclusion, case 1211121113112111112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6644157749. (D_20-3486784401)*n <= 6644157749 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6644157749. -/
theorem prefix20_excl_1211121113112111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6644157749) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6644157749 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6644157749 R n hRn hbound
-- Prefix-20 exclusion, case 1211121121111124312 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7760246069. (D_20-3486784401)*n <= 7760246069 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7760246069. -/
theorem prefix20_excl_1211121121111124312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7760246069) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7760246069 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7760246069 R n hRn hbound
-- Prefix-20 exclusion, case 1211121121141113121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8602744117. (D_20-3486784401)*n <= 8602744117 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8602744117. -/
theorem prefix20_excl_1211121121141113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8602744117) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8602744117 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8602744117 R n hRn hbound
-- Prefix-20 exclusion, case 1211121122211121152 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9123042613. (D_20-3486784401)*n <= 9123042613 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9123042613. -/
theorem prefix20_excl_1211121122211121152 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9123042613) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9123042613 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9123042613 R n hRn hbound
-- Prefix-20 exclusion, case 1211121123121112322 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=10692416821. (D_20-3486784401)*n <= 10692416821 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10692416821. -/
theorem prefix20_excl_1211121123121112322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10692416821) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10692416821 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10692416821 R n hRn hbound
-- Prefix-20 exclusion, case 1211121131111115121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8078206261. (D_20-3486784401)*n <= 8078206261 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8078206261. -/
theorem prefix20_excl_1211121131111115121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8078206261) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8078206261 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8078206261 R n hRn hbound
-- Prefix-20 exclusion, case 1211121211121112122 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6534750517. (D_20-3486784401)*n <= 6534750517 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6534750517. -/
theorem prefix20_excl_1211121211121112122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6534750517) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6534750517 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6534750517 R n hRn hbound
-- Prefix-20 exclusion, case 1211121211131111132 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6997238069. (D_20-3486784401)*n <= 6997238069 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6997238069. -/
theorem prefix20_excl_1211121211131111132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6997238069) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6997238069 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6997238069 R n hRn hbound
-- Prefix-20 exclusion, case 1211121211321211213 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9371918645. (D_20-3486784401)*n <= 9371918645 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9371918645. -/
theorem prefix20_excl_1211121211321211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9371918645) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9371918645 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9371918645 R n hRn hbound
-- Prefix-20 exclusion, case 1211121212112121311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7629111605. (D_20-3486784401)*n <= 7629111605 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7629111605. -/
theorem prefix20_excl_1211121212112121311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7629111605) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7629111605 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7629111605 R n hRn hbound
-- Prefix-20 exclusion, case 1211121212212121113 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8471609653. (D_20-3486784401)*n <= 8471609653 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8471609653. -/
theorem prefix20_excl_1211121212212121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8471609653) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8471609653 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8471609653 R n hRn hbound
-- Prefix-20 exclusion, case 1211121213111111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=7610515765. (D_20-3486784401)*n <= 7610515765 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7610515765. -/
theorem prefix20_excl_1211121213111111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 7610515765) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7610515765 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 7610515765 R n hRn hbound
-- Prefix-20 exclusion, case 1211121231121222121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12506427701. (D_20-3486784401)*n <= 12506427701 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12506427701. -/
theorem prefix20_excl_1211121231121222121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12506427701) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12506427701 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12506427701 R n hRn hbound
-- Prefix-20 exclusion, case 1211121231211112311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10821431605. (D_20-3486784401)*n <= 10821431605 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10821431605. -/
theorem prefix20_excl_1211121231211112311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10821431605) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10821431605 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10821431605 R n hRn hbound
-- Prefix-20 exclusion, case 1211121321112112114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9981053237. (D_20-3486784401)*n <= 9981053237 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9981053237. -/
theorem prefix20_excl_1211121321112112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9981053237) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9981053237 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9981053237 R n hRn hbound
-- Prefix-20 exclusion, case 1211122111111135111 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8667251509. (D_20-3486784401)*n <= 8667251509 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8667251509. -/
theorem prefix20_excl_1211122111111135111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8667251509) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8667251509 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8667251509 R n hRn hbound
-- Prefix-20 exclusion, case 1211122111121412131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=9435366197. (D_20-3486784401)*n <= 9435366197 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9435366197. -/
theorem prefix20_excl_1211122111121412131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 9435366197) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9435366197 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 9435366197 R n hRn hbound
-- Prefix-20 exclusion, case 1211122111211122132 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7403504437. (D_20-3486784401)*n <= 7403504437 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7403504437. -/
theorem prefix20_excl_1211122111211122132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7403504437) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7403504437 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7403504437 R n hRn hbound
-- Prefix-20 exclusion, case 1211122111241122121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12309726005. (D_20-3486784401)*n <= 12309726005 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12309726005. -/
theorem prefix20_excl_1211122111241122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12309726005) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12309726005 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12309726005 R n hRn hbound
-- Prefix-20 exclusion, case 1211122112121111312 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7651320629. (D_20-3486784401)*n <= 7651320629 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7651320629. -/
theorem prefix20_excl_1211122112121111312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7651320629) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7651320629 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7651320629 R n hRn hbound
-- Prefix-20 exclusion, case 1211122121141111112 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=10133336885. (D_20-3486784401)*n <= 10133336885 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10133336885. -/
theorem prefix20_excl_1211122121141111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10133336885) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10133336885 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10133336885 R n hRn hbound
-- Prefix-20 exclusion, case 1211122211121112221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8413268789. (D_20-3486784401)*n <= 8413268789 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8413268789. -/
theorem prefix20_excl_1211122211121112221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8413268789) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8413268789 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8413268789 R n hRn hbound
-- Prefix-20 exclusion, case 1211122221111321211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=11539491637. (D_20-3486784401)*n <= 11539491637 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11539491637. -/
theorem prefix20_excl_1211122221111321211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 11539491637) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11539491637 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 11539491637 R n hRn hbound
-- Prefix-20 exclusion, case 1211123111111132131 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9188609845. (D_20-3486784401)*n <= 9188609845 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9188609845. -/
theorem prefix20_excl_1211123111111132131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9188609845) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9188609845 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9188609845 R n hRn hbound
-- Prefix-20 exclusion, case 1211123112121111131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=10109538101. (D_20-3486784401)*n <= 10109538101 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10109538101. -/
theorem prefix20_excl_1211123112121111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10109538101) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10109538101 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10109538101 R n hRn hbound
-- Prefix-20 exclusion, case 1211131111211121113 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7339791925. (D_20-3486784401)*n <= 7339791925 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7339791925. -/
theorem prefix20_excl_1211131111211121113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7339791925) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7339791925 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7339791925 R n hRn hbound
-- Prefix-20 exclusion, case 1211131113112121141 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10447418933. (D_20-3486784401)*n <= 10447418933 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10447418933. -/
theorem prefix20_excl_1211131113112121141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10447418933) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10447418933 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10447418933 R n hRn hbound
-- Prefix-20 exclusion, case 1211131121111121411 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8250410549. (D_20-3486784401)*n <= 8250410549 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8250410549. -/
theorem prefix20_excl_1211131121111121411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8250410549) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8250410549 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8250410549 R n hRn hbound
-- Prefix-20 exclusion, case 1211131212112114121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=12014673461. (D_20-3486784401)*n <= 12014673461 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12014673461. -/
theorem prefix20_excl_1211131212112114121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 12014673461) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12014673461 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 12014673461 R n hRn hbound
-- Prefix-20 exclusion, case 1211131212212211111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=12625927733. (D_20-3486784401)*n <= 12625927733 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>12625927733. -/
theorem prefix20_excl_1211131212212211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 12625927733) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 12625927733 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 12625927733 R n hRn hbound
-- Prefix-20 exclusion, case 1211132112121122111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=11253785141. (D_20-3486784401)*n <= 11253785141 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11253785141. -/
theorem prefix20_excl_1211132112121122111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 11253785141) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11253785141 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 11253785141 R n hRn hbound
-- Prefix-20 exclusion, case 1211211111115111131 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7214300021. (D_20-3486784401)*n <= 7214300021 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7214300021. -/
theorem prefix20_excl_1211211111115111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7214300021) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7214300021 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7214300021 R n hRn hbound
-- Prefix-20 exclusion, case 1211211111121321211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6696024949. (D_20-3486784401)*n <= 6696024949 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6696024949. -/
theorem prefix20_excl_1211211111121321211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6696024949) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6696024949 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6696024949 R n hRn hbound
-- Prefix-20 exclusion, case 1211211111132222111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7866792821. (D_20-3486784401)*n <= 7866792821 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7866792821. -/
theorem prefix20_excl_1211211111132222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7866792821) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7866792821 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7866792821 R n hRn hbound
-- Prefix-20 exclusion, case 1211211111211132311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6888053621. (D_20-3486784401)*n <= 6888053621 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6888053621. -/
theorem prefix20_excl_1211211111211132311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6888053621) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6888053621 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6888053621 R n hRn hbound
-- Prefix-20 exclusion, case 1211211111311125113 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=9382402933. (D_20-3486784401)*n <= 9382402933 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9382402933. -/
theorem prefix20_excl_1211211111311125113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 9382402933) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9382402933 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 9382402933 R n hRn hbound
-- Prefix-20 exclusion, case 1211211112111211121 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=6296406901. (D_20-3486784401)*n <= 6296406901 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6296406901. -/
theorem prefix20_excl_1211211112111211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 6296406901) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6296406901 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 6296406901 R n hRn hbound
-- Prefix-20 exclusion, case 1211211112113111212 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6706334581. (D_20-3486784401)*n <= 6706334581 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6706334581. -/
theorem prefix20_excl_1211211112113111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6706334581) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6706334581 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6706334581 R n hRn hbound
-- Prefix-20 exclusion, case 1211211121111131242 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=7410471797. (D_20-3486784401)*n <= 7410471797 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7410471797. -/
theorem prefix20_excl_1211211121111131242 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 7410471797) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7410471797 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 7410471797 R n hRn hbound
-- Prefix-20 exclusion, case 1211211121211121112 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6750704501. (D_20-3486784401)*n <= 6750704501 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6750704501. -/
theorem prefix20_excl_1211211121211121112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6750704501) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6750704501 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6750704501 R n hRn hbound
-- Prefix-20 exclusion, case 1211211122121112111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7334065013. (D_20-3486784401)*n <= 7334065013 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7334065013. -/
theorem prefix20_excl_1211211122121112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7334065013) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7334065013 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7334065013 R n hRn hbound
-- Prefix-20 exclusion, case 1211211123112121111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8717480821. (D_20-3486784401)*n <= 8717480821 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8717480821. -/
theorem prefix20_excl_1211211123112121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8717480821) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8717480821 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8717480821 R n hRn hbound
-- Prefix-20 exclusion, case 1211211211211231111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7642775413. (D_20-3486784401)*n <= 7642775413 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7642775413. -/
theorem prefix20_excl_1211211211211231111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7642775413) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7642775413 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7642775413 R n hRn hbound
-- Prefix-20 exclusion, case 1211212111111121214 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6975299957. (D_20-3486784401)*n <= 6975299957 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6975299957. -/
theorem prefix20_excl_1211212111111121214 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6975299957) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6975299957 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6975299957 R n hRn hbound
-- Prefix-20 exclusion, case 1211212111121211231 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7474979189. (D_20-3486784401)*n <= 7474979189 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7474979189. -/
theorem prefix20_excl_1211212111121211231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7474979189) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7474979189 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7474979189 R n hRn hbound
-- Prefix-20 exclusion, case 1211212111211111432 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8127471989. (D_20-3486784401)*n <= 8127471989 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8127471989. -/
theorem prefix20_excl_1211212111211111432 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8127471989) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8127471989 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8127471989 R n hRn hbound
-- Prefix-20 exclusion, case 1211212112121221114 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8912159093. (D_20-3486784401)*n <= 8912159093 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8912159093. -/
theorem prefix20_excl_1211212112121221114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8912159093) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8912159093 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8912159093 R n hRn hbound
-- Prefix-20 exclusion, case 1211212112211112111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=8002552181. (D_20-3486784401)*n <= 8002552181 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8002552181. -/
theorem prefix20_excl_1211212112211112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 8002552181) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8002552181 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 8002552181 R n hRn hbound
-- Prefix-20 exclusion, case 1211212113211131113 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=11175264629. (D_20-3486784401)*n <= 11175264629 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11175264629. -/
theorem prefix20_excl_1211212113211131113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 11175264629) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11175264629 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 11175264629 R n hRn hbound
-- Prefix-20 exclusion, case 1211212121111111221 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7561695605. (D_20-3486784401)*n <= 7561695605 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7561695605. -/
theorem prefix20_excl_1211212121111111221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7561695605) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7561695605 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7561695605 R n hRn hbound
-- Prefix-20 exclusion, case 1211212122122113111 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=11972284789. (D_20-3486784401)*n <= 11972284789 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11972284789. -/
theorem prefix20_excl_1211212122122113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 11972284789) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11972284789 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 11972284789 R n hRn hbound
-- Prefix-20 exclusion, case 1211212211211111151 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=9100044661. (D_20-3486784401)*n <= 9100044661 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9100044661. -/
theorem prefix20_excl_1211212211211111151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 9100044661) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9100044661 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 9100044661 R n hRn hbound
-- Prefix-20 exclusion, case 1211212212211111323 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=11668777333. (D_20-3486784401)*n <= 11668777333 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11668777333. -/
theorem prefix20_excl_1211212212211111323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 11668777333) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11668777333 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 11668777333 R n hRn hbound
-- Prefix-20 exclusion, case 1211212221111111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=9277114741. (D_20-3486784401)*n <= 9277114741 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9277114741. -/
theorem prefix20_excl_1211212221111111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 9277114741) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9277114741 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 9277114741 R n hRn hbound
-- Prefix-20 exclusion, case 1211221111221122111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8392029301. (D_20-3486784401)*n <= 8392029301 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8392029301. -/
theorem prefix20_excl_1211221111221122111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8392029301) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8392029301 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8392029301 R n hRn hbound
-- Prefix-20 exclusion, case 1211221131111221122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10415604853. (D_20-3486784401)*n <= 10415604853 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10415604853. -/
theorem prefix20_excl_1211221131111221122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10415604853) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10415604853 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10415604853 R n hRn hbound
-- Prefix-20 exclusion, case 1211221211114111112 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=10207100021. (D_20-3486784401)*n <= 10207100021 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10207100021. -/
theorem prefix20_excl_1211221211114111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10207100021) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10207100021 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10207100021 R n hRn hbound
-- Prefix-20 exclusion, case 1211222111121111221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=9371828341. (D_20-3486784401)*n <= 9371828341 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>9371828341. -/
theorem prefix20_excl_1211222111121111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 9371828341) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 9371828341 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 9371828341 R n hRn hbound
-- Prefix-20 exclusion, case 1212111111111111324 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=6578063573. (D_20-3486784401)*n <= 6578063573 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6578063573. -/
theorem prefix20_excl_1212111111111111324 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 6578063573) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6578063573 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 6578063573 R n hRn hbound
-- Prefix-20 exclusion, case 1212111111113111131 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=6675089621. (D_20-3486784401)*n <= 6675089621 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6675089621. -/
theorem prefix20_excl_1212111111113111131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 6675089621) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6675089621 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 6675089621 R n hRn hbound
-- Prefix-20 exclusion, case 1212111111121134112 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=7767427285. (D_20-3486784401)*n <= 7767427285 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7767427285. -/
theorem prefix20_excl_1212111111121134112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 7767427285) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7767427285 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 7767427285 R n hRn hbound
-- Prefix-20 exclusion, case 1212111111122141311 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8378681557. (D_20-3486784401)*n <= 8378681557 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8378681557. -/
theorem prefix20_excl_1212111111122141311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8378681557) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8378681557 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8378681557 R n hRn hbound
-- Prefix-20 exclusion, case 1212111111211212221 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=6885714133. (D_20-3486784401)*n <= 6885714133 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>6885714133. -/
theorem prefix20_excl_1212111111211212221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 6885714133) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 6885714133 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 6885714133 R n hRn hbound
-- Prefix-20 exclusion, case 1212111111231211221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7862429909. (D_20-3486784401)*n <= 7862429909 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7862429909. -/
theorem prefix20_excl_1212111111231211221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7862429909) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7862429909 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7862429909 R n hRn hbound
-- Prefix-20 exclusion, case 1212111111412211111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8746166485. (D_20-3486784401)*n <= 8746166485 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8746166485. -/
theorem prefix20_excl_1212111111412211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8746166485) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8746166485 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8746166485 R n hRn hbound
-- Prefix-20 exclusion, case 1212111112122121111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7345166549. (D_20-3486784401)*n <= 7345166549 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7345166549. -/
theorem prefix20_excl_1212111112122121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7345166549) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7345166549 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7345166549 R n hRn hbound
-- Prefix-20 exclusion, case 1212111112213111211 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7930550485. (D_20-3486784401)*n <= 7930550485 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7930550485. -/
theorem prefix20_excl_1212111112213111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7930550485) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7930550485 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7930550485 R n hRn hbound
-- Prefix-20 exclusion, case 1212111113221111114 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8812263637. (D_20-3486784401)*n <= 8812263637 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8812263637. -/
theorem prefix20_excl_1212111113221111114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8812263637) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8812263637 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8812263637 R n hRn hbound
-- Prefix-20 exclusion, case 1212111121111215131 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8884527317. (D_20-3486784401)*n <= 8884527317 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8884527317. -/
theorem prefix20_excl_1212111121111215131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8884527317) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8884527317 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8884527317 R n hRn hbound
-- Prefix-20 exclusion, case 1212111121312311111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=10342326485. (D_20-3486784401)*n <= 10342326485 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10342326485. -/
theorem prefix20_excl_1212111121312311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10342326485) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10342326485 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10342326485 R n hRn hbound
-- Prefix-20 exclusion, case 1212111123111231121 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=10206085333. (D_20-3486784401)*n <= 10206085333 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10206085333. -/
theorem prefix20_excl_1212111123111231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10206085333) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10206085333 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10206085333 R n hRn hbound
-- Prefix-20 exclusion, case 1212111211112212212 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=7621840085. (D_20-3486784401)*n <= 7621840085 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7621840085. -/
theorem prefix20_excl_1212111211112212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 7621840085) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7621840085 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 7621840085 R n hRn hbound
-- Prefix-20 exclusion, case 1212111211221111313 with a20>=5 (run 717): P_20=3486784401, D_20=2^(28+a)>=8589934592, S_20=8117472469. (D_20-3486784401)*n <= 8117472469 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8117472469. -/
theorem prefix20_excl_1212111211221111313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 8117472469) := by
  have hD : (8589934592 : Nat) <= 2 ^ (28 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 28 + a)
  have hd : 5103150191 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8117472469 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 8117472469 R n hRn hbound
-- Prefix-20 exclusion, case 1212111212111311111 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=7948086485. (D_20-3486784401)*n <= 7948086485 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7948086485. -/
theorem prefix20_excl_1212111212111311111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 7948086485) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7948086485 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 7948086485 R n hRn hbound
-- Prefix-20 exclusion, case 1212111221211411111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=10735729877. (D_20-3486784401)*n <= 10735729877 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10735729877. -/
theorem prefix20_excl_1212111221211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10735729877) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10735729877 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10735729877 R n hRn hbound
-- Prefix-20 exclusion, case 1212111222212212122 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=14646639829. (D_20-3486784401)*n <= 14646639829 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>14646639829. -/
theorem prefix20_excl_1212111222212212122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 14646639829) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 14646639829 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 14646639829 R n hRn hbound
-- Prefix-20 exclusion, case 1212111311111321231 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10320647381. (D_20-3486784401)*n <= 10320647381 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10320647381. -/
theorem prefix20_excl_1212111311111321231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10320647381) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10320647381 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10320647381 R n hRn hbound
-- Prefix-20 exclusion, case 1212111321121211221 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=11642205397. (D_20-3486784401)*n <= 11642205397 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11642205397. -/
theorem prefix20_excl_1212111321121211221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 11642205397) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11642205397 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 11642205397 R n hRn hbound
-- Prefix-20 exclusion, case 1212112111113411121 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=10402787029. (D_20-3486784401)*n <= 10402787029 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10402787029. -/
theorem prefix20_excl_1212112111113411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 10402787029) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10402787029 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 10402787029 R n hRn hbound
-- Prefix-20 exclusion, case 1212112111131122313 with a20>=3 (run 717): P_20=3486784401, D_20=2^(30+a)>=8589934592, S_20=10097159893. (D_20-3486784401)*n <= 10097159893 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10097159893. -/
theorem prefix20_excl_1212112111131122313 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 10097159893) := by
  have hD : (8589934592 : Nat) <= 2 ^ (30 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 30 + a)
  have hd : 5103150191 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10097159893 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 10097159893 R n hRn hbound
-- Prefix-20 exclusion, case 1212112111222113212 with a20>=5 (run 717): P_20=3486784401, D_20=2^(29+a)>=17179869184, S_20=10212781781. (D_20-3486784401)*n <= 10212781781 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10212781781. -/
theorem prefix20_excl_1212112111222113212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10212781781) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 13693084783 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10212781781 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10212781781 R n hRn hbound
-- Prefix-20 exclusion, case 1212112112112112311 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8581549781. (D_20-3486784401)*n <= 8581549781 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8581549781. -/
theorem prefix20_excl_1212112112112112311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8581549781) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8581549781 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8581549781 R n hRn hbound
-- Prefix-20 exclusion, case 1212112121122111121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=8975916757. (D_20-3486784401)*n <= 8975916757 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8975916757. -/
theorem prefix20_excl_1212112121122111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 8975916757) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8975916757 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 8975916757 R n hRn hbound
-- Prefix-20 exclusion, case 1212112211112111111 with a20>=9 (run 717): P_20=3486784401, D_20=2^(24+a)>=8589934592, S_20=8571746005. (D_20-3486784401)*n <= 8571746005 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8571746005. -/
theorem prefix20_excl_1212112211112111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 3486784401) * n <= 8571746005) := by
  have hD : (8589934592 : Nat) <= 2 ^ (24 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 24 + a)
  have hd : 5103150191 <= 2 ^ (24 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (24 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8571746005 < (2 ^ (24 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (24 + a)) 8571746005 R n hRn hbound
-- Prefix-20 exclusion, case 1212112212111141111 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=10801297109. (D_20-3486784401)*n <= 10801297109 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>10801297109. -/
theorem prefix20_excl_1212112212111141111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 10801297109) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10801297109 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 10801297109 R n hRn hbound
-- Prefix-20 exclusion, case 1212113121211112121 with a20>=7 (run 717): P_20=3486784401, D_20=2^(27+a)>=17179869184, S_20=11977267925. (D_20-3486784401)*n <= 11977267925 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>11977267925. -/
theorem prefix20_excl_1212113121211112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 11977267925) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 13693084783 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 11977267925 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 11977267925 R n hRn hbound
-- Prefix-20 exclusion, case 1212121111111221413 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=8788296149. (D_20-3486784401)*n <= 8788296149 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8788296149. -/
theorem prefix20_excl_1212121111111221413 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 8788296149) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8788296149 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 8788296149 R n hRn hbound
-- Prefix-20 exclusion, case 1212121111112112122 with a20>=7 (run 717): P_20=3486784401, D_20=2^(26+a)>=8589934592, S_20=7908606421. (D_20-3486784401)*n <= 7908606421 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>7908606421. -/
theorem prefix20_excl_1212121111112112122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 3486784401) * n <= 7908606421) := by
  have hD : (8589934592 : Nat) <= 2 ^ (26 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 26 + a)
  have hd : 5103150191 <= 2 ^ (26 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (26 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 7908606421 < (2 ^ (26 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (26 + a)) 7908606421 R n hRn hbound
-- Prefix-20 exclusion, case 1212121111123112141 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10093281749. (D_20-3486784401)*n <= 10093281749 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10093281749. -/
theorem prefix20_excl_1212121111123112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10093281749) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10093281749 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10093281749 R n hRn hbound
-- Prefix-20 exclusion, case 1212121112111122122 with a20>=6 (run 717): P_20=3486784401, D_20=2^(27+a)>=8589934592, S_20=8503288277. (D_20-3486784401)*n <= 8503288277 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8503288277. -/
theorem prefix20_excl_1212121112111122122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 3486784401) * n <= 8503288277) := by
  have hD : (8589934592 : Nat) <= 2 ^ (27 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 27 + a)
  have hd : 5103150191 <= 2 ^ (27 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (27 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8503288277 < (2 ^ (27 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (27 + a)) 8503288277 R n hRn hbound
-- Prefix-20 exclusion, case 1212121121112221132 with a20>=4 (run 717): P_20=3486784401, D_20=2^(29+a)>=8589934592, S_20=10179998165. (D_20-3486784401)*n <= 10179998165 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>10179998165. -/
theorem prefix20_excl_1212121121112221132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 3486784401) * n <= 10179998165) := by
  have hD : (8589934592 : Nat) <= 2 ^ (29 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 29 + a)
  have hd : 5103150191 <= 2 ^ (29 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (29 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 10179998165 < (2 ^ (29 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (29 + a)) 10179998165 R n hRn hbound
-- Prefix-20 exclusion, case 1212121131113111142 with a20>=4 (run 717): P_20=3486784401, D_20=2^(30+a)>=17179869184, S_20=13112168917. (D_20-3486784401)*n <= 13112168917 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>13112168917. -/
theorem prefix20_excl_1212121131113111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 3486784401) * n <= 13112168917) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 13693084783 <= 2 ^ (30 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (30 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 13112168917 < (2 ^ (30 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (30 + a)) 13112168917 R n hRn hbound
-- Prefix-20 exclusion, case 1212121211111121121 with a20>=8 (run 717): P_20=3486784401, D_20=2^(25+a)>=8589934592, S_20=8862583253. (D_20-3486784401)*n <= 8862583253 impossible for n>=2 since D_20-3486784401>=5103150191 and 5103150191*2=10206300382>8862583253. -/
theorem prefix20_excl_1212121211111121121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 3486784401) * n <= 8862583253) := by
  have hD : (8589934592 : Nat) <= 2 ^ (25 + a) := by
    calc (8589934592 : Nat) = 2 ^ 33 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 33 <= 25 + a)
  have hd : 5103150191 <= 2 ^ (25 + a) - 3486784401 := by omega
  have hdiff : 5103150191 * R <= (2 ^ (25 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 8862583253 < (2 ^ (25 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (25 + a)) 8862583253 R n hRn hbound
-- Prefix-20 exclusion, case 1212121211141211211 with a20>=6 (run 717): P_20=3486784401, D_20=2^(28+a)>=17179869184, S_20=13634587093. (D_20-3486784401)*n <= 13634587093 impossible for n>=2 since D_20-3486784401>=13693084783 and 13693084783*2=27386169566>13634587093. -/
theorem prefix20_excl_1212121211141211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 3486784401) * n <= 13634587093) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 13693084783 <= 2 ^ (28 + a) - 3486784401 := by omega
  have hdiff : 13693084783 * R <= (2 ^ (28 + a) - 3486784401) * R := Nat.mul_le_mul_right R hd
  have hbound : 13634587093 < (2 ^ (28 + a) - 3486784401) * R := by omega
  exact fullU_exclusion 3486784401 (2 ^ (28 + a)) 13634587093 R n hRn hbound
-- Prefix-20 residual (run 717): surviving prefixes have A_20 in (22, 23, 24, 25, 26, 27, 28, 29, 30, 31), D_20 < 3486784401 = P_20: no eligible bound at prefix 20. Residual count in run 717 census: 954 of 1083. -/
theorem prefix20_residual (A : Nat) (hA : A = 22 ∨ A = 23 ∨ A = 24 ∨ A = 25 ∨ A = 26 ∨ A = 27 ∨ A = 28 ∨ A = 29 ∨ A = 30 ∨ A = 31) : 2 ^ A < 3486784401 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
