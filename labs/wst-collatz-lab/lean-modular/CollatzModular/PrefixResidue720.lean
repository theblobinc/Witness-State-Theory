-- PrefixResidue720.lean -- run 720: m=45 pinning + prefix-23 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue719
namespace CollatzLab
theorem t_form_1969541804367222465762 (x : Nat) : x = 1969541804367222465762 * (x / 1969541804367222465762) + x % 1969541804367222465762 :=
  (Nat.div_add_mod x 1969541804367222465762).symm
theorem pin45_t_form (x G : Nat)
    (hpin : G % 2954312706550833698643 = (2 ^ (x % 1969541804367222465762)) % 2954312706550833698643) :
    G % 2954312706550833698643 = (2 ^ (x % 1969541804367222465762)) % 2954312706550833698643 ∧ x = 1969541804367222465762 * (x / 1969541804367222465762) + x % 1969541804367222465762 :=
  ⟨hpin, t_form_1969541804367222465762 x⟩
theorem gap_ratio43 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 43 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 42 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 42 <= y)
  have h2 : (3 : Nat) ^ 42 = 109418989131512359209 := by decide
  have h10 : 109418989131512359209 <= 3 ^ y := by omega
  rw [h]; omega
theorem descent_step2_a2_ge3 (n m a : Nat) (hn : 1 <= n) (h2m : 2 * m = 3 * n + 1) (ha : 3 <= a) : (3 * m + 1) / 2 ^ a < n := by
  have hpow : (8 : Nat) <= 2 ^ a := by
    calc (8 : Nat) = 2 ^ 3 := by decide
    _ <= 2 ^ a := Nat.pow_le_pow_right (by omega) ha
  have hmul : 8 * n <= 2 ^ a * n := Nat.mul_le_mul_right n hpow
  have hlt : 3 * m + 1 < 2 ^ a * n := by omega
  exact Nat.div_lt_of_lt_mul hlt
-- Prefix-23 exclusion, case 1111111111111117314121 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=201915099211. (D_22-94143178827)*n <= 201915099211 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>201915099211. -/
theorem prefix23_excl_1111111111111117314121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 201915099211) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 201915099211 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 201915099211 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111111125314121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=148029139019. (D_22-94143178827)*n <= 148029139019 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>148029139019. -/
theorem prefix23_excl_1111111111111125314121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 148029139019) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 148029139019 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 148029139019 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111111253141211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=183562053707. (D_22-94143178827)*n <= 183562053707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>183562053707. -/
theorem prefix23_excl_1111111111111253141211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 183562053707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 183562053707 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 183562053707 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111111311431213 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=108598995019. (D_22-94143178827)*n <= 108598995019 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>108598995019. -/
theorem prefix23_excl_1111111111111311431213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 108598995019) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 108598995019 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 108598995019 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111111411121314 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=99611322443. (D_22-94143178827)*n <= 99611322443 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>99611322443. -/
theorem prefix23_excl_1111111111111411121314 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 99611322443) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 99611322443 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 99611322443 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111112111431213 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=101371086923. (D_22-94143178827)*n <= 101371086923 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>101371086923. -/
theorem prefix23_excl_1111111111112111431213 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 101371086923) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 101371086923 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 101371086923 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111112211121314 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=96877250635. (D_22-94143178827)*n <= 96877250635 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>96877250635. -/
theorem prefix23_excl_1111111111112211121314 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 96877250635) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 96877250635 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 96877250635 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111113242212111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=136904001611. (D_22-94143178827)*n <= 136904001611 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136904001611. -/
theorem prefix23_excl_1111111111113242212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 136904001611) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136904001611 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 136904001611 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111114111213141 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=104492877899. (D_22-94143178827)*n <= 104492877899 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>104492877899. -/
theorem prefix23_excl_1111111111114111213141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 104492877899) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 104492877899 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 104492877899 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111115221221211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=130660419659. (D_22-94143178827)*n <= 130660419659 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>130660419659. -/
theorem prefix23_excl_1111111111115221221211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 130660419659) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 130660419659 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 130660419659 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111121114312131 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=107132524619. (D_22-94143178827)*n <= 107132524619 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>107132524619. -/
theorem prefix23_excl_1111111111121114312131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 107132524619) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 107132524619 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 107132524619 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111121242212111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=115523590219. (D_22-94143178827)*n <= 115523590219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>115523590219. -/
theorem prefix23_excl_1111111111121242212111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 115523590219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 115523590219 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 115523590219 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111121311111232 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=97667717195. (D_22-94143178827)*n <= 97667717195 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>97667717195. -/
theorem prefix23_excl_1111111111121311111232 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 97667717195) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 97667717195 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 97667717195 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111122111213141 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=99318028363. (D_22-94143178827)*n <= 99318028363 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>99318028363. -/
theorem prefix23_excl_1111111111122111213141 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 99318028363) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 99318028363 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 99318028363 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111123221221211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=112401799243. (D_22-94143178827)*n <= 112401799243 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>112401799243. -/
theorem prefix23_excl_1111111111123221221211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 112401799243) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 112401799243 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 112401799243 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111131113111211 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=98224437323. (D_22-94143178827)*n <= 98224437323 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>98224437323. -/
theorem prefix23_excl_1111111111131113111211 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 98224437323) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 98224437323 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 98224437323 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111132422121111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=160431896651. (D_22-94143178827)*n <= 160431896651 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160431896651. -/
theorem prefix23_excl_1111111111132422121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 160431896651) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160431896651 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 160431896651 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111141112131412 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=113962694731. (D_22-94143178827)*n <= 113962694731 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>113962694731. -/
theorem prefix23_excl_1111111111141112131412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 113962694731) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 113962694731 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 113962694731 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111151111121132 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=107321374795. (D_22-94143178827)*n <= 107321374795 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>107321374795. -/
theorem prefix23_excl_1111111111151111121132 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 107321374795) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 107321374795 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 107321374795 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111211113111211 with a23>=12 (run 720): P_23=94143178827, D_23=2^(26+a)>=274877906944, S_23=96183808075. (D_22-94143178827)*n <= 96183808075 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>96183808075. -/
theorem prefix23_excl_1111111111211113111211 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 94143178827) * n <= 96183808075) := by
  have hD : (274877906944 : Nat) <= 2 ^ (26 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 26 + a)
  have hd : 180734728117 <= 2 ^ (26 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (26 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 96183808075 < (2 ^ (26 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (26 + a)) 96183808075 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111211143121313 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=122217132107. (D_22-94143178827)*n <= 122217132107 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>122217132107. -/
theorem prefix23_excl_1111111111211143121313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 122217132107) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 122217132107 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 122217132107 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111211313213142 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=137050648651. (D_22-94143178827)*n <= 137050648651 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137050648651. -/
theorem prefix23_excl_1111111111211313213142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 137050648651) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137050648651 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 137050648651 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111212422121111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=127287537739. (D_22-94143178827)*n <= 127287537739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>127287537739. -/
theorem prefix23_excl_1111111111212422121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 127287537739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 127287537739 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 127287537739 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111215121412111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=172583563339. (D_22-94143178827)*n <= 172583563339 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>172583563339. -/
theorem prefix23_excl_1111111111215121412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 172583563339) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 172583563339 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 172583563339 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111221112131412 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=104052936779. (D_22-94143178827)*n <= 104052936779 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>104052936779. -/
theorem prefix23_excl_1111111111221112131412 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 104052936779) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 104052936779 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 104052936779 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111222311141211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=123579158603. (D_22-94143178827)*n <= 123579158603 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>123579158603. -/
theorem prefix23_excl_1111111111222311141211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 123579158603) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 123579158603 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 123579158603 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111231111121132 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=100732276811. (D_22-94143178827)*n <= 100732276811 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>100732276811. -/
theorem prefix23_excl_1111111111231111121132 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 100732276811) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 100732276811 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 100732276811 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111232212212111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=122604851275. (D_22-94143178827)*n <= 122604851275 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>122604851275. -/
theorem prefix23_excl_1111111111232212212111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 122604851275) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 122604851275 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 122604851275 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111311131112111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=100399284299. (D_22-94143178827)*n <= 100399284299 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>100399284299. -/
theorem prefix23_excl_1111111111311131112111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 100399284299) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 100399284299 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 100399284299 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111411121314121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=128167419979. (D_22-94143178827)*n <= 128167419979 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>128167419979. -/
theorem prefix23_excl_1111111111411121314121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 128167419979) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 128167419979 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 128167419979 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111421211131115 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=125821067339. (D_22-94143178827)*n <= 125821067339 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>125821067339. -/
theorem prefix23_excl_1111111111421211131115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 125821067339) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 125821067339 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 125821067339 R n hRn hbound
-- Prefix-23 exclusion, case 1111111111511111211322 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=116057956427. (D_22-94143178827)*n <= 116057956427 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>116057956427. -/
theorem prefix23_excl_1111111111511111211322 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 116057956427) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 116057956427 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 116057956427 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112111131112111 with a23>=12 (run 720): P_23=94143178827, D_23=2^(26+a)>=274877906944, S_23=97271231563. (D_22-94143178827)*n <= 97271231563 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>97271231563. -/
theorem prefix23_excl_1111111112111131112111 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 94143178827) * n <= 97271231563) := by
  have hD : (274877906944 : Nat) <= 2 ^ (26 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 26 + a)
  have hd : 180734728117 <= 2 ^ (26 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (26 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 97271231563 < (2 ^ (26 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (26 + a)) 97271231563 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112111212121191 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=140151338059. (D_22-94143178827)*n <= 140151338059 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140151338059. -/
theorem prefix23_excl_1111111112111212121191 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 140151338059) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140151338059 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 140151338059 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112112131232213 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=121798292555. (D_22-94143178827)*n <= 121798292555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>121798292555. -/
theorem prefix23_excl_1111111112112131232213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 121798292555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 121798292555 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 121798292555 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112113132131421 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=175684252747. (D_22-94143178827)*n <= 175684252747 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>175684252747. -/
theorem prefix23_excl_1111111112113132131421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 175684252747) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 175684252747 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 175684252747 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112121121132121 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=101108913227. (D_22-94143178827)*n <= 101108913227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>101108913227. -/
theorem prefix23_excl_1111111112121121132121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 101108913227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 101108913227 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 101108913227 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112121531211112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=180168070219. (D_22-94143178827)*n <= 180168070219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>180168070219. -/
theorem prefix23_excl_1111111112121531211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 180168070219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 180168070219 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 180168070219 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112124221211113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=148154684491. (D_22-94143178827)*n <= 148154684491 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>148154684491. -/
theorem prefix23_excl_1111111112124221211113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 148154684491) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 148154684491 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 148154684491 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112131212111331 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=110673155147. (D_22-94143178827)*n <= 110673155147 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>110673155147. -/
theorem prefix23_excl_1111111112131212111331 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 110673155147) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 110673155147 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 110673155147 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112211121314121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=111155299403. (D_22-94143178827)*n <= 111155299403 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>111155299403. -/
theorem prefix23_excl_1111111112211121314121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 111155299403) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 111155299403 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 111155299403 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112211221152211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=133027873867. (D_22-94143178827)*n <= 133027873867 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>133027873867. -/
theorem prefix23_excl_1111111112211221152211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 133027873867) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 133027873867 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 133027873867 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112212112211133 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=104911717451. (D_22-94143178827)*n <= 104911717451 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>104911717451. -/
theorem prefix23_excl_1111111112212112211133 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 104911717451) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 104911717451 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 104911717451 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112221211131115 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=109982123083. (D_22-94143178827)*n <= 109982123083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>109982123083. -/
theorem prefix23_excl_1111111112221211131115 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 109982123083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 109982123083 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 109982123083 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112223111412111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=140444632139. (D_22-94143178827)*n <= 140444632139 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140444632139. -/
theorem prefix23_excl_1111111112223111412111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 140444632139) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140444632139 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 140444632139 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112311111211322 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=105100567627. (D_22-94143178827)*n <= 105100567627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>105100567627. -/
theorem prefix23_excl_1111111112311111211322 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 105100567627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 105100567627 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 105100567627 R n hRn hbound
-- Prefix-23 exclusion, case 1111111112312221112421 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=148447978571. (D_22-94143178827)*n <= 148447978571 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>148447978571. -/
theorem prefix23_excl_1111111112312221112421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 148447978571) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 148447978571 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 148447978571 R n hRn hbound
-- Prefix-23 exclusion, case 1111111113111114131411 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=125946612811. (D_22-94143178827)*n <= 125946612811 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>125946612811. -/
theorem prefix23_excl_1111111113111114131411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 125946612811) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 125946612811 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 125946612811 R n hRn hbound
-- Prefix-23 exclusion, case 1111111113121113412111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=133363371083. (D_22-94143178827)*n <= 133363371083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>133363371083. -/
theorem prefix23_excl_1111111113121113412111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 133363371083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 133363371083 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 133363371083 R n hRn hbound
-- Prefix-23 exclusion, case 1111111113131112211211 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=113837149259. (D_22-94143178827)*n <= 113837149259 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>113837149259. -/
theorem prefix23_excl_1111111113131112211211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 113837149259) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 113837149259 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 113837149259 R n hRn hbound
-- Prefix-23 exclusion, case 1111111115111112113222 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=131310312523. (D_22-94143178827)*n <= 131310312523 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>131310312523. -/
theorem prefix23_excl_1111111115111112113222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 131310312523) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 131310312523 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 131310312523 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121111114131411 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=110044895819. (D_22-94143178827)*n <= 110044895819 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>110044895819. -/
theorem prefix23_excl_1111111121111114131411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 110044895819) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 110044895819 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 110044895819 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121111153221221 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=161982241355. (D_22-94143178827)*n <= 161982241355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>161982241355. -/
theorem prefix23_excl_1111111121111153221221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 161982241355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 161982241355 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 161982241355 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121111311121112 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=98969475659. (D_22-94143178827)*n <= 98969475659 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>98969475659. -/
theorem prefix23_excl_1111111121111311121112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 98969475659) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 98969475659 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 98969475659 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121121113412111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=113753274955. (D_22-94143178827)*n <= 113753274955 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>113753274955. -/
theorem prefix23_excl_1111111121121113412111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 113753274955) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 113753274955 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 113753274955 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121121312322131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=144215784011. (D_22-94143178827)*n <= 144215784011 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>144215784011. -/
theorem prefix23_excl_1111111121121312322131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 144215784011) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 144215784011 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 144215784011 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121122411211113 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=124689562187. (D_22-94143178827)*n <= 124689562187 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>124689562187. -/
theorem prefix23_excl_1111111121122411211113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 124689562187) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 124689562187 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 124689562187 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121131112211211 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=103990164043. (D_22-94143178827)*n <= 103990164043 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>103990164043. -/
theorem prefix23_excl_1111111121131112211211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 103990164043) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 103990164043 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 103990164043 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121211151221213 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=135332555339. (D_22-94143178827)*n <= 135332555339 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>135332555339. -/
theorem prefix23_excl_1111111121211151221213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 135332555339) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 135332555339 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 135332555339 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121215312111121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=227475483211. (D_22-94143178827)*n <= 227475483211 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>227475483211. -/
theorem prefix23_excl_1111111121215312111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 227475483211) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 227475483211 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 227475483211 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121232311111511 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=183352633931. (D_22-94143178827)*n <= 183352633931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>183352633931. -/
theorem prefix23_excl_1111111121232311111511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 183352633931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 183352633931 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 183352633931 R n hRn hbound
-- Prefix-23 exclusion, case 1111111121242212111131 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=179455404619. (D_22-94143178827)*n <= 179455404619 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>179455404619. -/
theorem prefix23_excl_1111111121242212111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 179455404619) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 179455404619 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 179455404619 R n hRn hbound
-- Prefix-23 exclusion, case 1111111122113121221211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=117712745035. (D_22-94143178827)*n <= 117712745035 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>117712745035. -/
theorem prefix23_excl_1111111122113121221211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 117712745035) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 117712745035 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 117712745035 R n hRn hbound
-- Prefix-23 exclusion, case 1111111122121122111332 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=114590954059. (D_22-94143178827)*n <= 114590954059 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>114590954059. -/
theorem prefix23_excl_1111111122121122111332 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 114590954059) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 114590954059 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 114590954059 R n hRn hbound
-- Prefix-23 exclusion, case 1111111122131222311211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=172374143563. (D_22-94143178827)*n <= 172374143563 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>172374143563. -/
theorem prefix23_excl_1111111122131222311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 172374143563) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 172374143563 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 172374143563 R n hRn hbound
-- Prefix-23 exclusion, case 1111111122212111311153 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=135081464395. (D_22-94143178827)*n <= 135081464395 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>135081464395. -/
theorem prefix23_excl_1111111122212111311153 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 135081464395) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 135081464395 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 135081464395 R n hRn hbound
-- Prefix-23 exclusion, case 1111111123111112113222 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=112726745675. (D_22-94143178827)*n <= 112726745675 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>112726745675. -/
theorem prefix23_excl_1111111123111112113222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 112726745675) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 112726745675 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 112726745675 R n hRn hbound
-- Prefix-23 exclusion, case 1111111123214122111121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=234556744267. (D_22-94143178827)*n <= 234556744267 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>234556744267. -/
theorem prefix23_excl_1111111123214122111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 234556744267) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 234556744267 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 234556744267 R n hRn hbound
-- Prefix-23 exclusion, case 1111111131111141314111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=146143297099. (D_22-94143178827)*n <= 146143297099 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>146143297099. -/
theorem prefix23_excl_1111111131111141314111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 146143297099) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 146143297099 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 146143297099 R n hRn hbound
-- Prefix-23 exclusion, case 1111111131111312151132 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=158630461003. (D_22-94143178827)*n <= 158630461003 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>158630461003. -/
theorem prefix23_excl_1111111131111312151132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 158630461003) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 158630461003 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 158630461003 R n hRn hbound
-- Prefix-23 exclusion, case 1111111131211134121113 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=161563401803. (D_22-94143178827)*n <= 161563401803 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>161563401803. -/
theorem prefix23_excl_1111111131211134121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 161563401803) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 161563401803 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 161563401803 R n hRn hbound
-- Prefix-23 exclusion, case 1111111131311122112116 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=140864003659. (D_22-94143178827)*n <= 140864003659 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140864003659. -/
theorem prefix23_excl_1111111131311122112116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 140864003659) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140864003659 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 140864003659 R n hRn hbound
-- Prefix-23 exclusion, case 1111111131341121131122 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=282995662411. (D_22-94143178827)*n <= 282995662411 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>282995662411. -/
theorem prefix23_excl_1111111131341121131122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 282995662411) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 282995662411 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 282995662411 R n hRn hbound
-- Prefix-23 exclusion, case 1111111132121132311213 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=188799675979. (D_22-94143178827)*n <= 188799675979 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188799675979. -/
theorem prefix23_excl_1111111132121132311213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 188799675979) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188799675979 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 188799675979 R n hRn hbound
-- Prefix-23 exclusion, case 1111111132211212151111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=179036565067. (D_22-94143178827)*n <= 179036565067 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>179036565067. -/
theorem prefix23_excl_1111111132211212151111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 179036565067) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 179036565067 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 179036565067 R n hRn hbound
-- Prefix-23 exclusion, case 1111111142211311212213 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=214611682891. (D_22-94143178827)*n <= 214611682891 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>214611682891. -/
theorem prefix23_excl_1111111142211311212213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 214611682891) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 214611682891 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 214611682891 R n hRn hbound
-- Prefix-23 exclusion, case 1111111143212111112122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=224374793803. (D_22-94143178827)*n <= 224374793803 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>224374793803. -/
theorem prefix23_excl_1111111143212111112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 224374793803) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 224374793803 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 224374793803 R n hRn hbound
-- Prefix-23 exclusion, case 1111111151111121132221 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=154188846667. (D_22-94143178827)*n <= 154188846667 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>154188846667. -/
theorem prefix23_excl_1111111151111121132221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 154188846667) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 154188846667 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 154188846667 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211111141314111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=120143237963. (D_22-94143178827)*n <= 120143237963 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>120143237963. -/
theorem prefix23_excl_1111111211111141314111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 120143237963) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 120143237963 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 120143237963 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211111211121121 with a23>=12 (run 720): P_23=94143178827, D_23=2^(26+a)>=274877906944, S_23=98733052747. (D_22-94143178827)*n <= 98733052747 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>98733052747. -/
theorem prefix23_excl_1111111211111211121121 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 94143178827) * n <= 98733052747) := by
  have hD : (274877906944 : Nat) <= 2 ^ (26 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 26 + a)
  have hd : 180734728117 <= 2 ^ (26 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (26 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 98733052747 < (2 ^ (26 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (26 + a)) 98733052747 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211111312151132 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=126386819915. (D_22-94143178827)*n <= 126386819915 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>126386819915. -/
theorem prefix23_excl_1111111211111312151132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 126386819915) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 126386819915 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 126386819915 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211113111211122 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=101651059531. (D_22-94143178827)*n <= 101651059531 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>101651059531. -/
theorem prefix23_excl_1111111211113111211122 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 101651059531) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 101651059531 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 101651059531 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211211134121113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=127853290315. (D_22-94143178827)*n <= 127853290315 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>127853290315. -/
theorem prefix23_excl_1111111211211134121113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 127853290315) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 127853290315 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 127853290315 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211212141412211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=190329185099. (D_22-94143178827)*n <= 190329185099 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>190329185099. -/
theorem prefix23_excl_1111111211212141412211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 190329185099) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 190329185099 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 190329185099 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211311122112116 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=117503591243. (D_22-94143178827)*n <= 117503591243 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>117503591243. -/
theorem prefix23_excl_1111111211311122112116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 117503591243) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 117503591243 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 117503591243 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211312111141212 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=117901329227. (D_22-94143178827)*n <= 117901329227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>117901329227. -/
theorem prefix23_excl_1111111211312111141212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 117901329227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 117901329227 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 117901329227 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211341121131122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=188569420619. (D_22-94143178827)*n <= 188569420619 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188569420619. -/
theorem prefix23_excl_1111111211341121131122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 188569420619) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188569420619 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 188569420619 R n hRn hbound
-- Prefix-23 exclusion, case 1111111211412321123111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=243628557131. (D_22-94143178827)*n <= 243628557131 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>243628557131. -/
theorem prefix23_excl_1111111211412321123111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 243628557131) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 243628557131 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 243628557131 R n hRn hbound
-- Prefix-23 exclusion, case 1111111212111111311333 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=108284865355. (D_22-94143178827)*n <= 108284865355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>108284865355. -/
theorem prefix23_excl_1111111212111111311333 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 108284865355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 108284865355 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 108284865355 R n hRn hbound
-- Prefix-23 exclusion, case 1111111212112231141312 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=179350694731. (D_22-94143178827)*n <= 179350694731 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>179350694731. -/
theorem prefix23_excl_1111111212112231141312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 179350694731) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 179350694731 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 179350694731 R n hRn hbound
-- Prefix-23 exclusion, case 1111111212121132311213 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=141471427403. (D_22-94143178827)*n <= 141471427403 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>141471427403. -/
theorem prefix23_excl_1111111212121132311213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 141471427403) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 141471427403 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 141471427403 R n hRn hbound
-- Prefix-23 exclusion, case 1111111212211212151111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=136589871947. (D_22-94143178827)*n <= 136589871947 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136589871947. -/
theorem prefix23_excl_1111111212211212151111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 136589871947) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136589871947 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 136589871947 R n hRn hbound
-- Prefix-23 exclusion, case 1111111212231212222121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=194770799435. (D_22-94143178827)*n <= 194770799435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>194770799435. -/
theorem prefix23_excl_1111111212231212222121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 194770799435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 194770799435 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 194770799435 R n hRn hbound
-- Prefix-23 exclusion, case 1111111213112221242121 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=234494237515. (D_22-94143178827)*n <= 234494237515 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>234494237515. -/
theorem prefix23_excl_1111111213112221242121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 234494237515) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 234494237515 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 234494237515 R n hRn hbound
-- Prefix-23 exclusion, case 1111111213311211212212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=160704355147. (D_22-94143178827)*n <= 160704355147 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160704355147. -/
theorem prefix23_excl_1111111213311211212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 160704355147) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160704355147 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 160704355147 R n hRn hbound
-- Prefix-23 exclusion, case 1111111221212112311223 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=133007038283. (D_22-94143178827)*n <= 133007038283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>133007038283. -/
theorem prefix23_excl_1111111221212112311223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 133007038283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 133007038283 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 133007038283 R n hRn hbound
-- Prefix-23 exclusion, case 1111111221312223112112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=220079560523. (D_22-94143178827)*n <= 220079560523 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>220079560523. -/
theorem prefix23_excl_1111111221312223112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 220079560523) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 220079560523 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 220079560523 R n hRn hbound
-- Prefix-23 exclusion, case 1111111222111114311212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=140717090635. (D_22-94143178827)*n <= 140717090635 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140717090635. -/
theorem prefix23_excl_1111111222111114311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 140717090635) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140717090635 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 140717090635 R n hRn hbound
-- Prefix-23 exclusion, case 1111111222121113111531 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=172730476363. (D_22-94143178827)*n <= 172730476363 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>172730476363. -/
theorem prefix23_excl_1111111222121113111531 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 172730476363) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 172730476363 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 172730476363 R n hRn hbound
-- Prefix-23 exclusion, case 1111111222211311212213 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=154377430859. (D_22-94143178827)*n <= 154377430859 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>154377430859. -/
theorem prefix23_excl_1111111222211311212213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 154377430859) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 154377430859 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 154377430859 R n hRn hbound
-- Prefix-23 exclusion, case 1111111223212111112122 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=159258986315. (D_22-94143178827)*n <= 159258986315 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159258986315. -/
theorem prefix23_excl_1111111223212111112122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 159258986315) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159258986315 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 159258986315 R n hRn hbound
-- Prefix-23 exclusion, case 1111111231111121132221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=124166012747. (D_22-94143178827)*n <= 124166012747 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>124166012747. -/
theorem prefix23_excl_1111111231111121132221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 124166012747) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 124166012747 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 124166012747 R n hRn hbound
-- Prefix-23 exclusion, case 1111111231212211131111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=149359247179. (D_22-94143178827)*n <= 149359247179 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>149359247179. -/
theorem prefix23_excl_1111111231212211131111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 149359247179) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 149359247179 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 149359247179 R n hRn hbound
-- Prefix-23 exclusion, case 1111111232111121111122 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=129345871691. (D_22-94143178827)*n <= 129345871691 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>129345871691. -/
theorem prefix23_excl_1111111232111121111122 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 129345871691) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 129345871691 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 129345871691 R n hRn hbound
-- Prefix-23 exclusion, case 1111111233121211111121 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=195818430283. (D_22-94143178827)*n <= 195818430283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>195818430283. -/
theorem prefix23_excl_1111111233121211111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 195818430283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 195818430283 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 195818430283 R n hRn hbound
-- Prefix-23 exclusion, case 1111111242111311121121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=197871488843. (D_22-94143178827)*n <= 197871488843 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197871488843. -/
theorem prefix23_excl_1111111242111311121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 197871488843) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197871488843 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 197871488843 R n hRn hbound
-- Prefix-23 exclusion, case 1111111311111111112435 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=124500977995. (D_22-94143178827)*n <= 124500977995 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>124500977995. -/
theorem prefix23_excl_1111111311111111112435 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 124500977995) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 124500977995 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 124500977995 R n hRn hbound
-- Prefix-23 exclusion, case 1111111311121122151112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=140507670859. (D_22-94143178827)*n <= 140507670859 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140507670859. -/
theorem prefix23_excl_1111111311121122151112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 140507670859) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140507670859 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 140507670859 R n hRn hbound
-- Prefix-23 exclusion, case 1111111311131223211131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=189700925771. (D_22-94143178827)*n <= 189700925771 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>189700925771. -/
theorem prefix23_excl_1111111311131223211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 189700925771) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 189700925771 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 189700925771 R n hRn hbound
-- Prefix-23 exclusion, case 1111111312111341211131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=203863447883. (D_22-94143178827)*n <= 203863447883 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>203863447883. -/
theorem prefix23_excl_1111111312111341211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 203863447883) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 203863447883 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 203863447883 R n hRn hbound
-- Prefix-23 exclusion, case 1111111321111232222111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=178722435403. (D_22-94143178827)*n <= 178722435403 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>178722435403. -/
theorem prefix23_excl_1111111321111232222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 178722435403) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 178722435403 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 178722435403 R n hRn hbound
-- Prefix-23 exclusion, case 1111111323111111111115 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=155885572427. (D_22-94143178827)*n <= 155885572427 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>155885572427. -/
theorem prefix23_excl_1111111323111111111115 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 155885572427) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 155885572427 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 155885572427 R n hRn hbound
-- Prefix-23 exclusion, case 1111111411311142111111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=226532562251. (D_22-94143178827)*n <= 226532562251 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226532562251. -/
theorem prefix23_excl_1111111411311142111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 226532562251) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226532562251 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 226532562251 R n hRn hbound
-- Prefix-23 exclusion, case 1111111422113112122131 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=292025804107. (D_22-94143178827)*n <= 292025804107 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>292025804107. -/
theorem prefix23_excl_1111111422113112122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 292025804107) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 292025804107 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 292025804107 R n hRn hbound
-- Prefix-23 exclusion, case 1111111511111211322212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=192801615179. (D_22-94143178827)*n <= 192801615179 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>192801615179. -/
theorem prefix23_excl_1111111511111211322212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 192801615179) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 192801615179 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 192801615179 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111111111112435 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=109322078411. (D_22-94143178827)*n <= 109322078411 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>109322078411. -/
theorem prefix23_excl_1111112111111111112435 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 109322078411) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 109322078411 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 109322078411 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111111413141112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=137438234827. (D_22-94143178827)*n <= 137438234827 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137438234827. -/
theorem prefix23_excl_1111112111111413141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 137438234827) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137438234827 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 137438234827 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111112211314115 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=127675123915. (D_22-94143178827)*n <= 127675123915 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>127675123915. -/
theorem prefix23_excl_1111112111112211314115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 127675123915) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 127675123915 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 127675123915 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111113121511322 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=159688509643. (D_22-94143178827)*n <= 159688509643 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159688509643. -/
theorem prefix23_excl_1111112111113121511322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 159688509643) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159688509643 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 159688509643 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111121122151112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=117325424843. (D_22-94143178827)*n <= 117325424843 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>117325424843. -/
theorem prefix23_excl_1111112111121122151112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 117325424843) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 117325424843 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 117325424843 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111122111121312 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=104639391947. (D_22-94143178827)*n <= 104639391947 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>104639391947. -/
theorem prefix23_excl_1111112111122111121312 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 104639391947) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 104639391947 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 104639391947 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111131223211131 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=141922052299. (D_22-94143178827)*n <= 141922052299 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>141922052299. -/
theorem prefix23_excl_1111112111131223211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 141922052299) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 141922052299 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 141922052299 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111221114212121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=124846627019. (D_22-94143178827)*n <= 124846627019 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>124846627019. -/
theorem prefix23_excl_1111112111221114212121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 124846627019) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 124846627019 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 124846627019 R n hRn hbound
-- Prefix-23 exclusion, case 1111112111311313112223 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=154324809931. (D_22-94143178827)*n <= 154324809931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>154324809931. -/
theorem prefix23_excl_1111112111311313112223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 154324809931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 154324809931 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 154324809931 R n hRn hbound
-- Prefix-23 exclusion, case 1111112112111341211131 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=149003313355. (D_22-94143178827)*n <= 149003313355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>149003313355. -/
theorem prefix23_excl_1111112112111341211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 149003313355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 149003313355 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 149003313355 R n hRn hbound
-- Prefix-23 exclusion, case 1111112112121414122111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=247012122827. (D_22-94143178827)*n <= 247012122827 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>247012122827. -/
theorem prefix23_excl_1111112112121414122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 247012122827) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 247012122827 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 247012122827 R n hRn hbound
-- Prefix-23 exclusion, case 1111112112122211511111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=156420071627. (D_22-94143178827)*n <= 156420071627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156420071627. -/
theorem prefix23_excl_1111112112122211511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 156420071627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156420071627 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 156420071627 R n hRn hbound
-- Prefix-23 exclusion, case 1111112112132111131111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=124406685899. (D_22-94143178827)*n <= 124406685899 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>124406685899. -/
theorem prefix23_excl_1111112112132111131111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 124406685899) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 124406685899 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 124406685899 R n hRn hbound
-- Prefix-23 exclusion, case 1111112112211122114114 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=126166450379. (D_22-94143178827)*n <= 126166450379 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>126166450379. -/
theorem prefix23_excl_1111112112211122114114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 126166450379) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 126166450379 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 126166450379 R n hRn hbound
-- Prefix-23 exclusion, case 1111112112221222111121 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=134557515979. (D_22-94143178827)*n <= 134557515979 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>134557515979. -/
theorem prefix23_excl_1111112112221222111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 134557515979) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 134557515979 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 134557515979 R n hRn hbound
-- Prefix-23 exclusion, case 1111112121111232222111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=136432807115. (D_22-94143178827)*n <= 136432807115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136432807115. -/
theorem prefix23_excl_1111112121111232222111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 136432807115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136432807115 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 136432807115 R n hRn hbound
-- Prefix-23 exclusion, case 1111112121121112121111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=109350694091. (D_22-94143178827)*n <= 109350694091 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>109350694091. -/
theorem prefix23_excl_1111112121121112121111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 109350694091) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 109350694091 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 109350694091 R n hRn hbound
-- Prefix-23 exclusion, case 1111112122112121511111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=159960702155. (D_22-94143178827)*n <= 159960702155 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159960702155. -/
theorem prefix23_excl_1111112122112121511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 159960702155) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159960702155 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 159960702155 R n hRn hbound
-- Prefix-23 exclusion, case 1111112122212121131132 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=156838911179. (D_22-94143178827)*n <= 156838911179 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156838911179. -/
theorem prefix23_excl_1111112122212121131132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 156838911179) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156838911179 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 156838911179 R n hRn hbound
-- Prefix-23 exclusion, case 1111112123111111111115 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=125014375627. (D_22-94143178827)*n <= 125014375627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>125014375627. -/
theorem prefix23_excl_1111112123111111111115 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 125014375627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 125014375627 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 125014375627 R n hRn hbound
-- Prefix-23 exclusion, case 1111112131214111121111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=183237506251. (D_22-94143178827)*n <= 183237506251 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>183237506251. -/
theorem prefix23_excl_1111112131214111121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 183237506251) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 183237506251 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 183237506251 R n hRn hbound
-- Prefix-23 exclusion, case 1111112211112611111221 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=197232811723. (D_22-94143178827)*n <= 197232811723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197232811723. -/
theorem prefix23_excl_1111112211112611111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 197232811723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197232811723 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 197232811723 R n hRn hbound
-- Prefix-23 exclusion, case 1111112211311142111111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=160337870539. (D_22-94143178827)*n <= 160337870539 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160337870539. -/
theorem prefix23_excl_1111112211311142111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 160337870539) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160337870539 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 160337870539 R n hRn hbound
-- Prefix-23 exclusion, case 1111112213112322111211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=235405373131. (D_22-94143178827)*n <= 235405373131 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>235405373131. -/
theorem prefix23_excl_1111112213112322111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 235405373131) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 235405373131 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 235405373131 R n hRn hbound
-- Prefix-23 exclusion, case 1111112222113112122131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=193084491467. (D_22-94143178827)*n <= 193084491467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193084491467. -/
theorem prefix23_excl_1111112222113112122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 193084491467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193084491467 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 193084491467 R n hRn hbound
-- Prefix-23 exclusion, case 1111112232121111121221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=193964373707. (D_22-94143178827)*n <= 193964373707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193964373707. -/
theorem prefix23_excl_1111112232121111121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 193964373707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193964373707 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 193964373707 R n hRn hbound
-- Prefix-23 exclusion, case 1111112311111211322212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=143472397003. (D_22-94143178827)*n <= 143472397003 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>143472397003. -/
theorem prefix23_excl_1111112311111211322212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 143472397003) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 143472397003 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 143472397003 R n hRn hbound
-- Prefix-23 exclusion, case 1111112311113112211221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=148165102283. (D_22-94143178827)*n <= 148165102283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>148165102283. -/
theorem prefix23_excl_1111112311113112211221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 148165102283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 148165102283 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 148165102283 R n hRn hbound
-- Prefix-23 exclusion, case 1111112312112211111121 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=152947223243. (D_22-94143178827)*n <= 152947223243 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152947223243. -/
theorem prefix23_excl_1111112312112211111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 152947223243) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152947223243 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 152947223243 R n hRn hbound
-- Prefix-23 exclusion, case 1111112321111211111221 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=147484089035. (D_22-94143178827)*n <= 147484089035 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>147484089035. -/
theorem prefix23_excl_1111112321111211111221 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 147484089035) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 147484089035 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 147484089035 R n hRn hbound
-- Prefix-23 exclusion, case 1111112331212111111213 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=250951023307. (D_22-94143178827)*n <= 250951023307 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>250951023307. -/
theorem prefix23_excl_1111112331212111111213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 250951023307) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 250951023307 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 250951023307 R n hRn hbound
-- Prefix-23 exclusion, case 1111112411112221212112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=203853030091. (D_22-94143178827)*n <= 203853030091 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>203853030091. -/
theorem prefix23_excl_1111112411112221212112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 203853030091) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 203853030091 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 203853030091 R n hRn hbound
-- Prefix-23 exclusion, case 1111113111111111124351 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=156859746763. (D_22-94143178827)*n <= 156859746763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156859746763. -/
theorem prefix23_excl_1111113111111111124351 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 156859746763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156859746763 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 156859746763 R n hRn hbound
-- Prefix-23 exclusion, case 1111113111111212111111 with a23>=12 (run 720): P_23=94143178827, D_23=2^(26+a)>=274877906944, S_23=112975464907. (D_22-94143178827)*n <= 112975464907 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>112975464907. -/
theorem prefix23_excl_1111113111111212111111 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 94143178827) * n <= 112975464907) := by
  have hD : (274877906944 : Nat) <= 2 ^ (26 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 26 + a)
  have hd : 180734728117 <= 2 ^ (26 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (26 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 112975464907 < (2 ^ (26 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (26 + a)) 112975464907 R n hRn hbound
-- Prefix-23 exclusion, case 1111113111113131111412 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=137333524939. (D_22-94143178827)*n <= 137333524939 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137333524939. -/
theorem prefix23_excl_1111113111113131111412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 137333524939) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137333524939 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 137333524939 R n hRn hbound
-- Prefix-23 exclusion, case 1111113111121121116113 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=138506701259. (D_22-94143178827)*n <= 138506701259 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>138506701259. -/
theorem prefix23_excl_1111113111121121116113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 138506701259) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 138506701259 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 138506701259 R n hRn hbound
-- Prefix-23 exclusion, case 1111113111211221511122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=172279851467. (D_22-94143178827)*n <= 172279851467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>172279851467. -/
theorem prefix23_excl_1111113111211221511122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 172279851467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 172279851467 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 172279851467 R n hRn hbound
-- Prefix-23 exclusion, case 1111113111223112112122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=161343564235. (D_22-94143178827)*n <= 161343564235 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>161343564235. -/
theorem prefix23_excl_1111113111223112112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 161343564235) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 161343564235 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 161343564235 R n hRn hbound
-- Prefix-23 exclusion, case 1111113113111212111211 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=140748609995. (D_22-94143178827)*n <= 140748609995 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140748609995. -/
theorem prefix23_excl_1111113113111212111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 140748609995) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140748609995 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 140748609995 R n hRn hbound
-- Prefix-23 exclusion, case 1111113121111223123112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=176721465803. (D_22-94143178827)*n <= 176721465803 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>176721465803. -/
theorem prefix23_excl_1111113121111223123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 176721465803) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 176721465803 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 176721465803 R n hRn hbound
-- Prefix-23 exclusion, case 1111113121212212211311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=181791871435. (D_22-94143178827)*n <= 181791871435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>181791871435. -/
theorem prefix23_excl_1111113121212212211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 181791871435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 181791871435 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 181791871435 R n hRn hbound
-- Prefix-23 exclusion, case 1111113131122111112141 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=178187936203. (D_22-94143178827)*n <= 178187936203 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>178187936203. -/
theorem prefix23_excl_1111113131122111112141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 178187936203) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 178187936203 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 178187936203 R n hRn hbound
-- Prefix-23 exclusion, case 1111113211112322221112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=229601998283. (D_22-94143178827)*n <= 229601998283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>229601998283. -/
theorem prefix23_excl_1111113211112322221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 229601998283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 229601998283 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 229601998283 R n hRn hbound
-- Prefix-23 exclusion, case 1111113311111221122131 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=182210710987. (D_22-94143178827)*n <= 182210710987 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>182210710987. -/
theorem prefix23_excl_1111113311111221122131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 182210710987) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 182210710987 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 182210710987 R n hRn hbound
-- Prefix-23 exclusion, case 1111114111111211111322 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=137322974155. (D_22-94143178827)*n <= 137322974155 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137322974155. -/
theorem prefix23_excl_1111114111111211111322 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 137322974155) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137322974155 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 137322974155 R n hRn hbound
-- Prefix-23 exclusion, case 1111114111112122113411 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=186317360075. (D_22-94143178827)*n <= 186317360075 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>186317360075. -/
theorem prefix23_excl_1111114111112122113411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 186317360075) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 186317360075 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 186317360075 R n hRn hbound
-- Prefix-23 exclusion, case 1111114121212111113114 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=198720117707. (D_22-94143178827)*n <= 198720117707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198720117707. -/
theorem prefix23_excl_1111114121212111113114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 198720117707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198720117707 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 198720117707 R n hRn hbound
-- Prefix-23 exclusion, case 1111114122111112242112 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=281099934667. (D_22-94143178827)*n <= 281099934667 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>281099934667. -/
theorem prefix23_excl_1111114122111112242112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 281099934667) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 281099934667 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 281099934667 R n hRn hbound
-- Prefix-23 exclusion, case 1111114131112111411121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=250846313419. (D_22-94143178827)*n <= 250846313419 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>250846313419. -/
theorem prefix23_excl_1111114131112111411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 250846313419) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 250846313419 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 250846313419 R n hRn hbound
-- Prefix-23 exclusion, case 1111115112111121323111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=292497264587. (D_22-94143178827)*n <= 292497264587 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>292497264587. -/
theorem prefix23_excl_1111115112111121323111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 292497264587) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 292497264587 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 292497264587 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111111111124351 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=125501462795. (D_22-94143178827)*n <= 125501462795 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>125501462795. -/
theorem prefix23_excl_1111121111111111124351 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 125501462795) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 125501462795 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 125501462795 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111111212111111 with a23>=13 (run 720): P_23=94143178827, D_23=2^(25+a)>=274877906944, S_23=103559321867. (D_22-94143178827)*n <= 103559321867 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>103559321867. -/
theorem prefix23_excl_1111121111111212111111 (a R n : Nat) (ha : 13 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 94143178827) * n <= 103559321867) := by
  have hD : (274877906944 : Nat) <= 2 ^ (25 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 25 + a)
  have hd : 180734728117 <= 2 ^ (25 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (25 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 103559321867 < (2 ^ (25 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (25 + a)) 103559321867 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111111441112111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=134290266379. (D_22-94143178827)*n <= 134290266379 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>134290266379. -/
theorem prefix23_excl_1111121111111441112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 134290266379) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 134290266379 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 134290266379 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111112212114111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=109494769931. (D_22-94143178827)*n <= 109494769931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>109494769931. -/
theorem prefix23_excl_1111121111112212114111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 109494769931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 109494769931 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 109494769931 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111113131111412 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=115738351883. (D_22-94143178827)*n <= 115738351883 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>115738351883. -/
theorem prefix23_excl_1111121111113131111412 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 115738351883) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 115738351883 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 115738351883 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111114131411121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=163380730123. (D_22-94143178827)*n <= 163380730123 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>163380730123. -/
theorem prefix23_excl_1111121111114131411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 163380730123) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 163380730123 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 163380730123 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111121121116113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=116324940043. (D_22-94143178827)*n <= 116324940043 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>116324940043. -/
theorem prefix23_excl_1111121111121121116113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 116324940043) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 116324940043 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 116324940043 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111122113141151 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=161620965643. (D_22-94143178827)*n <= 161620965643 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>161620965643. -/
theorem prefix23_excl_1111121111122113141151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 161620965643) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 161620965643 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 161620965643 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111133122312113 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=197153880331. (D_22-94143178827)*n <= 197153880331 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197153880331. -/
theorem prefix23_excl_1111121111133122312113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 197153880331) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197153880331 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 197153880331 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111211112231222 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=112134416651. (D_22-94143178827)*n <= 112134416651 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>112134416651. -/
theorem prefix23_excl_1111121111211112231222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 112134416651) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 112134416651 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 112134416651 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111211221511122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=133211515147. (D_22-94143178827)*n <= 133211515147 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>133211515147. -/
theorem prefix23_excl_1111121111211221511122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 133211515147) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 133211515147 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 133211515147 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111221111213122 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=110961240331. (D_22-94143178827)*n <= 110961240331 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>110961240331. -/
theorem prefix23_excl_1111121111221111213122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 110961240331) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 110961240331 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 110961240331 R n hRn hbound
-- Prefix-23 exclusion, case 1111121111223112112122 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=127743371531. (D_22-94143178827)*n <= 127743371531 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>127743371531. -/
theorem prefix23_excl_1111121111223112112122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 127743371531) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 127743371531 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 127743371531 R n hRn hbound
-- Prefix-23 exclusion, case 1111121112211142121211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=142345834763. (D_22-94143178827)*n <= 142345834763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>142345834763. -/
theorem prefix23_excl_1111121112211142121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 142345834763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 142345834763 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 142345834763 R n hRn hbound
-- Prefix-23 exclusion, case 1111121113111212111211 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=117445894411. (D_22-94143178827)*n <= 117445894411 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>117445894411. -/
theorem prefix23_excl_1111121113111212111211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 117445894411) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 117445894411 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 117445894411 R n hRn hbound
-- Prefix-23 exclusion, case 1111121121111112111113 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=107912772875. (D_22-94143178827)*n <= 107912772875 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>107912772875. -/
theorem prefix23_excl_1111121121111112111113 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 107912772875) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 107912772875 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 107912772875 R n hRn hbound
-- Prefix-23 exclusion, case 1111121121111223123112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=135432322315. (D_22-94143178827)*n <= 135432322315 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>135432322315. -/
theorem prefix23_excl_1111121121111223123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 135432322315) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 135432322315 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 135432322315 R n hRn hbound
-- Prefix-23 exclusion, case 1111121121113412111311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=180728347915. (D_22-94143178827)*n <= 180728347915 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>180728347915. -/
theorem prefix23_excl_1111121121113412111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 180728347915) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 180728347915 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 180728347915 R n hRn hbound
-- Prefix-23 exclusion, case 1111121121121111112412 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=113182047499. (D_22-94143178827)*n <= 113182047499 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>113182047499. -/
theorem prefix23_excl_1111121121121111112412 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 113182047499) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 113182047499 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 113182047499 R n hRn hbound
-- Prefix-23 exclusion, case 1111121121212212211311 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=137967525131. (D_22-94143178827)*n <= 137967525131 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137967525131. -/
theorem prefix23_excl_1111121121212212211311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 137967525131) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137967525131 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 137967525131 R n hRn hbound
-- Prefix-23 exclusion, case 1111121121222115111113 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=196148452619. (D_22-94143178827)*n <= 196148452619 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196148452619. -/
theorem prefix23_excl_1111121121222115111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 196148452619) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196148452619 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 196148452619 R n hRn hbound
-- Prefix-23 exclusion, case 1111121121321111311115 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=148128374027. (D_22-94143178827)*n <= 148128374027 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>148128374027. -/
theorem prefix23_excl_1111121121321111311115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 148128374027) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 148128374027 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 148128374027 R n hRn hbound
-- Prefix-23 exclusion, case 1111121122112112211242 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=137485380875. (D_22-94143178827)*n <= 137485380875 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137485380875. -/
theorem prefix23_excl_1111121122112112211242 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 137485380875) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137485380875 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 137485380875 R n hRn hbound
-- Prefix-23 exclusion, case 1111121122212221111211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=155838426379. (D_22-94143178827)*n <= 155838426379 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>155838426379. -/
theorem prefix23_excl_1111121122212221111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 155838426379) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 155838426379 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 155838426379 R n hRn hbound
-- Prefix-23 exclusion, case 1111121131111412221111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=168576681227. (D_22-94143178827)*n <= 168576681227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>168576681227. -/
theorem prefix23_excl_1111121131111412221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 168576681227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 168576681227 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 168576681227 R n hRn hbound
-- Prefix-23 exclusion, case 1111121131122111112141 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=136165557515. (D_22-94143178827)*n <= 136165557515 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136165557515. -/
theorem prefix23_excl_1111121131122111112141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 136165557515) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136165557515 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 136165557515 R n hRn hbound
-- Prefix-23 exclusion, case 1111121132111331111111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=184772224267. (D_22-94143178827)*n <= 184772224267 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>184772224267. -/
theorem prefix23_excl_1111121132111331111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 184772224267) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 184772224267 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 184772224267 R n hRn hbound
-- Prefix-23 exclusion, case 1111121211112322221112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=161872588555. (D_22-94143178827)*n <= 161872588555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>161872588555. -/
theorem prefix23_excl_1111121211112322221112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 161872588555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 161872588555 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 161872588555 R n hRn hbound
-- Prefix-23 exclusion, case 1111121211211121211112 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=117222887179. (D_22-94143178827)*n <= 117222887179 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>117222887179. -/
theorem prefix23_excl_1111121211211121211112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 117222887179) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 117222887179 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 117222887179 R n hRn hbound
-- Prefix-23 exclusion, case 1111121211221211212411 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=147625660171. (D_22-94143178827)*n <= 147625660171 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>147625660171. -/
theorem prefix23_excl_1111121211221211212411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 147625660171) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 147625660171 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 147625660171 R n hRn hbound
-- Prefix-23 exclusion, case 1111121212131114111322 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=198285385483. (D_22-94143178827)*n <= 198285385483 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198285385483. -/
theorem prefix23_excl_1111121212131114111322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 198285385483) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198285385483 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 198285385483 R n hRn hbound
-- Prefix-23 exclusion, case 1111121221121215111111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=195016947467. (D_22-94143178827)*n <= 195016947467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>195016947467. -/
theorem prefix23_excl_1111121221121215111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 195016947467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 195016947467 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 195016947467 R n hRn hbound
-- Prefix-23 exclusion, case 1111121221331122121113 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=316449208075. (D_22-94143178827)*n <= 316449208075 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>316449208075. -/
theorem prefix23_excl_1111121221331122121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 316449208075) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 316449208075 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 316449208075 R n hRn hbound
-- Prefix-23 exclusion, case 1111121222121211311321 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=196776711947. (D_22-94143178827)*n <= 196776711947 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196776711947. -/
theorem prefix23_excl_1111121222121211311321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 196776711947) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196776711947 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 196776711947 R n hRn hbound
-- Prefix-23 exclusion, case 1111121222211111312222 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=177250490123. (D_22-94143178827)*n <= 177250490123 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>177250490123. -/
theorem prefix23_excl_1111121222211111312222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 177250490123) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 177250490123 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 177250490123 R n hRn hbound
-- Prefix-23 exclusion, case 1111121231111111111152 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=142597457675. (D_22-94143178827)*n <= 142597457675 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>142597457675. -/
theorem prefix23_excl_1111121231111111111152 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 142597457675) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 142597457675 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 142597457675 R n hRn hbound
-- Prefix-23 exclusion, case 1111121311111221122131 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=138176944907. (D_22-94143178827)*n <= 138176944907 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>138176944907. -/
theorem prefix23_excl_1111121311111221122131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 138176944907) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 138176944907 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 138176944907 R n hRn hbound
-- Prefix-23 exclusion, case 1111121311313112212111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=252967885579. (D_22-94143178827)*n <= 252967885579 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>252967885579. -/
theorem prefix23_excl_1111121311313112212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 252967885579) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 252967885579 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 252967885579 R n hRn hbound
-- Prefix-23 exclusion, case 1111121311411211221211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=240480721675. (D_22-94143178827)*n <= 240480721675 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>240480721675. -/
theorem prefix23_excl_1111121311411211221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 240480721675) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 240480721675 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 240480721675 R n hRn hbound
-- Prefix-23 exclusion, case 1111121312112111231112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=159462931211. (D_22-94143178827)*n <= 159462931211 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159462931211. -/
theorem prefix23_excl_1111121312112111231112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 159462931211) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159462931211 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 159462931211 R n hRn hbound
-- Prefix-23 exclusion, case 1111121312141111211115 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=244964539147. (D_22-94143178827)*n <= 244964539147 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>244964539147. -/
theorem prefix23_excl_1111121312141111211115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 244964539147) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 244964539147 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 244964539147 R n hRn hbound
-- Prefix-23 exclusion, case 1111121411112112121212 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=172787774219. (D_22-94143178827)*n <= 172787774219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>172787774219. -/
theorem prefix23_excl_1111121411112112121212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 172787774219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 172787774219 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 172787774219 R n hRn hbound
-- Prefix-23 exclusion, case 1111122111111111321111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=115325508107. (D_22-94143178827)*n <= 115325508107 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>115325508107. -/
theorem prefix23_excl_1111122111111111321111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 115325508107) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 115325508107 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 115325508107 R n hRn hbound
-- Prefix-23 exclusion, case 1111122111111211111322 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=115733076491. (D_22-94143178827)*n <= 115733076491 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>115733076491. -/
theorem prefix23_excl_1111122111111211111322 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 115733076491) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 115733076491 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 115733076491 R n hRn hbound
-- Prefix-23 exclusion, case 1111122111112122113411 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=140230269451. (D_22-94143178827)*n <= 140230269451 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140230269451. -/
theorem prefix23_excl_1111122111112122113411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 140230269451) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140230269451 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 140230269451 R n hRn hbound
-- Prefix-23 exclusion, case 1111122111211212211233 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=136919628299. (D_22-94143178827)*n <= 136919628299 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136919628299. -/
theorem prefix23_excl_1111122111211212211233 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 136919628299) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136919628299 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 136919628299 R n hRn hbound
-- Prefix-23 exclusion, case 1111122112122121131211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=155565967883. (D_22-94143178827)*n <= 155565967883 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>155565967883. -/
theorem prefix23_excl_1111122112122121131211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 155565967883) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 155565967883 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 155565967883 R n hRn hbound
-- Prefix-23 exclusion, case 1111122113111421111112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=195582700043. (D_22-94143178827)*n <= 195582700043 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>195582700043. -/
theorem prefix23_excl_1111122113111421111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 195582700043) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 195582700043 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 195582700043 R n hRn hbound
-- Prefix-23 exclusion, case 1111122121124111121411 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=224914235915. (D_22-94143178827)*n <= 224914235915 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>224914235915. -/
theorem prefix23_excl_1111122121124111121411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 224914235915) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 224914235915 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 224914235915 R n hRn hbound
-- Prefix-23 exclusion, case 1111122121212111113114 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=146431648267. (D_22-94143178827)*n <= 146431648267 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>146431648267. -/
theorem prefix23_excl_1111122121212111113114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 146431648267) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 146431648267 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 146431648267 R n hRn hbound
-- Prefix-23 exclusion, case 1111122122111112242112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=187621556747. (D_22-94143178827)*n <= 187621556747 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>187621556747. -/
theorem prefix23_excl_1111122122111112242112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 187621556747) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 187621556747 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 187621556747 R n hRn hbound
-- Prefix-23 exclusion, case 1111122131112111411121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=172494746123. (D_22-94143178827)*n <= 172494746123 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>172494746123. -/
theorem prefix23_excl_1111122131112111411121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 172494746123) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 172494746123 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 172494746123 R n hRn hbound
-- Prefix-23 exclusion, case 1111122132111131111111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=188501438987. (D_22-94143178827)*n <= 188501438987 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188501438987. -/
theorem prefix23_excl_1111122132111131111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 188501438987) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188501438987 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 188501438987 R n hRn hbound
-- Prefix-23 exclusion, case 1111122221131121221311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=251145082379. (D_22-94143178827)*n <= 251145082379 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>251145082379. -/
theorem prefix23_excl_1111122221131121221311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 251145082379) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 251145082379 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 251145082379 R n hRn hbound
-- Prefix-23 exclusion, case 1111122321211111212212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=248169938443. (D_22-94143178827)*n <= 248169938443 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>248169938443. -/
theorem prefix23_excl_1111122321211111212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 248169938443) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 248169938443 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 248169938443 R n hRn hbound
-- Prefix-23 exclusion, case 1111123111112113222123 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=185316875275. (D_22-94143178827)*n <= 185316875275 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>185316875275. -/
theorem prefix23_excl_1111123111112113222123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 185316875275) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 185316875275 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 185316875275 R n hRn hbound
-- Prefix-23 exclusion, case 1111123111123121213221 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=256382704651. (D_22-94143178827)*n <= 256382704651 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>256382704651. -/
theorem prefix23_excl_1111123111123121213221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 256382704651) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 256382704651 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 256382704651 R n hRn hbound
-- Prefix-23 exclusion, case 1111123112111121323111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=193320221707. (D_22-94143178827)*n <= 193320221707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193320221707. -/
theorem prefix23_excl_1111123112111121323111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 193320221707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193320221707 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 193320221707 R n hRn hbound
-- Prefix-23 exclusion, case 1111123121112211232113 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=229733018635. (D_22-94143178827)*n <= 229733018635 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>229733018635. -/
theorem prefix23_excl_1111123121112211232113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 229733018635) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 229733018635 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 229733018635 R n hRn hbound
-- Prefix-23 exclusion, case 1111123211111122211151 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=198055130123. (D_22-94143178827)*n <= 198055130123 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198055130123. -/
theorem prefix23_excl_1111123211111122211151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 198055130123) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198055130123 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 198055130123 R n hRn hbound
-- Prefix-23 exclusion, case 1111124111112311112312 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=241130348555. (D_22-94143178827)*n <= 241130348555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>241130348555. -/
theorem prefix23_excl_1111124111112311112312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 241130348555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 241130348555 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 241130348555 R n hRn hbound
-- Prefix-23 exclusion, case 1111124112111223112121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=308676648971. (D_22-94143178827)*n <= 308676648971 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>308676648971. -/
theorem prefix23_excl_1111124112111223112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 308676648971) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 308676648971 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 308676648971 R n hRn hbound
-- Prefix-23 exclusion, case 1111131111111211251111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=134133201547. (D_22-94143178827)*n <= 134133201547 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>134133201547. -/
theorem prefix23_excl_1111131111111211251111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 134133201547) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 134133201547 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 134133201547 R n hRn hbound
-- Prefix-23 exclusion, case 1111131111112121111113 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=122660043403. (D_22-94143178827)*n <= 122660043403 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>122660043403. -/
theorem prefix23_excl_1111131111112121111113 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 122660043403) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 122660043403 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 122660043403 R n hRn hbound
-- Prefix-23 exclusion, case 1111131111131311114122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=167518632587. (D_22-94143178827)*n <= 167518632587 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>167518632587. -/
theorem prefix23_excl_1111131111131311114122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 167518632587) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 167518632587 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 167518632587 R n hRn hbound
-- Prefix-23 exclusion, case 1111131111212124111231 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=181765560971. (D_22-94143178827)*n <= 181765560971 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>181765560971. -/
theorem prefix23_excl_1111131111212124111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 181765560971) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 181765560971 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 181765560971 R n hRn hbound
-- Prefix-23 exclusion, case 1111131112111111131133 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=129346071179. (D_22-94143178827)*n <= 129346071179 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>129346071179. -/
theorem prefix23_excl_1111131112111111131133 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 129346071179) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 129346071179 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 129346071179 R n hRn hbound
-- Prefix-23 exclusion, case 1111131112112215111222 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=228528056971. (D_22-94143178827)*n <= 228528056971 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>228528056971. -/
theorem prefix23_excl_1111131112112215111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 228528056971) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 228528056971 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 228528056971 R n hRn hbound
-- Prefix-23 exclusion, case 1111131112231121121221 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=199238724235. (D_22-94143178827)*n <= 199238724235 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>199238724235. -/
theorem prefix23_excl_1111131112231121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 199238724235) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 199238724235 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 199238724235 R n hRn hbound
-- Prefix-23 exclusion, case 1111131113111312112412 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=210761599627. (D_22-94143178827)*n <= 210761599627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>210761599627. -/
theorem prefix23_excl_1111131113111312112412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 210761599627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 210761599627 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 210761599627 R n hRn hbound
-- Prefix-23 exclusion, case 1111131121112121111242 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=143257502347. (D_22-94143178827)*n <= 143257502347 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>143257502347. -/
theorem prefix23_excl_1111131121112121111242 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 143257502347) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 143257502347 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 143257502347 R n hRn hbound
-- Prefix-23 exclusion, case 1111131122111111135111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=177030652555. (D_22-94143178827)*n <= 177030652555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>177030652555. -/
theorem prefix23_excl_1111131122111111135111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 177030652555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 177030652555 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 177030652555 R n hRn hbound
-- Prefix-23 exclusion, case 1111131122231121211212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=291046154891. (D_22-94143178827)*n <= 291046154891 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>291046154891. -/
theorem prefix23_excl_1111131122231121211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 291046154891) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 291046154891 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 291046154891 R n hRn hbound
-- Prefix-23 exclusion, case 1111131131112121112113 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=166198809227. (D_22-94143178827)*n <= 166198809227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>166198809227. -/
theorem prefix23_excl_1111131131112121112113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 166198809227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 166198809227 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 166198809227 R n hRn hbound
-- Prefix-23 exclusion, case 1111131211112231231121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=226600543883. (D_22-94143178827)*n <= 226600543883 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226600543883. -/
theorem prefix23_excl_1111131211112231231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 226600543883) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226600543883 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 226600543883 R n hRn hbound
-- Prefix-23 exclusion, case 1111131212122122113111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=229911185035. (D_22-94143178827)*n <= 229911185035 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>229911185035. -/
theorem prefix23_excl_1111131212122122113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 229911185035) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 229911185035 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 229911185035 R n hRn hbound
-- Prefix-23 exclusion, case 1111131212311211112211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=227962570379. (D_22-94143178827)*n <= 227962570379 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>227962570379. -/
theorem prefix23_excl_1111131212311211112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 227962570379) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 227962570379 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 227962570379 R n hRn hbound
-- Prefix-23 exclusion, case 1111132112111131122313 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=199909186699. (D_22-94143178827)*n <= 199909186699 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>199909186699. -/
theorem prefix23_excl_1111132112111131122313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 199909186699) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 199909186699 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 199909186699 R n hRn hbound
-- Prefix-23 exclusion, case 1111132211111141111112 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=193906676875. (D_22-94143178827)*n <= 193906676875 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193906676875. -/
theorem prefix23_excl_1111132211111141111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 193906676875) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193906676875 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 193906676875 R n hRn hbound
-- Prefix-23 exclusion, case 1111132212121131122221 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=332319937675. (D_22-94143178827)*n <= 332319937675 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>332319937675. -/
theorem prefix23_excl_1111132212121131122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 332319937675) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 332319937675 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 332319937675 R n hRn hbound
-- Prefix-23 exclusion, case 1111133111112211221311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=230539444363. (D_22-94143178827)*n <= 230539444363 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>230539444363. -/
theorem prefix23_excl_1111133111112211221311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 230539444363) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 230539444363 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 230539444363 R n hRn hbound
-- Prefix-23 exclusion, case 1111141111121221134111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=240994385291. (D_22-94143178827)*n <= 240994385291 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>240994385291. -/
theorem prefix23_excl_1111141111121221134111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 240994385291) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 240994385291 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 240994385291 R n hRn hbound
-- Prefix-23 exclusion, case 1111141211111132131121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=226411959691. (D_22-94143178827)*n <= 226411959691 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226411959691. -/
theorem prefix23_excl_1111141211111132131121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 226411959691) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226411959691 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 226411959691 R n hRn hbound
-- Prefix-23 exclusion, case 1111141211211123112121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=245142705547. (D_22-94143178827)*n <= 245142705547 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>245142705547. -/
theorem prefix23_excl_1111141211211123112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 245142705547) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 245142705547 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 245142705547 R n hRn hbound
-- Prefix-23 exclusion, case 1111141212121111131141 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=259598521739. (D_22-94143178827)*n <= 259598521739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>259598521739. -/
theorem prefix23_excl_1111141212121111131141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 259598521739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 259598521739 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 259598521739 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111111111243511 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=149770539371. (D_22-94143178827)*n <= 149770539371 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>149770539371. -/
theorem prefix23_excl_1111211111111111243511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 149770539371) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 149770539371 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 149770539371 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111111211251111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=114138190187. (D_22-94143178827)*n <= 114138190187 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>114138190187. -/
theorem prefix23_excl_1111211111111211251111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 114138190187) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 114138190187 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 114138190187 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111112121111113 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=108401611115. (D_22-94143178827)*n <= 108401611115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>108401611115. -/
theorem prefix23_excl_1111211111112121111113 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 108401611115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 108401611115 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 108401611115 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111131311114122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=130830905707. (D_22-94143178827)*n <= 130830905707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>130830905707. -/
theorem prefix23_excl_1111211111131311114122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 130830905707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 130830905707 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 130830905707 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111211211161131 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=131710787947. (D_22-94143178827)*n <= 131710787947 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>131710787947. -/
theorem prefix23_excl_1111211111211211161131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 131710787947) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 131710787947 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 131710787947 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111212124111231 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=137954369899. (D_22-94143178827)*n <= 137954369899 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137954369899. -/
theorem prefix23_excl_1111211111212124111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 137954369899) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137954369899 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 137954369899 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111213111321311 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=129762173291. (D_22-94143178827)*n <= 129762173291 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>129762173291. -/
theorem prefix23_excl_1111211111213111321311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 129762173291) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 129762173291 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 129762173291 R n hRn hbound
-- Prefix-23 exclusion, case 1111211111412111431111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=191253741931. (D_22-94143178827)*n <= 191253741931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>191253741931. -/
theorem prefix23_excl_1111211111412111431111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 191253741931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 191253741931 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 191253741931 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112111111131133 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=111744625003. (D_22-94143178827)*n <= 111744625003 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>111744625003. -/
theorem prefix23_excl_1111211112111111131133 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 111744625003) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 111744625003 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 111744625003 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112111421122122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=137912166763. (D_22-94143178827)*n <= 137912166763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137912166763. -/
theorem prefix23_excl_1111211112111421122122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 137912166763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137912166763 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 137912166763 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112112215111222 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=161335617899. (D_22-94143178827)*n <= 161335617899 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>161335617899. -/
theorem prefix23_excl_1111211112112215111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 161335617899) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 161335617899 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 161335617899 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112122112112131 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=121706604907. (D_22-94143178827)*n <= 121706604907 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>121706604907. -/
theorem prefix23_excl_1111211112122112112131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 121706604907) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 121706604907 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 121706604907 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112151311121211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=237471852907. (D_22-94143178827)*n <= 237471852907 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>237471852907. -/
theorem prefix23_excl_1111211112151311121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 237471852907) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 237471852907 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 237471852907 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112221111121122 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=121318885739. (D_22-94143178827)*n <= 121318885739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>121318885739. -/
theorem prefix23_excl_1111211112221111121122 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 121318885739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 121318885739 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 121318885739 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112231121121221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=146690951531. (D_22-94143178827)*n <= 146690951531 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>146690951531. -/
theorem prefix23_excl_1111211112231121121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 146690951531) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 146690951531 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 146690951531 R n hRn hbound
-- Prefix-23 exclusion, case 1111211112322111411111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=188467448171. (D_22-94143178827)*n <= 188467448171 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188467448171. -/
theorem prefix23_excl_1111211112322111411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 188467448171) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188467448171 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 188467448171 R n hRn hbound
-- Prefix-23 exclusion, case 1111211113111312112412 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=152452389227. (D_22-94143178827)*n <= 152452389227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152452389227. -/
theorem prefix23_excl_1111211113111312112412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 152452389227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152452389227 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 152452389227 R n hRn hbound
-- Prefix-23 exclusion, case 1111211114113111121221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=160853473643. (D_22-94143178827)*n <= 160853473643 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160853473643. -/
theorem prefix23_excl_1111211114113111121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 160853473643) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160853473643 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 160853473643 R n hRn hbound
-- Prefix-23 exclusion, case 1111211121112121111242 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=118700340587. (D_22-94143178827)*n <= 118700340587 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>118700340587. -/
theorem prefix23_excl_1111211121112121111242 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 118700340587) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 118700340587 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 118700340587 R n hRn hbound
-- Prefix-23 exclusion, case 1111211121211211131132 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=123979634027. (D_22-94143178827)*n <= 123979634027 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>123979634027. -/
theorem prefix23_excl_1111211121211211131132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 123979634027) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 123979634027 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 123979634027 R n hRn hbound
-- Prefix-23 exclusion, case 1111211121212125121122 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=235251045739. (D_22-94143178827)*n <= 235251045739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>235251045739. -/
theorem prefix23_excl_1111211121212125121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 235251045739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 235251045739 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 235251045739 R n hRn hbound
-- Prefix-23 exclusion, case 1111211122111111135111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=135586915691. (D_22-94143178827)*n <= 135586915691 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>135586915691. -/
theorem prefix23_excl_1111211122111111135111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 135586915691) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 135586915691 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 135586915691 R n hRn hbound
-- Prefix-23 exclusion, case 1111211122231121211212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=192594666859. (D_22-94143178827)*n <= 192594666859 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>192594666859. -/
theorem prefix23_excl_1111211122231121211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 192594666859) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 192594666859 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 192594666859 R n hRn hbound
-- Prefix-23 exclusion, case 1111211131112121112113 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=130170994027. (D_22-94143178827)*n <= 130170994027 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>130170994027. -/
theorem prefix23_excl_1111211131112121112113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 130170994027) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 130170994027 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 130170994027 R n hRn hbound
-- Prefix-23 exclusion, case 1111211142111111121121 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=169118993771. (D_22-94143178827)*n <= 169118993771 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>169118993771. -/
theorem prefix23_excl_1111211142111111121121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 169118993771) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 169118993771 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 169118993771 R n hRn hbound
-- Prefix-23 exclusion, case 1111211211112231231121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=160371861355. (D_22-94143178827)*n <= 160371861355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160371861355. -/
theorem prefix23_excl_1111211211112231231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 160371861355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160371861355 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 160371861355 R n hRn hbound
-- Prefix-23 exclusion, case 1111211211134121113112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=232610867051. (D_22-94143178827)*n <= 232610867051 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>232610867051. -/
theorem prefix23_excl_1111211211134121113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 232610867051) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 232610867051 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 232610867051 R n hRn hbound
-- Prefix-23 exclusion, case 1111211211213131111152 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=178138318699. (D_22-94143178827)*n <= 178138318699 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>178138318699. -/
theorem prefix23_excl_1111211211213131111152 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 178138318699) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 178138318699 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 178138318699 R n hRn hbound
-- Prefix-23 exclusion, case 1111211211221121114121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=137534998379. (D_22-94143178827)*n <= 137534998379 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137534998379. -/
theorem prefix23_excl_1111211211221121114121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 137534998379) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137534998379 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 137534998379 R n hRn hbound
-- Prefix-23 exclusion, case 1111211212122122113111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=162027181931. (D_22-94143178827)*n <= 162027181931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162027181931. -/
theorem prefix23_excl_1111211212122122113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 162027181931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162027181931 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 162027181931 R n hRn hbound
-- Prefix-23 exclusion, case 1111211212311211112211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=161052874603. (D_22-94143178827)*n <= 161052874603 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>161052874603. -/
theorem prefix23_excl_1111211212311211112211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 161052874603) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 161052874603 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 161052874603 R n hRn hbound
-- Prefix-23 exclusion, case 1111211213114111211211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=202839390059. (D_22-94143178827)*n <= 202839390059 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>202839390059. -/
theorem prefix23_excl_1111211213114111211211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 202839390059) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 202839390059 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 202839390059 R n hRn hbound
-- Prefix-23 exclusion, case 1111211221113121215121 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=234119540587. (D_22-94143178827)*n <= 234119540587 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>234119540587. -/
theorem prefix23_excl_1111211221113121215121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 234119540587) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 234119540587 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 234119540587 R n hRn hbound
-- Prefix-23 exclusion, case 1111211221121122112421 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=167746416491. (D_22-94143178827)*n <= 167746416491 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>167746416491. -/
theorem prefix23_excl_1111211221121122112421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 167746416491) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 167746416491 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 167746416491 R n hRn hbound
-- Prefix-23 exclusion, case 1111211311221111121411 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=159324230507. (D_22-94143178827)*n <= 159324230507 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159324230507. -/
theorem prefix23_excl_1111211311221111121411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 159324230507) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159324230507 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 159324230507 R n hRn hbound
-- Prefix-23 exclusion, case 1111211321113311111112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=232234230635. (D_22-94143178827)*n <= 232234230635 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>232234230635. -/
theorem prefix23_excl_1111211321113311111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 232234230635) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 232234230635 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 232234230635 R n hRn hbound
-- Prefix-23 exclusion, case 1111211321121111211111 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=162301879147. (D_22-94143178827)*n <= 162301879147 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162301879147. -/
theorem prefix23_excl_1111211321121111211111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 162301879147) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162301879147 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 162301879147 R n hRn hbound
-- Prefix-23 exclusion, case 1111212111123222211121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=200032260715. (D_22-94143178827)*n <= 200032260715 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>200032260715. -/
theorem prefix23_excl_1111212111123222211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 200032260715) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 200032260715 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 200032260715 R n hRn hbound
-- Prefix-23 exclusion, case 1111212111131113231111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=159428940395. (D_22-94143178827)*n <= 159428940395 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159428940395. -/
theorem prefix23_excl_1111212111131113231111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 159428940395) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159428940395 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 159428940395 R n hRn hbound
-- Prefix-23 exclusion, case 1111212111411121111112 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=154646819435. (D_22-94143178827)*n <= 154646819435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>154646819435. -/
theorem prefix23_excl_1111212111411121111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 154646819435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 154646819435 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 154646819435 R n hRn hbound
-- Prefix-23 exclusion, case 1111212112111131122313 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=147026182763. (D_22-94143178827)*n <= 147026182763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>147026182763. -/
theorem prefix23_excl_1111212112111131122313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 147026182763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 147026182763 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 147026182763 R n hRn hbound
-- Prefix-23 exclusion, case 1111212112212112124111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=178661868139. (D_22-94143178827)*n <= 178661868139 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>178661868139. -/
theorem prefix23_excl_1111212112212112124111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 178661868139) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 178661868139 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 178661868139 R n hRn hbound
-- Prefix-23 exclusion, case 1111212113121114123121 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=266698678891. (D_22-94143178827)*n <= 266698678891 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>266698678891. -/
theorem prefix23_excl_1111212113121114123121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 266698678891) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 266698678891 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 266698678891 R n hRn hbound
-- Prefix-23 exclusion, case 1111212121111311111151 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=139860515435. (D_22-94143178827)*n <= 139860515435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>139860515435. -/
theorem prefix23_excl_1111212121111311111151 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 139860515435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 139860515435 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 139860515435 R n hRn hbound
-- Prefix-23 exclusion, case 1111212121311141113221 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=267536357995. (D_22-94143178827)*n <= 267536357995 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>267536357995. -/
theorem prefix23_excl_1111212121311141113221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 267536357995) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 267536357995 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 267536357995 R n hRn hbound
-- Prefix-23 exclusion, case 1111212211111141111112 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=144024927851. (D_22-94143178827)*n <= 144024927851 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>144024927851. -/
theorem prefix23_excl_1111212211111141111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 144024927851) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 144024927851 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 144024927851 R n hRn hbound
-- Prefix-23 exclusion, case 1111212212121131122221 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=213231558251. (D_22-94143178827)*n <= 213231558251 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>213231558251. -/
theorem prefix23_excl_1111212212121131122221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 213231558251) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 213231558251 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 213231558251 R n hRn hbound
-- Prefix-23 exclusion, case 1111212222111113122221 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=227394080363. (D_22-94143178827)*n <= 227394080363 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>227394080363. -/
theorem prefix23_excl_1111212222111113122221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 227394080363) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 227394080363 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 227394080363 R n hRn hbound
-- Prefix-23 exclusion, case 1111212311111111111522 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=171119564395. (D_22-94143178827)*n <= 171119564395 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>171119564395. -/
theorem prefix23_excl_1111212311111111111522 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 171119564395) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 171119564395 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 171119564395 R n hRn hbound
-- Prefix-23 exclusion, case 1111213111112211221311 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=162341311595. (D_22-94143178827)*n <= 162341311595 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162341311595. -/
theorem prefix23_excl_1111213111112211221311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 162341311595) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162341311595 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 162341311595 R n hRn hbound
-- Prefix-23 exclusion, case 1111213111122111111111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=152876504171. (D_22-94143178827)*n <= 152876504171 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152876504171. -/
theorem prefix23_excl_1111213111122111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 152876504171) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152876504171 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 152876504171 R n hRn hbound
-- Prefix-23 exclusion, case 1111213111213221121311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=262298735723. (D_22-94143178827)*n <= 262298735723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>262298735723. -/
theorem prefix23_excl_1111213111213221121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 262298735723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 262298735723 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 262298735723 R n hRn hbound
-- Prefix-23 exclusion, case 1111213113131122121111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=336675206251. (D_22-94143178827)*n <= 336675206251 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>336675206251. -/
theorem prefix23_excl_1111213113131122121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 336675206251) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 336675206251 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 336675206251 R n hRn hbound
-- Prefix-23 exclusion, case 1111213211111311212121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=196554402923. (D_22-94143178827)*n <= 196554402923 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196554402923. -/
theorem prefix23_excl_1111213211111311212121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 196554402923) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196554402923 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 196554402923 R n hRn hbound
-- Prefix-23 exclusion, case 1111214111131211221212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=277886589035. (D_22-94143178827)*n <= 277886589035 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>277886589035. -/
theorem prefix23_excl_1111214111131211221212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 277886589035) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 277886589035 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 277886589035 R n hRn hbound
-- Prefix-23 exclusion, case 1111221111111231121111 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=131021861611. (D_22-94143178827)*n <= 131021861611 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>131021861611. -/
theorem prefix23_excl_1111221111111231121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 131021861611) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 131021861611 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 131021861611 R n hRn hbound
-- Prefix-23 exclusion, case 1111221111112111113221 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=127064896235. (D_22-94143178827)*n <= 127064896235 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>127064896235. -/
theorem prefix23_excl_1111221111112111113221 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 127064896235) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 127064896235 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 127064896235 R n hRn hbound
-- Prefix-23 exclusion, case 1111221111121221134111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=167568782059. (D_22-94143178827)*n <= 167568782059 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>167568782059. -/
theorem prefix23_excl_1111221111121221134111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 167568782059) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 167568782059 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 167568782059 R n hRn hbound
-- Prefix-23 exclusion, case 1111221111212313131111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=214624572139. (D_22-94143178827)*n <= 214624572139 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>214624572139. -/
theorem prefix23_excl_1111221111212313131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 214624572139) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 214624572139 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 214624572139 R n hRn hbound
-- Prefix-23 exclusion, case 1111221111222211121211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=156841382635. (D_22-94143178827)*n <= 156841382635 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156841382635. -/
theorem prefix23_excl_1111221111222211121211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 156841382635) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156841382635 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 156841382635 R n hRn hbound
-- Prefix-23 exclusion, case 1111221112142111111222 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=207501107947. (D_22-94143178827)*n <= 207501107947 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>207501107947. -/
theorem prefix23_excl_1111221112142111111222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 207501107947) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 207501107947 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 207501107947 R n hRn hbound
-- Prefix-23 exclusion, case 1111221113211211131331 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=227991618283. (D_22-94143178827)*n <= 227991618283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>227991618283. -/
theorem prefix23_excl_1111221113211211131331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 227991618283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 227991618283 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 227991618283 R n hRn hbound
-- Prefix-23 exclusion, case 1111221131114211111123 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=254892395243. (D_22-94143178827)*n <= 254892395243 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>254892395243. -/
theorem prefix23_excl_1111221131114211111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 254892395243) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 254892395243 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 254892395243 R n hRn hbound
-- Prefix-23 exclusion, case 1111221211111132131121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=160277569259. (D_22-94143178827)*n <= 160277569259 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160277569259. -/
theorem prefix23_excl_1111221211111132131121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 160277569259) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160277569259 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 160277569259 R n hRn hbound
-- Prefix-23 exclusion, case 1111221211211123112121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=169642942187. (D_22-94143178827)*n <= 169642942187 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>169642942187. -/
theorem prefix23_excl_1111221211211123112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 169642942187) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 169642942187 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 169642942187 R n hRn hbound
-- Prefix-23 exclusion, case 1111221211241111214111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=298889699051. (D_22-94143178827)*n <= 298889699051 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>298889699051. -/
theorem prefix23_excl_1111221211241111214111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 298889699051) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 298889699051 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 298889699051 R n hRn hbound
-- Prefix-23 exclusion, case 1111221212121111131141 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=176870850283. (D_22-94143178827)*n <= 176870850283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>176870850283. -/
theorem prefix23_excl_1111221212121111131141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 176870850283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 176870850283 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 176870850283 R n hRn hbound
-- Prefix-23 exclusion, case 1111221213212211112121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=295956758251. (D_22-94143178827)*n <= 295956758251 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>295956758251. -/
theorem prefix23_excl_1111221213212211112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 295956758251) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 295956758251 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 295956758251 R n hRn hbound
-- Prefix-23 exclusion, case 1111221221111122421122 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=251540614891. (D_22-94143178827)*n <= 251540614891 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>251540614891. -/
theorem prefix23_excl_1111221221111122421122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 251540614891) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 251540614891 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 251540614891 R n hRn hbound
-- Prefix-23 exclusion, case 1111221311121114111212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=215965497067. (D_22-94143178827)*n <= 215965497067 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>215965497067. -/
theorem prefix23_excl_1111221311121114111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 215965497067) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 215965497067 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 215965497067 R n hRn hbound
-- Prefix-23 exclusion, case 1111221321111311111114 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=239975536363. (D_22-94143178827)*n <= 239975536363 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>239975536363. -/
theorem prefix23_excl_1111221321111311111114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 239975536363) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 239975536363 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 239975536363 R n hRn hbound
-- Prefix-23 exclusion, case 1111222111112221411231 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=241944720619. (D_22-94143178827)*n <= 241944720619 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>241944720619. -/
theorem prefix23_excl_1111222111112221411231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 241944720619) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 241944720619 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 241944720619 R n hRn hbound
-- Prefix-23 exclusion, case 1111222111213112111111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=185135838443. (D_22-94143178827)*n <= 185135838443 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>185135838443. -/
theorem prefix23_excl_1111222111213112111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 185135838443) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 185135838443 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 185135838443 R n hRn hbound
-- Prefix-23 exclusion, case 1111222112111412111211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=215588328683. (D_22-94143178827)*n <= 215588328683 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>215588328683. -/
theorem prefix23_excl_1111222112111412111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 215588328683) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 215588328683 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 215588328683 R n hRn hbound
-- Prefix-23 exclusion, case 1111222112221113121121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=243704485099. (D_22-94143178827)*n <= 243704485099 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>243704485099. -/
theorem prefix23_excl_1111222112221113121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 243704485099) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 243704485099 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 243704485099 R n hRn hbound
-- Prefix-23 exclusion, case 1111222211311212213111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=338235968747. (D_22-94143178827)*n <= 338235968747 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>338235968747. -/
theorem prefix23_excl_1111222211311212213111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 338235968747) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 338235968747 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 338235968747 R n hRn hbound
-- Prefix-23 exclusion, case 1111222221211211211131 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=287282949355. (D_22-94143178827)*n <= 287282949355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>287282949355. -/
theorem prefix23_excl_1111222221211211211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 287282949355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 287282949355 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 287282949355 R n hRn hbound
-- Prefix-23 exclusion, case 1111231111111111311131 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=159161890283. (D_22-94143178827)*n <= 159161890283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159161890283. -/
theorem prefix23_excl_1111231111111111311131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 159161890283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159161890283 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 159161890283 R n hRn hbound
-- Prefix-23 exclusion, case 1111231111211212122122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=186780874219. (D_22-94143178827)*n <= 186780874219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>186780874219. -/
theorem prefix23_excl_1111231111211212122122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 186780874219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 186780874219 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 186780874219 R n hRn hbound
-- Prefix-23 exclusion, case 1111231112311211312212 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=320909186539. (D_22-94143178827)*n <= 320909186539 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>320909186539. -/
theorem prefix23_excl_1111231112311211312212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 320909186539) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 320909186539 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 320909186539 R n hRn hbound
-- Prefix-23 exclusion, case 1111231121111213231111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=247203710443. (D_22-94143178827)*n <= 247203710443 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>247203710443. -/
theorem prefix23_excl_1111231121111213231111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 247203710443) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 247203710443 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 247203710443 R n hRn hbound
-- Prefix-23 exclusion, case 1111231211122112321131 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=314707807723. (D_22-94143178827)*n <= 314707807723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>314707807723. -/
theorem prefix23_excl_1111231211122112321131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 314707807723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 314707807723 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 314707807723 R n hRn hbound
-- Prefix-23 exclusion, case 1111232111111222111512 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=267190974955. (D_22-94143178827)*n <= 267190974955 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>267190974955. -/
theorem prefix23_excl_1111232111111222111512 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 267190974955) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 267190974955 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 267190974955 R n hRn hbound
-- Prefix-23 exclusion, case 1111232111131121111112 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=248261360107. (D_22-94143178827)*n <= 248261360107 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>248261360107. -/
theorem prefix23_excl_1111232111131121111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 248261360107) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 248261360107 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 248261360107 R n hRn hbound
-- Prefix-23 exclusion, case 1111232111222111211122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=286717196779. (D_22-94143178827)*n <= 286717196779 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>286717196779. -/
theorem prefix23_excl_1111232111222111211122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 286717196779) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 286717196779 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 286717196779 R n hRn hbound
-- Prefix-23 exclusion, case 1111311111111121512141 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=165740503979. (D_22-94143178827)*n <= 165740503979 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>165740503979. -/
theorem prefix23_excl_1111311111111121512141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 165740503979) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 165740503979 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 165740503979 R n hRn hbound
-- Prefix-23 exclusion, case 1111311111112112511111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=155201954731. (D_22-94143178827)*n <= 155201954731 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>155201954731. -/
theorem prefix23_excl_1111311111112112511111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 155201954731) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 155201954731 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 155201954731 R n hRn hbound
-- Prefix-23 exclusion, case 1111311111114321211111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=223523693483. (D_22-94143178827)*n <= 223523693483 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>223523693483. -/
theorem prefix23_excl_1111311111114321211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 223523693483) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 223523693483 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 223523693483 R n hRn hbound
-- Prefix-23 exclusion, case 1111311111121211111131 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=137186911147. (D_22-94143178827)*n <= 137186911147 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>137186911147. -/
theorem prefix23_excl_1111311111121211111131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 137186911147) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 137186911147 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 137186911147 R n hRn hbound
-- Prefix-23 exclusion, case 1111311111211111221131 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=138210935723. (D_22-94143178827)*n <= 138210935723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>138210935723. -/
theorem prefix23_excl_1111311111211111221131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 138210935723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 138210935723 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 138210935723 R n hRn hbound
-- Prefix-23 exclusion, case 1111311112114111321112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=197460595627. (D_22-94143178827)*n <= 197460595627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197460595627. -/
theorem prefix23_excl_1111311112114111321112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 197460595627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197460595627 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 197460595627 R n hRn hbound
-- Prefix-23 exclusion, case 1111311121111111311332 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=151242484651. (D_22-94143178827)*n <= 151242484651 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>151242484651. -/
theorem prefix23_excl_1111311121111111311332 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 151242484651) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 151242484651 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 151242484651 R n hRn hbound
-- Prefix-23 exclusion, case 1111311121121132311211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=209025674155. (D_22-94143178827)*n <= 209025674155 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>209025674155. -/
theorem prefix23_excl_1111311121121132311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 209025674155) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 209025674155 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 209025674155 R n hRn hbound
-- Prefix-23 exclusion, case 1111311121231212222111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=307034483627. (D_22-94143178827)*n <= 307034483627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>307034483627. -/
theorem prefix23_excl_1111311121231212222111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 307034483627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 307034483627 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 307034483627 R n hRn hbound
-- Prefix-23 exclusion, case 1111311122311211212211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=256081464235. (D_22-94143178827)*n <= 256081464235 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>256081464235. -/
theorem prefix23_excl_1111311122311211212211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 256081464235) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 256081464235 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 256081464235 R n hRn hbound
-- Prefix-23 exclusion, case 1111311211121211112421 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=172109631403. (D_22-94143178827)*n <= 172109631403 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>172109631403. -/
theorem prefix23_excl_1111311211121211112421 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 172109631403) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 172109631403 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 172109631403 R n hRn hbound
-- Prefix-23 exclusion, case 1111311211211111243121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=205296193451. (D_22-94143178827)*n <= 205296193451 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>205296193451. -/
theorem prefix23_excl_1111311211211111243121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 205296193451) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 205296193451 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 205296193451 R n hRn hbound
-- Prefix-23 exclusion, case 1111311213211121121141 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=258595565483. (D_22-94143178827)*n <= 258595565483 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>258595565483. -/
theorem prefix23_excl_1111311213211121121141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 258595565483) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 258595565483 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 258595565483 R n hRn hbound
-- Prefix-23 exclusion, case 1111311221111111351111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=222769356715. (D_22-94143178827)*n <= 222769356715 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>222769356715. -/
theorem prefix23_excl_1111311221111111351111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 222769356715) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 222769356715 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 222769356715 R n hRn hbound
-- Prefix-23 exclusion, case 1111311311121211121131 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=204374108075. (D_22-94143178827)*n <= 204374108075 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>204374108075. -/
theorem prefix23_excl_1111311311121211121131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 204374108075) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 204374108075 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 204374108075 R n hRn hbound
-- Prefix-23 exclusion, case 1111311311211111214111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=210617690027. (D_22-94143178827)*n <= 210617690027 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>210617690027. -/
theorem prefix23_excl_1111311311211111214111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 210617690027) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 210617690027 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 210617690027 R n hRn hbound
-- Prefix-23 exclusion, case 1111312111121112111212 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=162110989739. (D_22-94143178827)*n <= 162110989739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162110989739. -/
theorem prefix23_excl_1111312111121112111212 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 162110989739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162110989739 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 162110989739 R n hRn hbound
-- Prefix-23 exclusion, case 1111312112111211243121 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=272716416427. (D_22-94143178827)*n <= 272716416427 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>272716416427. -/
theorem prefix23_excl_1111312112111211243121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 272716416427) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 272716416427 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 272716416427 R n hRn hbound
-- Prefix-23 exclusion, case 1111312121132111311132 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=295846573483. (D_22-94143178827)*n <= 295846573483 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>295846573483. -/
theorem prefix23_excl_1111312121132111311132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 295846573483) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 295846573483 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 295846573483 R n hRn hbound
-- Prefix-23 exclusion, case 1111312121221221131111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=302090155435. (D_22-94143178827)*n <= 302090155435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>302090155435. -/
theorem prefix23_excl_1111312121221221131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 302090155435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 302090155435 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 302090155435 R n hRn hbound
-- Prefix-23 exclusion, case 1111321111111115112313 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=213068752555. (D_22-94143178827)*n <= 213068752555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>213068752555. -/
theorem prefix23_excl_1111321111111115112313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 213068752555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 213068752555 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 213068752555 R n hRn hbound
-- Prefix-23 exclusion, case 1111321112212114111111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=270265353899. (D_22-94143178827)*n <= 270265353899 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>270265353899. -/
theorem prefix23_excl_1111321112212114111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 270265353899) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 270265353899 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 270265353899 R n hRn hbound
-- Prefix-23 exclusion, case 1111321212111111211212 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=224236093099. (D_22-94143178827)*n <= 224236093099 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>224236093099. -/
theorem prefix23_excl_1111321212111111211212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 224236093099) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 224236093099 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 224236093099 R n hRn hbound
-- Prefix-23 exclusion, case 1111322111111411111121 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=244862167723. (D_22-94143178827)*n <= 244862167723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>244862167723. -/
theorem prefix23_excl_1111322111111411111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 244862167723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 244862167723 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 244862167723 R n hRn hbound
-- Prefix-23 exclusion, case 1111322111221112113311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=300895611563. (D_22-94143178827)*n <= 300895611563 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>300895611563. -/
theorem prefix23_excl_1111322111221112113311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 300895611563) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 300895611563 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 300895611563 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111111112435111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=186174154235. (D_22-94143178827)*n <= 186174154235 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>186174154235. -/
theorem prefix23_excl_1112111111111112435111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 186174154235) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 186174154235 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 186174154235 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111111121512141 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=129941841403. (D_22-94143178827)*n <= 129941841403 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>129941841403. -/
theorem prefix23_excl_1112111111111121512141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 129941841403) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 129941841403 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 129941841403 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111111221111232 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=115108324859. (D_22-94143178827)*n <= 115108324859 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>115108324859. -/
theorem prefix23_excl_1112111111111221111232 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 115108324859) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 115108324859 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 115108324859 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111112112511111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=124672566779. (D_22-94143178827)*n <= 124672566779 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>124672566779. -/
theorem prefix23_excl_1112111111112112511111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 124672566779) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 124672566779 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 124672566779 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111114321211111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=158833436155. (D_22-94143178827)*n <= 158833436155 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>158833436155. -/
theorem prefix23_excl_1112111111114321211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 158833436155) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 158833436155 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 158833436155 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111121111361111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=142637893115. (D_22-94143178827)*n <= 142637893115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>142637893115. -/
theorem prefix23_excl_1112111111121111361111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 142637893115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 142637893115 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 142637893115 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111121211111131 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=115665044987. (D_22-94143178827)*n <= 115665044987 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>115665044987. -/
theorem prefix23_excl_1112111111121211111131 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 115665044987) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 115665044987 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 115665044987 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111123111122211 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=123111671291. (D_22-94143178827)*n <= 123111671291 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>123111671291. -/
theorem prefix23_excl_1112111111123111122211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 123111671291) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 123111671291 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 123111671291 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111211111221131 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=116177057275. (D_22-94143178827)*n <= 116177057275 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>116177057275. -/
theorem prefix23_excl_1112111111211111221131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 116177057275) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 116177057275 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 116177057275 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111222121213121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=136876455419. (D_22-94143178827)*n <= 136876455419 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136876455419. -/
theorem prefix23_excl_1112111111222121213121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 136876455419) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136876455419 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 136876455419 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111313111141222 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=157764703739. (D_22-94143178827)*n <= 157764703739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>157764703739. -/
theorem prefix23_excl_1112111111313111141222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 157764703739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 157764703739 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 157764703739 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111331412111111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=241317697019. (D_22-94143178827)*n <= 241317697019 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>241317697019. -/
theorem prefix23_excl_1112111111331412111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 241317697019) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 241317697019 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 241317697019 R n hRn hbound
-- Prefix-23 exclusion, case 1112111111411212212113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=150347945467. (D_22-94143178827)*n <= 150347945467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>150347945467. -/
theorem prefix23_excl_1112111111411212212113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 150347945467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 150347945467 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 150347945467 R n hRn hbound
-- Prefix-23 exclusion, case 1112111112112111611311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=154789559803. (D_22-94143178827)*n <= 154789559803 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>154789559803. -/
theorem prefix23_excl_1112111112112111611311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 154789559803) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 154789559803 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 154789559803 R n hRn hbound
-- Prefix-23 exclusion, case 1112111112114111321112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=145801887227. (D_22-94143178827)*n <= 145801887227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>145801887227. -/
theorem prefix23_excl_1112111112114111321112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 145801887227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 145801887227 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 145801887227 R n hRn hbound
-- Prefix-23 exclusion, case 1112111112123222121121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=190322474491. (D_22-94143178827)*n <= 190322474491 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>190322474491. -/
theorem prefix23_excl_1112111112123222121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 190322474491) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 190322474491 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 190322474491 R n hRn hbound
-- Prefix-23 exclusion, case 1112111112141112311211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=162206318075. (D_22-94143178827)*n <= 162206318075 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162206318075. -/
theorem prefix23_excl_1112111112141112311211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 162206318075) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162206318075 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 162206318075 R n hRn hbound
-- Prefix-23 exclusion, case 1112111113111131121311 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=133021429243. (D_22-94143178827)*n <= 133021429243 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>133021429243. -/
theorem prefix23_excl_1112111113111131121311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 133021429243) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 133021429243 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 133021429243 R n hRn hbound
-- Prefix-23 exclusion, case 1112111121111111311332 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=122692831739. (D_22-94143178827)*n <= 122692831739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>122692831739. -/
theorem prefix23_excl_1112111121111111311332 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 122692831739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 122692831739 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 122692831739 R n hRn hbound
-- Prefix-23 exclusion, case 1112111121111512212121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=170335209979. (D_22-94143178827)*n <= 170335209979 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>170335209979. -/
theorem prefix23_excl_1112111121111512212121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 170335209979) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 170335209979 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 170335209979 R n hRn hbound
-- Prefix-23 exclusion, case 1112111121121132311211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=151584426491. (D_22-94143178827)*n <= 151584426491 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>151584426491. -/
theorem prefix23_excl_1112111121121132311211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 151584426491) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 151584426491 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 151584426491 R n hRn hbound
-- Prefix-23 exclusion, case 1112111121122151112221 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=203521772027. (D_22-94143178827)*n <= 203521772027 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>203521772027. -/
theorem prefix23_excl_1112111121122151112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 203521772027) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 203521772027 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 203521772027 R n hRn hbound
-- Prefix-23 exclusion, case 1112111121221121121311 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=136562059771. (D_22-94143178827)*n <= 136562059771 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136562059771. -/
theorem prefix23_excl_1112111121221121121311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 136562059771) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136562059771 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 136562059771 R n hRn hbound
-- Prefix-23 exclusion, case 1112111121231212222111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=200588831227. (D_22-94143178827)*n <= 200588831227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>200588831227. -/
theorem prefix23_excl_1112111121231212222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 200588831227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 200588831227 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 200588831227 R n hRn hbound
-- Prefix-23 exclusion, case 1112111122311211212211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=175112321531. (D_22-94143178827)*n <= 175112321531 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>175112321531. -/
theorem prefix23_excl_1112111122311211212211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 175112321531) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 175112321531 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 175112321531 R n hRn hbound
-- Prefix-23 exclusion, case 1112111123221114111111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=237777066491. (D_22-94143178827)*n <= 237777066491 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>237777066491. -/
theorem prefix23_excl_1112111123221114111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 237777066491) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 237777066491 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 237777066491 R n hRn hbound
-- Prefix-23 exclusion, case 1112111131113121124121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=190196929019. (D_22-94143178827)*n <= 190196929019 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>190196929019. -/
theorem prefix23_excl_1112111131113121124121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 190196929019) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 190196929019 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 190196929019 R n hRn hbound
-- Prefix-23 exclusion, case 1112111131121122212114 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=158183543291. (D_22-94143178827)*n <= 158183543291 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>158183543291. -/
theorem prefix23_excl_1112111131121122212114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 158183543291) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 158183543291 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 158183543291 R n hRn hbound
-- Prefix-23 exclusion, case 1112111131131221111422 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=205030445563. (D_22-94143178827)*n <= 205030445563 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>205030445563. -/
theorem prefix23_excl_1112111131131221111422 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 205030445563) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 205030445563 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 205030445563 R n hRn hbound
-- Prefix-23 exclusion, case 1112111131211241211131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=225729843707. (D_22-94143178827)*n <= 225729843707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>225729843707. -/
theorem prefix23_excl_1112111131211241211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 225729843707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 225729843707 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 225729843707 R n hRn hbound
-- Prefix-23 exclusion, case 1112111211121211112421 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=133126405115. (D_22-94143178827)*n <= 133126405115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>133126405115. -/
theorem prefix23_excl_1112111211121211112421 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 133126405115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 133126405115 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 133126405115 R n hRn hbound
-- Prefix-23 exclusion, case 1112111211123111111111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=134329449467. (D_22-94143178827)*n <= 134329449467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>134329449467. -/
theorem prefix23_excl_1112111211123111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 134329449467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 134329449467 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 134329449467 R n hRn hbound
-- Prefix-23 exclusion, case 1112111211211111243121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=149719686139. (D_22-94143178827)*n <= 149719686139 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>149719686139. -/
theorem prefix23_excl_1112111211211111243121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 149719686139) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 149719686139 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 149719686139 R n hRn hbound
-- Prefix-23 exclusion, case 1112111213211121121141 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=176369372155. (D_22-94143178827)*n <= 176369372155 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>176369372155. -/
theorem prefix23_excl_1112111213211121121141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 176369372155) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 176369372155 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 176369372155 R n hRn hbound
-- Prefix-23 exclusion, case 1112111221111111351111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=158456267771. (D_22-94143178827)*n <= 158456267771 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>158456267771. -/
theorem prefix23_excl_1112111221111111351111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 158456267771) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 158456267771 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 158456267771 R n hRn hbound
-- Prefix-23 exclusion, case 1112111222311212112122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=250410345467. (D_22-94143178827)*n <= 250410345467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>250410345467. -/
theorem prefix23_excl_1112111222311212112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 250410345467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 250410345467 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 250410345467 R n hRn hbound
-- Prefix-23 exclusion, case 1112111311111121321111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=144088803323. (D_22-94143178827)*n <= 144088803323 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>144088803323. -/
theorem prefix23_excl_1112111311111121321111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 144088803323) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 144088803323 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 144088803323 R n hRn hbound
-- Prefix-23 exclusion, case 1112111311121211121131 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=149258643451. (D_22-94143178827)*n <= 149258643451 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>149258643451. -/
theorem prefix23_excl_1112111311121211121131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 149258643451) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 149258643451 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 149258643451 R n hRn hbound
-- Prefix-23 exclusion, case 1112111311211111214111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=152380434427. (D_22-94143178827)*n <= 152380434427 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152380434427. -/
theorem prefix23_excl_1112111311211111214111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 152380434427) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152380434427 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 152380434427 R n hRn hbound
-- Prefix-23 exclusion, case 1112111411211111322231 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=247896244219. (D_22-94143178827)*n <= 247896244219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>247896244219. -/
theorem prefix23_excl_1112111411211111322231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 247896244219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 247896244219 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 247896244219 R n hRn hbound
-- Prefix-23 exclusion, case 1112111412211112213113 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=283429158907. (D_22-94143178827)*n <= 283429158907 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>283429158907. -/
theorem prefix23_excl_1112111412211112213113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 283429158907) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 283429158907 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 283429158907 R n hRn hbound
-- Prefix-23 exclusion, case 1112111421111111211212 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=207680643067. (D_22-94143178827)*n <= 207680643067 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>207680643067. -/
theorem prefix23_excl_1112111421111111211212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 207680643067) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 207680643067 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 207680643067 R n hRn hbound
-- Prefix-23 exclusion, case 1112112111112431211111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=205197928187. (D_22-94143178827)*n <= 205197928187 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>205197928187. -/
theorem prefix23_excl_1112112111112431211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 205197928187) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 205197928187 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 205197928187 R n hRn hbound
-- Prefix-23 exclusion, case 1112112111121112111212 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=128127084283. (D_22-94143178827)*n <= 128127084283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>128127084283. -/
theorem prefix23_excl_1112112111121112111212 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 128127084283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 128127084283 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 128127084283 R n hRn hbound
-- Prefix-23 exclusion, case 1112112111122312311213 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=210666071803. (D_22-94143178827)*n <= 210666071803 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>210666071803. -/
theorem prefix23_excl_1112112111122312311213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 210666071803) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 210666071803 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 210666071803 R n hRn hbound
-- Prefix-23 exclusion, case 1112112112111211243121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=183429797627. (D_22-94143178827)*n <= 183429797627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>183429797627. -/
theorem prefix23_excl_1112112112111211243121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 183429797627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 183429797627 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 183429797627 R n hRn hbound
-- Prefix-23 exclusion, case 1112112112131311111521 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=237315757819. (D_22-94143178827)*n <= 237315757819 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>237315757819. -/
theorem prefix23_excl_1112112112131311111521 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 237315757819) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 237315757819 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 237315757819 R n hRn hbound
-- Prefix-23 exclusion, case 1112112112412111311123 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=272848672507. (D_22-94143178827)*n <= 272848672507 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>272848672507. -/
theorem prefix23_excl_1112112112412111311123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 272848672507) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 272848672507 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 272848672507 R n hRn hbound
-- Prefix-23 exclusion, case 1112112121132111311132 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=194994876155. (D_22-94143178827)*n <= 194994876155 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>194994876155. -/
theorem prefix23_excl_1112112121132111311132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 194994876155) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 194994876155 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 194994876155 R n hRn hbound
-- Prefix-23 exclusion, case 1112112121211122222211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=181334535931. (D_22-94143178827)*n <= 181334535931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>181334535931. -/
theorem prefix23_excl_1112112121211122222211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 181334535931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 181334535931 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 181334535931 R n hRn hbound
-- Prefix-23 exclusion, case 1112112121221221131111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=198116667131. (D_22-94143178827)*n <= 198116667131 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198116667131. -/
theorem prefix23_excl_1112112121221221131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 198116667131) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198116667131 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 198116667131 R n hRn hbound
-- Prefix-23 exclusion, case 1112112123112111122111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=195581464315. (D_22-94143178827)*n <= 195581464315 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>195581464315. -/
theorem prefix23_excl_1112112123112111122111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 195581464315) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 195581464315 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 195581464315 R n hRn hbound
-- Prefix-23 exclusion, case 1112112131111125112211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=258937241339. (D_22-94143178827)*n <= 258937241339 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>258937241339. -/
theorem prefix23_excl_1112112131111125112211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 258937241339) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 258937241339 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 258937241339 R n hRn hbound
-- Prefix-23 exclusion, case 1112112211111212122322 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=164322415355. (D_22-94143178827)*n <= 164322415355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>164322415355. -/
theorem prefix23_excl_1112112211111212122322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 164322415355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 164322415355 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 164322415355 R n hRn hbound
-- Prefix-23 exclusion, case 1112112211223111212211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=234215068411. (D_22-94143178827)*n <= 234215068411 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>234215068411. -/
theorem prefix23_excl_1112112211223111212211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 234215068411) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 234215068411 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 234215068411 R n hRn hbound
-- Prefix-23 exclusion, case 1112112221212211311121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=249341879035. (D_22-94143178827)*n <= 249341879035 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>249341879035. -/
theorem prefix23_excl_1112112221212211311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 249341879035) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 249341879035 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 249341879035 R n hRn hbound
-- Prefix-23 exclusion, case 1112113111211111121211 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=155894687995. (D_22-94143178827)*n <= 155894687995 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>155894687995. -/
theorem prefix23_excl_1112113111211111121211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 155894687995) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 155894687995 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 155894687995 R n hRn hbound
-- Prefix-23 exclusion, case 1112113112211111214112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=196209723643. (D_22-94143178827)*n <= 196209723643 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196209723643. -/
theorem prefix23_excl_1112113112211111214112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 196209723643) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196209723643 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 196209723643 R n hRn hbound
-- Prefix-23 exclusion, case 1112113121111111114111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=169072883963. (D_22-94143178827)*n <= 169072883963 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>169072883963. -/
theorem prefix23_excl_1112113121111111114111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 169072883963) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 169072883963 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 169072883963 R n hRn hbound
-- Prefix-23 exclusion, case 1112113211211112111111 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=196649664763. (D_22-94143178827)*n <= 196649664763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196649664763. -/
theorem prefix23_excl_1112113211211112111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 196649664763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196649664763 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 196649664763 R n hRn hbound
-- Prefix-23 exclusion, case 1112114121221111312111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=360172817659. (D_22-94143178827)*n <= 360172817659 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>360172817659. -/
theorem prefix23_excl_1112114121221111312111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 360172817659) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 360172817659 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 360172817659 R n hRn hbound
-- Prefix-23 exclusion, case 1112121111111115112313 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=153605965691. (D_22-94143178827)*n <= 153605965691 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>153605965691. -/
theorem prefix23_excl_1112121111111115112313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 153605965691) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 153605965691 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 153605965691 R n hRn hbound
-- Prefix-23 exclusion, case 1112121111215111131311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=242438252411. (D_22-94143178827)*n <= 242438252411 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>242438252411. -/
theorem prefix23_excl_1112121111215111131311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 242438252411) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 242438252411 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 242438252411 R n hRn hbound
-- Prefix-23 exclusion, case 1112121111232222111211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=257271768955. (D_22-94143178827)*n <= 257271768955 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>257271768955. -/
theorem prefix23_excl_1112121111232222111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 257271768955) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 257271768955 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 257271768955 R n hRn hbound
-- Prefix-23 exclusion, case 1112121112111212222331 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=198608697211. (D_22-94143178827)*n <= 198608697211 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198608697211. -/
theorem prefix23_excl_1112121112111212222331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 198608697211) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198608697211 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 198608697211 R n hRn hbound
-- Prefix-23 exclusion, case 1112121112112133211311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=228275730299. (D_22-94143178827)*n <= 228275730299 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>228275730299. -/
theorem prefix23_excl_1112121112112133211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 228275730299) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 228275730299 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 228275730299 R n hRn hbound
-- Prefix-23 exclusion, case 1112121112212114111111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=182204266363. (D_22-94143178827)*n <= 182204266363 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>182204266363. -/
theorem prefix23_excl_1112121112212114111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 182204266363) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 182204266363 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 182204266363 R n hRn hbound
-- Prefix-23 exclusion, case 1112121112312211114112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=231795259259. (D_22-94143178827)*n <= 231795259259 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>231795259259. -/
theorem prefix23_excl_1112121112312211114112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 231795259259) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 231795259259 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 231795259259 R n hRn hbound
-- Prefix-23 exclusion, case 1112121121221321111221 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=226180468603. (D_22-94143178827)*n <= 226180468603 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226180468603. -/
theorem prefix23_excl_1112121121221321111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 226180468603) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226180468603 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 226180468603 R n hRn hbound
-- Prefix-23 exclusion, case 1112121122131211311211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=250190507899. (D_22-94143178827)*n <= 250190507899 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>250190507899. -/
theorem prefix23_excl_1112121122131211311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 250190507899) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 250190507899 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 250190507899 R n hRn hbound
-- Prefix-23 exclusion, case 1112121132121121311211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=264353030011. (D_22-94143178827)*n <= 264353030011 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>264353030011. -/
theorem prefix23_excl_1112121132121121311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 264353030011) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 264353030011 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 264353030011 R n hRn hbound
-- Prefix-23 exclusion, case 1112121211111211112121 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=147289060219. (D_22-94143178827)*n <= 147289060219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>147289060219. -/
theorem prefix23_excl_1112121211111211112121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 147289060219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 147289060219 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 147289060219 R n hRn hbound
-- Prefix-23 exclusion, case 1112121212111111211212 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=159189635963. (D_22-94143178827)*n <= 159189635963 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159189635963. -/
theorem prefix23_excl_1112121212111111211212 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 159189635963) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159189635963 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 159189635963 R n hRn hbound
-- Prefix-23 exclusion, case 1112121222111112112412 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=218051576699. (D_22-94143178827)*n <= 218051576699 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>218051576699. -/
theorem prefix23_excl_1112121222111112112412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 218051576699) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 218051576699 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 218051576699 R n hRn hbound
-- Prefix-23 exclusion, case 1112121231112111121221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=226452661115. (D_22-94143178827)*n <= 226452661115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226452661115. -/
theorem prefix23_excl_1112121231112111121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 226452661115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226452661115 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 226452661115 R n hRn hbound
-- Prefix-23 exclusion, case 1112121311111111131132 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=178956929915. (D_22-94143178827)*n <= 178956929915 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>178956929915. -/
theorem prefix23_excl_1112121311111111131132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 178956929915) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 178956929915 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 178956929915 R n hRn hbound
-- Prefix-23 exclusion, case 1112121311231121121211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=310152301435. (D_22-94143178827)*n <= 310152301435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>310152301435. -/
theorem prefix23_excl_1112121311231121121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 310152301435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 310152301435 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 310152301435 R n hRn hbound
-- Prefix-23 exclusion, case 1112122111111411111121 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=169502673275. (D_22-94143178827)*n <= 169502673275 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>169502673275. -/
theorem prefix23_excl_1112122111111411111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 169502673275) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 169502673275 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 169502673275 R n hRn hbound
-- Prefix-23 exclusion, case 1112122111114111311111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=194596473211. (D_22-94143178827)*n <= 194596473211 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>194596473211. -/
theorem prefix23_excl_1112122111114111311111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 194596473211) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 194596473211 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 194596473211 R n hRn hbound
-- Prefix-23 exclusion, case 1112122111221112113311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=197519395195. (D_22-94143178827)*n <= 197519395195 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197519395195. -/
theorem prefix23_excl_1112122111221112113311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 197519395195) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197519395195 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 197519395195 R n hRn hbound
-- Prefix-23 exclusion, case 1112122121211311222211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=281365682555. (D_22-94143178827)*n <= 281365682555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>281365682555. -/
theorem prefix23_excl_1112122121211311222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 281365682555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 281365682555 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 281365682555 R n hRn hbound
-- Prefix-23 exclusion, case 1112122122212111111212 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=265358989691. (D_22-94143178827)*n <= 265358989691 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>265358989691. -/
theorem prefix23_excl_1112122122212111111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 265358989691) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 265358989691 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 265358989691 R n hRn hbound
-- Prefix-23 exclusion, case 1112122212113111211211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=268438577531. (D_22-94143178827)*n <= 268438577531 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>268438577531. -/
theorem prefix23_excl_1112122212113111211211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 268438577531) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 268438577531 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 268438577531 R n hRn hbound
-- Prefix-23 exclusion, case 1112131111122112213111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=198587861627. (D_22-94143178827)*n <= 198587861627 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198587861627. -/
theorem prefix23_excl_1112131111122112213111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 198587861627) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198587861627 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 198587861627 R n hRn hbound
-- Prefix-23 exclusion, case 1112131112132211213111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=354966448763. (D_22-94143178827)*n <= 354966448763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>354966448763. -/
theorem prefix23_excl_1112131112132211213111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 354966448763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 354966448763 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 354966448763 R n hRn hbound
-- Prefix-23 exclusion, case 1112132111113112121212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=252054982267. (D_22-94143178827)*n <= 252054982267 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>252054982267. -/
theorem prefix23_excl_1112132111113112121212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 252054982267) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 252054982267 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 252054982267 R n hRn hbound
-- Prefix-23 exclusion, case 1112132111211211411131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=288761073275. (D_22-94143178827)*n <= 288761073275 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>288761073275. -/
theorem prefix23_excl_1112132111211211411131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 288761073275) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 288761073275 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 288761073275 R n hRn hbound
-- Prefix-23 exclusion, case 1112211111111112122311 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=140940834875. (D_22-94143178827)*n <= 140940834875 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>140940834875. -/
theorem prefix23_excl_1112211111111112122311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 140940834875) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 140940834875 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 140940834875 R n hRn hbound
-- Prefix-23 exclusion, case 1112211111113511111121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=221272602683. (D_22-94143178827)*n <= 221272602683 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>221272602683. -/
theorem prefix23_excl_1112211111113511111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 221272602683) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 221272602683 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 221272602683 R n hRn hbound
-- Prefix-23 exclusion, case 1112211111121111132211 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=144062625851. (D_22-94143178827)*n <= 144062625851 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>144062625851. -/
theorem prefix23_excl_1112211111121111132211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 144062625851) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 144062625851 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 144062625851 R n hRn hbound
-- Prefix-23 exclusion, case 1112211111212211341112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=212871518267. (D_22-94143178827)*n <= 212871518267 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>212871518267. -/
theorem prefix23_excl_1112211111212211341112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 212871518267) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 212871518267 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 212871518267 R n hRn hbound
-- Prefix-23 exclusion, case 1112211111222111122123 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=163678263355. (D_22-94143178827)*n <= 163678263355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>163678263355. -/
theorem prefix23_excl_1112211111222111122123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 163678263355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 163678263355 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 163678263355 R n hRn hbound
-- Prefix-23 exclusion, case 1112211111321114111211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=197262563387. (D_22-94143178827)*n <= 197262563387 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197262563387. -/
theorem prefix23_excl_1112211111321114111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 197262563387) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197262563387 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 197262563387 R n hRn hbound
-- Prefix-23 exclusion, case 1112211112212211121111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=173834102843. (D_22-94143178827)*n <= 173834102843 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>173834102843. -/
theorem prefix23_excl_1112211112212211121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 173834102843) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 173834102843 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 173834102843 R n hRn hbound
-- Prefix-23 exclusion, case 1112211113111121111262 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=190327949371. (D_22-94143178827)*n <= 190327949371 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>190327949371. -/
theorem prefix23_excl_1112211113111121111262 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 190327949371) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 190327949371 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 190327949371 R n hRn hbound
-- Prefix-23 exclusion, case 1112211121112213231212 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=251672870971. (D_22-94143178827)*n <= 251672870971 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>251672870971. -/
theorem prefix23_excl_1112211121112213231212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 251672870971) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 251672870971 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 251672870971 R n hRn hbound
-- Prefix-23 exclusion, case 1112211121122112231112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=193889681467. (D_22-94143178827)*n <= 193889681467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193889681467. -/
theorem prefix23_excl_1112211121122112231112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 193889681467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193889681467 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 193889681467 R n hRn hbound
-- Prefix-23 exclusion, case 1112211121221111111261 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=188819275835. (D_22-94143178827)*n <= 188819275835 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188819275835. -/
theorem prefix23_excl_1112211121221111111261 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 188819275835) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188819275835 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 188819275835 R n hRn hbound
-- Prefix-23 exclusion, case 1112211122132211112131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=290138726459. (D_22-94143178827)*n <= 290138726459 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>290138726459. -/
theorem prefix23_excl_1112211122132211112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 290138726459) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 290138726459 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 290138726459 R n hRn hbound
-- Prefix-23 exclusion, case 1112211131121111312311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=206292439099. (D_22-94143178827)*n <= 206292439099 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>206292439099. -/
theorem prefix23_excl_1112211131121111312311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 206292439099) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 206292439099 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 206292439099 R n hRn hbound
-- Prefix-23 exclusion, case 1112212111111321311213 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=201934699067. (D_22-94143178827)*n <= 201934699067 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>201934699067. -/
theorem prefix23_excl_1112212111111321311213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 201934699067) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 201934699067 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 201934699067 R n hRn hbound
-- Prefix-23 exclusion, case 1112212111311111111312 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=187876620859. (D_22-94143178827)*n <= 187876620859 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>187876620859. -/
theorem prefix23_excl_1112212111311111111312 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 187876620859) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 187876620859 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 187876620859 R n hRn hbound
-- Prefix-23 exclusion, case 1112212112111231121211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=209540307515. (D_22-94143178827)*n <= 209540307515 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>209540307515. -/
theorem prefix23_excl_1112212112111231121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 209540307515) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 209540307515 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 209540307515 R n hRn hbound
-- Prefix-23 exclusion, case 1112212112222211122112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=319260842555. (D_22-94143178827)*n <= 319260842555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>319260842555. -/
theorem prefix23_excl_1112212112222211122112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 319260842555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 319260842555 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 319260842555 R n hRn hbound
-- Prefix-23 exclusion, case 1112212121211111311412 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=226824620603. (D_22-94143178827)*n <= 226824620603 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226824620603. -/
theorem prefix23_excl_1112212121211111311412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 226824620603) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226824620603 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 226824620603 R n hRn hbound
-- Prefix-23 exclusion, case 1112212131111111213111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=227411208763. (D_22-94143178827)*n <= 227411208763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>227411208763. -/
theorem prefix23_excl_1112212131111111213111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 227411208763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 227411208763 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 227411208763 R n hRn hbound
-- Prefix-23 exclusion, case 1112212211222112111111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=276751110715. (D_22-94143178827)*n <= 276751110715 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>276751110715. -/
theorem prefix23_excl_1112212211222112111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 276751110715) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 276751110715 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 276751110715 R n hRn hbound
-- Prefix-23 exclusion, case 1112213111211141112121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=281171623483. (D_22-94143178827)*n <= 281171623483 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>281171623483. -/
theorem prefix23_excl_1112213111211141112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 281171623483) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 281171623483 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 281171623483 R n hRn hbound
-- Prefix-23 exclusion, case 1112213112211222111212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=359654211131. (D_22-94143178827)*n <= 359654211131 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>359654211131. -/
theorem prefix23_excl_1112213112211222111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 359654211131) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 359654211131 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 359654211131 R n hRn hbound
-- Prefix-23 exclusion, case 1112221111112311211211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=197535021883. (D_22-94143178827)*n <= 197535021883 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197535021883. -/
theorem prefix23_excl_1112221111112311211211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 197535021883) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197535021883 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 197535021883 R n hRn hbound
-- Prefix-23 exclusion, case 1112221112222111211121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=268014263099. (D_22-94143178827)*n <= 268014263099 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>268014263099. -/
theorem prefix23_excl_1112221112222111211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 268014263099) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 268014263099 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 268014263099 R n hRn hbound
-- Prefix-23 exclusion, case 1112221121114121112112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=280605870907. (D_22-94143178827)*n <= 280605870907 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>280605870907. -/
theorem prefix23_excl_1112221121114121112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 280605870907) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 280605870907 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 280605870907 R n hRn hbound
-- Prefix-23 exclusion, case 1112222111132121111212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=313080299323. (D_22-94143178827)*n <= 313080299323 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>313080299323. -/
theorem prefix23_excl_1112222111132121111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 313080299323) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 313080299323 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 313080299323 R n hRn hbound
-- Prefix-23 exclusion, case 1113111111111133213112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=179666592091. (D_22-94143178827)*n <= 179666592091 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>179666592091. -/
theorem prefix23_excl_1113111111111133213112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 179666592091) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 179666592091 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 179666592091 R n hRn hbound
-- Prefix-23 exclusion, case 1113111111111215121412 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=218719035739. (D_22-94143178827)*n <= 218719035739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>218719035739. -/
theorem prefix23_excl_1113111111111215121412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 218719035739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 218719035739 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 218719035739 R n hRn hbound
-- Prefix-23 exclusion, case 1113111111121411141321 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=247212892507. (D_22-94143178827)*n <= 247212892507 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>247212892507. -/
theorem prefix23_excl_1113111111121411141321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 247212892507) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 247212892507 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 247212892507 R n hRn hbound
-- Prefix-23 exclusion, case 1113111111143212111112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=292508918107. (D_22-94143178827)*n <= 292508918107 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>292508918107. -/
theorem prefix23_excl_1113111111143212111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 292508918107) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 292508918107 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 292508918107 R n hRn hbound
-- Prefix-23 exclusion, case 1113111111212111111311 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=158977212763. (D_22-94143178827)*n <= 158977212763 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>158977212763. -/
theorem prefix23_excl_1113111111212111111311 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 158977212763) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 158977212763 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 158977212763 R n hRn hbound
-- Prefix-23 exclusion, case 1113111112111112211314 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=164539781467. (D_22-94143178827)*n <= 164539781467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>164539781467. -/
theorem prefix23_excl_1113111112111112211314 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 164539781467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 164539781467 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 164539781467 R n hRn hbound
-- Prefix-23 exclusion, case 1113111112121111232222 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=187963232603. (D_22-94143178827)*n <= 187963232603 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>187963232603. -/
theorem prefix23_excl_1113111112121111232222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 187963232603) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 187963232603 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 187963232603 R n hRn hbound
-- Prefix-23 exclusion, case 1113111121112111311321 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=174156245339. (D_22-94143178827)*n <= 174156245339 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>174156245339. -/
theorem prefix23_excl_1113111121112111311321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 174156245339) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 174156245339 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 174156245339 R n hRn hbound
-- Prefix-23 exclusion, case 1113111121141113211121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=253414271323. (D_22-94143178827)*n <= 253414271323 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>253414271323. -/
theorem prefix23_excl_1113111121141113211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 253414271323) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 253414271323 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 253414271323 R n hRn hbound
-- Prefix-23 exclusion, case 1113111123121112211232 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=271180728667. (D_22-94143178827)*n <= 271180728667 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>271180728667. -/
theorem prefix23_excl_1113111123121112211232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 271180728667) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 271180728667 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 271180728667 R n hRn hbound
-- Prefix-23 exclusion, case 1113111211111113113322 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=188382072155. (D_22-94143178827)*n <= 188382072155 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188382072155. -/
theorem prefix23_excl_1113111211111113113322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 188382072155) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188382072155 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 188382072155 R n hRn hbound
-- Prefix-23 exclusion, case 1113111211121112121111 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=174224559451. (D_22-94143178827)*n <= 174224559451 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>174224559451. -/
theorem prefix23_excl_1113111211121112121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 174224559451) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 174224559451 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 174224559451 R n hRn hbound
-- Prefix-23 exclusion, case 1113111211211323112111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=270761889115. (D_22-94143178827)*n <= 270761889115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>270761889115. -/
theorem prefix23_excl_1113111211211323112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 270761889115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 270761889115 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 270761889115 R n hRn hbound
-- Prefix-23 exclusion, case 1113111212212121131122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=254168608091. (D_22-94143178827)*n <= 254168608091 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>254168608091. -/
theorem prefix23_excl_1113111212212121131122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 254168608091) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 254168608091 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 254168608091 R n hRn hbound
-- Prefix-23 exclusion, case 1113112111112141112311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=218509615963. (D_22-94143178827)*n <= 218509615963 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>218509615963. -/
theorem prefix23_excl_1113112111112141112311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 218509615963) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 218509615963 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 218509615963 R n hRn hbound
-- Prefix-23 exclusion, case 1113112111212111124212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=219682792283. (D_22-94143178827)*n <= 219682792283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>219682792283. -/
theorem prefix23_excl_1113112111212111124212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 219682792283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 219682792283 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 219682792283 R n hRn hbound
-- Prefix-23 exclusion, case 1113112112111112431211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=269462635355. (D_22-94143178827)*n <= 269462635355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>269462635355. -/
theorem prefix23_excl_1113112112111112431211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 269462635355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 269462635355 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 269462635355 R n hRn hbound
-- Prefix-23 exclusion, case 1113112121112111212222 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=211386151771. (D_22-94143178827)*n <= 211386151771 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>211386151771. -/
theorem prefix23_excl_1113112121112111212222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 211386151771) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 211386151771 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 211386151771 R n hRn hbound
-- Prefix-23 exclusion, case 1113112211121112213231 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=278094773083. (D_22-94143178827)*n <= 278094773083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>278094773083. -/
theorem prefix23_excl_1113112211121112213231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 278094773083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 278094773083 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 278094773083 R n hRn hbound
-- Prefix-23 exclusion, case 1113113112111112141112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=273149912923. (D_22-94143178827)*n <= 273149912923 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>273149912923. -/
theorem prefix23_excl_1113113112111112141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 273149912923) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 273149912923 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 273149912923 R n hRn hbound
-- Prefix-23 exclusion, case 1113121111211121112121 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=196631766107. (D_22-94143178827)*n <= 196631766107 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196631766107. -/
theorem prefix23_excl_1113121111211121112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 196631766107) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196631766107 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 196631766107 R n hRn hbound
-- Prefix-23 exclusion, case 1113121112121112111212 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=213523350619. (D_22-94143178827)*n <= 213523350619 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>213523350619. -/
theorem prefix23_excl_1113121112121112111212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 213523350619) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 213523350619 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 213523350619 R n hRn hbound
-- Prefix-23 exclusion, case 1113121211321113111321 with a23>=5 (run 720): P_23=94143178827, D_23=2^(34+a)>=549755813888, S_23=413878139995. (D_22-94143178827)*n <= 413878139995 impossible for n>=2 since D_22-94143178827>=455612635061 and 455612635061*2=911225270122>413878139995. -/
theorem prefix23_excl_1113121211321113111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 413878139995) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 455612635061 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 455612635061 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 413878139995 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 413878139995 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111111111111222 with a23>=12 (run 720): P_23=94143178827, D_23=2^(26+a)>=274877906944, S_23=122136020179. (D_22-94143178827)*n <= 122136020179 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>122136020179. -/
theorem prefix23_excl_1121111111111111111222 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 94143178827) * n <= 122136020179) := by
  have hD : (274877906944 : Nat) <= 2 ^ (26 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 26 + a)
  have hd : 180734728117 <= 2 ^ (26 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (26 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 122136020179 < (2 ^ (26 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (26 + a)) 122136020179 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111111133213112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=136904885459. (D_22-94143178827)*n <= 136904885459 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>136904885459. -/
theorem prefix23_excl_1121111111111133213112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 136904885459) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 136904885459 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 136904885459 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111111215121412 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=156431107283. (D_22-94143178827)*n <= 156431107283 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156431107283. -/
theorem prefix23_excl_1121111111111215121412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 156431107283) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156431107283 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 156431107283 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111112211112326 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=142770767059. (D_22-94143178827)*n <= 142770767059 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>142770767059. -/
theorem prefix23_excl_1121111111112211112326 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 142770767059) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 142770767059 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 142770767059 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111113122411211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=153309316307. (D_22-94143178827)*n <= 153309316307 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>153309316307. -/
theorem prefix23_excl_1121111111113122411211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 153309316307) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 153309316307 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 153309316307 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111121125111112 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=141011002579. (D_22-94143178827)*n <= 141011002579 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>141011002579. -/
theorem prefix23_excl_1121111111121125111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 141011002579) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 141011002579 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 141011002579 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111121411141321 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=170678035667. (D_22-94143178827)*n <= 170678035667 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>170678035667. -/
theorem prefix23_excl_1121111111121411141321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 170678035667) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 170678035667 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 170678035667 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111143212111112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=193326048467. (D_22-94143178827)*n <= 193326048467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193326048467. -/
theorem prefix23_excl_1121111111143212111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 193326048467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193326048467 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 193326048467 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111151112114311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=193723786451. (D_22-94143178827)*n <= 193723786451 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193723786451. -/
theorem prefix23_excl_1121111111151112114311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 193723786451) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193723786451 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 193723786451 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111211231232121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=157897577683. (D_22-94143178827)*n <= 157897577683 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>157897577683. -/
theorem prefix23_excl_1121111111211231232121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 157897577683) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 157897577683 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 157897577683 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111212111111311 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=126560195795. (D_22-94143178827)*n <= 126560195795 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>126560195795. -/
theorem prefix23_excl_1121111111212111111311 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 126560195795) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 126560195795 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 126560195795 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111213211111211 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=135547868371. (D_22-94143178827)*n <= 135547868371 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>135547868371. -/
theorem prefix23_excl_1121111111213211111211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 135547868371) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 135547868371 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 135547868371 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111231111222114 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=141890884819. (D_22-94143178827)*n <= 141890884819 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>141890884819. -/
theorem prefix23_excl_1121111111231111222114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 141890884819) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 141890884819 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 141890884819 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111322212121131 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=175664035027. (D_22-94143178827)*n <= 175664035027 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>175664035027. -/
theorem prefix23_excl_1121111111322212121131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 175664035027) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 175664035027 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 175664035027 R n hRn hbound
-- Prefix-23 exclusion, case 1121111111511113112211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=176837211347. (D_22-94143178827)*n <= 176837211347 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>176837211347. -/
theorem prefix23_excl_1121111111511113112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 176837211347) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 176837211347 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 176837211347 R n hRn hbound
-- Prefix-23 exclusion, case 1121111112111112211314 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=129341480147. (D_22-94143178827)*n <= 129341480147 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>129341480147. -/
theorem prefix23_excl_1121111112111112211314 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 129341480147) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 129341480147 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 129341480147 R n hRn hbound
-- Prefix-23 exclusion, case 1121111112111321331112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=164098956499. (D_22-94143178827)*n <= 164098956499 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>164098956499. -/
theorem prefix23_excl_1121111112111321331112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 164098956499) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 164098956499 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 164098956499 R n hRn hbound
-- Prefix-23 exclusion, case 1121111112121111232222 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=141053205715. (D_22-94143178827)*n <= 141053205715 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>141053205715. -/
theorem prefix23_excl_1121111112121111232222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 141053205715) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 141053205715 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 141053205715 R n hRn hbound
-- Prefix-23 exclusion, case 1121111112311111111211 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=138547870931. (D_22-94143178827)*n <= 138547870931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>138547870931. -/
theorem prefix23_excl_1121111112311111111211 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 138547870931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 138547870931 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 138547870931 R n hRn hbound
-- Prefix-23 exclusion, case 1121111113111231141122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=178639178963. (D_22-94143178827)*n <= 178639178963 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>178639178963. -/
theorem prefix23_excl_1121111113111231141122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 178639178963) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 178639178963 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 178639178963 R n hRn hbound
-- Prefix-23 exclusion, case 1121111113131111412221 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=198165400787. (D_22-94143178827)*n <= 198165400787 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198165400787. -/
theorem prefix23_excl_1121111113131111412221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 198165400787) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198165400787 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 198165400787 R n hRn hbound
-- Prefix-23 exclusion, case 1121111113222211111312 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=196992224467. (D_22-94143178827)*n <= 196992224467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196992224467. -/
theorem prefix23_excl_1121111113222211111312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 196992224467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196992224467 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 196992224467 R n hRn hbound
-- Prefix-23 exclusion, case 1121111115111111223111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=190162054355. (D_22-94143178827)*n <= 190162054355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>190162054355. -/
theorem prefix23_excl_1121111115111111223111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 190162054355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 190162054355 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 190162054355 R n hRn hbound
-- Prefix-23 exclusion, case 1121111121112111311321 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=134149712083. (D_22-94143178827)*n <= 134149712083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>134149712083. -/
theorem prefix23_excl_1121111121112111311321 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 134149712083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 134149712083 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 134149712083 R n hRn hbound
-- Prefix-23 exclusion, case 1121111121141113211121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=173778725075. (D_22-94143178827)*n <= 173778725075 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>173778725075. -/
theorem prefix23_excl_1121111121141113211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 173778725075) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 173778725075 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 173778725075 R n hRn hbound
-- Prefix-23 exclusion, case 1121111121411123112114 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=213417756883. (D_22-94143178827)*n <= 213417756883 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>213417756883. -/
theorem prefix23_excl_1121111121411123112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 213417756883) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 213417756883 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 213417756883 R n hRn hbound
-- Prefix-23 exclusion, case 1121111123121112211232 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=182661953747. (D_22-94143178827)*n <= 182661953747 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>182661953747. -/
theorem prefix23_excl_1121111123121112211232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 182661953747) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 182661953747 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 182661953747 R n hRn hbound
-- Prefix-23 exclusion, case 1121111131311133113111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=286578847955. (D_22-94143178827)*n <= 286578847955 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>286578847955. -/
theorem prefix23_excl_1121111131311133113111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 286578847955) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 286578847955 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 286578847955 R n hRn hbound
-- Prefix-23 exclusion, case 1121111211111113113322 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=141262625491. (D_22-94143178827)*n <= 141262625491 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>141262625491. -/
theorem prefix23_excl_1121111211111113113322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 141262625491) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 141262625491 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 141262625491 R n hRn hbound
-- Prefix-23 exclusion, case 1121111211111313121421 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=171725134547. (D_22-94143178827)*n <= 171725134547 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>171725134547. -/
theorem prefix23_excl_1121111211111313121421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 171725134547) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 171725134547 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 171725134547 R n hRn hbound
-- Prefix-23 exclusion, case 1121111211121112121111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=134183869139. (D_22-94143178827)*n <= 134183869139 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>134183869139. -/
theorem prefix23_excl_1121111211121112121111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 134183869139) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 134183869139 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 134183869139 R n hRn hbound
-- Prefix-23 exclusion, case 1121111211211323112111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=182452533971. (D_22-94143178827)*n <= 182452533971 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>182452533971. -/
theorem prefix23_excl_1121111211211323112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 182452533971) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 182452533971 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 182452533971 R n hRn hbound
-- Prefix-23 exclusion, case 1121111211311121221231 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=162548611795. (D_22-94143178827)*n <= 162548611795 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162548611795. -/
theorem prefix23_excl_1121111211311121221231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 162548611795) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162548611795 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 162548611795 R n hRn hbound
-- Prefix-23 exclusion, case 1121111212212121131122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=174155893459. (D_22-94143178827)*n <= 174155893459 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>174155893459. -/
theorem prefix23_excl_1121111212212121131122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 174155893459) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 174155893459 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 174155893459 R n hRn hbound
-- Prefix-23 exclusion, case 1121111212312122221112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=262401592019. (D_22-94143178827)*n <= 262401592019 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>262401592019. -/
theorem prefix23_excl_1121111212312122221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 262401592019) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 262401592019 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 262401592019 R n hRn hbound
-- Prefix-23 exclusion, case 1121111214111322111321 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=318047316691. (D_22-94143178827)*n <= 318047316691 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>318047316691. -/
theorem prefix23_excl_1121111214111322111321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 318047316691) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 318047316691 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 318047316691 R n hRn hbound
-- Prefix-23 exclusion, case 1121111221211124121212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=209939899091. (D_22-94143178827)*n <= 209939899091 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>209939899091. -/
theorem prefix23_excl_1121111221211124121212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 209939899091) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 209939899091 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 209939899091 R n hRn hbound
-- Prefix-23 exclusion, case 1121111223112112122113 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=224186827475. (D_22-94143178827)*n <= 224186827475 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>224186827475. -/
theorem prefix23_excl_1121111223112112122113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 224186827475) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 224186827475 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 224186827475 R n hRn hbound
-- Prefix-23 exclusion, case 1121111241111112112521 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=263910265555. (D_22-94143178827)*n <= 263910265555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>263910265555. -/
theorem prefix23_excl_1121111241111112112521 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 263910265555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 263910265555 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 263910265555 R n hRn hbound
-- Prefix-23 exclusion, case 1121111311131211241211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=246813738707. (D_22-94143178827)*n <= 246813738707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>246813738707. -/
theorem prefix23_excl_1121111311131211241211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 246813738707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 246813738707 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 246813738707 R n hRn hbound
-- Prefix-23 exclusion, case 1121111321112112133211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=232651216595. (D_22-94143178827)*n <= 232651216595 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>232651216595. -/
theorem prefix23_excl_1121111321112112133211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 232651216595) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 232651216595 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 232651216595 R n hRn hbound
-- Prefix-23 exclusion, case 1121112111111136122111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=265649194451. (D_22-94143178827)*n <= 265649194451 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>265649194451. -/
theorem prefix23_excl_1121112111111136122111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 265649194451) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 265649194451 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 265649194451 R n hRn hbound
-- Prefix-23 exclusion, case 1121112111112141112311 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=156326397395. (D_22-94143178827)*n <= 156326397395 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156326397395. -/
theorem prefix23_excl_1121112111112141112311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 156326397395) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156326397395 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 156326397395 R n hRn hbound
-- Prefix-23 exclusion, case 1121112111131231112222 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=185615730131. (D_22-94143178827)*n <= 185615730131 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>185615730131. -/
theorem prefix23_excl_1121112111131231112222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 185615730131) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 185615730131 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 185615730131 R n hRn hbound
-- Prefix-23 exclusion, case 1121112111212111124212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=156912985555. (D_22-94143178827)*n <= 156912985555 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156912985555. -/
theorem prefix23_excl_1121112111212111124212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 156912985555) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156912985555 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 156912985555 R n hRn hbound
-- Prefix-23 exclusion, case 1121112112111112431211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=181802907091. (D_22-94143178827)*n <= 181802907091 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>181802907091. -/
theorem prefix23_excl_1121112112111112431211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 181802907091) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 181802907091 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 181802907091 R n hRn hbound
-- Prefix-23 exclusion, case 1121112121112111212222 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=152764665299. (D_22-94143178827)*n <= 152764665299 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152764665299. -/
theorem prefix23_excl_1121112121112111212222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 152764665299) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152764665299 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 152764665299 R n hRn hbound
-- Prefix-23 exclusion, case 1121112123121111231121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=236904246739. (D_22-94143178827)*n <= 236904246739 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>236904246739. -/
theorem prefix23_excl_1121112123121111231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 236904246739) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 236904246739 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 236904246739 R n hRn hbound
-- Prefix-23 exclusion, case 1121112132111211211411 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=221777436115. (D_22-94143178827)*n <= 221777436115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>221777436115. -/
theorem prefix23_excl_1121112132111211211411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 221777436115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 221777436115 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 221777436115 R n hRn hbound
-- Prefix-23 exclusion, case 1121112211111113511111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=192760295891. (D_22-94143178827)*n <= 192760295891 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>192760295891. -/
theorem prefix23_excl_1121112211111113511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 192760295891) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 192760295891 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 192760295891 R n hRn hbound
-- Prefix-23 exclusion, case 1121112211121112213231 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=186118975955. (D_22-94143178827)*n <= 186118975955 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>186118975955. -/
theorem prefix23_excl_1121112211121112213231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 186118975955) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 186118975955 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 186118975955 R n hRn hbound
-- Prefix-23 exclusion, case 1121112211232113121111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=301307654611. (D_22-94143178827)*n <= 301307654611 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>301307654611. -/
theorem prefix23_excl_1121112211232113121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 301307654611) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 301307654611 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 301307654611 R n hRn hbound
-- Prefix-23 exclusion, case 1121112212111211121171 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=209751314899. (D_22-94143178827)*n <= 209751314899 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>209751314899. -/
theorem prefix23_excl_1121112212111211121171 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 209751314899) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 209751314899 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 209751314899 R n hRn hbound
-- Prefix-23 exclusion, case 1121112231121211112113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=256891511251. (D_22-94143178827)*n <= 256891511251 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>256891511251. -/
theorem prefix23_excl_1121112231121211112113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 256891511251) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 256891511251 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 256891511251 R n hRn hbound
-- Prefix-23 exclusion, case 1121112311212111113111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=216037099987. (D_22-94143178827)*n <= 216037099987 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>216037099987. -/
theorem prefix23_excl_1121112311212111113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 216037099987) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 216037099987 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 216037099987 R n hRn hbound
-- Prefix-23 exclusion, case 1121112321112111411114 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=285343164883. (D_22-94143178827)*n <= 285343164883 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>285343164883. -/
theorem prefix23_excl_1121112321112111411114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 285343164883) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 285343164883 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 285343164883 R n hRn hbound
-- Prefix-23 exclusion, case 1121113111212111211314 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=185406310355. (D_22-94143178827)*n <= 185406310355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>185406310355. -/
theorem prefix23_excl_1121113111212111211314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 185406310355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 185406310355 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 185406310355 R n hRn hbound
-- Prefix-23 exclusion, case 1121113111241111112112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=249433081811. (D_22-94143178827)*n <= 249433081811 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>249433081811. -/
theorem prefix23_excl_1121113111241111112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 249433081811) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 249433081811 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 249433081811 R n hRn hbound
-- Prefix-23 exclusion, case 1121113112111112141112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=183646545875. (D_22-94143178827)*n <= 183646545875 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>183646545875. -/
theorem prefix23_excl_1121113112111112141112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 183646545875) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 183646545875 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 183646545875 R n hRn hbound
-- Prefix-23 exclusion, case 1121113112321112111411 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=318739146707. (D_22-94143178827)*n <= 318739146707 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>318739146707. -/
theorem prefix23_excl_1121113112321112111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 318739146707) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 318739146707 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 318739146707 R n hRn hbound
-- Prefix-23 exclusion, case 1121113121112111113124 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=194289539027. (D_22-94143178827)*n <= 194289539027 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>194289539027. -/
theorem prefix23_excl_1121113121112111113124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 194289539027) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 194289539027 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 194289539027 R n hRn hbound
-- Prefix-23 exclusion, case 1121114111112133121122 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=325945953235. (D_22-94143178827)*n <= 325945953235 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>325945953235. -/
theorem prefix23_excl_1121114111112133121122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 325945953235) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 325945953235 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 325945953235 R n hRn hbound
-- Prefix-23 exclusion, case 1121121111112132121111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=153251685971. (D_22-94143178827)*n <= 153251685971 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>153251685971. -/
theorem prefix23_excl_1121121111112132121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 153251685971) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 153251685971 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 153251685971 R n hRn hbound
-- Prefix-23 exclusion, case 1121121111124312111111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=262872786515. (D_22-94143178827)*n <= 262872786515 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>262872786515. -/
theorem prefix23_excl_1121121111124312111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 262872786515) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 262872786515 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 262872786515 R n hRn hbound
-- Prefix-23 exclusion, case 1121121111211121112121 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=145387472467. (D_22-94143178827)*n <= 145387472467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>145387472467. -/
theorem prefix23_excl_1121121111211121112121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 145387472467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 145387472467 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 145387472467 R n hRn hbound
-- Prefix-23 exclusion, case 1121121111212113112521 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=215041558099. (D_22-94143178827)*n <= 215041558099 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>215041558099. -/
theorem prefix23_excl_1121121111212113112521 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 215041558099) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 215041558099 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 215041558099 R n hRn hbound
-- Prefix-23 exclusion, case 1121121112111113124213 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=188391872083. (D_22-94143178827)*n <= 188391872083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188391872083. -/
theorem prefix23_excl_1121121112111113124213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 188391872083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188391872083 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 188391872083 R n hRn hbound
-- Prefix-23 exclusion, case 1121121112121112111212 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=153833264723. (D_22-94143178827)*n <= 153833264723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>153833264723. -/
theorem prefix23_excl_1121121112121112111212 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 153833264723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 153833264723 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 153833264723 R n hRn hbound
-- Prefix-23 exclusion, case 1121121121112112431211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=236663041619. (D_22-94143178827)*n <= 236663041619 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>236663041619. -/
theorem prefix23_excl_1121121121112112431211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 236663041619) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 236663041619 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 236663041619 R n hRn hbound
-- Prefix-23 exclusion, case 1121121121212222111121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=207771446867. (D_22-94143178827)*n <= 207771446867 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>207771446867. -/
theorem prefix23_excl_1121121121212222111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 207771446867) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 207771446867 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 207771446867 R n hRn hbound
-- Prefix-23 exclusion, case 1121121211111112121412 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=160694555219. (D_22-94143178827)*n <= 160694555219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160694555219. -/
theorem prefix23_excl_1121121211111112121412 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 160694555219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160694555219 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 160694555219 R n hRn hbound
-- Prefix-23 exclusion, case 1121121211321113111321 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=254010659411. (D_22-94143178827)*n <= 254010659411 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>254010659411. -/
theorem prefix23_excl_1121121211321113111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 254010659411) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 254010659411 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 254010659411 R n hRn hbound
-- Prefix-23 exclusion, case 1121121212212211311111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=252250894931. (D_22-94143178827)*n <= 252250894931 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>252250894931. -/
theorem prefix23_excl_1121121212212211311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 252250894931) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 252250894931 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 252250894931 R n hRn hbound
-- Prefix-23 exclusion, case 1121121221221111132311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=262893888083. (D_22-94143178827)*n <= 262893888083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>262893888083. -/
theorem prefix23_excl_1121121221221111132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 262893888083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 262893888083 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 262893888083 R n hRn hbound
-- Prefix-23 exclusion, case 1121122111112121223222 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=216591902803. (D_22-94143178827)*n <= 216591902803 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>216591902803. -/
theorem prefix23_excl_1121122111112121223222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 216591902803) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 216591902803 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 216591902803 R n hRn hbound
-- Prefix-23 exclusion, case 1121122111212121212212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=200585209939. (D_22-94143178827)*n <= 200585209939 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>200585209939. -/
theorem prefix23_excl_1121122111212121212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 200585209939) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 200585209939 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 200585209939 R n hRn hbound
-- Prefix-23 exclusion, case 1121122112111111114111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=177350608979. (D_22-94143178827)*n <= 177350608979 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>177350608979. -/
theorem prefix23_excl_1121122112111111114111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 177350608979) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 177350608979 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 177350608979 R n hRn hbound
-- Prefix-23 exclusion, case 1121122211111111221511 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=212150288467. (D_22-94143178827)*n <= 212150288467 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>212150288467. -/
theorem prefix23_excl_1121122211111111221511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 212150288467) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 212150288467 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 212150288467 R n hRn hbound
-- Prefix-23 exclusion, case 1121122212122113111211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=331236196435. (D_22-94143178827)*n <= 331236196435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>331236196435. -/
theorem prefix23_excl_1121122212122113111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 331236196435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 331236196435 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 331236196435 R n hRn hbound
-- Prefix-23 exclusion, case 1121131111211131112121 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=193640311123. (D_22-94143178827)*n <= 193640311123 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193640311123. -/
theorem prefix23_excl_1121131111211131112121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 193640311123) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193640311123 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 193640311123 R n hRn hbound
-- Prefix-23 exclusion, case 1121131121111132111212 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=213260958035. (D_22-94143178827)*n <= 213260958035 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>213260958035. -/
theorem prefix23_excl_1121131121111132111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 213260958035) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 213260958035 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 213260958035 R n hRn hbound
-- Prefix-23 exclusion, case 1121131221111221122111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=279005290835. (D_22-94143178827)*n <= 279005290835 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>279005290835. -/
theorem prefix23_excl_1121131221111221122111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 279005290835) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 279005290835 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 279005290835 R n hRn hbound
-- Prefix-23 exclusion, case 1121132111111121134112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=259018026323. (D_22-94143178827)*n <= 259018026323 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>259018026323. -/
theorem prefix23_excl_1121132111111121134112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 259018026323) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 259018026323 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 259018026323 R n hRn hbound
-- Prefix-23 exclusion, case 1121211111111151123131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=191927293715. (D_22-94143178827)*n <= 191927293715 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>191927293715. -/
theorem prefix23_excl_1121211111111151123131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 191927293715) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 191927293715 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 191927293715 R n hRn hbound
-- Prefix-23 exclusion, case 1121211111111311113121 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=152874850067. (D_22-94143178827)*n <= 152874850067 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152874850067. -/
theorem prefix23_excl_1121211111111311113121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 152874850067) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152874850067 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 152874850067 R n hRn hbound
-- Prefix-23 exclusion, case 1121211111221311121114 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=179231242003. (D_22-94143178827)*n <= 179231242003 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>179231242003. -/
theorem prefix23_excl_1121211111221311121114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 179231242003) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 179231242003 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 179231242003 R n hRn hbound
-- Prefix-23 exclusion, case 1121211112131231111112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=221301032723. (D_22-94143178827)*n <= 221301032723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>221301032723. -/
theorem prefix23_excl_1121211112131231111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 221301032723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 221301032723 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 221301032723 R n hRn hbound
-- Prefix-23 exclusion, case 1121211121121332113112 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=312521875219. (D_22-94143178827)*n <= 312521875219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>312521875219. -/
theorem prefix23_excl_1121211121121332113112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 312521875219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 312521875219 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 312521875219 R n hRn hbound
-- Prefix-23 exclusion, case 1121211121211131111132 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=178204712723. (D_22-94143178827)*n <= 178204712723 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>178204712723. -/
theorem prefix23_excl_1121211121211131111132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 178204712723) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 178204712723 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 178204712723 R n hRn hbound
-- Prefix-23 exclusion, case 1121211122121141111112 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=228382293779. (D_22-94143178827)*n <= 228382293779 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>228382293779. -/
theorem prefix23_excl_1121211122121141111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 228382293779) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 228382293779 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 228382293779 R n hRn hbound
-- Prefix-23 exclusion, case 1121211122211211331112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=260395679507. (D_22-94143178827)*n <= 260395679507 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>260395679507. -/
theorem prefix23_excl_1121211122211211331112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 260395679507) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 260395679507 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 260395679507 R n hRn hbound
-- Prefix-23 exclusion, case 1121211211211211231111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=188533310227. (D_22-94143178827)*n <= 188533310227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188533310227. -/
theorem prefix23_excl_1121211211211211231111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 188533310227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188533310227 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 188533310227 R n hRn hbound
-- Prefix-23 exclusion, case 1121211212112211112111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=194289738515. (D_22-94143178827)*n <= 194289738515 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>194289738515. -/
theorem prefix23_excl_1121211212112211112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 194289738515) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 194289738515 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 194289738515 R n hRn hbound
-- Prefix-23 exclusion, case 1121211212213211112212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=300789048083. (D_22-94143178827)*n <= 300789048083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>300789048083. -/
theorem prefix23_excl_1121211212213211112212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 300789048083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 300789048083 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 300789048083 R n hRn hbound
-- Prefix-23 exclusion, case 1121211221111211111112 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=186142249747. (D_22-94143178827)*n <= 186142249747 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>186142249747. -/
theorem prefix23_excl_1121211221111211111112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 186142249747) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 186142249747 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 186142249747 R n hRn hbound
-- Prefix-23 exclusion, case 1121211221312113112111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=332509139731. (D_22-94143178827)*n <= 332509139731 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>332509139731. -/
theorem prefix23_excl_1121211221312113112111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 332509139731) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 332509139731 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 332509139731 R n hRn hbound
-- Prefix-23 exclusion, case 1121211231212111131123 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=324505793299. (D_22-94143178827)*n <= 324505793299 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>324505793299. -/
theorem prefix23_excl_1121211231212111131123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 324505793299) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 324505793299 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 324505793299 R n hRn hbound
-- Prefix-23 exclusion, case 1121211321113111321212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(34+a)>=549755813888, S_23=366240086803. (D_22-94143178827)*n <= 366240086803 impossible for n>=2 since D_22-94143178827>=455612635061 and 455612635061*2=911225270122>366240086803. -/
theorem prefix23_excl_1121211321113111321212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 366240086803) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 455612635061 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 455612635061 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 366240086803 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 366240086803 R n hRn hbound
-- Prefix-23 exclusion, case 1121212111111122141311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=200307808531. (D_22-94143178827)*n <= 200307808531 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>200307808531. -/
theorem prefix23_excl_1121212111111122141311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 200307808531) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 200307808531 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 200307808531 R n hRn hbound
-- Prefix-23 exclusion, case 1121212111211112212212 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=188198344979. (D_22-94143178827)*n <= 188198344979 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>188198344979. -/
theorem prefix23_excl_1121212111211112212212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 188198344979) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 188198344979 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 188198344979 R n hRn hbound
-- Prefix-23 exclusion, case 1121212121111112112122 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=192786606355. (D_22-94143178827)*n <= 192786606355 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>192786606355. -/
theorem prefix23_excl_1121212121111112112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 192786606355) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 192786606355 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 192786606355 R n hRn hbound
-- Prefix-23 exclusion, case 1121212221111121124121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=288595710227. (D_22-94143178827)*n <= 288595710227 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>288595710227. -/
theorem prefix23_excl_1121212221111121124121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 288595710227) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 288595710227 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 288595710227 R n hRn hbound
-- Prefix-23 exclusion, case 1121213111111111311322 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=225658772755. (D_22-94143178827)*n <= 225658772755 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>225658772755. -/
theorem prefix23_excl_1121213111111111311322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 225658772755) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 225658772755 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 225658772755 R n hRn hbound
-- Prefix-23 exclusion, case 1121221111114111111211 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=207719291411. (D_22-94143178827)*n <= 207719291411 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>207719291411. -/
theorem prefix23_excl_1121221111114111111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 207719291411) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 207719291411 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 207719291411 R n hRn hbound
-- Prefix-23 exclusion, case 1121221112211121133111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=253502470675. (D_22-94143178827)*n <= 253502470675 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>253502470675. -/
theorem prefix23_excl_1121221112211121133111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 253502470675) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 253502470675 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 253502470675 R n hRn hbound
-- Prefix-23 exclusion, case 1121221121111115111111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=231734340115. (D_22-94143178827)*n <= 231734340115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>231734340115. -/
theorem prefix23_excl_1121221121111115111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 231734340115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 231734340115 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 231734340115 R n hRn hbound
-- Prefix-23 exclusion, case 1121221212113112222111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(33+a)>=549755813888, S_23=383566869011. (D_22-94143178827)*n <= 383566869011 impossible for n>=2 since D_22-94143178827>=455612635061 and 455612635061*2=911225270122>383566869011. -/
theorem prefix23_excl_1121221212113112222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 383566869011) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 455612635061 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 455612635061 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 383566869011 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 383566869011 R n hRn hbound
-- Prefix-23 exclusion, case 1121222111111111111131 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=224341188115. (D_22-94143178827)*n <= 224341188115 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>224341188115. -/
theorem prefix23_excl_1121222111111111111131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 224341188115) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 224341188115 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 224341188115 R n hRn hbound
-- Prefix-23 exclusion, case 1122111111111111221112 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=160054526003. (D_22-94143178827)*n <= 160054526003 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>160054526003. -/
theorem prefix23_excl_1122111111111111221112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 160054526003) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 160054526003 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 160054526003 R n hRn hbound
-- Prefix-23 exclusion, case 1122111111122121211231 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=177264263219. (D_22-94143178827)*n <= 177264263219 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>177264263219. -/
theorem prefix23_excl_1122111111122121211231 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 177264263219) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 177264263219 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 177264263219 R n hRn hbound
-- Prefix-23 exclusion, case 1122111111213111133311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=223922315315. (D_22-94143178827)*n <= 223922315315 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>223922315315. -/
theorem prefix23_excl_1122111111213111133311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 223922315315) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 223922315315 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 223922315315 R n hRn hbound
-- Prefix-23 exclusion, case 1122111121211211213113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=195177367603. (D_22-94143178827)*n <= 195177367603 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>195177367603. -/
theorem prefix23_excl_1122111121211211213113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 195177367603) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 195177367603 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 195177367603 R n hRn hbound
-- Prefix-23 exclusion, case 1122111123111322111311 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=329683380275. (D_22-94143178827)*n <= 329683380275 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>329683380275. -/
theorem prefix23_excl_1122111123111322111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 329683380275) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 329683380275 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 329683380275 R n hRn hbound
-- Prefix-23 exclusion, case 1122111131111211112621 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=255600203827. (D_22-94143178827)*n <= 255600203827 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>255600203827. -/
theorem prefix23_excl_1122111131111211112621 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 255600203827) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 255600203827 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 255600203827 R n hRn hbound
-- Prefix-23 exclusion, case 1122111211111521211221 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=281244462131. (D_22-94143178827)*n <= 281244462131 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>281244462131. -/
theorem prefix23_excl_1122111211111521211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 281244462131) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 281244462131 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 281244462131 R n hRn hbound
-- Prefix-23 exclusion, case 1122111211221122311121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=248057900083. (D_22-94143178827)*n <= 248057900083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>248057900083. -/
theorem prefix23_excl_1122111211221122311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 248057900083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 248057900083 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 248057900083 R n hRn hbound
-- Prefix-23 exclusion, case 1122111221121121241221 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=308480736307. (D_22-94143178827)*n <= 308480736307 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>308480736307. -/
theorem prefix23_excl_1122111221121121241221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 308480736307) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 308480736307 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 308480736307 R n hRn hbound
-- Prefix-23 exclusion, case 1122111221211222221112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=306134383667. (D_22-94143178827)*n <= 306134383667 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>306134383667. -/
theorem prefix23_excl_1122111221211222221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 306134383667) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 306134383667 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 306134383667 R n hRn hbound
-- Prefix-23 exclusion, case 1122111231111221212121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=280951168051. (D_22-94143178827)*n <= 280951168051 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>280951168051. -/
theorem prefix23_excl_1122111231111221212121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 280951168051) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 280951168051 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 280951168051 R n hRn hbound
-- Prefix-23 exclusion, case 1122111311221112111221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=257276625971. (D_22-94143178827)*n <= 257276625971 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>257276625971. -/
theorem prefix23_excl_1122111311221112111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 257276625971) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 257276625971 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 257276625971 R n hRn hbound
-- Prefix-23 exclusion, case 1122112111211311125121 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=295365313075. (D_22-94143178827)*n <= 295365313075 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>295365313075. -/
theorem prefix23_excl_1122112111211311125121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 295365313075) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 295365313075 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 295365313075 R n hRn hbound
-- Prefix-23 exclusion, case 1122112211112121121121 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=229620980275. (D_22-94143178827)*n <= 229620980275 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>229620980275. -/
theorem prefix23_excl_1122112211112121121121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 229620980275) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 229620980275 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 229620980275 R n hRn hbound
-- Prefix-23 exclusion, case 1122112212111111123211 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=249922640435. (D_22-94143178827)*n <= 249922640435 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>249922640435. -/
theorem prefix23_excl_1122112212111111123211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 249922640435) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 249922640435 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 249922640435 R n hRn hbound
-- Prefix-23 exclusion, case 1122121111111232111121 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=214630531891. (D_22-94143178827)*n <= 214630531891 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>214630531891. -/
theorem prefix23_excl_1122121111111232111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 214630531891) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 214630531891 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 214630531891 R n hRn hbound
-- Prefix-23 exclusion, case 1122121111131111121171 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=253484106547. (D_22-94143178827)*n <= 253484106547 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>253484106547. -/
theorem prefix23_excl_1122121111131111121171 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 253484106547) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 253484106547 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 253484106547 R n hRn hbound
-- Prefix-23 exclusion, case 1122121111411111211413 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=289017021235. (D_22-94143178827)*n <= 289017021235 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>289017021235. -/
theorem prefix23_excl_1122121111411111211413 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 289017021235) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 289017021235 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 289017021235 R n hRn hbound
-- Prefix-23 exclusion, case 1122121113111111113122 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=236890825523. (D_22-94143178827)*n <= 236890825523 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>236890825523. -/
theorem prefix23_excl_1122121113111111113122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 236890825523) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 236890825523 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 236890825523 R n hRn hbound
-- Prefix-23 exclusion, case 1122121121112311212111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=269386355507. (D_22-94143178827)*n <= 269386355507 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>269386355507. -/
theorem prefix23_excl_1122121121112311212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 269386355507) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 269386355507 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 269386355507 R n hRn hbound
-- Prefix-23 exclusion, case 1122121212111113114121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=301755276083. (D_22-94143178827)*n <= 301755276083 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>301755276083. -/
theorem prefix23_excl_1122121212111113114121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 301755276083) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 301755276083 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 301755276083 R n hRn hbound
-- Prefix-23 exclusion, case 1122122112221121111112 with a23>=8 (run 720): P_23=94143178827, D_23=2^(31+a)>=549755813888, S_23=370202560307. (D_22-94143178827)*n <= 370202560307 impossible for n>=2 since D_22-94143178827>=455612635061 and 455612635061*2=911225270122>370202560307. -/
theorem prefix23_excl_1122122112221121111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 370202560307) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 455612635061 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 455612635061 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 370202560307 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 370202560307 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111111132422121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=169222026007. (D_22-94143178827)*n <= 169222026007 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>169222026007. -/
theorem prefix23_excl_1211111111111132422121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 169222026007) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 169222026007 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 169222026007 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111111213111112 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=138282382103. (D_22-94143178827)*n <= 138282382103 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>138282382103. -/
theorem prefix23_excl_1211111111111213111112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 138282382103) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 138282382103 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 138282382103 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111111332131124 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=175465607959. (D_22-94143178827)*n <= 175465607959 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>175465607959. -/
theorem prefix23_excl_1211111111111332131124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 175465607959) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 175465607959 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 175465607959 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111112151214121 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=196165006103. (D_22-94143178827)*n <= 196165006103 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>196165006103. -/
theorem prefix23_excl_1211111111112151214121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 196165006103) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 196165006103 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 196165006103 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111112311111211 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=141006435095. (D_22-94143178827)*n <= 141006435095 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>141006435095. -/
theorem prefix23_excl_1211111111112311111211 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 141006435095) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 141006435095 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 141006435095 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111122212111311 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=145887990551. (D_22-94143178827)*n <= 145887990551 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>145887990551. -/
theorem prefix23_excl_1211111111122212111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 145887990551) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 145887990551 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 145887990551 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111131224112111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=185039868695. (D_22-94143178827)*n <= 185039868695 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>185039868695. -/
theorem prefix23_excl_1211111111131224112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 185039868695) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 185039868695 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 185039868695 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111132113111116 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=158872326935. (D_22-94143178827)*n <= 158872326935 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>158872326935. -/
theorem prefix23_excl_1211111111132113111116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 158872326935) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 158872326935 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 158872326935 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111212111512212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=162098561815. (D_22-94143178827)*n <= 162098561815 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162098561815. -/
theorem prefix23_excl_1211111111212111512212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 162098561815) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162098561815 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 162098561815 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111214111413211 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=217535398679. (D_22-94143178827)*n <= 217535398679 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>217535398679. -/
theorem prefix23_excl_1211111111214111413211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 217535398679) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 217535398679 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 217535398679 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111311113121511 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=166582379287. (D_22-94143178827)*n <= 166582379287 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>166582379287. -/
theorem prefix23_excl_1211111111311113121511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 166582379287) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 166582379287 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 166582379287 R n hRn hbound
-- Prefix-23 exclusion, case 1211111111432121111121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=245064966935. (D_22-94143178827)*n <= 245064966935 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>245064966935. -/
theorem prefix23_excl_1211111111432121111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 245064966935) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 245064966935 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 245064966935 R n hRn hbound
-- Prefix-23 exclusion, case 1211111112111112111211 with a23>=12 (run 720): P_23=94143178827, D_23=2^(26+a)>=274877906944, S_23=139915348759. (D_22-94143178827)*n <= 139915348759 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>139915348759. -/
theorem prefix23_excl_1211111112111112111211 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 94143178827) * n <= 139915348759) := by
  have hD : (274877906944 : Nat) <= 2 ^ (26 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 26 + a)
  have hd : 180734728117 <= 2 ^ (26 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (26 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 139915348759 < (2 ^ (26 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (26 + a)) 139915348759 R n hRn hbound
-- Prefix-23 exclusion, case 1211111112112312321211 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=194069744407. (D_22-94143178827)*n <= 194069744407 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>194069744407. -/
theorem prefix23_excl_1211111112112312321211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 194069744407) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 194069744407 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 194069744407 R n hRn hbound
-- Prefix-23 exclusion, case 1211111112113411211311 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=206556908311. (D_22-94143178827)*n <= 206556908311 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>206556908311. -/
theorem prefix23_excl_1211111112113411211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 206556908311) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 206556908311 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 206556908311 R n hRn hbound
-- Prefix-23 exclusion, case 1211111112121111113113 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=143305575191. (D_22-94143178827)*n <= 143305575191 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>143305575191. -/
theorem prefix23_excl_1211111112121111113113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 143305575191) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 143305575191 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 143305575191 R n hRn hbound
-- Prefix-23 exclusion, case 1211111112131122212421 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=222563601175. (D_22-94143178827)*n <= 222563601175 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>222563601175. -/
theorem prefix23_excl_1211111112131122212421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 222563601175) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 222563601175 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 222563601175 R n hRn hbound
-- Prefix-23 exclusion, case 1211111112222113112122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=179027340055. (D_22-94143178827)*n <= 179027340055 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>179027340055. -/
theorem prefix23_excl_1211111112222113112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 179027340055) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 179027340055 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 179027340055 R n hRn hbound
-- Prefix-23 exclusion, case 1211111112321111211111 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=166440741655. (D_22-94143178827)*n <= 166440741655 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>166440741655. -/
theorem prefix23_excl_1211111112321111211111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 166440741655) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 166440741655 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 166440741655 R n hRn hbound
-- Prefix-23 exclusion, case 1211111113111221111213 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=152974261015. (D_22-94143178827)*n <= 152974261015 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152974261015. -/
theorem prefix23_excl_1211111113111221111213 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 152974261015) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152974261015 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 152974261015 R n hRn hbound
-- Prefix-23 exclusion, case 1211111121111122113141 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=149088114455. (D_22-94143178827)*n <= 149088114455 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>149088114455. -/
theorem prefix23_excl_1211111121111122113141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 149088114455) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 149088114455 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 149088114455 R n hRn hbound
-- Prefix-23 exclusion, case 1211111121121222115111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=186569643799. (D_22-94143178827)*n <= 186569643799 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>186569643799. -/
theorem prefix23_excl_1211111121121222115111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 186569643799) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 186569643799 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 186569643799 R n hRn hbound
-- Prefix-23 exclusion, case 1211111121141121112231 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=180326061847. (D_22-94143178827)*n <= 180326061847 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>180326061847. -/
theorem prefix23_excl_1211111121141121112231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 180326061847) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 180326061847 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 180326061847 R n hRn hbound
-- Prefix-23 exclusion, case 1211111121211112322221 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=168803186455. (D_22-94143178827)*n <= 168803186455 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>168803186455. -/
theorem prefix23_excl_1211111121211112322221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 168803186455) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 168803186455 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 168803186455 R n hRn hbound
-- Prefix-23 exclusion, case 1211111123121122111111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=187061806871. (D_22-94143178827)*n <= 187061806871 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>187061806871. -/
theorem prefix23_excl_1211111123121122111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 187061806871) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 187061806871 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 187061806871 R n hRn hbound
-- Prefix-23 exclusion, case 1211111131111112121111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=152575270679. (D_22-94143178827)*n <= 152575270679 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>152575270679. -/
theorem prefix23_excl_1211111131111112121111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 152575270679) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 152575270679 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 152575270679 R n hRn hbound
-- Prefix-23 exclusion, case 1211111131112311411222 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=238067048215. (D_22-94143178827)*n <= 238067048215 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>238067048215. -/
theorem prefix23_excl_1211111131112311411222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 238067048215) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 238067048215 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 238067048215 R n hRn hbound
-- Prefix-23 exclusion, case 1211111141221111122421 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=275444133655. (D_22-94143178827)*n <= 275444133655 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>275444133655. -/
theorem prefix23_excl_1211111141221111122421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 275444133655) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 275444133655 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 275444133655 R n hRn hbound
-- Prefix-23 exclusion, case 1211111151121111213231 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=293210590999. (D_22-94143178827)*n <= 293210590999 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>293210590999. -/
theorem prefix23_excl_1211111151121111213231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 293210590999) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 293210590999 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 293210590999 R n hRn hbound
-- Prefix-23 exclusion, case 1211111211111114411121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=169284798743. (D_22-94143178827)*n <= 169284798743 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>169284798743. -/
theorem prefix23_excl_1211111211111114411121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 169284798743) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 169284798743 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 169284798743 R n hRn hbound
-- Prefix-23 exclusion, case 1211111211121113113211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=155226720535. (D_22-94143178827)*n <= 155226720535 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>155226720535. -/
theorem prefix23_excl_1211111211121113113211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 155226720535) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 155226720535 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 155226720535 R n hRn hbound
-- Prefix-23 exclusion, case 1211111211131112121112 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=156101593367. (D_22-94143178827)*n <= 156101593367 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>156101593367. -/
theorem prefix23_excl_1211111211131112121112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 156101593367) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 156101593367 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 156101593367 R n hRn hbound
-- Prefix-23 exclusion, case 1211111211411132111213 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=222186432791. (D_22-94143178827)*n <= 222186432791 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>222186432791. -/
theorem prefix23_excl_1211111211411132111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 222186432791) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 222186432791 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 222186432791 R n hRn hbound
-- Prefix-23 exclusion, case 1211111212111215131111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=227172432151. (D_22-94143178827)*n <= 227172432151 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>227172432151. -/
theorem prefix23_excl_1211111212111215131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 227172432151) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 227172432151 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 227172432151 R n hRn hbound
-- Prefix-23 exclusion, case 1211111212212111111442 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=197883099415. (D_22-94143178827)*n <= 197883099415 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>197883099415. -/
theorem prefix23_excl_1211111212212111111442 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 197883099415) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 197883099415 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 197883099415 R n hRn hbound
-- Prefix-23 exclusion, case 1211111212312311111124 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=268948928791. (D_22-94143178827)*n <= 268948928791 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>268948928791. -/
theorem prefix23_excl_1211111212312311111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 268948928791) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 268948928791 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 268948928791 R n hRn hbound
-- Prefix-23 exclusion, case 1211111213111112211221 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=170353531159. (D_22-94143178827)*n <= 170353531159 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>170353531159. -/
theorem prefix23_excl_1211111213111112211221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 170353531159) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 170353531159 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 170353531159 R n hRn hbound
-- Prefix-23 exclusion, case 1211111221132211111222 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=212967706903. (D_22-94143178827)*n <= 212967706903 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>212967706903. -/
theorem prefix23_excl_1211111221132211111222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 212967706903) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 212967706903 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 212967706903 R n hRn hbound
-- Prefix-23 exclusion, case 1211111221311121114111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=200858243351. (D_22-94143178827)*n <= 200858243351 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>200858243351. -/
theorem prefix23_excl_1211111221311121114111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 200858243351) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 200858243351 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 200858243351 R n hRn hbound
-- Prefix-23 exclusion, case 1211111231211122112321 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=235511275799. (D_22-94143178827)*n <= 235511275799 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>235511275799. -/
theorem prefix23_excl_1211111231211122112321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 235511275799) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 235511275799 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 235511275799 R n hRn hbound
-- Prefix-23 exclusion, case 1211111241111123111123 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=253277733143. (D_22-94143178827)*n <= 253277733143 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>253277733143. -/
theorem prefix23_excl_1211111241111123111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 253277733143) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 253277733143 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 253277733143 R n hRn hbound
-- Prefix-23 exclusion, case 1211111311112121241112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=194782410007. (D_22-94143178827)*n <= 194782410007 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>194782410007. -/
theorem prefix23_excl_1211111311112121241112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 194782410007) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 194782410007 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 194782410007 R n hRn hbound
-- Prefix-23 exclusion, case 1211111312111111113124 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=177015952663. (D_22-94143178827)*n <= 177015952663 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>177015952663. -/
theorem prefix23_excl_1211111312111111113124 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 177015952663) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 177015952663 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 177015952663 R n hRn hbound
-- Prefix-23 exclusion, case 1211111322111111411111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=222992991511. (D_22-94143178827)*n <= 222992991511 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>222992991511. -/
theorem prefix23_excl_1211111322111111411111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 222992991511) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 222992991511 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 222992991511 R n hRn hbound
-- Prefix-23 exclusion, case 1211111411111111222232 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=207520664855. (D_22-94143178827)*n <= 207520664855 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>207520664855. -/
theorem prefix23_excl_1211111411111111222232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 207520664855) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 207520664855 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 207520664855 R n hRn hbound
-- Prefix-23 exclusion, case 1211112111111131133221 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=169117316119. (D_22-94143178827)*n <= 169117316119 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>169117316119. -/
theorem prefix23_excl_1211112111111131133221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 169117316119) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 169117316119 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 169117316119 R n hRn hbound
-- Prefix-23 exclusion, case 1211112111112131113213 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=162873734167. (D_22-94143178827)*n <= 162873734167 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>162873734167. -/
theorem prefix23_excl_1211112111112131113213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 162873734167) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 162873734167 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 162873734167 R n hRn hbound
-- Prefix-23 exclusion, case 1211112111121513111212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=253843485719. (D_22-94143178827)*n <= 253843485719 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>253843485719. -/
theorem prefix23_excl_1211112111121513111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 253843485719) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 253843485719 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 253843485719 R n hRn hbound
-- Prefix-23 exclusion, case 1211112111211121211112 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=154472649751. (D_22-94143178827)*n <= 154472649751 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>154472649751. -/
theorem prefix23_excl_1211112111211121211112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 154472649751) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 154472649751 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 154472649751 R n hRn hbound
-- Prefix-23 exclusion, case 1211112111212112111311 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=159165355031. (D_22-94143178827)*n <= 159165355031 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>159165355031. -/
theorem prefix23_excl_1211112111212112111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 159165355031) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 159165355031 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 159165355031 R n hRn hbound
-- Prefix-23 exclusion, case 1211112122111121241122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=210265021463. (D_22-94143178827)*n <= 210265021463 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>210265021463. -/
theorem prefix23_excl_1211112122111121241122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 210265021463) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 210265021463 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 210265021463 R n hRn hbound
-- Prefix-23 exclusion, case 1211112122121211311222 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=222752185367. (D_22-94143178827)*n <= 222752185367 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>222752185367. -/
theorem prefix23_excl_1211112122121211311222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 222752185367) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 222752185367 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 222752185367 R n hRn hbound
-- Prefix-23 exclusion, case 1211112131231111112212 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=273998498839. (D_22-94143178827)*n <= 273998498839 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>273998498839. -/
theorem prefix23_excl_1211112131231111112212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 273998498839) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 273998498839 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 273998498839 R n hRn hbound
-- Prefix-23 exclusion, case 1211112211111112311211 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=168169119767. (D_22-94143178827)*n <= 168169119767 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>168169119767. -/
theorem prefix23_excl_1211112211111112311211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 168169119767) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 168169119767 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 168169119767 R n hRn hbound
-- Prefix-23 exclusion, case 1211112212112111231121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=198323306519. (D_22-94143178827)*n <= 198323306519 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198323306519. -/
theorem prefix23_excl_1211112212112111231121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 198323306519) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198323306519 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 198323306519 R n hRn hbound
-- Prefix-23 exclusion, case 1211112311112112121221 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=211648149527. (D_22-94143178827)*n <= 211648149527 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>211648149527. -/
theorem prefix23_excl_1211112311112112121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 211648149527) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 211648149527 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 211648149527 R n hRn hbound
-- Prefix-23 exclusion, case 1211112311123112113122 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=310830135319. (D_22-94143178827)*n <= 310830135319 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>310830135319. -/
theorem prefix23_excl_1211112311123112113122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 310830135319) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 310830135319 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 310830135319 R n hRn hbound
-- Prefix-23 exclusion, case 1211112321112221112111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=300480436247. (D_22-94143178827)*n <= 300480436247 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>300480436247. -/
theorem prefix23_excl_1211112321112221112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 300480436247) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 300480436247 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 300480436247 R n hRn hbound
-- Prefix-23 exclusion, case 1211113111111143212111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=246217307671. (D_22-94143178827)*n <= 246217307671 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>246217307671. -/
theorem prefix23_excl_1211113111111143212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 246217307671) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 246217307671 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 246217307671 R n hRn hbound
-- Prefix-23 exclusion, case 1211113122111112121223 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=234023437847. (D_22-94143178827)*n <= 234023437847 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>234023437847. -/
theorem prefix23_excl_1211113122111112121223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 234023437847) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 234023437847 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 234023437847 R n hRn hbound
-- Prefix-23 exclusion, case 1211113211111111151123 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=220698594839. (D_22-94143178827)*n <= 220698594839 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>220698594839. -/
theorem prefix23_excl_1211113211111111151123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 220698594839) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 220698594839 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 220698594839 R n hRn hbound
-- Prefix-23 exclusion, case 1211121111111133221142 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=201476084887. (D_22-94143178827)*n <= 201476084887 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>201476084887. -/
theorem prefix23_excl_1211121111111133221142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 201476084887) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 201476084887 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 201476084887 R n hRn hbound
-- Prefix-23 exclusion, case 1211121111121411123112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=191712973975. (D_22-94143178827)*n <= 191712973975 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>191712973975. -/
theorem prefix23_excl_1211121111121411123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 191712973975) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 191712973975 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 191712973975 R n hRn hbound
-- Prefix-23 exclusion, case 1211121112111112211142 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=164874437783. (D_22-94143178827)*n <= 164874437783 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>164874437783. -/
theorem prefix23_excl_1211121112111112211142 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 164874437783) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 164874437783 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 164874437783 R n hRn hbound
-- Prefix-23 exclusion, case 1211121112121111242121 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=192592856215. (D_22-94143178827)*n <= 192592856215 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>192592856215. -/
theorem prefix23_excl_1211121112121111242121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 192592856215) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 192592856215 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 192592856215 R n hRn hbound
-- Prefix-23 exclusion, case 1211121113112111112141 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=185364948119. (D_22-94143178827)*n <= 185364948119 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>185364948119. -/
theorem prefix23_excl_1211121113112111112141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 185364948119) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 185364948119 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 185364948119 R n hRn hbound
-- Prefix-23 exclusion, case 1211121121111124312111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=229927738519. (D_22-94143178827)*n <= 229927738519 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>229927738519. -/
theorem prefix23_excl_1211121121111124312111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 229927738519) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 229927738519 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 229927738519 R n hRn hbound
-- Prefix-23 exclusion, case 1211121122211121152111 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=287124339863. (D_22-94143178827)*n <= 287124339863 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>287124339863. -/
theorem prefix23_excl_1211121122211121152111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 287124339863) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 287124339863 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 287124339863 R n hRn hbound
-- Prefix-23 exclusion, case 1211121211121112122223 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=190665343127. (D_22-94143178827)*n <= 190665343127 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>190665343127. -/
theorem prefix23_excl_1211121211121112122223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 190665343127) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 190665343127 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 190665343127 R n hRn hbound
-- Prefix-23 exclusion, case 1211121211131111132123 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=203152507031. (D_22-94143178827)*n <= 203152507031 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>203152507031. -/
theorem prefix23_excl_1211121211131111132123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 203152507031) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 203152507031 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 203152507031 R n hRn hbound
-- Prefix-23 exclusion, case 1211121211321211213112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=277737865367. (D_22-94143178827)*n <= 277737865367 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>277737865367. -/
theorem prefix23_excl_1211121211321211213112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 277737865367) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 277737865367 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 277737865367 R n hRn hbound
-- Prefix-23 exclusion, case 1211121212112121311313 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=239272009879. (D_22-94143178827)*n <= 239272009879 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>239272009879. -/
theorem prefix23_excl_1211121212112121311313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 239272009879) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 239272009879 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 239272009879 R n hRn hbound
-- Prefix-23 exclusion, case 1211121213111111111311 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=208034062487. (D_22-94143178827)*n <= 208034062487 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>208034062487. -/
theorem prefix23_excl_1211121213111111111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 208034062487) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 208034062487 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 208034062487 R n hRn hbound
-- Prefix-23 exclusion, case 1211121231121222121131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(34+a)>=549755813888, S_23=390286897303. (D_22-94143178827)*n <= 390286897303 impossible for n>=2 since D_22-94143178827>=455612635061 and 455612635061*2=911225270122>390286897303. -/
theorem prefix23_excl_1211121231121222121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 390286897303) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 455612635061 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 455612635061 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 390286897303 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 390286897303 R n hRn hbound
-- Prefix-23 exclusion, case 1211121231211112311212 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=316874715287. (D_22-94143178827)*n <= 316874715287 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>316874715287. -/
theorem prefix23_excl_1211121231211112311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 316874715287) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 316874715287 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 316874715287 R n hRn hbound
-- Prefix-23 exclusion, case 1211121321112112114111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=289889532055. (D_22-94143178827)*n <= 289889532055 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>289889532055. -/
theorem prefix23_excl_1211121321112112114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 289889532055) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 289889532055 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 289889532055 R n hRn hbound
-- Prefix-23 exclusion, case 1211122111111135111111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=244216338071. (D_22-94143178827)*n <= 244216338071 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>244216338071. -/
theorem prefix23_excl_1211122111111135111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 244216338071) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 244216338071 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 244216338071 R n hRn hbound
-- Prefix-23 exclusion, case 1211122111211122132312 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=249286743703. (D_22-94143178827)*n <= 249286743703 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>249286743703. -/
theorem prefix23_excl_1211122111211122132312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 249286743703) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 249286743703 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 249286743703 R n hRn hbound
-- Prefix-23 exclusion, case 1211122111241122121112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=357058664087. (D_22-94143178827)*n <= 357058664087 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>357058664087. -/
theorem prefix23_excl_1211122111241122121112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 357058664087) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 357058664087 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 357058664087 R n hRn hbound
-- Prefix-23 exclusion, case 1211122112121111312223 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=235039815319. (D_22-94143178827)*n <= 235039815319 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>235039815319. -/
theorem prefix23_excl_1211122112121111312223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 235039815319) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 235039815319 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 235039815319 R n hRn hbound
-- Prefix-23 exclusion, case 1211122121141111112411 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=314402285207. (D_22-94143178827)*n <= 314402285207 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>314402285207. -/
theorem prefix23_excl_1211122121141111112411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 314402285207) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 314402285207 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 314402285207 R n hRn hbound
-- Prefix-23 exclusion, case 1211122221111321211112 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=323914305175. (D_22-94143178827)*n <= 323914305175 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>323914305175. -/
theorem prefix23_excl_1211122221111321211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 323914305175) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 323914305175 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 323914305175 R n hRn hbound
-- Prefix-23 exclusion, case 1211123112121111131114 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=285573995159. (D_22-94143178827)*n <= 285573995159 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>285573995159. -/
theorem prefix23_excl_1211123112121111131114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 285573995159) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 285573995159 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 285573995159 R n hRn hbound
-- Prefix-23 exclusion, case 1211131111211121113113 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=202335131543. (D_22-94143178827)*n <= 202335131543 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>202335131543. -/
theorem prefix23_excl_1211131111211121113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 202335131543) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 202335131543 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 202335131543 R n hRn hbound
-- Prefix-23 exclusion, case 1211131113112121141111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=302481405847. (D_22-94143178827)*n <= 302481405847 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>302481405847. -/
theorem prefix23_excl_1211131113112121141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 302481405847) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 302481405847 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 302481405847 R n hRn hbound
-- Prefix-23 exclusion, case 1211131121111121411123 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=236988163991. (D_22-94143178827)*n <= 236988163991 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>236988163991. -/
theorem prefix23_excl_1211131121111121411123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 236988163991) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 236988163991 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 236988163991 R n hRn hbound
-- Prefix-23 exclusion, case 1211132112121122111121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=311636827031. (D_22-94143178827)*n <= 311636827031 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>311636827031. -/
theorem prefix23_excl_1211132112121122111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 311636827031) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 311636827031 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 311636827031 R n hRn hbound
-- Prefix-23 exclusion, case 1211211111115111131122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=204718212439. (D_22-94143178827)*n <= 204718212439 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>204718212439. -/
theorem prefix23_excl_1211211111115111131122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 204718212439) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 204718212439 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 204718212439 R n hRn hbound
-- Prefix-23 exclusion, case 1211211111121321211111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=183342810455. (D_22-94143178827)*n <= 183342810455 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>183342810455. -/
theorem prefix23_excl_1211211111121321211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 183342810455) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 183342810455 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 183342810455 R n hRn hbound
-- Prefix-23 exclusion, case 1211211111132222111113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=220724905303. (D_22-94143178827)*n <= 220724905303 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>220724905303. -/
theorem prefix23_excl_1211211111132222111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 220724905303) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 220724905303 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 220724905303 R n hRn hbound
-- Prefix-23 exclusion, case 1211211112111211121211 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=171278054743. (D_22-94143178827)*n <= 171278054743 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>171278054743. -/
theorem prefix23_excl_1211211112111211121211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 171278054743) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 171278054743 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 171278054743 R n hRn hbound
-- Prefix-23 exclusion, case 1211211112113111212212 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=187245049175. (D_22-94143178827)*n <= 187245049175 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>187245049175. -/
theorem prefix23_excl_1211211112113111212212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 187245049175) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 187245049175 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 187245049175 R n hRn hbound
-- Prefix-23 exclusion, case 1211211121111131242131 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=252696087895. (D_22-94143178827)*n <= 252696087895 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>252696087895. -/
theorem prefix23_excl_1211211121111131242131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 252696087895) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 252696087895 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 252696087895 R n hRn hbound
-- Prefix-23 exclusion, case 1211211121211121112122 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=184752049495. (D_22-94143178827)*n <= 184752049495 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>184752049495. -/
theorem prefix23_excl_1211211121211121112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 184752049495) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 184752049495 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 184752049495 R n hRn hbound
-- Prefix-23 exclusion, case 1211211122121112111211 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=200569892183. (D_22-94143178827)*n <= 200569892183 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>200569892183. -/
theorem prefix23_excl_1211211122121112111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 200569892183) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 200569892183 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 200569892183 R n hRn hbound
-- Prefix-23 exclusion, case 1211211123112121111131 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=241948650839. (D_22-94143178827)*n <= 241948650839 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>241948650839. -/
theorem prefix23_excl_1211211123112121111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 241948650839) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 241948650839 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 241948650839 R n hRn hbound
-- Prefix-23 exclusion, case 1211211211211231111311 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=216555483479. (D_22-94143178827)*n <= 216555483479 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>216555483479. -/
theorem prefix23_excl_1211211211211231111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 216555483479) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 216555483479 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 216555483479 R n hRn hbound
-- Prefix-23 exclusion, case 1211212111111121214122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=198265210711. (D_22-94143178827)*n <= 198265210711 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>198265210711. -/
theorem prefix23_excl_1211212111111121214122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 198265210711) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 198265210711 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 198265210711 R n hRn hbound
-- Prefix-23 exclusion, case 1211212111121211231223 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=230278596439. (D_22-94143178827)*n <= 230278596439 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>230278596439. -/
theorem prefix23_excl_1211212111121211231223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 230278596439) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 230278596439 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 230278596439 R n hRn hbound
-- Prefix-23 exclusion, case 1211212112211112111111 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=217343977303. (D_22-94143178827)*n <= 217343977303 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>217343977303. -/
theorem prefix23_excl_1211212112211112111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 217343977303) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 217343977303 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 217343977303 R n hRn hbound
-- Prefix-23 exclusion, case 1211212113211131113212 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=351124268887. (D_22-94143178827)*n <= 351124268887 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>351124268887. -/
theorem prefix23_excl_1211212113211131113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 351124268887) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 351124268887 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 351124268887 R n hRn hbound
-- Prefix-23 exclusion, case 1211212121111111221413 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=220808779607. (D_22-94143178827)*n <= 220808779607 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>220808779607. -/
theorem prefix23_excl_1211212121111111221413 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 220808779607) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 220808779607 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 220808779607 R n hRn hbound
-- Prefix-23 exclusion, case 1211212122122113111113 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=339894687575. (D_22-94143178827)*n <= 339894687575 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>339894687575. -/
theorem prefix23_excl_1211212122122113111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 339894687575) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 339894687575 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 339894687575 R n hRn hbound
-- Prefix-23 exclusion, case 1211212211211111151111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=255901753175. (D_22-94143178827)*n <= 255901753175 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>255901753175. -/
theorem prefix23_excl_1211212211211111151111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 255901753175) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 255901753175 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 255901753175 R n hRn hbound
-- Prefix-23 exclusion, case 1211212221111111111111 with a23>=11 (run 720): P_23=94143178827, D_23=2^(27+a)>=274877906944, S_23=251119632215. (D_22-94143178827)*n <= 251119632215 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>251119632215. -/
theorem prefix23_excl_1211212221111111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 94143178827) * n <= 251119632215) := by
  have hD : (274877906944 : Nat) <= 2 ^ (27 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 27 + a)
  have hd : 180734728117 <= 2 ^ (27 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (27 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 251119632215 < (2 ^ (27 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (27 + a)) 251119632215 R n hRn hbound
-- Prefix-23 exclusion, case 1211221211114111112114 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=288208166999. (D_22-94143178827)*n <= 288208166999 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>288208166999. -/
theorem prefix23_excl_1211221211114111112114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 288208166999) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 288208166999 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 288208166999 R n hRn hbound
-- Prefix-23 exclusion, case 1212111111111111324221 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=193176972919. (D_22-94143178827)*n <= 193176972919 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>193176972919. -/
theorem prefix23_excl_1212111111111111324221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 193176972919) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 193176972919 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 193176972919 R n hRn hbound
-- Prefix-23 exclusion, case 1212111111113111131215 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=190830620279. (D_22-94143178827)*n <= 190830620279 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>190830620279. -/
theorem prefix23_excl_1212111111113111131215 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 190830620279) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 190830620279 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 190830620279 R n hRn hbound
-- Prefix-23 exclusion, case 1212111111121134112113 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=226363534967. (D_22-94143178827)*n <= 226363534967 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226363534967. -/
theorem prefix23_excl_1212111111121134112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 226363534967) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226363534967 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 226363534967 R n hRn hbound
-- Prefix-23 exclusion, case 1212111111211212221151 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=208597077623. (D_22-94143178827)*n <= 208597077623 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>208597077623. -/
theorem prefix23_excl_1212111111211212221151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 208597077623) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 208597077623 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 208597077623 R n hRn hbound
-- Prefix-23 exclusion, case 1212111111231211221111 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=217385881207. (D_22-94143178827)*n <= 217385881207 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>217385881207. -/
theorem prefix23_excl_1212111111231211221111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 217385881207) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 217385881207 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 217385881207 R n hRn hbound
-- Prefix-23 exclusion, case 1212111111412211111224 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=258963508855. (D_22-94143178827)*n <= 258963508855 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>258963508855. -/
theorem prefix23_excl_1212111111412211111224 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 258963508855) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 258963508855 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 258963508855 R n hRn hbound
-- Prefix-23 exclusion, case 1212111112122121111114 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=201473613431. (D_22-94143178827)*n <= 201473613431 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>201473613431. -/
theorem prefix23_excl_1212111112122121111114 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 201473613431) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 201473613431 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 201473613431 R n hRn hbound
-- Prefix-23 exclusion, case 1212111112213111211141 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=226070240887. (D_22-94143178827)*n <= 226070240887 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>226070240887. -/
theorem prefix23_excl_1212111112213111211141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 226070240887) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 226070240887 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 226070240887 R n hRn hbound
-- Prefix-23 exclusion, case 1212111113221111114111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=248131665527. (D_22-94143178827)*n <= 248131665527 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>248131665527. -/
theorem prefix23_excl_1212111113221111114111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 248131665527) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 248131665527 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 248131665527 R n hRn hbound
-- Prefix-23 exclusion, case 1212111121111215131112 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=264578299511. (D_22-94143178827)*n <= 264578299511 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>264578299511. -/
theorem prefix23_excl_1212111121111215131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 264578299511) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 264578299511 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 264578299511 R n hRn hbound
-- Prefix-23 exclusion, case 1212111121312311111122 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=289174926967. (D_22-94143178827)*n <= 289174926967 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>289174926967. -/
theorem prefix23_excl_1212111121312311111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 289174926967) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 289174926967 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 289174926967 R n hRn hbound
-- Prefix-23 exclusion, case 1212111123111231121131 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=301870978679. (D_22-94143178827)*n <= 301870978679 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>301870978679. -/
theorem prefix23_excl_1212111123111231121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 301870978679) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 301870978679 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 301870978679 R n hRn hbound
-- Prefix-23 exclusion, case 1212111211221111313231 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=271785106039. (D_22-94143178827)*n <= 271785106039 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>271785106039. -/
theorem prefix23_excl_1212111211221111313231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 271785106039) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 271785106039 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 271785106039 R n hRn hbound
-- Prefix-23 exclusion, case 1212111212111311111321 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=222382963319. (D_22-94143178827)*n <= 222382963319 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>222382963319. -/
theorem prefix23_excl_1212111212111311111321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 222382963319) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 222382963319 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 222382963319 R n hRn hbound
-- Prefix-23 exclusion, case 1212111221211411111124 with a23>=4 (run 720): P_23=94143178827, D_23=2^(34+a)>=274877906944, S_23=312681720439. (D_22-94143178827)*n <= 312681720439 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>312681720439. -/
theorem prefix23_excl_1212111221211411111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 312681720439) := by
  have hD : (274877906944 : Nat) <= 2 ^ (34 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 34 + a)
  have hd : 180734728117 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 312681720439 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 312681720439 R n hRn hbound
-- Prefix-23 exclusion, case 1212111321121211221111 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=324540093047. (D_22-94143178827)*n <= 324540093047 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>324540093047. -/
theorem prefix23_excl_1212111321121211221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 324540093047) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 324540093047 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 324540093047 R n hRn hbound
-- Prefix-23 exclusion, case 1212112111113411121122 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=300739473527. (D_22-94143178827)*n <= 300739473527 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>300739473527. -/
theorem prefix23_excl_1212112111113411121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 300739473527) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 300739473527 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 300739473527 R n hRn hbound
-- Prefix-23 exclusion, case 1212112112112112311113 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=240023343223. (D_22-94143178827)*n <= 240023343223 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>240023343223. -/
theorem prefix23_excl_1212112112112112311113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 240023343223) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 240023343223 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 240023343223 R n hRn hbound
-- Prefix-23 exclusion, case 1212112121122111121111 with a23>=9 (run 720): P_23=94143178827, D_23=2^(29+a)>=274877906944, S_23=244899889271. (D_22-94143178827)*n <= 244899889271 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>244899889271. -/
theorem prefix23_excl_1212112121122111121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 94143178827) * n <= 244899889271) := by
  have hD : (274877906944 : Nat) <= 2 ^ (29 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 29 + a)
  have hd : 180734728117 <= 2 ^ (29 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (29 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 244899889271 < (2 ^ (29 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (29 + a)) 244899889271 R n hRn hbound
-- Prefix-23 exclusion, case 1212112211112111111121 with a23>=10 (run 720): P_23=94143178827, D_23=2^(28+a)>=274877906944, S_23=232410220663. (D_22-94143178827)*n <= 232410220663 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>232410220663. -/
theorem prefix23_excl_1212112211112111111121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 94143178827) * n <= 232410220663) := by
  have hD : (274877906944 : Nat) <= 2 ^ (28 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 28 + a)
  have hd : 180734728117 <= 2 ^ (28 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (28 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 232410220663 < (2 ^ (28 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (28 + a)) 232410220663 R n hRn hbound
-- Prefix-23 exclusion, case 1212112212111141111121 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=299419650167. (D_22-94143178827)*n <= 299419650167 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>299419650167. -/
theorem prefix23_excl_1212112212111141111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 299419650167) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 299419650167 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 299419650167 R n hRn hbound
-- Prefix-23 exclusion, case 1212113121211112121123 with a23>=5 (run 720): P_23=94143178827, D_23=2^(33+a)>=274877906944, S_23=337613313143. (D_22-94143178827)*n <= 337613313143 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>337613313143. -/
theorem prefix23_excl_1212113121211112121123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 94143178827) * n <= 337613313143) := by
  have hD : (274877906944 : Nat) <= 2 ^ (33 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 33 + a)
  have hd : 180734728117 <= 2 ^ (33 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (33 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 337613313143 < (2 ^ (33 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (33 + a)) 337613313143 R n hRn hbound
-- Prefix-23 exclusion, case 1212121111111221413111 with a23>=6 (run 720): P_23=94143178827, D_23=2^(32+a)>=274877906944, S_23=257685090679. (D_22-94143178827)*n <= 257685090679 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>257685090679. -/
theorem prefix23_excl_1212121111111221413111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 94143178827) * n <= 257685090679) := by
  have hD : (274877906944 : Nat) <= 2 ^ (32 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 32 + a)
  have hd : 180734728117 <= 2 ^ (32 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (32 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 257685090679 < (2 ^ (32 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (32 + a)) 257685090679 R n hRn hbound
-- Prefix-23 exclusion, case 1212121111112112122211 with a23>=8 (run 720): P_23=94143178827, D_23=2^(30+a)>=274877906944, S_23=218632647031. (D_22-94143178827)*n <= 218632647031 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>218632647031. -/
theorem prefix23_excl_1212121111112112122211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 94143178827) * n <= 218632647031) := by
  have hD : (274877906944 : Nat) <= 2 ^ (30 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 30 + a)
  have hd : 180734728117 <= 2 ^ (30 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (30 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 218632647031 < (2 ^ (30 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (30 + a)) 218632647031 R n hRn hbound
-- Prefix-23 exclusion, case 1212121211111121121222 with a23>=7 (run 720): P_23=94143178827, D_23=2^(31+a)>=274877906944, S_23=244255803767. (D_22-94143178827)*n <= 244255803767 impossible for n>=2 since D_22-94143178827>=180734728117 and 180734728117*2=361469456234>244255803767. -/
theorem prefix23_excl_1212121211111121121222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 94143178827) * n <= 244255803767) := by
  have hD : (274877906944 : Nat) <= 2 ^ (31 + a) := by
    calc (274877906944 : Nat) = 2 ^ 38 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 38 <= 31 + a)
  have hd : 180734728117 <= 2 ^ (31 + a) - 94143178827 := by omega
  have hdiff : 180734728117 * R <= (2 ^ (31 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 244255803767 < (2 ^ (31 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (31 + a)) 244255803767 R n hRn hbound
-- Prefix-23 exclusion, case 1212121211141211211222 with a23>=5 (run 720): P_23=94143178827, D_23=2^(34+a)>=549755813888, S_23=407862298999. (D_22-94143178827)*n <= 407862298999 impossible for n>=2 since D_22-94143178827>=455612635061 and 455612635061*2=911225270122>407862298999. -/
theorem prefix23_excl_1212121211141211211222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 94143178827) * n <= 407862298999) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 455612635061 <= 2 ^ (34 + a) - 94143178827 := by omega
  have hdiff : 455612635061 * R <= (2 ^ (34 + a) - 94143178827) * R := Nat.mul_le_mul_right R hd
  have hbound : 407862298999 < (2 ^ (34 + a) - 94143178827) * R := by omega
  exact fullU_exclusion 94143178827 (2 ^ (34 + a)) 407862298999 R n hRn hbound
-- Prefix-23 residual (run 720): surviving prefixes have A_23 in (27, 28, 29, 30, 31, 32, 33, 34, 35, 36), D_23 < 94143178827 = P_23: no eligible bound at prefix 23. Residual count in run 718 census: 698 of 758. -/
theorem prefix23_residual (A : Nat) (hA : A = 27 ∨ A = 28 ∨ A = 29 ∨ A = 30 ∨ A = 31 ∨ A = 32 ∨ A = 33 ∨ A = 34 ∨ A = 35 ∨ A = 36) : 2 ^ A < 94143178827 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
