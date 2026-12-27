-- PrefixResidue719.lean -- run 719: m=44 pinning + prefix-22 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue718
namespace CollatzLab
theorem t_form_656513934789074155254 (x : Nat) : x = 656513934789074155254 * (x / 656513934789074155254) + x % 656513934789074155254 :=
  (Nat.div_add_mod x 656513934789074155254).symm
theorem pin44_t_form (x G : Nat)
    (hpin : G % 984770902183611232881 = (2 ^ (x % 656513934789074155254)) % 984770902183611232881) :
    G % 984770902183611232881 = (2 ^ (x % 656513934789074155254)) % 984770902183611232881 ∧ x = 656513934789074155254 * (x / 656513934789074155254) + x % 656513934789074155254 :=
  ⟨hpin, t_form_656513934789074155254 x⟩
theorem gap_ratio42 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 42 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 41 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 41 <= y)
  have h2 : (3 : Nat) ^ 41 = 36472996377170786403 := by decide
  have h10 : 36472996377170786403 <= 3 ^ y := by omega
  rw [h]; omega
theorem a1_one_growth (n : Nat) (hn : 1 <= n) : n < (3 * n + 1) / 2 := by omega
-- Prefix-22 exclusion, case 111111111111111731412 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=61578410009. (D_22-31381059609)*n <= 61578410009 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61578410009. -/
theorem prefix22_excl_111111111111111731412 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 61578410009) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61578410009 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 61578410009 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111112531412 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=46479734809. (D_22-31381059609)*n <= 46479734809 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46479734809. -/
theorem prefix22_excl_111111111111112531412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 46479734809) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46479734809 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 46479734809 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111125314121 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=58324039705. (D_22-31381059609)*n <= 58324039705 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58324039705. -/
theorem prefix22_excl_111111111111125314121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 58324039705) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58324039705 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 58324039705 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111131143121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=34768009241. (D_22-31381059609)*n <= 34768009241 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34768009241. -/
theorem prefix22_excl_111111111111131143121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 34768009241) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34768009241 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 34768009241 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111141112131 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=32487946265. (D_22-31381059609)*n <= 32487946265 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32487946265. -/
theorem prefix22_excl_111111111111141112131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 32487946265) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32487946265 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 32487946265 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111211143121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=33074534425. (D_22-31381059609)*n <= 33074534425 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>33074534425. -/
theorem prefix22_excl_111111111111211143121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 33074534425) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 33074534425 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 33074534425 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111221112131 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=31934502937. (D_22-31381059609)*n <= 31934502937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>31934502937. -/
theorem prefix22_excl_111111111111221112131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 31934502937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 31934502937 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 31934502937 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111324221211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44918839321. (D_22-31381059609)*n <= 44918839321 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44918839321. -/
theorem prefix22_excl_111111111111324221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44918839321) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44918839321 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44918839321 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111411121314 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=34115131417. (D_22-31381059609)*n <= 34115131417 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34115131417. -/
theorem prefix22_excl_111111111111411121314 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 34115131417) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34115131417 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 34115131417 R n hRn hbound
-- Prefix-22 exclusion, case 111111111111522122121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42837645337. (D_22-31381059609)*n <= 42837645337 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42837645337. -/
theorem prefix22_excl_111111111111522122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42837645337) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42837645337 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42837645337 R n hRn hbound
-- Prefix-22 exclusion, case 111111111112111431213 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=34995013657. (D_22-31381059609)*n <= 34995013657 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34995013657. -/
theorem prefix22_excl_111111111112111431213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 34995013657) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34995013657 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 34995013657 R n hRn hbound
-- Prefix-22 exclusion, case 111111111112124221211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=38149949465. (D_22-31381059609)*n <= 38149949465 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38149949465. -/
theorem prefix22_excl_111111111112124221211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 38149949465) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38149949465 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 38149949465 R n hRn hbound
-- Prefix-22 exclusion, case 111111111112131111123 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=32376948761. (D_22-31381059609)*n <= 32376948761 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32376948761. -/
theorem prefix22_excl_111111111112131111123 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 32376948761) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32376948761 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 32376948761 R n hRn hbound
-- Prefix-22 exclusion, case 111111111112211121314 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=32748095513. (D_22-31381059609)*n <= 32748095513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32748095513. -/
theorem prefix22_excl_111111111112211121314 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 32748095513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32748095513 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 32748095513 R n hRn hbound
-- Prefix-22 exclusion, case 111111111112322122121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=37109352473. (D_22-31381059609)*n <= 37109352473 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37109352473. -/
theorem prefix22_excl_111111111112322122121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 37109352473) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37109352473 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 37109352473 R n hRn hbound
-- Prefix-22 exclusion, case 111111111113111311121 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=32696739865. (D_22-31381059609)*n <= 32696739865 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32696739865. -/
theorem prefix22_excl_111111111113111311121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 32696739865) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32696739865 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 32696739865 R n hRn hbound
-- Prefix-22 exclusion, case 111111111113242212111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52761471001. (D_22-31381059609)*n <= 52761471001 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52761471001. -/
theorem prefix22_excl_111111111113242212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52761471001) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52761471001 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52761471001 R n hRn hbound
-- Prefix-22 exclusion, case 111111111114111213141 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=36555909145. (D_22-31381059609)*n <= 36555909145 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36555909145. -/
theorem prefix22_excl_111111111114111213141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 36555909145) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36555909145 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 36555909145 R n hRn hbound
-- Prefix-22 exclusion, case 111111111115111112113 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=35415877657. (D_22-31381059609)*n <= 35415877657 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>35415877657. -/
theorem prefix22_excl_111111111115111112113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 35415877657) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 35415877657 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 35415877657 R n hRn hbound
-- Prefix-22 exclusion, case 111111111121111311121 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=32038899737. (D_22-31381059609)*n <= 32038899737 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32038899737. -/
theorem prefix22_excl_111111111121111311121 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 32038899737) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32038899737 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 32038899737 R n hRn hbound
-- Prefix-22 exclusion, case 111111111121114312131 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=37875732505. (D_22-31381059609)*n <= 37875732505 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37875732505. -/
theorem prefix22_excl_111111111121114312131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 37875732505) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37875732505 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 37875732505 R n hRn hbound
-- Prefix-22 exclusion, case 111111111121131321314 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=39956926489. (D_22-31381059609)*n <= 39956926489 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39956926489. -/
theorem prefix22_excl_111111111121131321314 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 39956926489) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39956926489 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 39956926489 R n hRn hbound
-- Prefix-22 exclusion, case 111111111121242212111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=42071265305. (D_22-31381059609)*n <= 42071265305 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42071265305. -/
theorem prefix22_excl_111111111121242212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 42071265305) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42071265305 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 42071265305 R n hRn hbound
-- Prefix-22 exclusion, case 111111111121512141211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=56096198681. (D_22-31381059609)*n <= 56096198681 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56096198681. -/
theorem prefix22_excl_111111111121512141211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 56096198681) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56096198681 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 56096198681 R n hRn hbound
-- Prefix-22 exclusion, case 111111111122111213141 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=33968484377. (D_22-31381059609)*n <= 33968484377 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>33968484377. -/
theorem prefix22_excl_111111111122111213141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 33968484377) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 33968484377 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 33968484377 R n hRn hbound
-- Prefix-22 exclusion, case 111111111122231114121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=40477224985. (D_22-31381059609)*n <= 40477224985 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40477224985. -/
theorem prefix22_excl_111111111122231114121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 40477224985) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40477224985 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 40477224985 R n hRn hbound
-- Prefix-22 exclusion, case 111111111123111112113 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=33398468633. (D_22-31381059609)*n <= 33398468633 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>33398468633. -/
theorem prefix22_excl_111111111123111112113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 33398468633) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 33398468633 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 33398468633 R n hRn hbound
-- Prefix-22 exclusion, case 111111111123221221211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=40510369817. (D_22-31381059609)*n <= 40510369817 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40510369817. -/
theorem prefix22_excl_111111111123221221211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 40510369817) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40510369817 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 40510369817 R n hRn hbound
-- Prefix-22 exclusion, case 111111111131113111211 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=33421688857. (D_22-31381059609)*n <= 33421688857 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>33421688857. -/
theorem prefix22_excl_111111111131113111211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 33421688857) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 33421688857 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 33421688857 R n hRn hbound
-- Prefix-22 exclusion, case 111111111141112131412 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=41290817561. (D_22-31381059609)*n <= 41290817561 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41290817561. -/
theorem prefix22_excl_111111111141112131412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 41290817561) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41290817561 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 41290817561 R n hRn hbound
-- Prefix-22 exclusion, case 111111111142121113111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=39077044249. (D_22-31381059609)*n <= 39077044249 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39077044249. -/
theorem prefix22_excl_111111111142121113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 39077044249) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39077044249 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 39077044249 R n hRn hbound
-- Prefix-22 exclusion, case 111111111151111121132 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=37970157593. (D_22-31381059609)*n <= 37970157593 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37970157593. -/
theorem prefix22_excl_111111111151111121132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 37970157593) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37970157593 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 37970157593 R n hRn hbound
-- Prefix-22 exclusion, case 111111111211113111211 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=32401374233. (D_22-31381059609)*n <= 32401374233 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32401374233. -/
theorem prefix22_excl_111111111211113111211 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 32401374233) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32401374233 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 32401374233 R n hRn hbound
-- Prefix-22 exclusion, case 111111111211121212119 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=40990489625. (D_22-31381059609)*n <= 40990489625 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40990489625. -/
theorem prefix22_excl_111111111211121212119 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 40990489625) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40990489625 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 40990489625 R n hRn hbound
-- Prefix-22 exclusion, case 111111111211132231125 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=45152877593. (D_22-31381059609)*n <= 45152877593 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45152877593. -/
theorem prefix22_excl_111111111211132231125 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 45152877593) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45152877593 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 45152877593 R n hRn hbound
-- Prefix-22 exclusion, case 111111111211213123221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=37736119321. (D_22-31381059609)*n <= 37736119321 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37736119321. -/
theorem prefix22_excl_111111111211213123221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 37736119321) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37736119321 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 37736119321 R n hRn hbound
-- Prefix-22 exclusion, case 111111111211313213142 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=52834794521. (D_22-31381059609)*n <= 52834794521 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52834794521. -/
theorem prefix22_excl_111111111211313213142 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 52834794521) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52834794521 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 52834794521 R n hRn hbound
-- Prefix-22 exclusion, case 111111111212112113212 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=33524014105. (D_22-31381059609)*n <= 33524014105 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>33524014105. -/
theorem prefix22_excl_111111111212112113212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 33524014105) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 33524014105 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 33524014105 R n hRn hbound
-- Prefix-22 exclusion, case 111111111212153121111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=58624367641. (D_22-31381059609)*n <= 58624367641 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58624367641. -/
theorem prefix22_excl_111111111212153121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 58624367641) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58624367641 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 58624367641 R n hRn hbound
-- Prefix-22 exclusion, case 111111111212422121111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=47953239065. (D_22-31381059609)*n <= 47953239065 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47953239065. -/
theorem prefix22_excl_111111111212422121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 47953239065) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47953239065 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 47953239065 R n hRn hbound
-- Prefix-22 exclusion, case 111111111213121211133 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=36175223833. (D_22-31381059609)*n <= 36175223833 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36175223833. -/
theorem prefix22_excl_111111111213121211133 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 36175223833) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36175223833 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 36175223833 R n hRn hbound
-- Prefix-22 exclusion, case 111111111221112131412 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=36335938585. (D_22-31381059609)*n <= 36335938585 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36335938585. -/
theorem prefix22_excl_111111111221112131412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 36335938585) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36335938585 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 36335938585 R n hRn hbound
-- Prefix-22 exclusion, case 111111111221122115221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=42910968857. (D_22-31381059609)*n <= 42910968857 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42910968857. -/
theorem prefix22_excl_111111111221122115221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 42910968857) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42910968857 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 42910968857 R n hRn hbound
-- Prefix-22 exclusion, case 111111111221211221113 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=34254744601. (D_22-31381059609)*n <= 34254744601 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34254744601. -/
theorem prefix22_excl_111111111221211221113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 34254744601) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34254744601 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 34254744601 R n hRn hbound
-- Prefix-22 exclusion, case 111111111222121113111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=35229051929. (D_22-31381059609)*n <= 35229051929 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>35229051929. -/
theorem prefix22_excl_111111111222121113111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 35229051929) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 35229051929 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 35229051929 R n hRn hbound
-- Prefix-22 exclusion, case 111111111222311141211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=46099049497. (D_22-31381059609)*n <= 46099049497 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46099049497. -/
theorem prefix22_excl_111111111222311141211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 46099049497) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46099049497 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 46099049497 R n hRn hbound
-- Prefix-22 exclusion, case 111111111231111121132 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=34675608601. (D_22-31381059609)*n <= 34675608601 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34675608601. -/
theorem prefix22_excl_111111111231111121132 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 34675608601) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34675608601 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 34675608601 R n hRn hbound
-- Prefix-22 exclusion, case 111111111231222111242 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=46619347993. (D_22-31381059609)*n <= 46619347993 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46619347993. -/
theorem prefix22_excl_111111111231222111242 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 46619347993) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46619347993 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 46619347993 R n hRn hbound
-- Prefix-22 exclusion, case 111111111311111413141 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=40550548505. (D_22-31381059609)*n <= 40550548505 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40550548505. -/
theorem prefix22_excl_111111111311111413141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 40550548505) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40550548505 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 40550548505 R n hRn hbound
-- Prefix-22 exclusion, case 111111111312111341211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=43738629145. (D_22-31381059609)*n <= 43738629145 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43738629145. -/
theorem prefix22_excl_111111111312111341211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 43738629145) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43738629145 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 43738629145 R n hRn hbound
-- Prefix-22 exclusion, case 111111111313111221121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=37766759449. (D_22-31381059609)*n <= 37766759449 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37766759449. -/
theorem prefix22_excl_111111111313111221121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 37766759449) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37766759449 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 37766759449 R n hRn hbound
-- Prefix-22 exclusion, case 111111111321131111162 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=44258927641. (D_22-31381059609)*n <= 44258927641 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44258927641. -/
theorem prefix22_excl_111111111321131111162 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 44258927641) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44258927641 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 44258927641 R n hRn hbound
-- Prefix-22 exclusion, case 111111111411121314121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=48393180185. (D_22-31381059609)*n <= 48393180185 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48393180185. -/
theorem prefix22_excl_111111111411121314121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 48393180185) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48393180185 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 48393180185 R n hRn hbound
-- Prefix-22 exclusion, case 111111111421211131115 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=47220003865. (D_22-31381059609)*n <= 47220003865 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47220003865. -/
theorem prefix22_excl_111111111421211131115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 47220003865) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47220003865 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 47220003865 R n hRn hbound
-- Prefix-22 exclusion, case 111111111511111211322 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42338448409. (D_22-31381059609)*n <= 42338448409 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42338448409. -/
theorem prefix22_excl_111111111511111211322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42338448409) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42338448409 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42338448409 R n hRn hbound
-- Prefix-22 exclusion, case 111111112111111413141 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=35965804057. (D_22-31381059609)*n <= 35965804057 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>35965804057. -/
theorem prefix22_excl_111111112111111413141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 35965804057) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 35965804057 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 35965804057 R n hRn hbound
-- Prefix-22 exclusion, case 111111112111115322122 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=51130768921. (D_22-31381059609)*n <= 51130768921 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51130768921. -/
theorem prefix22_excl_111111112111115322122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 51130768921) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51130768921 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 51130768921 R n hRn hbound
-- Prefix-22 exclusion, case 111111112111131112111 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=32945085977. (D_22-31381059609)*n <= 32945085977 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32945085977. -/
theorem prefix22_excl_111111112111131112111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 32945085977) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32945085977 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 32945085977 R n hRn hbound
-- Prefix-22 exclusion, case 111111112112111341211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=37559844377. (D_22-31381059609)*n <= 37559844377 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37559844377. -/
theorem prefix22_excl_111111112112111341211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 37559844377) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37559844377 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 37559844377 R n hRn hbound
-- Prefix-22 exclusion, case 111111112112131232213 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=45208616473. (D_22-31381059609)*n <= 45208616473 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45208616473. -/
theorem prefix22_excl_111111112112131232213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 45208616473) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45208616473 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 45208616473 R n hRn hbound
-- Prefix-22 exclusion, case 111111112112241121111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=40847359513. (D_22-31381059609)*n <= 40847359513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40847359513. -/
theorem prefix22_excl_111111112112241121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 40847359513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40847359513 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 40847359513 R n hRn hbound
-- Prefix-22 exclusion, case 111111112113111221121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=34573909529. (D_22-31381059609)*n <= 34573909529 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34573909529. -/
theorem prefix22_excl_111111112113111221121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 34573909529) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34573909529 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 34573909529 R n hRn hbound
-- Prefix-22 exclusion, case 111111112121115122121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42247540249. (D_22-31381059609)*n <= 42247540249 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42247540249. -/
theorem prefix22_excl_111111112121115122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42247540249) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42247540249 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42247540249 R n hRn hbound
-- Prefix-22 exclusion, case 111111112121131111162 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=37819993625. (D_22-31381059609)*n <= 37819993625 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37819993625. -/
theorem prefix22_excl_111111112121131111162 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 37819993625) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37819993625 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 37819993625 R n hRn hbound
-- Prefix-22 exclusion, case 111111112121531211112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=74393505305. (D_22-31381059609)*n <= 74393505305 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>74393505305. -/
theorem prefix22_excl_111111112121531211112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 74393505305) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74393505305 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 74393505305 R n hRn hbound
-- Prefix-22 exclusion, case 111111112123231111151 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=58254233113. (D_22-31381059609)*n <= 58254233113 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58254233113. -/
theorem prefix22_excl_111111112123231111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 58254233113) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58254233113 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 58254233113 R n hRn hbound
-- Prefix-22 exclusion, case 111111112124221211113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58386812441. (D_22-31381059609)*n <= 58386812441 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58386812441. -/
theorem prefix22_excl_111111112124221211113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58386812441) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58386812441 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58386812441 R n hRn hbound
-- Prefix-22 exclusion, case 111111112141114132112 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=66257579545. (D_22-31381059609)*n <= 66257579545 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66257579545. -/
theorem prefix22_excl_111111112141114132112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 66257579545) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66257579545 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 66257579545 R n hRn hbound
-- Prefix-22 exclusion, case 111111112211121314121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=39887119897. (D_22-31381059609)*n <= 39887119897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39887119897. -/
theorem prefix22_excl_111111112211121314121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 39887119897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39887119897 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 39887119897 R n hRn hbound
-- Prefix-22 exclusion, case 111111112211312122121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=38879667737. (D_22-31381059609)*n <= 38879667737 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38879667737. -/
theorem prefix22_excl_111111112211312122121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 38879667737) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38879667737 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 38879667737 R n hRn hbound
-- Prefix-22 exclusion, case 111111112212112211133 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=36765328921. (D_22-31381059609)*n <= 36765328921 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36765328921. -/
theorem prefix22_excl_111111112212112211133 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 36765328921) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36765328921 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 36765328921 R n hRn hbound
-- Prefix-22 exclusion, case 111111112213122231121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=56026392089. (D_22-31381059609)*n <= 56026392089 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56026392089. -/
theorem prefix22_excl_111111112213122231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 56026392089) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56026392089 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 56026392089 R n hRn hbound
-- Prefix-22 exclusion, case 111111112221211131115 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=39300531737. (D_22-31381059609)*n <= 39300531737 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39300531737. -/
theorem prefix22_excl_111111112221211131115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 39300531737) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39300531737 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 39300531737 R n hRn hbound
-- Prefix-22 exclusion, case 111111112311111211322 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=36859754009. (D_22-31381059609)*n <= 36859754009 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36859754009. -/
theorem prefix22_excl_111111112311111211322 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 36859754009) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36859754009 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 36859754009 R n hRn hbound
-- Prefix-22 exclusion, case 111111112311231311231 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=60614653465. (D_22-31381059609)*n <= 60614653465 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60614653465. -/
theorem prefix22_excl_111111112311231311231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 60614653465) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60614653465 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 60614653465 R n hRn hbound
-- Prefix-22 exclusion, case 111111112321412211112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=76753925657. (D_22-31381059609)*n <= 76753925657 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76753925657. -/
theorem prefix22_excl_111111112321412211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 76753925657) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76753925657 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 76753925657 R n hRn hbound
-- Prefix-22 exclusion, case 111111113111114131411 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=47282776601. (D_22-31381059609)*n <= 47282776601 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47282776601. -/
theorem prefix22_excl_111111113111114131411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 47282776601) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47282776601 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 47282776601 R n hRn hbound
-- Prefix-22 exclusion, case 111111113111131215113 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=47150197273. (D_22-31381059609)*n <= 47150197273 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47150197273. -/
theorem prefix22_excl_111111113111131215113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 47150197273) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47150197273 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 47150197273 R n hRn hbound
-- Prefix-22 exclusion, case 111111113121113412111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=50991155737. (D_22-31381059609)*n <= 50991155737 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50991155737. -/
theorem prefix22_excl_111111113121113412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 50991155737) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50991155737 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 50991155737 R n hRn hbound
-- Prefix-22 exclusion, case 111111113131112211211 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=41228044825. (D_22-31381059609)*n <= 41228044825 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41228044825. -/
theorem prefix22_excl_111111113131112211211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 41228044825) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41228044825 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 41228044825 R n hRn hbound
-- Prefix-22 exclusion, case 111111113134112113112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=88605264409. (D_22-31381059609)*n <= 88605264409 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>88605264409. -/
theorem prefix22_excl_111111113134112113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 88605264409) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 88605264409 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 88605264409 R n hRn hbound
-- Prefix-22 exclusion, case 111111113212113231121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57206602265. (D_22-31381059609)*n <= 57206602265 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57206602265. -/
theorem prefix22_excl_111111113212113231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57206602265) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57206602265 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57206602265 R n hRn hbound
-- Prefix-22 exclusion, case 111111113221121215111 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58247199257. (D_22-31381059609)*n <= 58247199257 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58247199257. -/
theorem prefix22_excl_111111113221121215111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58247199257) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58247199257 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58247199257 R n hRn hbound
-- Prefix-22 exclusion, case 111111114111113111161 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=43881759257. (D_22-31381059609)*n <= 43881759257 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43881759257. -/
theorem prefix22_excl_111111114111113111161 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 43881759257) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43881759257 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 43881759257 R n hRn hbound
-- Prefix-22 exclusion, case 111111114221131121221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=65810604569. (D_22-31381059609)*n <= 65810604569 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65810604569. -/
theorem prefix22_excl_111111114221131121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 65810604569) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65810604569 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 65810604569 R n hRn hbound
-- Prefix-22 exclusion, case 111111114321211111212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=73359942169. (D_22-31381059609)*n <= 73359942169 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73359942169. -/
theorem prefix22_excl_111111114321211111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 73359942169) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73359942169 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 73359942169 R n hRn hbound
-- Prefix-22 exclusion, case 111111115111112113222 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=49964626457. (D_22-31381059609)*n <= 49964626457 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49964626457. -/
theorem prefix22_excl_111111115111112113222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 49964626457) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49964626457 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 49964626457 R n hRn hbound
-- Prefix-22 exclusion, case 111111121111114131411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=39331918105. (D_22-31381059609)*n <= 39331918105 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39331918105. -/
theorem prefix22_excl_111111121111114131411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 39331918105) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39331918105 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 39331918105 R n hRn hbound
-- Prefix-22 exclusion, case 111111121111121112112 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=32888647961. (D_22-31381059609)*n <= 32888647961 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>32888647961. -/
theorem prefix22_excl_111111121111121112112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 32888647961) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 32888647961 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 32888647961 R n hRn hbound
-- Prefix-22 exclusion, case 111111121111131215113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=39265628441. (D_22-31381059609)*n <= 39265628441 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39265628441. -/
theorem prefix22_excl_111111121111131215113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 39265628441) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39265628441 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 39265628441 R n hRn hbound
-- Prefix-22 exclusion, case 111111121111311121112 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=33794208025. (D_22-31381059609)*n <= 33794208025 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>33794208025. -/
theorem prefix22_excl_111111121111311121112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 33794208025) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 33794208025 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 33794208025 R n hRn hbound
-- Prefix-22 exclusion, case 111111121121113412111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=41186107673. (D_22-31381059609)*n <= 41186107673 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41186107673. -/
theorem prefix22_excl_111111121121113412111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 41186107673) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41186107673 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 41186107673 R n hRn hbound
-- Prefix-22 exclusion, case 111111121121214141221 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=60579750169. (D_22-31381059609)*n <= 60579750169 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60579750169. -/
theorem prefix22_excl_111111121121214141221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 60579750169) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60579750169 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 60579750169 R n hRn hbound
-- Prefix-22 exclusion, case 111111121122411211113 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=46654251289. (D_22-31381059609)*n <= 46654251289 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46654251289. -/
theorem prefix22_excl_111111121122411211113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 46654251289) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46654251289 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 46654251289 R n hRn hbound
-- Prefix-22 exclusion, case 111111121131112211211 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=36304552217. (D_22-31381059609)*n <= 36304552217 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36304552217. -/
theorem prefix22_excl_111111121131112211211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 36304552217) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36304552217 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 36304552217 R n hRn hbound
-- Prefix-22 exclusion, case 111111121131211114121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=38584615193. (D_22-31381059609)*n <= 38584615193 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38584615193. -/
theorem prefix22_excl_111111121131211114121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 38584615193) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38584615193 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 38584615193 R n hRn hbound
-- Prefix-22 exclusion, case 111111121134112113112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59993162009. (D_22-31381059609)*n <= 59993162009 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59993162009. -/
theorem prefix22_excl_111111121134112113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59993162009) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59993162009 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59993162009 R n hRn hbound
-- Prefix-22 exclusion, case 111111121141232112311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=78346207513. (D_22-31381059609)*n <= 78346207513 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78346207513. -/
theorem prefix22_excl_111111121141232112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 78346207513) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78346207513 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 78346207513 R n hRn hbound
-- Prefix-22 exclusion, case 111111121211111131133 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=34663299353. (D_22-31381059609)*n <= 34663299353 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34663299353. -/
theorem prefix22_excl_111111121211111131133 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 34663299353) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34663299353 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 34663299353 R n hRn hbound
-- Prefix-22 exclusion, case 111111121211223114131 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=54056941849. (D_22-31381059609)*n <= 54056941849 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54056941849. -/
theorem prefix22_excl_111111121211223114131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 54056941849) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54056941849 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 54056941849 R n hRn hbound
-- Prefix-22 exclusion, case 111111121212113231121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44293830937. (D_22-31381059609)*n <= 44293830937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44293830937. -/
theorem prefix22_excl_111111121212113231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44293830937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44293830937 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44293830937 R n hRn hbound
-- Prefix-22 exclusion, case 111111121221121215111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44814129433. (D_22-31381059609)*n <= 44814129433 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44814129433. -/
theorem prefix22_excl_111111121221121215111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44814129433) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44814129433 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44814129433 R n hRn hbound
-- Prefix-22 exclusion, case 111111121223121222212 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=62060288281. (D_22-31381059609)*n <= 62060288281 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62060288281. -/
theorem prefix22_excl_111111121223121222212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 62060288281) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62060288281 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 62060288281 R n hRn hbound
-- Prefix-22 exclusion, case 111111121232311111511 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=75985787161. (D_22-31381059609)*n <= 75985787161 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75985787161. -/
theorem prefix22_excl_111111121232311111511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 75985787161) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75985787161 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 75985787161 R n hRn hbound
-- Prefix-22 exclusion, case 111111121311222124212 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=72438122777. (D_22-31381059609)*n <= 72438122777 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72438122777. -/
theorem prefix22_excl_111111121311222124212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 72438122777) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72438122777 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 72438122777 R n hRn hbound
-- Prefix-22 exclusion, case 111111121331121121221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52136462617. (D_22-31381059609)*n <= 52136462617 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52136462617. -/
theorem prefix22_excl_111111121331121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52136462617) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52136462617 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52136462617 R n hRn hbound
-- Prefix-22 exclusion, case 111111121422111411111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=73024710937. (D_22-31381059609)*n <= 73024710937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73024710937. -/
theorem prefix22_excl_111111121422111411111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 73024710937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73024710937 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 73024710937 R n hRn hbound
-- Prefix-22 exclusion, case 111111122111113111161 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=37631409433. (D_22-31381059609)*n <= 37631409433 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37631409433. -/
theorem prefix22_excl_111111122111113111161 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 37631409433) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37631409433 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 37631409433 R n hRn hbound
-- Prefix-22 exclusion, case 111111122121211231122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=41472367897. (D_22-31381059609)*n <= 41472367897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41472367897. -/
theorem prefix22_excl_111111122121211231122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 41472367897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41472367897 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 41472367897 R n hRn hbound
-- Prefix-22 exclusion, case 111111122131222311211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=70496541977. (D_22-31381059609)*n <= 70496541977 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70496541977. -/
theorem prefix22_excl_111111122131222311211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 70496541977) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70496541977 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 70496541977 R n hRn hbound
-- Prefix-22 exclusion, case 111111122211111431121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45474041113. (D_22-31381059609)*n <= 45474041113 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45474041113. -/
theorem prefix22_excl_111111122211111431121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45474041113) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45474041113 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45474041113 R n hRn hbound
-- Prefix-22 exclusion, case 111111122212111311153 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=51850202393. (D_22-31381059609)*n <= 51850202393 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51850202393. -/
theorem prefix22_excl_111111122212111311153 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 51850202393) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51850202393 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 51850202393 R n hRn hbound
-- Prefix-22 exclusion, case 111111122221131121221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=48595832089. (D_22-31381059609)*n <= 48595832089 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48595832089. -/
theorem prefix22_excl_111111122221131121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 48595832089) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48595832089 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 48595832089 R n hRn hbound
-- Prefix-22 exclusion, case 111111122321211111212 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=52370500889. (D_22-31381059609)*n <= 52370500889 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52370500889. -/
theorem prefix22_excl_111111122321211111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 52370500889) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52370500889 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 52370500889 R n hRn hbound
-- Prefix-22 exclusion, case 111111123111112113222 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=40672843033. (D_22-31381059609)*n <= 40672843033 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40672843033. -/
theorem prefix22_excl_111111123111112113222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 40672843033) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40672843033 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 40672843033 R n hRn hbound
-- Prefix-22 exclusion, case 111111123121221113111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=49428501785. (D_22-31381059609)*n <= 49428501785 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49428501785. -/
theorem prefix22_excl_111111123121221113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 49428501785) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49428501785 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 49428501785 R n hRn hbound
-- Prefix-22 exclusion, case 111111123211112111112 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=42936333593. (D_22-31381059609)*n <= 42936333593 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42936333593. -/
theorem prefix22_excl_111111123211112111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 42936333593) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42936333593 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 42936333593 R n hRn hbound
-- Prefix-22 exclusion, case 111111123312121111112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=64914896153. (D_22-31381059609)*n <= 64914896153 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64914896153. -/
theorem prefix22_excl_111111123312121111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 64914896153) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64914896153 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 64914896153 R n hRn hbound
-- Prefix-22 exclusion, case 111111124211131112112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=65241335065. (D_22-31381059609)*n <= 65241335065 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65241335065. -/
theorem prefix22_excl_111111124211131112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 65241335065) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65241335065 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 65241335065 R n hRn hbound
-- Prefix-22 exclusion, case 111111131111111111243 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=35773702937. (D_22-31381059609)*n <= 35773702937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>35773702937. -/
theorem prefix22_excl_111111131111111111243 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 35773702937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 35773702937 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 35773702937 R n hRn hbound
-- Prefix-22 exclusion, case 111111131111221131411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42282443545. (D_22-31381059609)*n <= 42282443545 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42282443545. -/
theorem prefix22_excl_111111131111221131411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42282443545) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42282443545 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42282443545 R n hRn hbound
-- Prefix-22 exclusion, case 111111131111312151132 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=63624700697. (D_22-31381059609)*n <= 63624700697 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63624700697. -/
theorem prefix22_excl_111111131111312151132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 63624700697) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63624700697 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 63624700697 R n hRn hbound
-- Prefix-22 exclusion, case 111111131112112215111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45404234521. (D_22-31381059609)*n <= 45404234521 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45404234521. -/
theorem prefix22_excl_111111131112112215111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45404234521) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45404234521 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45404234521 R n hRn hbound
-- Prefix-22 exclusion, case 111111131113122321113 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=60370330393. (D_22-31381059609)*n <= 60370330393 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60370330393. -/
theorem prefix22_excl_111111131113122321113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 60370330393) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60370330393 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 60370330393 R n hRn hbound
-- Prefix-22 exclusion, case 111111131211134121113 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=65091171097. (D_22-31381059609)*n <= 65091171097 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65091171097. -/
theorem prefix22_excl_111111131211134121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 65091171097) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65091171097 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 65091171097 R n hRn hbound
-- Prefix-22 exclusion, case 111111131311122112116 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=54741472025. (D_22-31381059609)*n <= 54741472025 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54741472025. -/
theorem prefix22_excl_111111131311122112116 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 54741472025) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54741472025 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 54741472025 R n hRn hbound
-- Prefix-22 exclusion, case 111111132111123222211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58142489369. (D_22-31381059609)*n <= 58142489369 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58142489369. -/
theorem prefix22_excl_111111132111123222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58142489369) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58142489369 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58142489369 R n hRn hbound
-- Prefix-22 exclusion, case 111111132311111111111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=51246029593. (D_22-31381059609)*n <= 51246029593 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51246029593. -/
theorem prefix22_excl_111111132311111111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 51246029593) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51246029593 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 51246029593 R n hRn hbound
-- Prefix-22 exclusion, case 111111141131114211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=74795026201. (D_22-31381059609)*n <= 74795026201 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>74795026201. -/
theorem prefix22_excl_111111141131114211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 74795026201) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74795026201 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 74795026201 R n hRn hbound
-- Prefix-22 exclusion, case 111111142211311212213 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=91615311641. (D_22-31381059609)*n <= 91615311641 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>91615311641. -/
theorem prefix22_excl_111111142211311212213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 91615311641) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 91615311641 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 91615311641 R n hRn hbound
-- Prefix-22 exclusion, case 111111143111113211214 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=81530771225. (D_22-31381059609)*n <= 81530771225 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81530771225. -/
theorem prefix22_excl_111111143111113211214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 81530771225) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81530771225 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 81530771225 R n hRn hbound
-- Prefix-22 exclusion, case 111111151111121132221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=61403893529. (D_22-31381059609)*n <= 61403893529 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61403893529. -/
theorem prefix22_excl_111111151111121132221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 61403893529) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61403893529 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 61403893529 R n hRn hbound
-- Prefix-22 exclusion, case 111111211111111111243 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=33577381273. (D_22-31381059609)*n <= 33577381273 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>33577381273. -/
theorem prefix22_excl_111111211111111111243 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 33577381273) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 33577381273 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 33577381273 R n hRn hbound
-- Prefix-22 exclusion, case 111111211111141314111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44381089177. (D_22-31381059609)*n <= 44381089177 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44381089177. -/
theorem prefix22_excl_111111211111141314111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44381089177) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44381089177 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44381089177 R n hRn hbound
-- Prefix-22 exclusion, case 111111211111221131411 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=36831751577. (D_22-31381059609)*n <= 36831751577 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36831751577. -/
theorem prefix22_excl_111111211111221131411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 36831751577) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36831751577 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 36831751577 R n hRn hbound
-- Prefix-22 exclusion, case 111111211111312151132 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=47502880153. (D_22-31381059609)*n <= 47502880153 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47502880153. -/
theorem prefix22_excl_111111211111312151132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 47502880153) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47502880153 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 47502880153 R n hRn hbound
-- Prefix-22 exclusion, case 111111211112112215111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=38392647065. (D_22-31381059609)*n <= 38392647065 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38392647065. -/
theorem prefix22_excl_111111211112112215111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 38392647065) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38392647065 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 38392647065 R n hRn hbound
-- Prefix-22 exclusion, case 111111211112211112131 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=34700840345. (D_22-31381059609)*n <= 34700840345 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34700840345. -/
theorem prefix22_excl_111111211112211112131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 34700840345) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34700840345 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 34700840345 R n hRn hbound
-- Prefix-22 exclusion, case 111111211113122321113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=45875695001. (D_22-31381059609)*n <= 45875695001 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45875695001. -/
theorem prefix22_excl_111111211113122321113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 45875695001) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45875695001 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 45875695001 R n hRn hbound
-- Prefix-22 exclusion, case 111111211122111421212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=40899714457. (D_22-31381059609)*n <= 40899714457 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40899714457. -/
theorem prefix22_excl_111111211122111421212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 40899714457) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40899714457 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 40899714457 R n hRn hbound
-- Prefix-22 exclusion, case 111111211131131311222 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=45714980249. (D_22-31381059609)*n <= 45714980249 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45714980249. -/
theorem prefix22_excl_111111211131131311222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 45714980249) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45714980249 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 45714980249 R n hRn hbound
-- Prefix-22 exclusion, case 111111211211134121113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=48236115353. (D_22-31381059609)*n <= 48236115353 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48236115353. -/
theorem prefix22_excl_111111211211134121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 48236115353) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48236115353 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 48236115353 R n hRn hbound
-- Prefix-22 exclusion, case 111111211212141412211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=79474062745. (D_22-31381059609)*n <= 79474062745 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79474062745. -/
theorem prefix22_excl_111111211212141412211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 79474062745) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79474062745 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 79474062745 R n hRn hbound
-- Prefix-22 exclusion, case 111111211212221151111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=51424195993. (D_22-31381059609)*n <= 51424195993 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51424195993. -/
theorem prefix22_excl_111111211212221151111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 51424195993) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51424195993 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 51424195993 R n hRn hbound
-- Prefix-22 exclusion, case 111111211213211113111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=41289938329. (D_22-31381059609)*n <= 41289938329 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41289938329. -/
theorem prefix22_excl_111111211213211113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 41289938329) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41289938329 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 41289938329 R n hRn hbound
-- Prefix-22 exclusion, case 111111211221112211411 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=39192171929. (D_22-31381059609)*n <= 39192171929 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39192171929. -/
theorem prefix22_excl_111111211221112211411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 39192171929) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39192171929 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 39192171929 R n hRn hbound
-- Prefix-22 exclusion, case 111111211222122211112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=44494591385. (D_22-31381059609)*n <= 44494591385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44494591385. -/
theorem prefix22_excl_111111211222122211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 44494591385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44494591385 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 44494591385 R n hRn hbound
-- Prefix-22 exclusion, case 111111211231111233311 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=63788799385. (D_22-31381059609)*n <= 63788799385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63788799385. -/
theorem prefix22_excl_111111211231111233311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 63788799385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63788799385 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 63788799385 R n hRn hbound
-- Prefix-22 exclusion, case 111111211311122112116 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=43061265817. (D_22-31381059609)*n <= 43061265817 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43061265817. -/
theorem prefix22_excl_111111211311122112116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 43061265817) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43061265817 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 43061265817 R n hRn hbound
-- Prefix-22 exclusion, case 111111211341121131122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=78594180505. (D_22-31381059609)*n <= 78594180505 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78594180505. -/
theorem prefix22_excl_111111211341121131122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 78594180505) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78594180505 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 78594180505 R n hRn hbound
-- Prefix-22 exclusion, case 111111211411211122312 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=50156594585. (D_22-31381059609)*n <= 50156594585 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50156594585. -/
theorem prefix22_excl_111111211411211122312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 50156594585) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50156594585 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 50156594585 R n hRn hbound
-- Prefix-22 exclusion, case 111111212111111311333 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=38451902873. (D_22-31381059609)*n <= 38451902873 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38451902873. -/
theorem prefix22_excl_111111212111111311333 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 38451902873) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38451902873 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 38451902873 R n hRn hbound
-- Prefix-22 exclusion, case 111111212111123222211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44761774489. (D_22-31381059609)*n <= 44761774489 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44761774489. -/
theorem prefix22_excl_111111212111123222211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44761774489) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44761774489 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44761774489 R n hRn hbound
-- Prefix-22 exclusion, case 111111212112111212111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=36405492121. (D_22-31381059609)*n <= 36405492121 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36405492121. -/
theorem prefix22_excl_111111212112111212111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 36405492121) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36405492121 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 36405492121 R n hRn hbound
-- Prefix-22 exclusion, case 111111212121132311213 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=55045183897. (D_22-31381059609)*n <= 55045183897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55045183897. -/
theorem prefix22_excl_111111212121132311213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 55045183897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55045183897 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 55045183897 R n hRn hbound
-- Prefix-22 exclusion, case 111111212211212151111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52604406169. (D_22-31381059609)*n <= 52604406169 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52604406169. -/
theorem prefix22_excl_111111212211212151111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52604406169) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52604406169 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52604406169 R n hRn hbound
-- Prefix-22 exclusion, case 111111212221212113113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=49416325529. (D_22-31381059609)*n <= 49416325529 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49416325529. -/
theorem prefix22_excl_111111212221212113113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 49416325529) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49416325529 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 49416325529 R n hRn hbound
-- Prefix-22 exclusion, case 111111212231212222121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=81694869913. (D_22-31381059609)*n <= 81694869913 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81694869913. -/
theorem prefix22_excl_111111212231212222121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 81694869913) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81694869913 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 81694869913 R n hRn hbound
-- Prefix-22 exclusion, case 111111212311111111111 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=41313544601. (D_22-31381059609)*n <= 41313544601 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41313544601. -/
theorem prefix22_excl_111111212311111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 41313544601) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41313544601 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 41313544601 R n hRn hbound
-- Prefix-22 exclusion, case 111111213121411112111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=60721254809. (D_22-31381059609)*n <= 60721254809 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60721254809. -/
theorem prefix22_excl_111111213121411112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 60721254809) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60721254809 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 60721254809 R n hRn hbound
-- Prefix-22 exclusion, case 111111213222211221111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=78454567321. (D_22-31381059609)*n <= 78454567321 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78454567321. -/
theorem prefix22_excl_111111213222211221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 78454567321) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78454567321 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 78454567321 R n hRn hbound
-- Prefix-22 exclusion, case 111111214121111221314 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=64822362521. (D_22-31381059609)*n <= 64822362521 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64822362521. -/
theorem prefix22_excl_111111214121111221314 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 64822362521) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64822362521 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 64822362521 R n hRn hbound
-- Prefix-22 exclusion, case 111111215111111211243 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=70744514969. (D_22-31381059609)*n <= 70744514969 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70744514969. -/
theorem prefix22_excl_111111215111111211243 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 70744514969) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70744514969 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 70744514969 R n hRn hbound
-- Prefix-22 exclusion, case 111111221111261111122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=64312614809. (D_22-31381059609)*n <= 64312614809 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64312614809. -/
theorem prefix22_excl_111111221111261111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 64312614809) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64312614809 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 64312614809 R n hRn hbound
-- Prefix-22 exclusion, case 111111221131114211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=53088042905. (D_22-31381059609)*n <= 53088042905 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53088042905. -/
theorem prefix22_excl_111111221131114211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 53088042905) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53088042905 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 53088042905 R n hRn hbound
-- Prefix-22 exclusion, case 111111221311232211121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=77036801945. (D_22-31381059609)*n <= 77036801945 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77036801945. -/
theorem prefix22_excl_111111221311232211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 77036801945) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77036801945 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 77036801945 R n hRn hbound
-- Prefix-22 exclusion, case 111111222111114311212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=54668015513. (D_22-31381059609)*n <= 54668015513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54668015513. -/
theorem prefix22_excl_111111222111114311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 54668015513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54668015513 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 54668015513 R n hRn hbound
-- Prefix-22 exclusion, case 111111222211311212213 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=61498185625. (D_22-31381059609)*n <= 61498185625 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61498185625. -/
theorem prefix22_excl_111111222211311212213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 61498185625) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61498185625 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 61498185625 R n hRn hbound
-- Prefix-22 exclusion, case 111111223111113211214 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=56455915417. (D_22-31381059609)*n <= 56455915417 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56455915417. -/
theorem prefix22_excl_111111223111113211214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 56455915417) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56455915417 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 56455915417 R n hRn hbound
-- Prefix-22 exclusion, case 111111223212111112122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=63938963353. (D_22-31381059609)*n <= 63938963353 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63938963353. -/
theorem prefix22_excl_111111223212111112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 63938963353) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63938963353 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 63938963353 R n hRn hbound
-- Prefix-22 exclusion, case 111111231111121132221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=46392476569. (D_22-31381059609)*n <= 46392476569 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46392476569. -/
theorem prefix22_excl_111111231111121132221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 46392476569) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46392476569 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 46392476569 R n hRn hbound
-- Prefix-22 exclusion, case 111111231111311221122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=48672539545. (D_22-31381059609)*n <= 48672539545 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48672539545. -/
theorem prefix22_excl_111111231111311221122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 48672539545) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48672539545 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 48672539545 R n hRn hbound
-- Prefix-22 exclusion, case 111111231211221111112 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=50803450777. (D_22-31381059609)*n <= 50803450777 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50803450777. -/
theorem prefix22_excl_111111231211221111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 50803450777) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50803450777 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 50803450777 R n hRn hbound
-- Prefix-22 exclusion, case 111111232111121111122 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=48982406041. (D_22-31381059609)*n <= 48982406041 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48982406041. -/
theorem prefix22_excl_111111232111121111122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 48982406041) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48982406041 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 48982406041 R n hRn hbound
-- Prefix-22 exclusion, case 111111233121211111121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=82218685337. (D_22-31381059609)*n <= 82218685337 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82218685337. -/
theorem prefix22_excl_111111233121211111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 82218685337) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82218685337 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 82218685337 R n hRn hbound
-- Prefix-22 exclusion, case 111111241111222121211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=66519354265. (D_22-31381059609)*n <= 66519354265 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66519354265. -/
theorem prefix22_excl_111111241111222121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 66519354265) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66519354265 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 66519354265 R n hRn hbound
-- Prefix-22 exclusion, case 111111311111111112435 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=46559959193. (D_22-31381059609)*n <= 46559959193 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46559959193. -/
theorem prefix22_excl_111111311111111112435 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 46559959193) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46559959193 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 46559959193 R n hRn hbound
-- Prefix-22 exclusion, case 111111311111121211111 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=37636118681. (D_22-31381059609)*n <= 37636118681 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37636118681. -/
theorem prefix22_excl_111111311111121211111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 37636118681) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37636118681 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 37636118681 R n hRn hbound
-- Prefix-22 exclusion, case 111111311111313111141 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44346185881. (D_22-31381059609)*n <= 44346185881 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44346185881. -/
theorem prefix22_excl_111111311111313111141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44346185881) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44346185881 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44346185881 R n hRn hbound
-- Prefix-22 exclusion, case 111111311112112111611 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=43305588889. (D_22-31381059609)*n <= 43305588889 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43305588889. -/
theorem prefix22_excl_111111311112112111611 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 43305588889) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43305588889 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 43305588889 R n hRn hbound
-- Prefix-22 exclusion, case 111111311121122151112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=54563305625. (D_22-31381059609)*n <= 54563305625 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54563305625. -/
theorem prefix22_excl_111111311121122151112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 54563305625) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54563305625 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 54563305625 R n hRn hbound
-- Prefix-22 exclusion, case 111111311122311211212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52349532313. (D_22-31381059609)*n <= 52349532313 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52349532313. -/
theorem prefix22_excl_111111311122311211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52349532313) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52349532313 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52349532313 R n hRn hbound
-- Prefix-22 exclusion, case 111111311131223211131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=79159933081. (D_22-31381059609)*n <= 79159933081 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79159933081. -/
theorem prefix22_excl_111111311131223211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 79159933081) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79159933081 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 79159933081 R n hRn hbound
-- Prefix-22 exclusion, case 111111311311121211121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=46737246361. (D_22-31381059609)*n <= 46737246361 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46737246361. -/
theorem prefix22_excl_111111311311121211121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 46737246361) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46737246361 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 46737246361 R n hRn hbound
-- Prefix-22 exclusion, case 111111312111122312311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=56043843737. (D_22-31381059609)*n <= 56043843737 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56043843737. -/
theorem prefix22_excl_111111312111122312311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 56043843737) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56043843737 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 56043843737 R n hRn hbound
-- Prefix-22 exclusion, case 111111312121221221131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59165634713. (D_22-31381059609)*n <= 59165634713 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59165634713. -/
theorem prefix22_excl_111111312121221221131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59165634713) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59165634713 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59165634713 R n hRn hbound
-- Prefix-22 exclusion, case 111111313112211111214 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57964322969. (D_22-31381059609)*n <= 57964322969 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57964322969. -/
theorem prefix22_excl_111111313112211111214 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57964322969) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57964322969 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57964322969 R n hRn hbound
-- Prefix-22 exclusion, case 111111321111232222111 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=73670687897. (D_22-31381059609)*n <= 73670687897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73670687897. -/
theorem prefix22_excl_111111321111232222111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 73670687897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73670687897 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 73670687897 R n hRn hbound
-- Prefix-22 exclusion, case 111111331111122112213 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59305247897. (D_22-31381059609)*n <= 59305247897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59305247897. -/
theorem prefix22_excl_111111331111122112213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59305247897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59305247897 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59305247897 R n hRn hbound
-- Prefix-22 exclusion, case 111111411111121111132 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=45416410777. (D_22-31381059609)*n <= 45416410777 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45416410777. -/
theorem prefix22_excl_111111411111121111132 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 45416410777) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45416410777 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 45416410777 R n hRn hbound
-- Prefix-22 exclusion, case 111111411111212211341 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=59242475161. (D_22-31381059609)*n <= 59242475161 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59242475161. -/
theorem prefix22_excl_111111411111212211341 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 59242475161) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59242475161 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 59242475161 R n hRn hbound
-- Prefix-22 exclusion, case 111111412121211111311 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=63376727705. (D_22-31381059609)*n <= 63376727705 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63376727705. -/
theorem prefix22_excl_111111412121211111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 63376727705) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63376727705 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 63376727705 R n hRn hbound
-- Prefix-22 exclusion, case 111111412211111224211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=87973355161. (D_22-31381059609)*n <= 87973355161 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>87973355161. -/
theorem prefix22_excl_111111412211111224211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 87973355161) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 87973355161 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 87973355161 R n hRn hbound
-- Prefix-22 exclusion, case 111111413111211141112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=82183782041. (D_22-31381059609)*n <= 82183782041 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82183782041. -/
theorem prefix22_excl_111111413111211141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 82183782041) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82183782041 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 82183782041 R n hRn hbound
-- Prefix-22 exclusion, case 111111511111211322212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=80710277785. (D_22-31381059609)*n <= 80710277785 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80710277785. -/
theorem prefix22_excl_111111511111211322212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 80710277785) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80710277785 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 80710277785 R n hRn hbound
-- Prefix-22 exclusion, case 111111511211112132311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=94635776665. (D_22-31381059609)*n <= 94635776665 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>94635776665. -/
theorem prefix22_excl_111111511211112132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 94635776665) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 94635776665 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 94635776665 R n hRn hbound
-- Prefix-22 exclusion, case 111111512111221123211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=110321040025. (D_22-31381059609)*n <= 110321040025 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>110321040025. -/
theorem prefix22_excl_111111512111221123211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 110321040025) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 110321040025 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 110321040025 R n hRn hbound
-- Prefix-22 exclusion, case 111112111111111112435 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=38970509401. (D_22-31381059609)*n <= 38970509401 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38970509401. -/
theorem prefix22_excl_111112111111111112435 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 38970509401) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38970509401 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 38970509401 R n hRn hbound
-- Prefix-22 exclusion, case 111112111111121211111 with a22>=12 (run 719): P_22=31381059609, D_22=2^(24+a)>=68719476736, S_22=34508589145. (D_22-31381059609)*n <= 34508589145 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>34508589145. -/
theorem prefix22_excl_111112111111121211111 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 31381059609) * n <= 34508589145) := by
  have hD : (68719476736 : Nat) <= 2 ^ (24 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 24 + a)
  have hd : 37338417127 <= 2 ^ (24 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (24 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 34508589145 < (2 ^ (24 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (24 + a)) 34508589145 R n hRn hbound
-- Prefix-22 exclusion, case 111112111111144111211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=44405508185. (D_22-31381059609)*n <= 44405508185 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44405508185. -/
theorem prefix22_excl_111112111111144111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 44405508185) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44405508185 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 44405508185 R n hRn hbound
-- Prefix-22 exclusion, case 111112111111221211411 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=36319299673. (D_22-31381059609)*n <= 36319299673 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36319299673. -/
theorem prefix22_excl_111112111111221211411 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 36319299673) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36319299673 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 36319299673 R n hRn hbound
-- Prefix-22 exclusion, case 111112111111313111141 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=37863622745. (D_22-31381059609)*n <= 37863622745 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37863622745. -/
theorem prefix22_excl_111112111111313111141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 37863622745) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37863622745 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 37863622745 R n hRn hbound
-- Prefix-22 exclusion, case 111112111111413141112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=53028587609. (D_22-31381059609)*n <= 53028587609 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53028587609. -/
theorem prefix22_excl_111112111111413141112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 53028587609) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53028587609 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 53028587609 R n hRn hbound
-- Prefix-22 exclusion, case 111112111112112111611 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=37343324249. (D_22-31381059609)*n <= 37343324249 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37343324249. -/
theorem prefix22_excl_111112111112112111611 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 37343324249) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37343324249 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 37343324249 R n hRn hbound
-- Prefix-22 exclusion, case 111112111112211314115 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=48147032153. (D_22-31381059609)*n <= 48147032153 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48147032153. -/
theorem prefix22_excl_111112111112211314115 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 48147032153) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48147032153 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 48147032153 R n hRn hbound
-- Prefix-22 exclusion, case 111112111113121511322 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=64153725017. (D_22-31381059609)*n <= 64153725017 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64153725017. -/
theorem prefix22_excl_111112111113121511322 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 64153725017) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64153725017 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 64153725017 R n hRn hbound
-- Prefix-22 exclusion, case 111112111113312231211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59991337049. (D_22-31381059609)*n <= 59991337049 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59991337049. -/
theorem prefix22_excl_111112111113312231211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59991337049) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59991337049 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59991337049 R n hRn hbound
-- Prefix-22 exclusion, case 111112111121111223122 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=36662311001. (D_22-31381059609)*n <= 36662311001 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36662311001. -/
theorem prefix22_excl_111112111121111223122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 36662311001) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36662311001 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 36662311001 R n hRn hbound
-- Prefix-22 exclusion, case 111112111121122151112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42972182617. (D_22-31381059609)*n <= 42972182617 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42972182617. -/
theorem prefix22_excl_111112111121122151112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42972182617) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42972182617 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42972182617 R n hRn hbound
-- Prefix-22 exclusion, case 111112111122111121312 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=36629166169. (D_22-31381059609)*n <= 36629166169 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36629166169. -/
theorem prefix22_excl_111112111122111121312 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 36629166169) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36629166169 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 36629166169 R n hRn hbound
-- Prefix-22 exclusion, case 111112111122311211212 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=41865295961. (D_22-31381059609)*n <= 41865295961 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41865295961. -/
theorem prefix22_excl_111112111122311211212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 41865295961) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41865295961 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 41865295961 R n hRn hbound
-- Prefix-22 exclusion, case 111112111131223211131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=55270496345. (D_22-31381059609)*n <= 55270496345 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55270496345. -/
theorem prefix22_excl_111112111131223211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 55270496345) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55270496345 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 55270496345 R n hRn hbound
-- Prefix-22 exclusion, case 111112111211131132114 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=40744341593. (D_22-31381059609)*n <= 40744341593 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40744341593. -/
theorem prefix22_excl_111112111211131132114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 40744341593) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40744341593 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 40744341593 R n hRn hbound
-- Prefix-22 exclusion, case 111112111221114212121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=46732783705. (D_22-31381059609)*n <= 46732783705 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46732783705. -/
theorem prefix22_excl_111112111221114212121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 46732783705) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46732783705 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 46732783705 R n hRn hbound
-- Prefix-22 exclusion, case 111112111311121211121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=39059152985. (D_22-31381059609)*n <= 39059152985 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39059152985. -/
theorem prefix22_excl_111112111311121211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 39059152985) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39059152985 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 39059152985 R n hRn hbound
-- Prefix-22 exclusion, case 111112111311313112223 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=61471875161. (D_22-31381059609)*n <= 61471875161 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61471875161. -/
theorem prefix22_excl_111112111311313112223 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 61471875161) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61471875161 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 61471875161 R n hRn hbound
-- Prefix-22 exclusion, case 111112112111111211111 with a22>=12 (run 719): P_22=31381059609, D_22=2^(24+a)>=68719476736, S_22=35926185049. (D_22-31381059609)*n <= 35926185049 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>35926185049. -/
theorem prefix22_excl_111112112111111211111 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 31381059609) * n <= 35926185049) := by
  have hD : (68719476736 : Nat) <= 2 ^ (24 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 24 + a)
  have hd : 37338417127 <= 2 ^ (24 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (24 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 35926185049 < (2 ^ (24 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (24 + a)) 35926185049 R n hRn hbound
-- Prefix-22 exclusion, case 111112112111122312311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=43712451673. (D_22-31381059609)*n <= 43712451673 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43712451673. -/
theorem prefix22_excl_111112112111122312311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 43712451673) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43712451673 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 43712451673 R n hRn hbound
-- Prefix-22 exclusion, case 111112112111341211131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58811126873. (D_22-31381059609)*n <= 58811126873 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58811126873. -/
theorem prefix22_excl_111112112111341211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58811126873) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58811126873 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58811126873 R n hRn hbound
-- Prefix-22 exclusion, case 111112112112111111241 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=37369435225. (D_22-31381059609)*n <= 37369435225 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37369435225. -/
theorem prefix22_excl_111112112112111111241 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 37369435225) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37369435225 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 37369435225 R n hRn hbound
-- Prefix-22 exclusion, case 111112112121221221131 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45273347161. (D_22-31381059609)*n <= 45273347161 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45273347161. -/
theorem prefix22_excl_111112112121221221131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45273347161) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45273347161 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45273347161 R n hRn hbound
-- Prefix-22 exclusion, case 111112112122211511111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=62519506009. (D_22-31381059609)*n <= 62519506009 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62519506009. -/
theorem prefix22_excl_111112112122211511111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 62519506009) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62519506009 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 62519506009 R n hRn hbound
-- Prefix-22 exclusion, case 111112112132111131111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=46512813145. (D_22-31381059609)*n <= 46512813145 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46512813145. -/
theorem prefix22_excl_111112112132111131111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 46512813145) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46512813145 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 46512813145 R n hRn hbound
-- Prefix-22 exclusion, case 111112112211211221124 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=42965148761. (D_22-31381059609)*n <= 42965148761 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42965148761. -/
theorem prefix22_excl_111112112211211221124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 42965148761) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42965148761 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 42965148761 R n hRn hbound
-- Prefix-22 exclusion, case 111112112221222111121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=51588228185. (D_22-31381059609)*n <= 51588228185 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51588228185. -/
theorem prefix22_excl_111112112221222111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 51588228185) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51588228185 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 51588228185 R n hRn hbound
-- Prefix-22 exclusion, case 111112113111141222111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=55476399193. (D_22-31381059609)*n <= 55476399193 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55476399193. -/
theorem prefix22_excl_111112113111141222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 55476399193) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55476399193 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 55476399193 R n hRn hbound
-- Prefix-22 exclusion, case 111112113112211111214 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44672691289. (D_22-31381059609)*n <= 44672691289 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44672691289. -/
theorem prefix22_excl_111112113112211111214 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44672691289) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44672691289 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44672691289 R n hRn hbound
-- Prefix-22 exclusion, case 111112113211133111111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=61232827481. (D_22-31381059609)*n <= 61232827481 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61232827481. -/
theorem prefix22_excl_111112113211133111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 61232827481) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61232827481 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 61232827481 R n hRn hbound
-- Prefix-22 exclusion, case 111112121111232222111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52525873753. (D_22-31381059609)*n <= 52525873753 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52525873753. -/
theorem prefix22_excl_111112121111232222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52525873753) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52525873753 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52525873753 R n hRn hbound
-- Prefix-22 exclusion, case 111112121121112121111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=38984817241. (D_22-31381059609)*n <= 38984817241 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38984817241. -/
theorem prefix22_excl_111112121121112121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 38984817241) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38984817241 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 38984817241 R n hRn hbound
-- Prefix-22 exclusion, case 111112121122121121241 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=47776897625. (D_22-31381059609)*n <= 47776897625 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47776897625. -/
theorem prefix22_excl_111112121122121121241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 47776897625) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47776897625 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 47776897625 R n hRn hbound
-- Prefix-22 exclusion, case 111112121213111411132 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=60368505433. (D_22-31381059609)*n <= 60368505433 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60368505433. -/
theorem prefix22_excl_111112121213111411132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 60368505433) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60368505433 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 60368505433 R n hRn hbound
-- Prefix-22 exclusion, case 111112122112121511111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=64289821273. (D_22-31381059609)*n <= 64289821273 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64289821273. -/
theorem prefix22_excl_111112122112121511111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 64289821273) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64289821273 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 64289821273 R n hRn hbound
-- Prefix-22 exclusion, case 111112122121111114421 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=58887967321. (D_22-31381059609)*n <= 58887967321 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58887967321. -/
theorem prefix22_excl_111112122121111114421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 58887967321) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58887967321 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 58887967321 R n hRn hbound
-- Prefix-22 exclusion, case 111112122133112212111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=99756446297. (D_22-31381059609)*n <= 99756446297 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99756446297. -/
theorem prefix22_excl_111112122133112212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 99756446297) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99756446297 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 99756446297 R n hRn hbound
-- Prefix-22 exclusion, case 111112122212121131132 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=62728925785. (D_22-31381059609)*n <= 62728925785 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62728925785. -/
theorem prefix22_excl_111112122212121131132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 62728925785) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62728925785 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 62728925785 R n hRn hbound
-- Prefix-22 exclusion, case 111112122221111131222 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=56220185177. (D_22-31381059609)*n <= 56220185177 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56220185177. -/
theorem prefix22_excl_111112122221111131222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 56220185177) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56220185177 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 56220185177 R n hRn hbound
-- Prefix-22 exclusion, case 111112123111111111115 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=46816658009. (D_22-31381059609)*n <= 46816658009 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46816658009. -/
theorem prefix22_excl_111112123111111111115 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 46816658009) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46816658009 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 46816658009 R n hRn hbound
-- Prefix-22 exclusion, case 111112123123111111241 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=85537653337. (D_22-31381059609)*n <= 85537653337 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>85537653337. -/
theorem prefix22_excl_111112123123111111241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 85537653337) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 85537653337 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 85537653337 R n hRn hbound
-- Prefix-22 exclusion, case 111112124113111211114 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=91459805785. (D_22-31381059609)*n <= 91459805785 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>91459805785. -/
theorem prefix22_excl_111112124113111211114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 91459805785) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 91459805785 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 91459805785 R n hRn hbound
-- Prefix-22 exclusion, case 111112131111122112213 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45343153753. (D_22-31381059609)*n <= 45343153753 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45343153753. -/
theorem prefix22_excl_111112131111122112213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45343153753) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45343153753 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45343153753 R n hRn hbound
-- Prefix-22 exclusion, case 111112131131311221211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=82890972761. (D_22-31381059609)*n <= 82890972761 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82890972761. -/
theorem prefix22_excl_111112131131311221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 82890972761) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82890972761 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 82890972761 R n hRn hbound
-- Prefix-22 exclusion, case 111112131141121122121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=78728584793. (D_22-31381059609)*n <= 78728584793 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78728584793. -/
theorem prefix22_excl_111112131141121122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 78728584793) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78728584793 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 78728584793 R n hRn hbound
-- Prefix-22 exclusion, case 111112131211211123111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=52438482521. (D_22-31381059609)*n <= 52438482521 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52438482521. -/
theorem prefix22_excl_111112131211211123111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 52438482521) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52438482521 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 52438482521 R n hRn hbound
-- Prefix-22 exclusion, case 111112131214111121111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=75928223321. (D_22-31381059609)*n <= 75928223321 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75928223321. -/
theorem prefix22_excl_111112131214111121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 75928223321) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75928223321 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 75928223321 R n hRn hbound
-- Prefix-22 exclusion, case 111112141111211212121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=56880096857. (D_22-31381059609)*n <= 56880096857 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56880096857. -/
theorem prefix22_excl_111112141111211212121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 56880096857) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56880096857 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 56880096857 R n hRn hbound
-- Prefix-22 exclusion, case 111112211111111132111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=38397096793. (D_22-31381059609)*n <= 38397096793 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38397096793. -/
theorem prefix22_excl_111112211111111132111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 38397096793) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38397096793 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 38397096793 R n hRn hbound
-- Prefix-22 exclusion, case 111112211111121111132 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=38398735193. (D_22-31381059609)*n <= 38398735193 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38398735193. -/
theorem prefix22_excl_111112211111121111132 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 38398735193) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38398735193 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 38398735193 R n hRn hbound
-- Prefix-22 exclusion, case 111112211111212211341 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=45311767385. (D_22-31381059609)*n <= 45311767385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45311767385. -/
theorem prefix22_excl_111112211111212211341 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 45311767385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45311767385 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 45311767385 R n hRn hbound
-- Prefix-22 exclusion, case 111112211121121221123 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42776564569. (D_22-31381059609)*n <= 42776564569 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42776564569. -/
theorem prefix22_excl_111112211121121221123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42776564569) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42776564569 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42776564569 R n hRn hbound
-- Prefix-22 exclusion, case 111112211212212113121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=51139494745. (D_22-31381059609)*n <= 51139494745 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51139494745. -/
theorem prefix22_excl_111112211212212113121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 51139494745) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51139494745 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 51139494745 R n hRn hbound
-- Prefix-22 exclusion, case 111112211311142111111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=64478405465. (D_22-31381059609)*n <= 64478405465 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64478405465. -/
theorem prefix22_excl_111112211311142111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 64478405465) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64478405465 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 64478405465 R n hRn hbound
-- Prefix-22 exclusion, case 111112212112411112141 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=72108100441. (D_22-31381059609)*n <= 72108100441 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72108100441. -/
theorem prefix22_excl_111112212112411112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 72108100441) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72108100441 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 72108100441 R n hRn hbound
-- Prefix-22 exclusion, case 111112212121211111311 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=47378893657. (D_22-31381059609)*n <= 47378893657 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47378893657. -/
theorem prefix22_excl_111112212121211111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 47378893657) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47378893657 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 47378893657 R n hRn hbound
-- Prefix-22 exclusion, case 111112212211111224211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59677207385. (D_22-31381059609)*n <= 59677207385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59677207385. -/
theorem prefix22_excl_111112212211111224211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59677207385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59677207385 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59677207385 R n hRn hbound
-- Prefix-22 exclusion, case 111112213111211141112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=56782420825. (D_22-31381059609)*n <= 56782420825 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56782420825. -/
theorem prefix22_excl_111112213111211141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 56782420825) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56782420825 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 56782420825 R n hRn hbound
-- Prefix-22 exclusion, case 111112213211113111111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=62654856025. (D_22-31381059609)*n <= 62654856025 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62654856025. -/
theorem prefix22_excl_111112213211113111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 62654856025) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62654856025 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 62654856025 R n hRn hbound
-- Prefix-22 exclusion, case 111112221222131212121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=105420207961. (D_22-31381059609)*n <= 105420207961 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>105420207961. -/
theorem prefix22_excl_111112221222131212121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 105420207961) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 105420207961 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 105420207961 R n hRn hbound
-- Prefix-22 exclusion, case 111112222113112122131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=80851715929. (D_22-31381059609)*n <= 80851715929 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80851715929. -/
theorem prefix22_excl_111112222113112122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 80851715929) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80851715929 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 80851715929 R n hRn hbound
-- Prefix-22 exclusion, case 111112231131111112411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=79664471897. (D_22-31381059609)*n <= 79664471897 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79664471897. -/
theorem prefix22_excl_111112231131111112411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 79664471897) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79664471897 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 79664471897 R n hRn hbound
-- Prefix-22 exclusion, case 111112231213111113112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=91508776793. (D_22-31381059609)*n <= 91508776793 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>91508776793. -/
theorem prefix22_excl_111112231213111113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 91508776793) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 91508776793 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 91508776793 R n hRn hbound
-- Prefix-22 exclusion, case 111112232121111121221 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=81291657049. (D_22-31381059609)*n <= 81291657049 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81291657049. -/
theorem prefix22_excl_111112232121111121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 81291657049) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81291657049 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 81291657049 R n hRn hbound
-- Prefix-22 exclusion, case 111112311111122311121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=51883280729. (D_22-31381059609)*n <= 51883280729 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51883280729. -/
theorem prefix22_excl_111112311111122311121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 51883280729) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51883280729 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 51883280729 R n hRn hbound
-- Prefix-22 exclusion, case 111112311111211322212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=56045668697. (D_22-31381059609)*n <= 56045668697 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56045668697. -/
theorem prefix22_excl_111112311111211322212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 56045668697) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56045668697 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 56045668697 R n hRn hbound
-- Prefix-22 exclusion, case 111112311112312121322 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=79734278489. (D_22-31381059609)*n <= 79734278489 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79734278489. -/
theorem prefix22_excl_111112311112312121322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 79734278489) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79734278489 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 79734278489 R n hRn hbound
-- Prefix-22 exclusion, case 111112311211112132311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=63008418137. (D_22-31381059609)*n <= 63008418137 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63008418137. -/
theorem prefix22_excl_111112311211112132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 63008418137) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63008418137 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 63008418137 R n hRn hbound
-- Prefix-22 exclusion, case 111112312111221123211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=70851049817. (D_22-31381059609)*n <= 70851049817 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70851049817. -/
theorem prefix22_excl_111112312111221123211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 70851049817) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70851049817 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 70851049817 R n hRn hbound
-- Prefix-22 exclusion, case 111112321111112221115 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=63155065177. (D_22-31381059609)*n <= 63155065177 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63155065177. -/
theorem prefix22_excl_111112321111112221115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 63155065177) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63155065177 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 63155065177 R n hRn hbound
-- Prefix-22 exclusion, case 111112411111231111231 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=77513471321. (D_22-31381059609)*n <= 77513471321 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77513471321. -/
theorem prefix22_excl_111112411111231111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 77513471321) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77513471321 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 77513471321 R n hRn hbound
-- Prefix-22 exclusion, case 111112411211122311212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=100028904793. (D_22-31381059609)*n <= 100028904793 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>100028904793. -/
theorem prefix22_excl_111112411211122311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 100028904793) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 100028904793 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 100028904793 R n hRn hbound
-- Prefix-22 exclusion, case 111113111111121125111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=44353153241. (D_22-31381059609)*n <= 44353153241 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44353153241. -/
theorem prefix22_excl_111113111111121125111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 44353153241) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44353153241 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 44353153241 R n hRn hbound
-- Prefix-22 exclusion, case 111113111111212111111 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=40797202649. (D_22-31381059609)*n <= 40797202649 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40797202649. -/
theorem prefix22_excl_111113111111212111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 40797202649) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40797202649 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 40797202649 R n hRn hbound
-- Prefix-22 exclusion, case 111113111113131111412 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=52976232665. (D_22-31381059609)*n <= 52976232665 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52976232665. -/
theorem prefix22_excl_111113111113131111412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 52976232665) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52976232665 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 52976232665 R n hRn hbound
-- Prefix-22 exclusion, case 111113111121212411123 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=57725208793. (D_22-31381059609)*n <= 57725208793 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57725208793. -/
theorem prefix22_excl_111113111121212411123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 57725208793) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57725208793 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 57725208793 R n hRn hbound
-- Prefix-22 exclusion, case 111113111211111113113 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=42399529177. (D_22-31381059609)*n <= 42399529177 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42399529177. -/
theorem prefix22_excl_111113111211111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 42399529177) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42399529177 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 42399529177 R n hRn hbound
-- Prefix-22 exclusion, case 111113111211221511122 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=70449395929. (D_22-31381059609)*n <= 70449395929 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70449395929. -/
theorem prefix22_excl_111113111211221511122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 70449395929) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70449395929 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 70449395929 R n hRn hbound
-- Prefix-22 exclusion, case 111113111223112112122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=64981252313. (D_22-31381059609)*n <= 64981252313 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64981252313. -/
theorem prefix22_excl_111113111223112112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 64981252313) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64981252313 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 64981252313 R n hRn hbound
-- Prefix-22 exclusion, case 111113111311131211241 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=64527243481. (D_22-31381059609)*n <= 64527243481 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64527243481. -/
theorem prefix22_excl_111113111311131211241 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 64527243481) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64527243481 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 64527243481 R n hRn hbound
-- Prefix-22 exclusion, case 111113112111212111124 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=46320845017. (D_22-31381059609)*n <= 46320845017 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46320845017. -/
theorem prefix22_excl_111113112111212111124 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 46320845017) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46320845017 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 46320845017 R n hRn hbound
-- Prefix-22 exclusion, case 111113112211111113511 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57578561753. (D_22-31381059609)*n <= 57578561753 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57578561753. -/
theorem prefix22_excl_111113112211111113511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57578561753) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57578561753 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57578561753 R n hRn hbound
-- Prefix-22 exclusion, case 111113112223112121121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=94152073433. (D_22-31381059609)*n <= 94152073433 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>94152073433. -/
theorem prefix22_excl_111113112223112121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 94152073433) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 94152073433 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 94152073433 R n hRn hbound
-- Prefix-22 exclusion, case 111113113111212111211 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=54683775193. (D_22-31381059609)*n <= 54683775193 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54683775193. -/
theorem prefix22_excl_111113113111212111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 54683775193) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54683775193 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 54683775193 R n hRn hbound
-- Prefix-22 exclusion, case 111113121111111131243 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=51062787289. (D_22-31381059609)*n <= 51062787289 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51062787289. -/
theorem prefix22_excl_111113121111111131243 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 51062787289) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51062787289 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 51062787289 R n hRn hbound
-- Prefix-22 exclusion, case 111113121111223123112 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=72670203097. (D_22-31381059609)*n <= 72670203097 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72670203097. -/
theorem prefix22_excl_111113121111223123112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 72670203097) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72670203097 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 72670203097 R n hRn hbound
-- Prefix-22 exclusion, case 111113121212212211311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=75205405913. (D_22-31381059609)*n <= 75205405913 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75205405913. -/
theorem prefix22_excl_111113121212212211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 75205405913) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75205405913 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 75205405913 R n hRn hbound
-- Prefix-22 exclusion, case 111113121231121111221 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=75271695577. (D_22-31381059609)*n <= 75271695577 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75271695577. -/
theorem prefix22_excl_111113121231121111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 75271695577) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75271695577 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 75271695577 R n hRn hbound
-- Prefix-22 exclusion, case 111113211211113112231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=60909772505. (D_22-31381059609)*n <= 60909772505 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60909772505. -/
theorem prefix22_excl_111113211211113112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 60909772505) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60909772505 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 60909772505 R n hRn hbound
-- Prefix-22 exclusion, case 111113221111114111111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=64277645017. (D_22-31381059609)*n <= 64277645017 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64277645017. -/
theorem prefix22_excl_111113221111114111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 64277645017) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64277645017 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 64277645017 R n hRn hbound
-- Prefix-22 exclusion, case 111113221212113112222 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=105046689497. (D_22-31381059609)*n <= 105046689497 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>105046689497. -/
theorem prefix22_excl_111113221212113112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 105046689497) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 105046689497 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 105046689497 R n hRn hbound
-- Prefix-22 exclusion, case 111113311111221122131 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=75414825689. (D_22-31381059609)*n <= 75414825689 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75414825689. -/
theorem prefix22_excl_111113311111221122131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 75414825689) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75414825689 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 75414825689 R n hRn hbound
-- Prefix-22 exclusion, case 111114111112122113411 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=77468150233. (D_22-31381059609)*n <= 77468150233 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77468150233. -/
theorem prefix22_excl_111114111112122113411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 77468150233) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77468150233 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 77468150233 R n hRn hbound
-- Prefix-22 exclusion, case 111114121111113213112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=74038997465. (D_22-31381059609)*n <= 74038997465 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>74038997465. -/
theorem prefix22_excl_111114121111113213112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 74038997465) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74038997465 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 74038997465 R n hRn hbound
-- Prefix-22 exclusion, case 111114121121112311212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=80282579417. (D_22-31381059609)*n <= 80282579417 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80282579417. -/
theorem prefix22_excl_111114121121112311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 80282579417) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80282579417 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 80282579417 R n hRn hbound
-- Prefix-22 exclusion, case 111114121212111113114 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=83669529049. (D_22-31381059609)*n <= 83669529049 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83669529049. -/
theorem prefix22_excl_111114121212111113114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 83669529049) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83669529049 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 83669529049 R n hRn hbound
-- Prefix-22 exclusion, case 111121111111111124351 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=47060201593. (D_22-31381059609)*n <= 47060201593 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47060201593. -/
theorem prefix22_excl_111121111111111124351 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 47060201593) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47060201593 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 47060201593 R n hRn hbound
-- Prefix-22 exclusion, case 111121111111121125111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=37867106425. (D_22-31381059609)*n <= 37867106425 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>37867106425. -/
theorem prefix22_excl_111121111111121125111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 37867106425) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 37867106425 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 37867106425 R n hRn hbound
-- Prefix-22 exclusion, case 111121111111212111111 with a22>=12 (run 719): P_22=31381059609, D_22=2^(24+a)>=68719476736, S_22=36089131129. (D_22-31381059609)*n <= 36089131129 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36089131129. -/
theorem prefix22_excl_111121111111212111111 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 31381059609) * n <= 36089131129) := by
  have hD : (68719476736 : Nat) <= 2 ^ (24 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 24 + a)
  have hd : 37338417127 <= 2 ^ (24 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (24 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36089131129 < (2 ^ (24 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (24 + a)) 36089131129 R n hRn hbound
-- Prefix-22 exclusion, case 111121111112212114111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=39056855161. (D_22-31381059609)*n <= 39056855161 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>39056855161. -/
theorem prefix22_excl_111121111112212114111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 39056855161) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 39056855161 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 39056855161 R n hRn hbound
-- Prefix-22 exclusion, case 111121111113131111412 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42178646137. (D_22-31381059609)*n <= 42178646137 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42178646137. -/
theorem prefix22_excl_111121111113131111412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42178646137) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42178646137 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42178646137 R n hRn hbound
-- Prefix-22 exclusion, case 111121111121121116113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=42471940217. (D_22-31381059609)*n <= 42471940217 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42471940217. -/
theorem prefix22_excl_111121111121121116113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 42471940217) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42471940217 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 42471940217 R n hRn hbound
-- Prefix-22 exclusion, case 111121111121212411123 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=44553134201. (D_22-31381059609)*n <= 44553134201 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44553134201. -/
theorem prefix22_excl_111121111121212411123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 44553134201) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44553134201 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 44553134201 R n hRn hbound
-- Prefix-22 exclusion, case 111121111121311132131 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42538229881. (D_22-31381059609)*n <= 42538229881 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42538229881. -/
theorem prefix22_excl_111121111121311132131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42538229881) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42538229881 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42538229881 R n hRn hbound
-- Prefix-22 exclusion, case 111121111131121311213 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=42017931385. (D_22-31381059609)*n <= 42017931385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42017931385. -/
theorem prefix22_excl_111121111131121311213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 42017931385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42017931385 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 42017931385 R n hRn hbound
-- Prefix-22 exclusion, case 111121111141211143111 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=62319591545. (D_22-31381059609)*n <= 62319591545 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62319591545. -/
theorem prefix22_excl_111121111141211143111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 62319591545) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62319591545 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 62319591545 R n hRn hbound
-- Prefix-22 exclusion, case 111121111211111113113 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=36890294393. (D_22-31381059609)*n <= 36890294393 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>36890294393. -/
theorem prefix22_excl_111121111211111113113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 36890294393) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 36890294393 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 36890294393 R n hRn hbound
-- Prefix-22 exclusion, case 111121111211142112212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44539066489. (D_22-31381059609)*n <= 44539066489 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44539066489. -/
theorem prefix22_excl_111121111211142112212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44539066489) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44539066489 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44539066489 R n hRn hbound
-- Prefix-22 exclusion, case 111121111211221511122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=50915227769. (D_22-31381059609)*n <= 50915227769 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50915227769. -/
theorem prefix22_excl_111121111211221511122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 50915227769) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50915227769 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 50915227769 R n hRn hbound
-- Prefix-22 exclusion, case 111121111212211211213 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=40210954361. (D_22-31381059609)*n <= 40210954361 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40210954361. -/
theorem prefix22_excl_111121111212211211213 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 40210954361) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40210954361 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 40210954361 R n hRn hbound
-- Prefix-22 exclusion, case 111121111215131112121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=77725628537. (D_22-31381059609)*n <= 77725628537 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77725628537. -/
theorem prefix22_excl_111121111215131112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 77725628537) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77725628537 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 77725628537 R n hRn hbound
-- Prefix-22 exclusion, case 111121111222111112112 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=40260671609. (D_22-31381059609)*n <= 40260671609 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40260671609. -/
theorem prefix22_excl_111121111222111112112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 40260671609) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40260671609 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 40260671609 R n hRn hbound
-- Prefix-22 exclusion, case 111121111223112112122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=48181155961. (D_22-31381059609)*n <= 48181155961 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48181155961. -/
theorem prefix22_excl_111121111223112112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 48181155961) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48181155961 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 48181155961 R n hRn hbound
-- Prefix-22 exclusion, case 111121111232211141111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=62106654841. (D_22-31381059609)*n <= 62106654841 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62106654841. -/
theorem prefix22_excl_111121111232211141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 62106654841) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62106654841 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 62106654841 R n hRn hbound
-- Prefix-22 exclusion, case 111121111311131211241 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=47954151545. (D_22-31381059609)*n <= 47954151545 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47954151545. -/
theorem prefix22_excl_111121111311131211241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 47954151545) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47954151545 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 47954151545 R n hRn hbound
-- Prefix-22 exclusion, case 111121111411311112122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52901996665. (D_22-31381059609)*n <= 52901996665 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52901996665. -/
theorem prefix22_excl_111121111411311112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52901996665) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52901996665 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52901996665 R n hRn hbound
-- Prefix-22 exclusion, case 111121112111121123121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=38917241977. (D_22-31381059609)*n <= 38917241977 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38917241977. -/
theorem prefix22_excl_111121112111121123121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 38917241977) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38917241977 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 38917241977 R n hRn hbound
-- Prefix-22 exclusion, case 111121112111212111124 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=38850952313. (D_22-31381059609)*n <= 38850952313 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38850952313. -/
theorem prefix22_excl_111121112111212111124 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 38850952313) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38850952313 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 38850952313 R n hRn hbound
-- Prefix-22 exclusion, case 111121112113131113211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=50761546873. (D_22-31381059609)*n <= 50761546873 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50761546873. -/
theorem prefix22_excl_111121112113131113211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 50761546873) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50761546873 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 50761546873 R n hRn hbound
-- Prefix-22 exclusion, case 111121112121121113113 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=40610716793. (D_22-31381059609)*n <= 40610716793 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40610716793. -/
theorem prefix22_excl_111121112121121113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 40610716793) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40610716793 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 40610716793 R n hRn hbound
-- Prefix-22 exclusion, case 111121112121212512112 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=72690392185. (D_22-31381059609)*n <= 72690392185 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72690392185. -/
theorem prefix22_excl_111121112121212512112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 72690392185) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72690392185 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 72690392185 R n hRn hbound
-- Prefix-22 exclusion, case 111121112141211122112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=56683699321. (D_22-31381059609)*n <= 56683699321 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56683699321. -/
theorem prefix22_excl_111121112141211122112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 56683699321) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56683699321 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 56683699321 R n hRn hbound
-- Prefix-22 exclusion, case 111121112211111113511 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44479810681. (D_22-31381059609)*n <= 44479810681 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44479810681. -/
theorem prefix22_excl_111121112211111113511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44479810681) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44479810681 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44479810681 R n hRn hbound
-- Prefix-22 exclusion, case 111121112223112121121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=62766566521. (D_22-31381059609)*n <= 62766566521 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62766566521. -/
theorem prefix22_excl_111121112223112121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 62766566521) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62766566521 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 62766566521 R n hRn hbound
-- Prefix-22 exclusion, case 111121113111212111211 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=43032417401. (D_22-31381059609)*n <= 43032417401 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43032417401. -/
theorem prefix22_excl_111121113111212111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 43032417401) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43032417401 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 43032417401 R n hRn hbound
-- Prefix-22 exclusion, case 111121114211111112112 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=56194040953. (D_22-31381059609)*n <= 56194040953 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56194040953. -/
theorem prefix22_excl_111121114211111112112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 56194040953) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56194040953 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 56194040953 R n hRn hbound
-- Prefix-22 exclusion, case 111121121111111131243 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=41221923449. (D_22-31381059609)*n <= 41221923449 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41221923449. -/
theorem prefix22_excl_111121121111111131243 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 41221923449) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41221923449 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 41221923449 R n hRn hbound
-- Prefix-22 exclusion, case 111121121111223123112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=52025631353. (D_22-31381059609)*n <= 52025631353 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52025631353. -/
theorem prefix22_excl_111121121111223123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 52025631353) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52025631353 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 52025631353 R n hRn hbound
-- Prefix-22 exclusion, case 111121121113412111311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=74673644153. (D_22-31381059609)*n <= 74673644153 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>74673644153. -/
theorem prefix22_excl_111121121113412111311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 74673644153) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74673644153 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 74673644153 R n hRn hbound
-- Prefix-22 exclusion, case 111121121121313111115 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=53652816505. (D_22-31381059609)*n <= 53652816505 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53652816505. -/
theorem prefix22_excl_111121121121313111115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 53652816505) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53652816505 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 53652816505 R n hRn hbound
-- Prefix-22 exclusion, case 111121121122112111412 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45129171577. (D_22-31381059609)*n <= 45129171577 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45129171577. -/
theorem prefix22_excl_111121121122112111412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45129171577) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45129171577 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45129171577 R n hRn hbound
-- Prefix-22 exclusion, case 111121121212212211311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=53293232761. (D_22-31381059609)*n <= 53293232761 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53293232761. -/
theorem prefix22_excl_111121121212212211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 53293232761) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53293232761 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 53293232761 R n hRn hbound
-- Prefix-22 exclusion, case 111121121231121111221 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=53326377593. (D_22-31381059609)*n <= 53326377593 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53326377593. -/
theorem prefix22_excl_111121121231121111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 53326377593) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53326377593 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 53326377593 R n hRn hbound
-- Prefix-22 exclusion, case 111121121311411121121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=66897302137. (D_22-31381059609)*n <= 66897302137 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66897302137. -/
theorem prefix22_excl_111121121311411121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 66897302137) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66897302137 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 66897302137 R n hRn hbound
-- Prefix-22 exclusion, case 111121122111312121512 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=72313223801. (D_22-31381059609)*n <= 72313223801 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72313223801. -/
theorem prefix22_excl_111121122111312121512 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 72313223801) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72313223801 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 72313223801 R n hRn hbound
-- Prefix-22 exclusion, case 111121122112112211242 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=53052160633. (D_22-31381059609)*n <= 53052160633 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53052160633. -/
theorem prefix22_excl_111121122112112211242 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 53052160633) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53052160633 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 53052160633 R n hRn hbound
-- Prefix-22 exclusion, case 111121131122111112141 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52392248953. (D_22-31381059609)*n <= 52392248953 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52392248953. -/
theorem prefix22_excl_111121131122111112141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52392248953) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52392248953 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52392248953 R n hRn hbound
-- Prefix-22 exclusion, case 111121132111331111111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=76695582329. (D_22-31381059609)*n <= 76695582329 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76695582329. -/
theorem prefix22_excl_111121132111331111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 76695582329) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76695582329 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 76695582329 R n hRn hbound
-- Prefix-22 exclusion, case 111121132112111121111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=54011147897. (D_22-31381059609)*n <= 54011147897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54011147897. -/
theorem prefix22_excl_111121132112111121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 54011147897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54011147897 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 54011147897 R n hRn hbound
-- Prefix-22 exclusion, case 111121141122122122112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=99130658425. (D_22-31381059609)*n <= 99130658425 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99130658425. -/
theorem prefix22_excl_111121141122122122112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 99130658425) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99130658425 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 99130658425 R n hRn hbound
-- Prefix-22 exclusion, case 111121211112322221112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=65245764473. (D_22-31381059609)*n <= 65245764473 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65245764473. -/
theorem prefix22_excl_111121211112322221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 65245764473) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65245764473 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 65245764473 R n hRn hbound
-- Prefix-22 exclusion, case 111121211113111323111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52427152249. (D_22-31381059609)*n <= 52427152249 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52427152249. -/
theorem prefix22_excl_111121211113111323111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52427152249) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52427152249 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52427152249 R n hRn hbound
-- Prefix-22 exclusion, case 111121211141112111111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=51369982841. (D_22-31381059609)*n <= 51369982841 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51369982841. -/
theorem prefix22_excl_111121211141112111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 51369982841) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51369982841 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 51369982841 R n hRn hbound
-- Prefix-22 exclusion, case 111121211211113112231 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=46145416057. (D_22-31381059609)*n <= 46145416057 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46145416057. -/
theorem prefix22_excl_111121211211113112231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 46145416057) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46145416057 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 46145416057 R n hRn hbound
-- Prefix-22 exclusion, case 111121211221211212411 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58122300281. (D_22-31381059609)*n <= 58122300281 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58122300281. -/
theorem prefix22_excl_111121211221211212411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58122300281) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58122300281 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58122300281 R n hRn hbound
-- Prefix-22 exclusion, case 111121211312111412312 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=83172936569. (D_22-31381059609)*n <= 83172936569 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83172936569. -/
theorem prefix22_excl_111121211312111412312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 83172936569) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83172936569 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 83172936569 R n hRn hbound
-- Prefix-22 exclusion, case 111121212111131111115 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45904343929. (D_22-31381059609)*n <= 45904343929 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45904343929. -/
theorem prefix22_excl_111121212111131111115 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45904343929) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45904343929 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45904343929 R n hRn hbound
-- Prefix-22 exclusion, case 111121212131114111322 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=83452162937. (D_22-31381059609)*n <= 83452162937 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83452162937. -/
theorem prefix22_excl_111121212131114111322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 83452162937) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83452162937 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 83452162937 R n hRn hbound
-- Prefix-22 exclusion, case 111121213121113121123 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=69233369977. (D_22-31381059609)*n <= 69233369977 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69233369977. -/
theorem prefix22_excl_111121213121113121123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 69233369977) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69233369977 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 69233369977 R n hRn hbound
-- Prefix-22 exclusion, case 111121221111114111111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=47829352313. (D_22-31381059609)*n <= 47829352313 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47829352313. -/
theorem prefix22_excl_111121221111114111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 47829352313) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47829352313 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 47829352313 R n hRn hbound
-- Prefix-22 exclusion, case 111121221111212411221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=61383704441. (D_22-31381059609)*n <= 61383704441 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61383704441. -/
theorem prefix22_excl_111121221111212411221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 61383704441) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61383704441 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 61383704441 R n hRn hbound
-- Prefix-22 exclusion, case 111121221212113112222 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=68213874553. (D_22-31381059609)*n <= 68213874553 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>68213874553. -/
theorem prefix22_excl_111121221212113112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 68213874553) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 68213874553 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 68213874553 R n hRn hbound
-- Prefix-22 exclusion, case 111121222211111312222 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=72934715257. (D_22-31381059609)*n <= 72934715257 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72934715257. -/
theorem prefix22_excl_111121222211111312222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 72934715257) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72934715257 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 72934715257 R n hRn hbound
-- Prefix-22 exclusion, case 111121231111111111152 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=55608199033. (D_22-31381059609)*n <= 55608199033 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55608199033. -/
theorem prefix22_excl_111121231111111111152 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 55608199033) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55608199033 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 55608199033 R n hRn hbound
-- Prefix-22 exclusion, case 111121311111221122131 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=53397942649. (D_22-31381059609)*n <= 53397942649 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53397942649. -/
theorem prefix22_excl_111121311111221122131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 53397942649) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53397942649 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 53397942649 R n hRn hbound
-- Prefix-22 exclusion, case 111121311112211111111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=50914095481. (D_22-31381059609)*n <= 50914095481 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50914095481. -/
theorem prefix22_excl_111121311112211111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 50914095481) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50914095481 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 50914095481 R n hRn hbound
-- Prefix-22 exclusion, case 111121311121322112131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=84569600377. (D_22-31381059609)*n <= 84569600377 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84569600377. -/
theorem prefix22_excl_111121311121322112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 84569600377) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84569600377 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 84569600377 R n hRn hbound
-- Prefix-22 exclusion, case 111121311313112212111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=110793412985. (D_22-31381059609)*n <= 110793412985 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>110793412985. -/
theorem prefix22_excl_111121311313112212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 110793412985) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 110793412985 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 110793412985 R n hRn hbound
-- Prefix-22 exclusion, case 111121321111131121212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=64802306425. (D_22-31381059609)*n <= 64802306425 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64802306425. -/
theorem prefix22_excl_111121321111131121212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 64802306425) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64802306425 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 64802306425 R n hRn hbound
-- Prefix-22 exclusion, case 111121411113121122121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=89765551481. (D_22-31381059609)*n <= 89765551481 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>89765551481. -/
theorem prefix22_excl_111121411113121122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 89765551481) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 89765551481 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 89765551481 R n hRn hbound
-- Prefix-22 exclusion, case 111122111111123112111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=43584475385. (D_22-31381059609)*n <= 43584475385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43584475385. -/
theorem prefix22_excl_111122111111123112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 43584475385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43584475385 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 43584475385 R n hRn hbound
-- Prefix-22 exclusion, case 111122111111211111322 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=42176008441. (D_22-31381059609)*n <= 42176008441 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42176008441. -/
theorem prefix22_excl_111122111111211111322 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 42176008441) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42176008441 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 42176008441 R n hRn hbound
-- Prefix-22 exclusion, case 111122111112122113411 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=54424604921. (D_22-31381059609)*n <= 54424604921 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54424604921. -/
theorem prefix22_excl_111122111112122113411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 54424604921) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54424604921 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 54424604921 R n hRn hbound
-- Prefix-22 exclusion, case 111122111121231313111 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=70109868281. (D_22-31381059609)*n <= 70109868281 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70109868281. -/
theorem prefix22_excl_111122111121231313111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 70109868281) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70109868281 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 70109868281 R n hRn hbound
-- Prefix-22 exclusion, case 111122111122221112121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=51922546937. (D_22-31381059609)*n <= 51922546937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51922546937. -/
theorem prefix22_excl_111122111122221112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 51922546937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51922546937 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 51922546937 R n hRn hbound
-- Prefix-22 exclusion, case 111122111214211111122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=67735380217. (D_22-31381059609)*n <= 67735380217 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67735380217. -/
theorem prefix22_excl_111122111214211111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 67735380217) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67735380217 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 67735380217 R n hRn hbound
-- Prefix-22 exclusion, case 111122111321121113133 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=70270583033. (D_22-31381059609)*n <= 70270583033 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70270583033. -/
theorem prefix22_excl_111122111321121113133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 70270583033) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70270583033 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 70270583033 R n hRn hbound
-- Prefix-22 exclusion, case 111122113111421111112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=82100820217. (D_22-31381059609)*n <= 82100820217 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82100820217. -/
theorem prefix22_excl_111122113111421111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 82100820217) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82100820217 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 82100820217 R n hRn hbound
-- Prefix-22 exclusion, case 111122121111113213112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52710028537. (D_22-31381059609)*n <= 52710028537 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52710028537. -/
theorem prefix22_excl_111122121111113213112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52710028537) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52710028537 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52710028537 R n hRn hbound
-- Prefix-22 exclusion, case 111122121121112311212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=55831819513. (D_22-31381059609)*n <= 55831819513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55831819513. -/
theorem prefix22_excl_111122121121112311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 55831819513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55831819513 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 55831819513 R n hRn hbound
-- Prefix-22 exclusion, case 111122121124111121411 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=96766588153. (D_22-31381059609)*n <= 96766588153 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>96766588153. -/
theorem prefix22_excl_111122121124111121411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 96766588153) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 96766588153 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 96766588153 R n hRn hbound
-- Prefix-22 exclusion, case 111122121212111113114 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57525294329. (D_22-31381059609)*n <= 57525294329 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57525294329. -/
theorem prefix22_excl_111122121212111113114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57525294329) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57525294329 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57525294329 R n hRn hbound
-- Prefix-22 exclusion, case 111122121321221111212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=97220596985. (D_22-31381059609)*n <= 97220596985 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97220596985. -/
theorem prefix22_excl_111122121321221111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 97220596985) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97220596985 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 97220596985 R n hRn hbound
-- Prefix-22 exclusion, case 111122122111112242112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=78120248569. (D_22-31381059609)*n <= 78120248569 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78120248569. -/
theorem prefix22_excl_111122122111112242112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 78120248569) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78120248569 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 78120248569 R n hRn hbound
-- Prefix-22 exclusion, case 111122131112111411121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=70556843257. (D_22-31381059609)*n <= 70556843257 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70556843257. -/
theorem prefix22_excl_111122131112111411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 70556843257) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70556843257 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 70556843257 R n hRn hbound
-- Prefix-22 exclusion, case 111122132111131111111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(28+a)>=137438953472, S_22=78560189689. (D_22-31381059609)*n <= 78560189689 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78560189689. -/
theorem prefix22_excl_111122132111131111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 78560189689) := by
  have hD : (137438953472 : Nat) <= 2 ^ (28 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 28 + a)
  have hd : 106057893863 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78560189689 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 78560189689 R n hRn hbound
-- Prefix-22 exclusion, case 111122211111222141123 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=74921617145. (D_22-31381059609)*n <= 74921617145 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>74921617145. -/
theorem prefix22_excl_111122211111222141123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 74921617145) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74921617145 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 74921617145 R n hRn hbound
-- Prefix-22 exclusion, case 111122211121311211111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=61532989177. (D_22-31381059609)*n <= 61532989177 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61532989177. -/
theorem prefix22_excl_111122211121311211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 61532989177) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61532989177 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 61532989177 R n hRn hbound
-- Prefix-22 exclusion, case 111122211211141211121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=71146948345. (D_22-31381059609)*n <= 71146948345 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71146948345. -/
theorem prefix22_excl_111122211211141211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 71146948345) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71146948345 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 71146948345 R n hRn hbound
-- Prefix-22 exclusion, case 111122211222111312112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=79803172601. (D_22-31381059609)*n <= 79803172601 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79803172601. -/
theorem prefix22_excl_111122211222111312112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 79803172601) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79803172601 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 79803172601 R n hRn hbound
-- Prefix-22 exclusion, case 111122221131121221311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=109882011385. (D_22-31381059609)*n <= 109882011385 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>109882011385. -/
theorem prefix22_excl_111122221131121221311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 109882011385) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 109882011385 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 109882011385 R n hRn hbound
-- Prefix-22 exclusion, case 111122222121121121113 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=94329327353. (D_22-31381059609)*n <= 94329327353 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>94329327353. -/
theorem prefix22_excl_111122222121121121113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 94329327353) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 94329327353 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 94329327353 R n hRn hbound
-- Prefix-22 exclusion, case 111123111111111131113 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=52875006457. (D_22-31381059609)*n <= 52875006457 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52875006457. -/
theorem prefix22_excl_111123111111111131113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 52875006457) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52875006457 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 52875006457 R n hRn hbound
-- Prefix-22 exclusion, case 111123111112113222123 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=76967907833. (D_22-31381059609)*n <= 76967907833 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76967907833. -/
theorem prefix22_excl_111123111112113222123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 76967907833) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76967907833 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 76967907833 R n hRn hbound
-- Prefix-22 exclusion, case 111123111121121212212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=60828635641. (D_22-31381059609)*n <= 60828635641 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60828635641. -/
theorem prefix22_excl_111123111121121212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 60828635641) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60828635641 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 60828635641 R n hRn hbound
-- Prefix-22 exclusion, case 111123111231121131221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=101243105785. (D_22-31381059609)*n <= 101243105785 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>101243105785. -/
theorem prefix22_excl_111123111231121131221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 101243105785) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 101243105785 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 101243105785 R n hRn hbound
-- Prefix-22 exclusion, case 111123112111121323111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=80969581049. (D_22-31381059609)*n <= 80969581049 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80969581049. -/
theorem prefix22_excl_111123112111121323111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 80969581049) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80969581049 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 80969581049 R n hRn hbound
-- Prefix-22 exclusion, case 111123112113122122212 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=115461898745. (D_22-31381059609)*n <= 115461898745 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>115461898745. -/
theorem prefix22_excl_111123112113122122212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 115461898745) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 115461898745 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 115461898745 R n hRn hbound
-- Prefix-22 exclusion, case 111123121112211232113 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=99175979513. (D_22-31381059609)*n <= 99175979513 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99175979513. -/
theorem prefix22_excl_111123121112211232113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 99175979513) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99175979513 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 99175979513 R n hRn hbound
-- Prefix-22 exclusion, case 111123211111122211151 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=83337035257. (D_22-31381059609)*n <= 83337035257 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83337035257. -/
theorem prefix22_excl_111123211111122211151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 83337035257) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83337035257 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 83337035257 R n hRn hbound
-- Prefix-22 exclusion, case 111123211113112111111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(28+a)>=137438953472, S_22=82395872761. (D_22-31381059609)*n <= 82395872761 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82395872761. -/
theorem prefix22_excl_111123211113112111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 82395872761) := by
  have hD : (137438953472 : Nat) <= 2 ^ (28 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 28 + a)
  have hd : 106057893863 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82395872761 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 82395872761 R n hRn hbound
-- Prefix-22 exclusion, case 111123211122211121112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=94140743161. (D_22-31381059609)*n <= 94140743161 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>94140743161. -/
theorem prefix22_excl_111123211122211121112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 94140743161) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 94140743161 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 94140743161 R n hRn hbound
-- Prefix-22 exclusion, case 111131111111112151214 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=52383523129. (D_22-31381059609)*n <= 52383523129 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52383523129. -/
theorem prefix22_excl_111131111111112151214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 52383523129) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52383523129 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 52383523129 R n hRn hbound
-- Prefix-22 exclusion, case 111131111111211251111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=51376070969. (D_22-31381059609)*n <= 51376070969 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51376070969. -/
theorem prefix22_excl_111131111111211251111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 51376070969) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51376070969 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 51376070969 R n hRn hbound
-- Prefix-22 exclusion, case 111131111111432121111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=73792069945. (D_22-31381059609)*n <= 73792069945 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73792069945. -/
theorem prefix22_excl_111131111111432121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 73792069945) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73792069945 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 73792069945 R n hRn hbound
-- Prefix-22 exclusion, case 111131111112121111113 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=45639491897. (D_22-31381059609)*n <= 45639491897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45639491897. -/
theorem prefix22_excl_111131111112121111113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 45639491897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45639491897 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 45639491897 R n hRn hbound
-- Prefix-22 exclusion, case 111131111121111122113 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=45891354937. (D_22-31381059609)*n <= 45891354937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45891354937. -/
theorem prefix22_excl_111131111121111122113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 45891354937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45891354937 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 45891354937 R n hRn hbound
-- Prefix-22 exclusion, case 111131111211411132111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=64388542777. (D_22-31381059609)*n <= 64388542777 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64388542777. -/
theorem prefix22_excl_111131111211411132111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 64388542777) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64388542777 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 64388542777 R n hRn hbound
-- Prefix-22 exclusion, case 111131111212124111231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=75192250681. (D_22-31381059609)*n <= 75192250681 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75192250681. -/
theorem prefix22_excl_111131111212124111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 75192250681) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75192250681 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 75192250681 R n hRn hbound
-- Prefix-22 exclusion, case 111131111221111314122 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=63347945785. (D_22-31381059609)*n <= 63347945785 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63347945785. -/
theorem prefix22_excl_111131111221111314122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 63347945785) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63347945785 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 63347945785 R n hRn hbound
-- Prefix-22 exclusion, case 111131112111111131133 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=48982505785. (D_22-31381059609)*n <= 48982505785 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48982505785. -/
theorem prefix22_excl_111131112111111131133 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 48982505785) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48982505785 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 48982505785 R n hRn hbound
-- Prefix-22 exclusion, case 111131112112113231121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=68243568953. (D_22-31381059609)*n <= 68243568953 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>68243568953. -/
theorem prefix22_excl_111131112112113231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 68243568953) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 68243568953 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 68243568953 R n hRn hbound
-- Prefix-22 exclusion, case 111131112123121222211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=99481516345. (D_22-31381059609)*n <= 99481516345 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99481516345. -/
theorem prefix22_excl_111131112123121222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 99481516345) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99481516345 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 99481516345 R n hRn hbound
-- Prefix-22 exclusion, case 111131112231121121221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=83928832313. (D_22-31381059609)*n <= 83928832313 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83928832313. -/
theorem prefix22_excl_111131112231121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 83928832313) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83928832313 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 83928832313 R n hRn hbound
-- Prefix-22 exclusion, case 111131113113122111142 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=93852657977. (D_22-31381059609)*n <= 93852657977 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>93852657977. -/
theorem prefix22_excl_111131113113122111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 93852657977) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 93852657977 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 93852657977 R n hRn hbound
-- Prefix-22 exclusion, case 111131121112121111242 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=55938221369. (D_22-31381059609)*n <= 55938221369 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55938221369. -/
theorem prefix22_excl_111131121112121111242 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 55938221369) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55938221369 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 55938221369 R n hRn hbound
-- Prefix-22 exclusion, case 111131121121111124312 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=65568752953. (D_22-31381059609)*n <= 65568752953 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65568752953. -/
theorem prefix22_excl_111131121121111124312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 65568752953) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65568752953 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 65568752953 R n hRn hbound
-- Prefix-22 exclusion, case 111131121321112112114 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=83335210297. (D_22-31381059609)*n <= 83335210297 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83335210297. -/
theorem prefix22_excl_111131121321112112114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 83335210297) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83335210297 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 83335210297 R n hRn hbound
-- Prefix-22 exclusion, case 111131122111111135111 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=72824796473. (D_22-31381059609)*n <= 72824796473 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72824796473. -/
theorem prefix22_excl_111131122111111135111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 72824796473) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72824796473 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 72824796473 R n hRn hbound
-- Prefix-22 exclusion, case 111131131112121112113 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=67408874809. (D_22-31381059609)*n <= 67408874809 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67408874809. -/
theorem prefix22_excl_111131131112121112113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 67408874809) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67408874809 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 67408874809 R n hRn hbound
-- Prefix-22 exclusion, case 111131131121111121411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=69490068793. (D_22-31381059609)*n <= 69490068793 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69490068793. -/
theorem prefix22_excl_111131131121111121411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 69490068793) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69490068793 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 69490068793 R n hRn hbound
-- Prefix-22 exclusion, case 111131211112111211121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=53858039609. (D_22-31381059609)*n <= 53858039609 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53858039609. -/
theorem prefix22_excl_111131211112111211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 53858039609) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53858039609 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 53858039609 R n hRn hbound
-- Prefix-22 exclusion, case 111131211211121124312 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=85178849081. (D_22-31381059609)*n <= 85178849081 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>85178849081. -/
theorem prefix22_excl_111131211211121124312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 85178849081) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 85178849081 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 85178849081 R n hRn hbound
-- Prefix-22 exclusion, case 111131212113211131113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=92888901433. (D_22-31381059609)*n <= 92888901433 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92888901433. -/
theorem prefix22_excl_111131212113211131113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 92888901433) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92888901433 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 92888901433 R n hRn hbound
-- Prefix-22 exclusion, case 111131212122122113111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=99265062713. (D_22-31381059609)*n <= 99265062713 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99265062713. -/
theorem prefix22_excl_111131212122122113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 99265062713) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99265062713 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 99265062713 R n hRn hbound
-- Prefix-22 exclusion, case 111132111111111511231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=65296294457. (D_22-31381059609)*n <= 65296294457 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65296294457. -/
theorem prefix22_excl_111132111111111511231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 65296294457) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65296294457 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 65296294457 R n hRn hbound
-- Prefix-22 exclusion, case 111132111221211411111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=89372623417. (D_22-31381059609)*n <= 89372623417 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>89372623417. -/
theorem prefix22_excl_111132111221211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 89372623417) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 89372623417 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 89372623417 R n hRn hbound
-- Prefix-22 exclusion, case 111132111311111321231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=86051963449. (D_22-31381059609)*n <= 86051963449 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86051963449. -/
theorem prefix22_excl_111132111311111321231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 86051963449) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86051963449 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 86051963449 R n hRn hbound
-- Prefix-22 exclusion, case 111132112111131122313 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=84264063545. (D_22-31381059609)*n <= 84264063545 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84264063545. -/
theorem prefix22_excl_111132112111131122313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 84264063545) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84264063545 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 84264063545 R n hRn hbound
-- Prefix-22 exclusion, case 111132113112131121211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=113874825785. (D_22-31381059609)*n <= 113874825785 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>113874825785. -/
theorem prefix22_excl_111132113112131121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 113874825785) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 113874825785 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 113874825785 R n hRn hbound
-- Prefix-22 exclusion, case 111132121211111121121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=74387450425. (D_22-31381059609)*n <= 74387450425 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>74387450425. -/
theorem prefix22_excl_111132121211111121121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 74387450425) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74387450425 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 74387450425 R n hRn hbound
-- Prefix-22 exclusion, case 111132211111141111112 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=81262808633. (D_22-31381059609)*n <= 81262808633 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81262808633. -/
theorem prefix22_excl_111132211111141111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 81262808633) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81262808633 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 81262808633 R n hRn hbound
-- Prefix-22 exclusion, case 111132211122111211331 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=97435225657. (D_22-31381059609)*n <= 97435225657 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97435225657. -/
theorem prefix22_excl_111132211122111211331 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 97435225657) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97435225657 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 97435225657 R n hRn hbound
-- Prefix-22 exclusion, case 111211111111111243511 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=59194739881. (D_22-31381059609)*n <= 59194739881 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59194739881. -/
theorem prefix22_excl_111211111111111243511 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 59194739881) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59194739881 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 59194739881 R n hRn hbound
-- Prefix-22 exclusion, case 111211111111112151214 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=41882291369. (D_22-31381059609)*n <= 41882291369 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41882291369. -/
theorem prefix22_excl_111211111111112151214 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 41882291369) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41882291369 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 41882291369 R n hRn hbound
-- Prefix-22 exclusion, case 111211111111122111123 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=38190484649. (D_22-31381059609)*n <= 38190484649 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38190484649. -/
theorem prefix22_excl_111211111111122111123 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 38190484649) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38190484649 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 38190484649 R n hRn hbound
-- Prefix-22 exclusion, case 111211111111211251111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=41378565289. (D_22-31381059609)*n <= 41378565289 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41378565289. -/
theorem prefix22_excl_111211111111211251111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 41378565289) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41378565289 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 41378565289 R n hRn hbound
-- Prefix-22 exclusion, case 111211111111432121111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=52586564777. (D_22-31381059609)*n <= 52586564777 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52586564777. -/
theorem prefix22_excl_111211111111432121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 52586564777) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52586564777 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 52586564777 R n hRn hbound
-- Prefix-22 exclusion, case 111211111112111136111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=46830136489. (D_22-31381059609)*n <= 46830136489 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46830136489. -/
theorem prefix22_excl_111211111112111136111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 46830136489) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46830136489 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 46830136489 R n hRn hbound
-- Prefix-22 exclusion, case 111211111112121111113 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=38510275753. (D_22-31381059609)*n <= 38510275753 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38510275753. -/
theorem prefix22_excl_111211111112121111113 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 38510275753) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38510275753 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 38510275753 R n hRn hbound
-- Prefix-22 exclusion, case 111211111112311112221 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=40858266793. (D_22-31381059609)*n <= 40858266793 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40858266793. -/
theorem prefix22_excl_111211111112311112221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 40858266793) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40858266793 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 40858266793 R n hRn hbound
-- Prefix-22 exclusion, case 111211111121111122113 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=38636207273. (D_22-31381059609)*n <= 38636207273 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>38636207273. -/
theorem prefix22_excl_111211111121111122113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 38636207273) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 38636207273 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 38636207273 R n hRn hbound
-- Prefix-22 exclusion, case 111211111122212121312 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=44909657257. (D_22-31381059609)*n <= 44909657257 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44909657257. -/
theorem prefix22_excl_111211111122212121312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 44909657257) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44909657257 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 44909657257 R n hRn hbound
-- Prefix-22 exclusion, case 111211111131311114122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=49724923049. (D_22-31381059609)*n <= 49724923049 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49724923049. -/
theorem prefix22_excl_111211111131311114122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 49724923049) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49724923049 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 49724923049 R n hRn hbound
-- Prefix-22 exclusion, case 111211111133141211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=79723404457. (D_22-31381059609)*n <= 79723404457 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79723404457. -/
theorem prefix22_excl_111211111133141211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 79723404457) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79723404457 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 79723404457 R n hRn hbound
-- Prefix-22 exclusion, case 111211111141121221211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=48684326057. (D_22-31381059609)*n <= 48684326057 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48684326057. -/
theorem prefix22_excl_111211111141121221211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 48684326057) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48684326057 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 48684326057 R n hRn hbound
-- Prefix-22 exclusion, case 111211111211211161131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=50164864169. (D_22-31381059609)*n <= 50164864169 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50164864169. -/
theorem prefix22_excl_111211111211211161131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 50164864169) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50164864169 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 50164864169 R n hRn hbound
-- Prefix-22 exclusion, case 111211111211411132111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=47884801193. (D_22-31381059609)*n <= 47884801193 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47884801193. -/
theorem prefix22_excl_111211111211411132111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 47884801193) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47884801193 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 47884801193 R n hRn hbound
-- Prefix-22 exclusion, case 111211111212124111231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=53286655145. (D_22-31381059609)*n <= 53286655145 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53286655145. -/
theorem prefix22_excl_111211111212124111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 53286655145) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53286655145 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 53286655145 R n hRn hbound
-- Prefix-22 exclusion, case 111211111212322212112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=62009169065. (D_22-31381059609)*n <= 62009169065 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62009169065. -/
theorem prefix22_excl_111211111212322212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 62009169065) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62009169065 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 62009169065 R n hRn hbound
-- Prefix-22 exclusion, case 111211111214111231121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=53352944809. (D_22-31381059609)*n <= 53352944809 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53352944809. -/
theorem prefix22_excl_111211111214111231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 53352944809) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53352944809 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 53352944809 R n hRn hbound
-- Prefix-22 exclusion, case 111211111221111314122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=47364502697. (D_22-31381059609)*n <= 47364502697 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47364502697. -/
theorem prefix22_excl_111211111221111314122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 47364502697) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47364502697 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 47364502697 R n hRn hbound
-- Prefix-22 exclusion, case 111211111311113112131 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=43982562473. (D_22-31381059609)*n <= 43982562473 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43982562473. -/
theorem prefix22_excl_111211111311113112131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 43982562473) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43982562473 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 43982562473 R n hRn hbound
-- Prefix-22 exclusion, case 111211112111111131133 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=40181782697. (D_22-31381059609)*n <= 40181782697 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40181782697. -/
theorem prefix22_excl_111211112111111131133 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 40181782697) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40181782697 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 40181782697 R n hRn hbound
-- Prefix-22 exclusion, case 111211112111151221212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=55346747561. (D_22-31381059609)*n <= 55346747561 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55346747561. -/
theorem prefix22_excl_111211112111151221212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 55346747561) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55346747561 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 55346747561 R n hRn hbound
-- Prefix-22 exclusion, case 111211112112113231121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=49812314281. (D_22-31381059609)*n <= 49812314281 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49812314281. -/
theorem prefix22_excl_111211112112113231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 49812314281) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49812314281 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 49812314281 R n hRn hbound
-- Prefix-22 exclusion, case 111211112112215111222 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=64977279145. (D_22-31381059609)*n <= 64977279145 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64977279145. -/
theorem prefix22_excl_111211112112215111222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 64977279145) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64977279145 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 64977279145 R n hRn hbound
-- Prefix-22 exclusion, case 111211112122112112131 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=45162772649. (D_22-31381059609)*n <= 45162772649 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45162772649. -/
theorem prefix22_excl_111211112122112112131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 45162772649) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45162772649 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 45162772649 R n hRn hbound
-- Prefix-22 exclusion, case 111211112123121222211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=65431287977. (D_22-31381059609)*n <= 65431287977 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65431287977. -/
theorem prefix22_excl_111211112123121222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 65431287977) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65431287977 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 65431287977 R n hRn hbound
-- Prefix-22 exclusion, case 111211112131122111252 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=62309497001. (D_22-31381059609)*n <= 62309497001 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62309497001. -/
theorem prefix22_excl_111211112131122111252 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 62309497001) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62309497001 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 62309497001 R n hRn hbound
-- Prefix-22 exclusion, case 111211112231121121221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=57654945961. (D_22-31381059609)*n <= 57654945961 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57654945961. -/
theorem prefix22_excl_111211112231121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 57654945961) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57654945961 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 57654945961 R n hRn hbound
-- Prefix-22 exclusion, case 111211112322111411111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=78543194281. (D_22-31381059609)*n <= 78543194281 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78543194281. -/
theorem prefix22_excl_111211112322111411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 78543194281) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78543194281 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 78543194281 R n hRn hbound
-- Prefix-22 exclusion, case 111211113111312112412 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=60535664809. (D_22-31381059609)*n <= 60535664809 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60535664809. -/
theorem prefix22_excl_111211113111312112412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 60535664809) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60535664809 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 60535664809 R n hRn hbound
-- Prefix-22 exclusion, case 111211113112112221211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=49864536233. (D_22-31381059609)*n <= 49864536233 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49864536233. -/
theorem prefix22_excl_111211113112112221211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 49864536233) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49864536233 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 49864536233 R n hRn hbound
-- Prefix-22 exclusion, case 111211113113122111142 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=62616858793. (D_22-31381059609)*n <= 62616858793 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62616858793. -/
theorem prefix22_excl_111211113113122111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 62616858793) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62616858793 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 62616858793 R n hRn hbound
-- Prefix-22 exclusion, case 111211113121124121113 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=72379969705. (D_22-31381059609)*n <= 72379969705 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72379969705. -/
theorem prefix22_excl_111211113121124121113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 72379969705) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72379969705 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 72379969705 R n hRn hbound
-- Prefix-22 exclusion, case 111211121112121111242 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=43659640489. (D_22-31381059609)*n <= 43659640489 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>43659640489. -/
theorem prefix22_excl_111211121112121111242 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 43659640489) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 43659640489 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 43659640489 R n hRn hbound
-- Prefix-22 exclusion, case 111211121112311111111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=44731743913. (D_22-31381059609)*n <= 44731743913 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44731743913. -/
theorem prefix22_excl_111211121112311111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 44731743913) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44731743913 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 44731743913 R n hRn hbound
-- Prefix-22 exclusion, case 111211121121111124312 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=48474906281. (D_22-31381059609)*n <= 48474906281 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48474906281. -/
theorem prefix22_excl_111211121121111124312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 48474906281) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48474906281 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 48474906281 R n hRn hbound
-- Prefix-22 exclusion, case 111211121211112421213 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=56904126121. (D_22-31381059609)*n <= 56904126121 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56904126121. -/
theorem prefix22_excl_111211121211112421213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 56904126121) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56904126121 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 56904126121 R n hRn hbound
-- Prefix-22 exclusion, case 111211121321112112114 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57358134953. (D_22-31381059609)*n <= 57358134953 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57358134953. -/
theorem prefix22_excl_111211121321112112114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57358134953) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57358134953 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57358134953 R n hRn hbound
-- Prefix-22 exclusion, case 111211122111111135111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52102928041. (D_22-31381059609)*n <= 52102928041 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52102928041. -/
theorem prefix22_excl_111211122111111135111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52102928041) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52102928041 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52102928041 R n hRn hbound
-- Prefix-22 exclusion, case 111211122123121111511 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=83274585769. (D_22-31381059609)*n <= 83274585769 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83274585769. -/
theorem prefix22_excl_111211122123121111511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 83274585769) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83274585769 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 83274585769 R n hRn hbound
-- Prefix-22 exclusion, case 111211122231121211212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=80606803625. (D_22-31381059609)*n <= 80606803625 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80606803625. -/
theorem prefix22_excl_111211122231121211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 80606803625) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80606803625 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 80606803625 R n hRn hbound
-- Prefix-22 exclusion, case 111211131111112132111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=47850644137. (D_22-31381059609)*n <= 47850644137 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47850644137. -/
theorem prefix22_excl_111211131111112132111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 47850644137) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47850644137 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 47850644137 R n hRn hbound
-- Prefix-22 exclusion, case 111211131112121112113 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=49394967209. (D_22-31381059609)*n <= 49394967209 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49394967209. -/
theorem prefix22_excl_111211131112121112113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 49394967209) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49394967209 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 49394967209 R n hRn hbound
-- Prefix-22 exclusion, case 111211131121111121411 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=50435564201. (D_22-31381059609)*n <= 50435564201 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50435564201. -/
theorem prefix22_excl_111211131121111121411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 50435564201) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50435564201 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 50435564201 R n hRn hbound
-- Prefix-22 exclusion, case 111211141121111132223 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=76905458345. (D_22-31381059609)*n <= 76905458345 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76905458345. -/
theorem prefix22_excl_111211141121111132223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 76905458345) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76905458345 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 76905458345 R n hRn hbound
-- Prefix-22 exclusion, case 111211141221111221311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=88749763241. (D_22-31381059609)*n <= 88749763241 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>88749763241. -/
theorem prefix22_excl_111211141221111221311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 88749763241) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 88749763241 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 88749763241 R n hRn hbound
-- Prefix-22 exclusion, case 111211142111111121121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=68868967081. (D_22-31381059609)*n <= 68868967081 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>68868967081. -/
theorem prefix22_excl_111211142111111121121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 68868967081) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 68868967081 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 68868967081 R n hRn hbound
-- Prefix-22 exclusion, case 111211211111243121111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=67683481513. (D_22-31381059609)*n <= 67683481513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67683481513. -/
theorem prefix22_excl_111211211111243121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 67683481513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67683481513 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 67683481513 R n hRn hbound
-- Prefix-22 exclusion, case 111211211112111211121 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=42619549609. (D_22-31381059609)*n <= 42619549609 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42619549609. -/
theorem prefix22_excl_111211211112111211121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 42619549609) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42619549609 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 42619549609 R n hRn hbound
-- Prefix-22 exclusion, case 111211211112231231121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=64495400873. (D_22-31381059609)*n <= 64495400873 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64495400873. -/
theorem prefix22_excl_111211211112231231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 64495400873) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64495400873 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 64495400873 R n hRn hbound
-- Prefix-22 exclusion, case 111211211211121124312 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=58279954345. (D_22-31381059609)*n <= 58279954345 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58279954345. -/
theorem prefix22_excl_111211211211121124312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 58279954345) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58279954345 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 58279954345 R n hRn hbound
-- Prefix-22 exclusion, case 111211211213131111152 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=73378629545. (D_22-31381059609)*n <= 73378629545 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73378629545. -/
theorem prefix22_excl_111211211213131111152 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 73378629545) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73378629545 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 73378629545 R n hRn hbound
-- Prefix-22 exclusion, case 111211211241211131112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=85222934441. (D_22-31381059609)*n <= 85222934441 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>85222934441. -/
theorem prefix22_excl_111211211241211131112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 85222934441) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 85222934441 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 85222934441 R n hRn hbound
-- Prefix-22 exclusion, case 111211212112141132113 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=83742396329. (D_22-31381059609)*n <= 83742396329 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83742396329. -/
theorem prefix22_excl_111211212112141132113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 83742396329) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83742396329 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 83742396329 R n hRn hbound
-- Prefix-22 exclusion, case 111211212113211131113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=62134980521. (D_22-31381059609)*n <= 62134980521 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62134980521. -/
theorem prefix22_excl_111211212113211131113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 62134980521) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62134980521 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 62134980521 R n hRn hbound
-- Prefix-22 exclusion, case 111211212121112222221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59013189545. (D_22-31381059609)*n <= 59013189545 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59013189545. -/
theorem prefix22_excl_111211212121112222221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59013189545) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59013189545 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59013189545 R n hRn hbound
-- Prefix-22 exclusion, case 111211212122122113111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=65323061161. (D_22-31381059609)*n <= 65323061161 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65323061161. -/
theorem prefix22_excl_111211212122122113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 65323061161) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65323061161 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 65323061161 R n hRn hbound
-- Prefix-22 exclusion, case 111211212311211112211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=64835907497. (D_22-31381059609)*n <= 64835907497 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64835907497. -/
theorem prefix22_excl_111211212311211112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 64835907497) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64835907497 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 64835907497 R n hRn hbound
-- Prefix-22 exclusion, case 111211213111112511221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=83449102249. (D_22-31381059609)*n <= 83449102249 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83449102249. -/
theorem prefix22_excl_111211213111112511221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 83449102249) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83449102249 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 83449102249 R n hRn hbound
-- Prefix-22 exclusion, case 111211221111121212232 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=51910826921. (D_22-31381059609)*n <= 51910826921 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51910826921. -/
theorem prefix22_excl_111211221111121212232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 51910826921) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51910826921 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 51910826921 R n hRn hbound
-- Prefix-22 exclusion, case 111211221121211223311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=76507454377. (D_22-31381059609)*n <= 76507454377 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76507454377. -/
theorem prefix22_excl_111211221121211223311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 76507454377) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76507454377 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 76507454377 R n hRn hbound
-- Prefix-22 exclusion, case 111211221122311121221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=76640033705. (D_22-31381059609)*n <= 76640033705 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76640033705. -/
theorem prefix22_excl_111211221122311121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 76640033705) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76640033705 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 76640033705 R n hRn hbound
-- Prefix-22 exclusion, case 111211222121221131112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=81682303913. (D_22-31381059609)*n <= 81682303913 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81682303913. -/
theorem prefix22_excl_111211222121221131112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 81682303913) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81682303913 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 81682303913 R n hRn hbound
-- Prefix-22 exclusion, case 111211311121111112121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=51875417513. (D_22-31381059609)*n <= 51875417513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51875417513. -/
theorem prefix22_excl_111211311121111112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 51875417513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51875417513 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 51875417513 R n hRn hbound
-- Prefix-22 exclusion, case 111211311221111121411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=63971585449. (D_22-31381059609)*n <= 63971585449 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63971585449. -/
theorem prefix22_excl_111211311221111121411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 63971585449) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63971585449 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 63971585449 R n hRn hbound
-- Prefix-22 exclusion, case 111211312111111111411 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=56178671017. (D_22-31381059609)*n <= 56178671017 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56178671017. -/
theorem prefix22_excl_111211312111111111411 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 56178671017) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56178671017 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 56178671017 R n hRn hbound
-- Prefix-22 exclusion, case 111211321121111211111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=65460409769. (D_22-31381059609)*n <= 65460409769 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65460409769. -/
theorem prefix22_excl_111211321121111211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 65460409769) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65460409769 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 65460409769 R n hRn hbound
-- Prefix-22 exclusion, case 111211412122111131211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=118625950121. (D_22-31381059609)*n <= 118625950121 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>118625950121. -/
theorem prefix22_excl_111211412122111131211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 118625950121) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 118625950121 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 118625950121 R n hRn hbound
-- Prefix-22 exclusion, case 111212111111111511231 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=48338677033. (D_22-31381059609)*n <= 48338677033 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48338677033. -/
theorem prefix22_excl_111212111111111511231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 48338677033) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48338677033 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 48338677033 R n hRn hbound
-- Prefix-22 exclusion, case 111212111121511113131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=77949439273. (D_22-31381059609)*n <= 77949439273 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77949439273. -/
theorem prefix22_excl_111212111121511113131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 77949439273) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77949439273 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 77949439273 R n hRn hbound
-- Prefix-22 exclusion, case 111212111123222211121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=84325600553. (D_22-31381059609)*n <= 84325600553 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84325600553. -/
theorem prefix22_excl_111212111123222211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 84325600553) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84325600553 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 84325600553 R n hRn hbound
-- Prefix-22 exclusion, case 111212111211121222233 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=60476276009. (D_22-31381059609)*n <= 60476276009 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60476276009. -/
theorem prefix22_excl_111212111211121222233 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 60476276009) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60476276009 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 60476276009 R n hRn hbound
-- Prefix-22 exclusion, case 111212111211213321131 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=73228598569. (D_22-31381059609)*n <= 73228598569 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73228598569. -/
theorem prefix22_excl_111212111211213321131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 73228598569) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73228598569 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 73228598569 R n hRn hbound
-- Prefix-22 exclusion, case 111212111221211411111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=60376841513. (D_22-31381059609)*n <= 60376841513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60376841513. -/
theorem prefix22_excl_111212111221211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 60376841513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60376841513 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 60376841513 R n hRn hbound
-- Prefix-22 exclusion, case 111212111231221111411 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=74401774889. (D_22-31381059609)*n <= 74401774889 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>74401774889. -/
theorem prefix22_excl_111212111231221111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 74401774889) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74401774889 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 74401774889 R n hRn hbound
-- Prefix-22 exclusion, case 111212111311111321231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58716511529. (D_22-31381059609)*n <= 58716511529 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58716511529. -/
theorem prefix22_excl_111212111311111321231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58716511529) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58716511529 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58716511529 R n hRn hbound
-- Prefix-22 exclusion, case 111212112111131122313 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=57822561577. (D_22-31381059609)*n <= 57822561577 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57822561577. -/
theorem prefix22_excl_111212112111131122313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 57822561577) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57822561577 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 57822561577 R n hRn hbound
-- Prefix-22 exclusion, case 111212112122132111122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=73961833769. (D_22-31381059609)*n <= 73961833769 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73961833769. -/
theorem prefix22_excl_111212112122132111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 73961833769) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73961833769 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 73961833769 R n hRn hbound
-- Prefix-22 exclusion, case 111212112213121131121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=81965180201. (D_22-31381059609)*n <= 81965180201 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81965180201. -/
theorem prefix22_excl_111212112213121131121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 81965180201) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81965180201 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 81965180201 R n hRn hbound
-- Prefix-22 exclusion, case 111212113112131121211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=72627942697. (D_22-31381059609)*n <= 72627942697 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72627942697. -/
theorem prefix22_excl_111212113112131121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 72627942697) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72627942697 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 72627942697 R n hRn hbound
-- Prefix-22 exclusion, case 111212113212112131121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=86686020905. (D_22-31381059609)*n <= 86686020905 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86686020905. -/
theorem prefix22_excl_111212113212112131121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 86686020905) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86686020905 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 86686020905 R n hRn hbound
-- Prefix-22 exclusion, case 111212121111121111212 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=49006874921. (D_22-31381059609)*n <= 49006874921 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49006874921. -/
theorem prefix22_excl_111212121111121111212 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 49006874921) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49006874921 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 49006874921 R n hRn hbound
-- Prefix-22 exclusion, case 111212121111212233121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=75449405737. (D_22-31381059609)*n <= 75449405737 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75449405737. -/
theorem prefix22_excl_111212121111212233121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 75449405737) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75449405737 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 75449405737 R n hRn hbound
-- Prefix-22 exclusion, case 111212121131211212214 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=76622582057. (D_22-31381059609)*n <= 76622582057 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76622582057. -/
theorem prefix22_excl_111212121131211212214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 76622582057) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76622582057 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 76622582057 R n hRn hbound
-- Prefix-22 exclusion, case 111212121211111121121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=52884255017. (D_22-31381059609)*n <= 52884255017 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52884255017. -/
theorem prefix22_excl_111212121211111121121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 52884255017) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52884255017 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 52884255017 R n hRn hbound
-- Prefix-22 exclusion, case 111212122211111211241 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=69820547369. (D_22-31381059609)*n <= 69820547369 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69820547369. -/
theorem prefix22_excl_111212122211111211241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 69820547369) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69820547369 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 69820547369 R n hRn hbound
-- Prefix-22 exclusion, case 111212123111211112122 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=74768392489. (D_22-31381059609)*n <= 74768392489 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>74768392489. -/
theorem prefix22_excl_111212123111211112122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 74768392489) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74768392489 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 74768392489 R n hRn hbound
-- Prefix-22 exclusion, case 111212131111111113113 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=58936482089. (D_22-31381059609)*n <= 58936482089 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58936482089. -/
theorem prefix22_excl_111212131111111113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 58936482089) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58936482089 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 58936482089 R n hRn hbound
-- Prefix-22 exclusion, case 111212131123112112121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=101952444713. (D_22-31381059609)*n <= 101952444713 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>101952444713. -/
theorem prefix22_excl_111212131123112112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 101952444713) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 101952444713 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 101952444713 R n hRn hbound
-- Prefix-22 exclusion, case 111212211111141111112 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=56321934121. (D_22-31381059609)*n <= 56321934121 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56321934121. -/
theorem prefix22_excl_111212211111141111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 56321934121) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56321934121 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 56321934121 R n hRn hbound
-- Prefix-22 exclusion, case 111212211111411131111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=64507577129. (D_22-31381059609)*n <= 64507577129 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64507577129. -/
theorem prefix22_excl_111212211111411131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 64507577129) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64507577129 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 64507577129 R n hRn hbound
-- Prefix-22 exclusion, case 111212211122111211331 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=64408142633. (D_22-31381059609)*n <= 64408142633 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64408142633. -/
theorem prefix22_excl_111212211122111211331 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 64408142633) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64408142633 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 64408142633 R n hRn hbound
-- Prefix-22 exclusion, case 111212212121131122221 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=90925249321. (D_22-31381059609)*n <= 90925249321 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>90925249321. -/
theorem prefix22_excl_111212212121131122221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 90925249321) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 90925249321 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 90925249321 R n hRn hbound
-- Prefix-22 exclusion, case 111212212221211111121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=87737168681. (D_22-31381059609)*n <= 87737168681 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>87737168681. -/
theorem prefix22_excl_111212212221211111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 87737168681) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 87737168681 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 87737168681 R n hRn hbound
-- Prefix-22 exclusion, case 111212221211311121121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=88763697961. (D_22-31381059609)*n <= 88763697961 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>88763697961. -/
theorem prefix22_excl_111212221211311121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 88763697961) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 88763697961 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 88763697961 R n hRn hbound
-- Prefix-22 exclusion, case 111212312111123112122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=103509823273. (D_22-31381059609)*n <= 103509823273 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>103509823273. -/
theorem prefix22_excl_111212312111123112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 103509823273) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 103509823273 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 103509823273 R n hRn hbound
-- Prefix-22 exclusion, case 111213111112211221311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=65480125993. (D_22-31381059609)*n <= 65480125993 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65480125993. -/
theorem prefix22_excl_111213111112211221311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 65480125993) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65480125993 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 65480125993 R n hRn hbound
-- Prefix-22 exclusion, case 111213111213221121311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=115458838057. (D_22-31381059609)*n <= 115458838057 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>115458838057. -/
theorem prefix22_excl_111213111213221121311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 115458838057) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 115458838057 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 115458838057 R n hRn hbound
-- Prefix-22 exclusion, case 111213211111311212121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=82586671657. (D_22-31381059609)*n <= 82586671657 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82586671657. -/
theorem prefix22_excl_111213211111311212121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 82586671657) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82586671657 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 82586671657 R n hRn hbound
-- Prefix-22 exclusion, case 111213211121121141113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=93390379561. (D_22-31381059609)*n <= 93390379561 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>93390379561. -/
theorem prefix22_excl_111213211121121141113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 93390379561) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 93390379561 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 93390379561 R n hRn hbound
-- Prefix-22 exclusion, case 111213212111121113122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=90722597417. (D_22-31381059609)*n <= 90722597417 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>90722597417. -/
theorem prefix22_excl_111213212111121113122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 90722597417) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 90722597417 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 90722597417 R n hRn hbound
-- Prefix-22 exclusion, case 111221111111111212231 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=46801321321. (D_22-31381059609)*n <= 46801321321 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46801321321. -/
theorem prefix22_excl_111221111111111212231 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 46801321321) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46801321321 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 46801321321 R n hRn hbound
-- Prefix-22 exclusion, case 111221111111351111112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=73041706345. (D_22-31381059609)*n <= 73041706345 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73041706345. -/
theorem prefix22_excl_111221111111351111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 73041706345) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73041706345 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 73041706345 R n hRn hbound
-- Prefix-22 exclusion, case 111221111112111113221 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=47841918313. (D_22-31381059609)*n <= 47841918313 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47841918313. -/
theorem prefix22_excl_111221111112111113221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 47841918313) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47841918313 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 47841918313 R n hRn hbound
-- Prefix-22 exclusion, case 111221111121221134111 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=68093861225. (D_22-31381059609)*n <= 68093861225 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>68093861225. -/
theorem prefix22_excl_111221111121221134111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 68093861225) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 68093861225 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 68093861225 R n hRn hbound
-- Prefix-22 exclusion, case 111221111122211112212 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=53127765353. (D_22-31381059609)*n <= 53127765353 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53127765353. -/
theorem prefix22_excl_111221111122211112212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 53127765353) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53127765353 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 53127765353 R n hRn hbound
-- Prefix-22 exclusion, case 111221111132111411121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=65038359913. (D_22-31381059609)*n <= 65038359913 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65038359913. -/
theorem prefix22_excl_111221111132111411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 65038359913) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65038359913 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 65038359913 R n hRn hbound
-- Prefix-22 exclusion, case 111221111221221112111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=57765743977. (D_22-31381059609)*n <= 57765743977 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57765743977. -/
theorem prefix22_excl_111221111221221112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 57765743977) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57765743977 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 57765743977 R n hRn hbound
-- Prefix-22 exclusion, case 111221111311112111126 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=57716026729. (D_22-31381059609)*n <= 57716026729 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57716026729. -/
theorem prefix22_excl_111221111311112111126 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 57716026729) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57716026729 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 57716026729 R n hRn hbound
-- Prefix-22 exclusion, case 111221112111221323121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=78164333929. (D_22-31381059609)*n <= 78164333929 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78164333929. -/
theorem prefix22_excl_111221112111221323121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 78164333929) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78164333929 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 78164333929 R n hRn hbound
-- Prefix-22 exclusion, case 111221112112211223111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=63198238057. (D_22-31381059609)*n <= 63198238057 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63198238057. -/
theorem prefix22_excl_111221112112211223111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 63198238057) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63198238057 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 63198238057 R n hRn hbound
-- Prefix-22 exclusion, case 111221112122111111126 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=60076447081. (D_22-31381059609)*n <= 60076447081 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60076447081. -/
theorem prefix22_excl_111221112122111111126 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 60076447081) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60076447081 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 60076447081 R n hRn hbound
-- Prefix-22 exclusion, case 111221112213221111213 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=93849597289. (D_22-31381059609)*n <= 93849597289 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>93849597289. -/
theorem prefix22_excl_111221112213221111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 93849597289) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 93849597289 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 93849597289 R n hRn hbound
-- Prefix-22 exclusion, case 111221113112111131231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=67332490601. (D_22-31381059609)*n <= 67332490601 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67332490601. -/
theorem prefix22_excl_111221113112111131231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 67332490601) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67332490601 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 67332490601 R n hRn hbound
-- Prefix-22 exclusion, case 111221121111211132213 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57269051753. (D_22-31381059609)*n <= 57269051753 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57269051753. -/
theorem prefix22_excl_111221121111211132213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57269051753) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57269051753 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57269051753 R n hRn hbound
-- Prefix-22 exclusion, case 111221211111132131121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=64448254825. (D_22-31381059609)*n <= 64448254825 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64448254825. -/
theorem prefix22_excl_111221211111132131121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 64448254825) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64448254825 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 64448254825 R n hRn hbound
-- Prefix-22 exclusion, case 111221211131111111131 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=62267626345. (D_22-31381059609)*n <= 62267626345 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62267626345. -/
theorem prefix22_excl_111221211131111111131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 62267626345) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62267626345 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 62267626345 R n hRn hbound
-- Prefix-22 exclusion, case 111221211211123112121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=69130941289. (D_22-31381059609)*n <= 69130941289 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69130941289. -/
theorem prefix22_excl_111221211211123112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 69130941289) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69130941289 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 69130941289 R n hRn hbound
-- Prefix-22 exclusion, case 111221211222221112211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=103556969321. (D_22-31381059609)*n <= 103556969321 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>103556969321. -/
theorem prefix22_excl_111221211222221112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 103556969321) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 103556969321 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 103556969321 R n hRn hbound
-- Prefix-22 exclusion, case 111221212121111131141 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=72744895337. (D_22-31381059609)*n <= 72744895337 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72744895337. -/
theorem prefix22_excl_111221212121111131141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 72744895337) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72744895337 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 72744895337 R n hRn hbound
-- Prefix-22 exclusion, case 111221212221111231111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=93179134825. (D_22-31381059609)*n <= 93179134825 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>93179134825. -/
theorem prefix22_excl_111221212221111231111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 93179134825) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 93179134825 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 93179134825 R n hRn hbound
-- Prefix-22 exclusion, case 111221213111111121311 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=75445822313. (D_22-31381059609)*n <= 75445822313 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75445822313. -/
theorem prefix22_excl_111221213111111121311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 75445822313) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75445822313 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 75445822313 R n hRn hbound
-- Prefix-22 exclusion, case 111221221122211211111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=91892456297. (D_22-31381059609)*n <= 91892456297 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>91892456297. -/
theorem prefix22_excl_111221221122211211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 91892456297) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 91892456297 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 91892456297 R n hRn hbound
-- Prefix-22 exclusion, case 111221311121114111212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=92292218729. (D_22-31381059609)*n <= 92292218729 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92292218729. -/
theorem prefix22_excl_111221311121114111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 92292218729) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92292218729 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 92292218729 R n hRn hbound
-- Prefix-22 exclusion, case 111221311221122211121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=117021425513. (D_22-31381059609)*n <= 117021425513 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>117021425513. -/
theorem prefix22_excl_111221311221122211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 117021425513) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 117021425513 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 117021425513 R n hRn hbound
-- Prefix-22 exclusion, case 111222111111231121121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=65487093353. (D_22-31381059609)*n <= 65487093353 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65487093353. -/
theorem prefix22_excl_111222111111231121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 65487093353) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65487093353 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 65487093353 R n hRn hbound
-- Prefix-22 exclusion, case 111222111222211121112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=88622259817. (D_22-31381059609)*n <= 88622259817 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>88622259817. -/
theorem prefix22_excl_111222111222211121112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 88622259817) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 88622259817 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 88622259817 R n hRn hbound
-- Prefix-22 exclusion, case 111222112111412111211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=92103634537. (D_22-31381059609)*n <= 92103634537 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92103634537. -/
theorem prefix22_excl_111222112111412111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 92103634537) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92103634537 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 92103634537 R n hRn hbound
-- Prefix-22 exclusion, case 111222211113212111121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=102928444009. (D_22-31381059609)*n <= 102928444009 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>102928444009. -/
theorem prefix22_excl_111222211113212111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 102928444009) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 102928444009 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 102928444009 R n hRn hbound
-- Prefix-22 exclusion, case 111311111111113321311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=58457208265. (D_22-31381059609)*n <= 58457208265 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58457208265. -/
theorem prefix22_excl_111311111111113321311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 58457208265) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58457208265 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 58457208265 R n hRn hbound
-- Prefix-22 exclusion, case 111311111111121512141 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=67179722185. (D_22-31381059609)*n <= 67179722185 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67179722185. -/
theorem prefix22_excl_111311111111121512141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 67179722185) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67179722185 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 67179722185 R n hRn hbound
-- Prefix-22 exclusion, case 111311111112141114132 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=76677674441. (D_22-31381059609)*n <= 76677674441 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76677674441. -/
theorem prefix22_excl_111311111112141114132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 76677674441) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76677674441 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 76677674441 R n hRn hbound
-- Prefix-22 exclusion, case 111311111112411122124 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=72515286473. (D_22-31381059609)*n <= 72515286473 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72515286473. -/
theorem prefix22_excl_111311111112411122124 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 72515286473) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72515286473 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 72515286473 R n hRn hbound
-- Prefix-22 exclusion, case 111311111114321211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=96071316937. (D_22-31381059609)*n <= 96071316937 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>96071316937. -/
theorem prefix22_excl_111311111114321211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 96071316937) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 96071316937 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 96071316937 R n hRn hbound
-- Prefix-22 exclusion, case 111311111121211111131 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=52902925769. (D_22-31381059609)*n <= 52902925769 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52902925769. -/
theorem prefix22_excl_111311111121211111131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 52902925769) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52902925769 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 52902925769 R n hRn hbound
-- Prefix-22 exclusion, case 111311111131231111233 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=78437438921. (D_22-31381059609)*n <= 78437438921 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78437438921. -/
theorem prefix22_excl_111311111131231111233 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 78437438921) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78437438921 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 78437438921 R n hRn hbound
-- Prefix-22 exclusion, case 111311111211111221131 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=53414938057. (D_22-31381059609)*n <= 53414938057 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53414938057. -/
theorem prefix22_excl_111311111211111221131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 53414938057) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53414938057 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 53414938057 R n hRn hbound
-- Prefix-22 exclusion, case 111311111212111123222 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59791099337. (D_22-31381059609)*n <= 59791099337 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59791099337. -/
theorem prefix22_excl_111311111212111123222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59791099337) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59791099337 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59791099337 R n hRn hbound
-- Prefix-22 exclusion, case 111311112111112421214 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=72236060105. (D_22-31381059609)*n <= 72236060105 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72236060105. -/
theorem prefix22_excl_111311112111112421214 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 72236060105) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72236060105 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 72236060105 R n hRn hbound
-- Prefix-22 exclusion, case 111311112111211131132 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=57336253897. (D_22-31381059609)*n <= 57336253897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57336253897. -/
theorem prefix22_excl_111311112111211131132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 57336253897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57336253897 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 57336253897 R n hRn hbound
-- Prefix-22 exclusion, case 111311112114111321112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=83039768009. (D_22-31381059609)*n <= 83039768009 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83039768009. -/
theorem prefix22_excl_111311112114111321112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 83039768009) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83039768009 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 83039768009 R n hRn hbound
-- Prefix-22 exclusion, case 111311112312111221123 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=84666953161. (D_22-31381059609)*n <= 84666953161 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84666953161. -/
theorem prefix22_excl_111311112312111221123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 84666953161) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84666953161 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 84666953161 R n hRn hbound
-- Prefix-22 exclusion, case 111311121111111311332 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59930712521. (D_22-31381059609)*n <= 59930712521 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59930712521. -/
theorem prefix22_excl_111311121111111311332 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59930712521) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59930712521 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59930712521 R n hRn hbound
-- Prefix-22 exclusion, case 111311121112111212111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=57985374665. (D_22-31381059609)*n <= 57985374665 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57985374665. -/
theorem prefix22_excl_111311121112111212111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 57985374665) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57985374665 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 57985374665 R n hRn hbound
-- Prefix-22 exclusion, case 111311121121132311211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=88822307273. (D_22-31381059609)*n <= 88822307273 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>88822307273. -/
theorem prefix22_excl_111311121121132311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 88822307273) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 88822307273 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 88822307273 R n hRn hbound
-- Prefix-22 exclusion, case 111311121221212113112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=81859557833. (D_22-31381059609)*n <= 81859557833 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81859557833. -/
theorem prefix22_excl_111311121221212113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 81859557833) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81859557833 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 81859557833 R n hRn hbound
-- Prefix-22 exclusion, case 111311131121211411111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=94891106761. (D_22-31381059609)*n <= 94891106761 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>94891106761. -/
theorem prefix22_excl_111311131121211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 94891106761) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 94891106761 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 94891106761 R n hRn hbound
-- Prefix-22 exclusion, case 111311211111214111231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=71404882889. (D_22-31381059609)*n <= 71404882889 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71404882889. -/
theorem prefix22_excl_111311211111214111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 71404882889) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71404882889 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 71404882889 R n hRn hbound
-- Prefix-22 exclusion, case 111311211121211112421 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=70364285897. (D_22-31381059609)*n <= 70364285897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70364285897. -/
theorem prefix22_excl_111311211121211112421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 70364285897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70364285897 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 70364285897 R n hRn hbound
-- Prefix-22 exclusion, case 111311211211111243121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=86957566921. (D_22-31381059609)*n <= 86957566921 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86957566921. -/
theorem prefix22_excl_111311211211111243121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 86957566921) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86957566921 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 86957566921 R n hRn hbound
-- Prefix-22 exclusion, case 111311212111211121222 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=69030394825. (D_22-31381059609)*n <= 69030394825 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69030394825. -/
theorem prefix22_excl_111311212111211121222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 69030394825) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69030394825 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 69030394825 R n hRn hbound
-- Prefix-22 exclusion, case 111311221112111221323 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=86971634633. (D_22-31381059609)*n <= 86971634633 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86971634633. -/
theorem prefix22_excl_111311221112111221323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 86971634633) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86971634633 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 86971634633 R n hRn hbound
-- Prefix-22 exclusion, case 111311311211111214111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=89618315209. (D_22-31381059609)*n <= 89618315209 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>89618315209. -/
theorem prefix22_excl_111311311211111214111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 89618315209) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 89618315209 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 89618315209 R n hRn hbound
-- Prefix-22 exclusion, case 111312111121112111212 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=65364965065. (D_22-31381059609)*n <= 65364965065 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65364965065. -/
theorem prefix22_excl_111312111121112111212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 65364965065) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65364965065 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 65364965065 R n hRn hbound
-- Prefix-22 exclusion, case 111312111212111211121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=70816536265. (D_22-31381059609)*n <= 70816536265 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70816536265. -/
theorem prefix22_excl_111312111212111211121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 70816536265) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70816536265 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 70816536265 R n hRn hbound
-- Prefix-22 exclusion, case 111312121112111114321 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=91364277961. (D_22-31381059609)*n <= 91364277961 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>91364277961. -/
theorem prefix22_excl_111312121112111114321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 91364277961) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 91364277961 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 91364277961 R n hRn hbound
-- Prefix-22 exclusion, case 111312121132111311132 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=132232756937. (D_22-31381059609)*n <= 132232756937 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>132232756937. -/
theorem prefix22_excl_111312121132111311132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 132232756937) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 132232756937 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 132232756937 R n hRn hbound
-- Prefix-22 exclusion, case 112111111111111111122 with a22>=12 (run 719): P_22=31381059609, D_22=2^(24+a)>=68719476736, S_22=40689637105. (D_22-31381059609)*n <= 40689637105 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>40689637105. -/
theorem prefix22_excl_112111111111111111122 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 31381059609) * n <= 40689637105) := by
  have hD : (68719476736 : Nat) <= 2 ^ (24 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 24 + a)
  have hd : 37338417127 <= 2 ^ (24 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (24 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 40689637105 < (2 ^ (24 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (24 + a)) 40689637105 R n hRn hbound
-- Prefix-22 exclusion, case 112111111111113321311 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=44919133937. (D_22-31381059609)*n <= 44919133937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44919133937. -/
theorem prefix22_excl_112111111111113321311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 44919133937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44919133937 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 44919133937 R n hRn hbound
-- Prefix-22 exclusion, case 112111111111121512141 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=49280390897. (D_22-31381059609)*n <= 49280390897 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>49280390897. -/
theorem prefix22_excl_112111111111121512141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 49280390897) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 49280390897 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 49280390897 R n hRn hbound
-- Prefix-22 exclusion, case 112111111111221111232 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=41863632625. (D_22-31381059609)*n <= 41863632625 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>41863632625. -/
theorem prefix22_excl_112111111111221111232 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 41863632625) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 41863632625 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 41863632625 R n hRn hbound
-- Prefix-22 exclusion, case 112111111111312241121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=50387277553. (D_22-31381059609)*n <= 50387277553 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50387277553. -/
theorem prefix22_excl_112111111111312241121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 50387277553) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50387277553 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 50387277553 R n hRn hbound
-- Prefix-22 exclusion, case 112111111112112511111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=46645753585. (D_22-31381059609)*n <= 46645753585 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46645753585. -/
theorem prefix22_excl_112111111112112511111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 46645753585) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46645753585 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 46645753585 R n hRn hbound
-- Prefix-22 exclusion, case 112111111112141114132 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=54029367025. (D_22-31381059609)*n <= 54029367025 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54029367025. -/
theorem prefix22_excl_112111111112141114132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 54029367025) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54029367025 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 54029367025 R n hRn hbound
-- Prefix-22 exclusion, case 112111111112411122124 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=51948173041. (D_22-31381059609)*n <= 51948173041 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51948173041. -/
theorem prefix22_excl_112111111112411122124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 51948173041) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51948173041 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 51948173041 R n hRn hbound
-- Prefix-22 exclusion, case 112111111114321211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=63726188273. (D_22-31381059609)*n <= 63726188273 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63726188273. -/
theorem prefix22_excl_112111111114321211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 63726188273) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63726188273 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 63726188273 R n hRn hbound
-- Prefix-22 exclusion, case 112111111115111211431 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=61711283953. (D_22-31381059609)*n <= 61711283953 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61711283953. -/
theorem prefix22_excl_112111111115111211431 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 61711283953) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61711283953 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 61711283953 R n hRn hbound
-- Prefix-22 exclusion, case 112111111121123123212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=51200870129. (D_22-31381059609)*n <= 51200870129 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51200870129. -/
theorem prefix22_excl_112111111121123123212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 51200870129) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51200870129 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 51200870129 R n hRn hbound
-- Prefix-22 exclusion, case 112111111121211111131 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=42141992689. (D_22-31381059609)*n <= 42141992689 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42141992689. -/
theorem prefix22_excl_112111111121211111131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 42141992689) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42141992689 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 42141992689 R n hRn hbound
-- Prefix-22 exclusion, case 112111111121321111121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=45093144305. (D_22-31381059609)*n <= 45093144305 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45093144305. -/
theorem prefix22_excl_112111111121321111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 45093144305) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45093144305 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 45093144305 R n hRn hbound
-- Prefix-22 exclusion, case 112111111123111122211 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=45865305841. (D_22-31381059609)*n <= 45865305841 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45865305841. -/
theorem prefix22_excl_112111111123111122211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 45865305841) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45865305841 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 45865305841 R n hRn hbound
-- Prefix-22 exclusion, case 112111111131231111233 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=54909249265. (D_22-31381059609)*n <= 54909249265 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54909249265. -/
theorem prefix22_excl_112111111131231111233 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 54909249265) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54909249265 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 54909249265 R n hRn hbound
-- Prefix-22 exclusion, case 112111111132221212113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57123022577. (D_22-31381059609)*n <= 57123022577 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57123022577. -/
theorem prefix22_excl_112111111132221212113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57123022577) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57123022577 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57123022577 R n hRn hbound
-- Prefix-22 exclusion, case 112111111151111311221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=58229909233. (D_22-31381059609)*n <= 58229909233 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58229909233. -/
theorem prefix22_excl_112111111151111311221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 58229909233) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58229909233 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 58229909233 R n hRn hbound
-- Prefix-22 exclusion, case 112111111211111221131 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=42397998833. (D_22-31381059609)*n <= 42397998833 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>42397998833. -/
theorem prefix22_excl_112111111211111221131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 42397998833) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 42397998833 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 42397998833 R n hRn hbound
-- Prefix-22 exclusion, case 112111111211132133111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=53267996401. (D_22-31381059609)*n <= 53267996401 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53267996401. -/
theorem prefix22_excl_112111111211132133111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 53267996401) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53267996401 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 53267996401 R n hRn hbound
-- Prefix-22 exclusion, case 112111111212111123222 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45586079473. (D_22-31381059609)*n <= 45586079473 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45586079473. -/
theorem prefix22_excl_112111111212111123222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45586079473) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45586079473 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45586079473 R n hRn hbound
-- Prefix-22 exclusion, case 112111111231111111121 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=46137884401. (D_22-31381059609)*n <= 46137884401 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46137884401. -/
theorem prefix22_excl_112111111231111111121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 46137884401) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46137884401 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 46137884401 R n hRn hbound
-- Prefix-22 exclusion, case 112111111311123114112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=56683081457. (D_22-31381059609)*n <= 56683081457 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56683081457. -/
theorem prefix22_excl_112111111311123114112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 56683081457) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56683081457 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 56683081457 R n hRn hbound
-- Prefix-22 exclusion, case 112111111313111141222 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=63191822065. (D_22-31381059609)*n <= 63191822065 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63191822065. -/
theorem prefix22_excl_112111111313111141222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 63191822065) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63191822065 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 63191822065 R n hRn hbound
-- Prefix-22 exclusion, case 112111111322221111131 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=64232419057. (D_22-31381059609)*n <= 64232419057 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64232419057. -/
theorem prefix22_excl_112111111322221111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 64232419057) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64232419057 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 64232419057 R n hRn hbound
-- Prefix-22 exclusion, case 112111111511111122311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=62671523569. (D_22-31381059609)*n <= 62671523569 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62671523569. -/
theorem prefix22_excl_112111111511111122311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 62671523569) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62671523569 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 62671523569 R n hRn hbound
-- Prefix-22 exclusion, case 112111112111112421214 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=51808559857. (D_22-31381059609)*n <= 51808559857 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51808559857. -/
theorem prefix22_excl_112111112111112421214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 51808559857) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51808559857 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 51808559857 R n hRn hbound
-- Prefix-22 exclusion, case 112111112111211131132 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=44358656753. (D_22-31381059609)*n <= 44358656753 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44358656753. -/
theorem prefix22_excl_112111112111211131132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 44358656753) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44358656753 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 44358656753 R n hRn hbound
-- Prefix-22 exclusion, case 112111112114111321112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=57210413809. (D_22-31381059609)*n <= 57210413809 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57210413809. -/
theorem prefix22_excl_112111112114111321112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 57210413809) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57210413809 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 57210413809 R n hRn hbound
-- Prefix-22 exclusion, case 112111112141112311211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=65412629233. (D_22-31381059609)*n <= 65412629233 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65412629233. -/
theorem prefix22_excl_112111112141112311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 65412629233) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65412629233 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 65412629233 R n hRn hbound
-- Prefix-22 exclusion, case 112111112312111221123 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58024006385. (D_22-31381059609)*n <= 58024006385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58024006385. -/
theorem prefix22_excl_112111112312111221123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58024006385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58024006385 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58024006385 R n hRn hbound
-- Prefix-22 exclusion, case 112111113131113311311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=92662971121. (D_22-31381059609)*n <= 92662971121 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92662971121. -/
theorem prefix22_excl_112111113131113311311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 92662971121) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92662971121 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 92662971121 R n hRn hbound
-- Prefix-22 exclusion, case 112111121111111311332 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=45655886065. (D_22-31381059609)*n <= 45655886065 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>45655886065. -/
theorem prefix22_excl_112111121111111311332 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 45655886065) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 45655886065 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 45655886065 R n hRn hbound
-- Prefix-22 exclusion, case 112111121111131312142 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=54378399985. (D_22-31381059609)*n <= 54378399985 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54378399985. -/
theorem prefix22_excl_112111121111131312142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 54378399985) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54378399985 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 54378399985 R n hRn hbound
-- Prefix-22 exclusion, case 112111121111242111221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=56459593969. (D_22-31381059609)*n <= 56459593969 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56459593969. -/
theorem prefix22_excl_112111121111242111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 56459593969) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56459593969 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 56459593969 R n hRn hbound
-- Prefix-22 exclusion, case 112111121112111212111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=44683217137. (D_22-31381059609)*n <= 44683217137 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>44683217137. -/
theorem prefix22_excl_112111121112111212111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 44683217137) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 44683217137 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 44683217137 R n hRn hbound
-- Prefix-22 exclusion, case 112111121121132311211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=60101683441. (D_22-31381059609)*n <= 60101683441 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60101683441. -/
theorem prefix22_excl_112111121121132311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 60101683441) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60101683441 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 60101683441 R n hRn hbound
-- Prefix-22 exclusion, case 112111121131112122123 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=52751214833. (D_22-31381059609)*n <= 52751214833 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52751214833. -/
theorem prefix22_excl_112111121131112122123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 52751214833) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52751214833 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 52751214833 R n hRn hbound
-- Prefix-22 exclusion, case 112111121221212113112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=56620308721. (D_22-31381059609)*n <= 56620308721 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56620308721. -/
theorem prefix22_excl_112111121221212113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 56620308721) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56620308721 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 56620308721 R n hRn hbound
-- Prefix-22 exclusion, case 112111121231212222111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=84603885809. (D_22-31381059609)*n <= 84603885809 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84603885809. -/
theorem prefix22_excl_112111121231212222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 84603885809) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84603885809 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 84603885809 R n hRn hbound
-- Prefix-22 exclusion, case 112111121411132211132 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=100289149169. (D_22-31381059609)*n <= 100289149169 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>100289149169. -/
theorem prefix22_excl_112111121411132211132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 100289149169) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 100289149169 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 100289149169 R n hRn hbound
-- Prefix-22 exclusion, case 112111122121112412121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=67116654833. (D_22-31381059609)*n <= 67116654833 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67116654833. -/
theorem prefix22_excl_112111122121112412121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 67116654833) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67116654833 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 67116654833 R n hRn hbound
-- Prefix-22 exclusion, case 112111122311211212211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=71865630961. (D_22-31381059609)*n <= 71865630961 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71865630961. -/
theorem prefix22_excl_112111122311211212211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 71865630961) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71865630961 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 71865630961 R n hRn hbound
-- Prefix-22 exclusion, case 112111124111111211252 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=82243465457. (D_22-31381059609)*n <= 82243465457 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82243465457. -/
theorem prefix22_excl_112111124111111211252 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 82243465457) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82243465457 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 82243465457 R n hRn hbound
-- Prefix-22 exclusion, case 112111131113121124121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=79407934705. (D_22-31381059609)*n <= 79407934705 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79407934705. -/
theorem prefix22_excl_112111131113121124121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 79407934705) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79407934705 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 79407934705 R n hRn hbound
-- Prefix-22 exclusion, case 112111131121211411111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=63136083185. (D_22-31381059609)*n <= 63136083185 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63136083185. -/
theorem prefix22_excl_112111131121211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 63136083185) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63136083185 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 63136083185 R n hRn hbound
-- Prefix-22 exclusion, case 112111131131221111422 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=86824692977. (D_22-31381059609)*n <= 86824692977 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86824692977. -/
theorem prefix22_excl_112111131131221111422 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 86824692977) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86824692977 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 86824692977 R n hRn hbound
-- Prefix-22 exclusion, case 112111132111211213321 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=74687094001. (D_22-31381059609)*n <= 74687094001 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>74687094001. -/
theorem prefix22_excl_112111132111211213321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 74687094001) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74687094001 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 74687094001 R n hRn hbound
-- Prefix-22 exclusion, case 112111211111113612211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=85686419953. (D_22-31381059609)*n <= 85686419953 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>85686419953. -/
theorem prefix22_excl_112111211111113612211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 85686419953) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 85686419953 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 85686419953 R n hRn hbound
-- Prefix-22 exclusion, case 112111211111214111231 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=51392971249. (D_22-31381059609)*n <= 51392971249 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51392971249. -/
theorem prefix22_excl_112111211111214111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 51392971249) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51392971249 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 51392971249 R n hRn hbound
-- Prefix-22 exclusion, case 112111211113123111222 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59008598513. (D_22-31381059609)*n <= 59008598513 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59008598513. -/
theorem prefix22_excl_112111211113123111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59008598513) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59008598513 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59008598513 R n hRn hbound
-- Prefix-22 exclusion, case 112111211121211112421 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=50872672753. (D_22-31381059609)*n <= 50872672753 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50872672753. -/
theorem prefix22_excl_112111211121211112421 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 50872672753) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50872672753 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 50872672753 R n hRn hbound
-- Prefix-22 exclusion, case 112111211211111243121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=59169313265. (D_22-31381059609)*n <= 59169313265 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59169313265. -/
theorem prefix22_excl_112111211211111243121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 59169313265) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59169313265 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 59169313265 R n hRn hbound
-- Prefix-22 exclusion, case 112111212111211121222 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=50205727217. (D_22-31381059609)*n <= 50205727217 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50205727217. -/
theorem prefix22_excl_112111212111211121222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 50205727217) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50205727217 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 50205727217 R n hRn hbound
-- Prefix-22 exclusion, case 112111212312111123112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=77536426481. (D_22-31381059609)*n <= 77536426481 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77536426481. -/
theorem prefix22_excl_112111212312111123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 77536426481) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77536426481 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 77536426481 R n hRn hbound
-- Prefix-22 exclusion, case 112111213211121121141 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=72494156273. (D_22-31381059609)*n <= 72494156273 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72494156273. -/
theorem prefix22_excl_112111213211121121141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 72494156273) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72494156273 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 72494156273 R n hRn hbound
-- Prefix-22 exclusion, case 112111221111111351111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=63537604081. (D_22-31381059609)*n <= 63537604081 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63537604081. -/
theorem prefix22_excl_112111221111111351111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 63537604081) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63537604081 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 63537604081 R n hRn hbound
-- Prefix-22 exclusion, case 112111221112111221323 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=59176347121. (D_22-31381059609)*n <= 59176347121 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>59176347121. -/
theorem prefix22_excl_112111221112111221323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 59176347121) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 59176347121 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 59176347121 R n hRn hbound
-- Prefix-22 exclusion, case 112111221123211312111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=99004229105. (D_22-31381059609)*n <= 99004229105 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99004229105. -/
theorem prefix22_excl_112111221123211312111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 99004229105) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99004229105 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 99004229105 R n hRn hbound
-- Prefix-22 exclusion, case 112111221211121112117 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=64190481905. (D_22-31381059609)*n <= 64190481905 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64190481905. -/
theorem prefix22_excl_112111221211121112117 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 64190481905) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64190481905 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 64190481905 R n hRn hbound
-- Prefix-22 exclusion, case 112111223112121111211 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=84198847985. (D_22-31381059609)*n <= 84198847985 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84198847985. -/
theorem prefix22_excl_112111223112121111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 84198847985) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84198847985 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 84198847985 R n hRn hbound
-- Prefix-22 exclusion, case 112111231121211111311 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=71654452721. (D_22-31381059609)*n <= 71654452721 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71654452721. -/
theorem prefix22_excl_112111231121211111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 71654452721) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71654452721 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 71654452721 R n hRn hbound
-- Prefix-22 exclusion, case 112111232111211141111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=89387765233. (D_22-31381059609)*n <= 89387765233 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>89387765233. -/
theorem prefix22_excl_112111232111211141111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 89387765233) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 89387765233 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 89387765233 R n hRn hbound
-- Prefix-22 exclusion, case 112111311121211121131 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=58938791921. (D_22-31381059609)*n <= 58938791921 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58938791921. -/
theorem prefix22_excl_112111311121211121131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 58938791921) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58938791921 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 58938791921 R n hRn hbound
-- Prefix-22 exclusion, case 112111311124111111211 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=82428532721. (D_22-31381059609)*n <= 82428532721 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82428532721. -/
theorem prefix22_excl_112111311124111111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 82428532721) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82428532721 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 82428532721 R n hRn hbound
-- Prefix-22 exclusion, case 112111311211111214111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=60499687409. (D_22-31381059609)*n <= 60499687409 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60499687409. -/
theorem prefix22_excl_112111311211111214111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 60499687409) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60499687409 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 60499687409 R n hRn hbound
-- Prefix-22 exclusion, case 112111311232111211141 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=103383070705. (D_22-31381059609)*n <= 103383070705 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>103383070705. -/
theorem prefix22_excl_112111311232111211141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 103383070705) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 103383070705 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 103383070705 R n hRn hbound
-- Prefix-22 exclusion, case 112111312111211111312 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=61899868145. (D_22-31381059609)*n <= 61899868145 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61899868145. -/
theorem prefix22_excl_112111312111211111312 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 61899868145) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61899868145 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 61899868145 R n hRn hbound
-- Prefix-22 exclusion, case 112111411111213312112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=102922028017. (D_22-31381059609)*n <= 102922028017 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>102922028017. -/
theorem prefix22_excl_112111411111213312112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 102922028017) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 102922028017 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 102922028017 R n hRn hbound
-- Prefix-22 exclusion, case 112112111111213212111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=50904938353. (D_22-31381059609)*n <= 50904938353 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50904938353. -/
theorem prefix22_excl_112112111111213212111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 50904938353) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50904938353 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 50904938353 R n hRn hbound
-- Prefix-22 exclusion, case 112112111112431211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=86908434289. (D_22-31381059609)*n <= 86908434289 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86908434289. -/
theorem prefix22_excl_112112111112431211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 86908434289) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86908434289 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 86908434289 R n hRn hbound
-- Prefix-22 exclusion, case 112112111121112111212 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=48373012337. (D_22-31381059609)*n <= 48373012337 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48373012337. -/
theorem prefix22_excl_112112111121112111212 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 48373012337) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48373012337 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 48373012337 R n hRn hbound
-- Prefix-22 exclusion, case 112112111121211311252 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=65953896305. (D_22-31381059609)*n <= 65953896305 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65953896305. -/
theorem prefix22_excl_112112111121211311252 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 65953896305) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65953896305 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 65953896305 R n hRn hbound
-- Prefix-22 exclusion, case 112112111211111312421 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=57070667633. (D_22-31381059609)*n <= 57070667633 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57070667633. -/
theorem prefix22_excl_112112111211111312421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 57070667633) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57070667633 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 57070667633 R n hRn hbound
-- Prefix-22 exclusion, case 112112111212111211121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=51098797937. (D_22-31381059609)*n <= 51098797937 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51098797937. -/
theorem prefix22_excl_112112111212111211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 51098797937) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51098797937 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 51098797937 R n hRn hbound
-- Prefix-22 exclusion, case 112112112111211243121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=76024369009. (D_22-31381059609)*n <= 76024369009 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76024369009. -/
theorem prefix22_excl_112112112111211243121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 76024369009) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76024369009 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 76024369009 R n hRn hbound
-- Prefix-22 exclusion, case 112112112121222211112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=68541321073. (D_22-31381059609)*n <= 68541321073 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>68541321073. -/
theorem prefix22_excl_112112112121222211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 68541321073) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 68541321073 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 68541321073 R n hRn hbound
-- Prefix-22 exclusion, case 112112121111111212141 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=52849023857. (D_22-31381059609)*n <= 52849023857 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52849023857. -/
theorem prefix22_excl_112112121111111212141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 52849023857) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52849023857 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 52849023857 R n hRn hbound
-- Prefix-22 exclusion, case 112112121112111114321 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=61372668785. (D_22-31381059609)*n <= 61372668785 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61372668785. -/
theorem prefix22_excl_112112121112111114321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 61372668785) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61372668785 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 61372668785 R n hRn hbound
-- Prefix-22 exclusion, case 112112121132111311132 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=81806908273. (D_22-31381059609)*n <= 81806908273 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81806908273. -/
theorem prefix22_excl_112112121132111311132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 81806908273) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81806908273 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 81806908273 R n hRn hbound
-- Prefix-22 exclusion, case 112112121221221131111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=83367803761. (D_22-31381059609)*n <= 83367803761 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83367803761. -/
theorem prefix22_excl_112112121221221131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 83367803761) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83367803761 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 83367803761 R n hRn hbound
-- Prefix-22 exclusion, case 112112122122111113231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=84767984497. (D_22-31381059609)*n <= 84767984497 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84767984497. -/
theorem prefix22_excl_112112122122111113231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 84767984497) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84767984497 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 84767984497 R n hRn hbound
-- Prefix-22 exclusion, case 112112123112111122111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=82100202353. (D_22-31381059609)*n <= 82100202353 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82100202353. -/
theorem prefix22_excl_112112123112111122111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 82100202353) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82100202353 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 82100202353 R n hRn hbound
-- Prefix-22 exclusion, case 112112211111212122322 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=66470677873. (D_22-31381059609)*n <= 66470677873 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66470677873. -/
theorem prefix22_excl_112112211111212122322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 66470677873) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66470677873 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 66470677873 R n hRn hbound
-- Prefix-22 exclusion, case 112112211121212121221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=65430080881. (D_22-31381059609)*n <= 65430080881 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65430080881. -/
theorem prefix22_excl_112112211121212121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 65430080881) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65430080881 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 65430080881 R n hRn hbound
-- Prefix-22 exclusion, case 112112211211111111411 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=58937912689. (D_22-31381059609)*n <= 58937912689 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58937912689. -/
theorem prefix22_excl_112112211211111111411 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 58937912689) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58937912689 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 58937912689 R n hRn hbound
-- Prefix-22 exclusion, case 112112221111111122151 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=69285107057. (D_22-31381059609)*n <= 69285107057 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69285107057. -/
theorem prefix22_excl_112112221111111122151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 69285107057) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69285107057 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 69285107057 R n hRn hbound
-- Prefix-22 exclusion, case 112112221212211311121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=108980409713. (D_22-31381059609)*n <= 108980409713 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>108980409713. -/
theorem prefix22_excl_112112221212211311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 108980409713) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 108980409713 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 108980409713 R n hRn hbound
-- Prefix-22 exclusion, case 112113111121113111212 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=64188856433. (D_22-31381059609)*n <= 64188856433 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64188856433. -/
theorem prefix22_excl_112113111121113111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 64188856433) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64188856433 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 64188856433 R n hRn hbound
-- Prefix-22 exclusion, case 112113112111113211121 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=70371158129. (D_22-31381059609)*n <= 70371158129 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70371158129. -/
theorem prefix22_excl_112113112111113211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 70371158129) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70371158129 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 70371158129 R n hRn hbound
-- Prefix-22 exclusion, case 112113122111122112211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=92285935729. (D_22-31381059609)*n <= 92285935729 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92285935729. -/
theorem prefix22_excl_112113122111122112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 92285935729) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92285935729 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 92285935729 R n hRn hbound
-- Prefix-22 exclusion, case 112113211111112113411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=83476030577. (D_22-31381059609)*n <= 83476030577 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83476030577. -/
theorem prefix22_excl_112113211111112113411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 83476030577) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83476030577 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 83476030577 R n hRn hbound
-- Prefix-22 exclusion, case 112121111111115112313 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=61112453041. (D_22-31381059609)*n <= 61112453041 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61112453041. -/
theorem prefix22_excl_112121111111115112313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 61112453041) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61112453041 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 61112453041 R n hRn hbound
-- Prefix-22 exclusion, case 112121111111131111312 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=50779326385. (D_22-31381059609)*n <= 50779326385 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50779326385. -/
theorem prefix22_excl_112121111111131111312 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 50779326385) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50779326385 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 50779326385 R n hRn hbound
-- Prefix-22 exclusion, case 112121111122131112111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=58312091569. (D_22-31381059609)*n <= 58312091569 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58312091569. -/
theorem prefix22_excl_112121111122131112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 58312091569) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58312091569 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 58312091569 R n hRn hbound
-- Prefix-22 exclusion, case 112121111213123111111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=73051183025. (D_22-31381059609)*n <= 73051183025 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73051183025. -/
theorem prefix22_excl_112121111213123111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 73051183025) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73051183025 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 73051183025 R n hRn hbound
-- Prefix-22 exclusion, case 112121112112133211311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=98447335345. (D_22-31381059609)*n <= 98447335345 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>98447335345. -/
theorem prefix22_excl_112121112112133211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 98447335345) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 98447335345 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 98447335345 R n hRn hbound
-- Prefix-22 exclusion, case 112121112121113111113 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=58685743025. (D_22-31381059609)*n <= 58685743025 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58685743025. -/
theorem prefix22_excl_112121112121113111113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 58685743025) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58685743025 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 58685743025 R n hRn hbound
-- Prefix-22 exclusion, case 112121112212114111111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=75411603377. (D_22-31381059609)*n <= 75411603377 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75411603377. -/
theorem prefix22_excl_112121112212114111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 75411603377) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75411603377 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 75411603377 R n hRn hbound
-- Prefix-22 exclusion, case 112121112221121133111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=83935248305. (D_22-31381059609)*n <= 83935248305 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83935248305. -/
theorem prefix22_excl_112121112221121133111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 83935248305) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83935248305 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 83935248305 R n hRn hbound
-- Prefix-22 exclusion, case 112121112312211114112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=100207099825. (D_22-31381059609)*n <= 100207099825 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>100207099825. -/
theorem prefix22_excl_112121112312211114112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 100207099825) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 100207099825 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 100207099825 R n hRn hbound
-- Prefix-22 exclusion, case 112121121121121123111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=62486522801. (D_22-31381059609)*n <= 62486522801 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62486522801. -/
theorem prefix22_excl_112121121121121123111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 62486522801) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62486522801 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 62486522801 R n hRn hbound
-- Prefix-22 exclusion, case 112121121211221111211 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=64584289201. (D_22-31381059609)*n <= 64584289201 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64584289201. -/
theorem prefix22_excl_112121121211221111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 64584289201) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64584289201 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 64584289201 R n hRn hbound
-- Prefix-22 exclusion, case 112121121221321111221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=97399704497. (D_22-31381059609)*n <= 97399704497 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97399704497. -/
theorem prefix22_excl_112121121221321111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 97399704497) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97399704497 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 97399704497 R n hRn hbound
-- Prefix-22 exclusion, case 112121121322121211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=117833943985. (D_22-31381059609)*n <= 117833943985 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>117833943985. -/
theorem prefix22_excl_112121121322121211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 117833943985) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 117833943985 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 117833943985 R n hRn hbound
-- Prefix-22 exclusion, case 112121122111121111111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=61957938097. (D_22-31381059609)*n <= 61957938097 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61957938097. -/
theorem prefix22_excl_112121122111121111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 61957938097) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61957938097 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 61957938097 R n hRn hbound
-- Prefix-22 exclusion, case 112121122131211311211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=109404724145. (D_22-31381059609)*n <= 109404724145 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>109404724145. -/
theorem prefix22_excl_112121122131211311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 109404724145) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 109404724145 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 109404724145 R n hRn hbound
-- Prefix-22 exclusion, case 112121123121211113112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=102441974705. (D_22-31381059609)*n <= 102441974705 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>102441974705. -/
theorem prefix22_excl_112121123121211113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 102441974705) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 102441974705 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 102441974705 R n hRn hbound
-- Prefix-22 exclusion, case 112121131111222131312 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=103922512817. (D_22-31381059609)*n <= 103922512817 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>103922512817. -/
theorem prefix22_excl_112121131111222131312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 103922512817) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 103922512817 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 103922512817 R n hRn hbound
-- Prefix-22 exclusion, case 112121132111311132121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=116353405873. (D_22-31381059609)*n <= 116353405873 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>116353405873. -/
theorem prefix22_excl_112121132111311132121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 116353405873) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 116353405873 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 116353405873 R n hRn hbound
-- Prefix-22 exclusion, case 112121211111112214131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=65337613745. (D_22-31381059609)*n <= 65337613745 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65337613745. -/
theorem prefix22_excl_112121211111112214131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 65337613745) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65337613745 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 65337613745 R n hRn hbound
-- Prefix-22 exclusion, case 112121211121111221221 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=62016953777. (D_22-31381059609)*n <= 62016953777 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62016953777. -/
theorem prefix22_excl_112121211121111221221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 62016953777) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62016953777 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 62016953777 R n hRn hbound
-- Prefix-22 exclusion, case 112121212111111211212 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=63904288177. (D_22-31381059609)*n <= 63904288177 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63904288177. -/
theorem prefix22_excl_112121212111111211212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 63904288177) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63904288177 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 63904288177 R n hRn hbound
-- Prefix-22 exclusion, case 112121222111112112412 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=93335258545. (D_22-31381059609)*n <= 93335258545 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>93335258545. -/
theorem prefix22_excl_112121222111112112412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 93335258545) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 93335258545 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 93335258545 R n hRn hbound
-- Prefix-22 exclusion, case 112121311111111131132 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=73787935153. (D_22-31381059609)*n <= 73787935153 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73787935153. -/
theorem prefix22_excl_112121311111111131132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 73787935153) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73787935153 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 73787935153 R n hRn hbound
-- Prefix-22 exclusion, case 112122111111411111121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=69060806833. (D_22-31381059609)*n <= 69060806833 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69060806833. -/
theorem prefix22_excl_112122111111411111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 69060806833) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69060806833 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 69060806833 R n hRn hbound
-- Prefix-22 exclusion, case 112122111221112113311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=83069167793. (D_22-31381059609)*n <= 83069167793 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83069167793. -/
theorem prefix22_excl_112122111221112113311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 83069167793) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83069167793 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 83069167793 R n hRn hbound
-- Prefix-22 exclusion, case 112122112111111511111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=76886866097. (D_22-31381059609)*n <= 76886866097 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76886866097. -/
theorem prefix22_excl_112122112111111511111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 76886866097) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76886866097 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 76886866097 R n hRn hbound
-- Prefix-22 exclusion, case 112122121211311222211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=124992311473. (D_22-31381059609)*n <= 124992311473 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>124992311473. -/
theorem prefix22_excl_112122121211311222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 124992311473) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 124992311473 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 124992311473 R n hRn hbound
-- Prefix-22 exclusion, case 112122211111111111113 with a22>=10 (run 719): P_22=31381059609, D_22=2^(27+a)>=137438953472, S_22=74690917553. (D_22-31381059609)*n <= 74690917553 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>74690917553. -/
theorem prefix22_excl_112122211111111111113 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 74690917553) := by
  have hD : (137438953472 : Nat) <= 2 ^ (27 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 27 + a)
  have hd : 106057893863 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74690917553 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 74690917553 R n hRn hbound
-- Prefix-22 exclusion, case 112211111111111122111 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=53306769425. (D_22-31381059609)*n <= 53306769425 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>53306769425. -/
theorem prefix22_excl_112211111111111122111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 53306769425) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 53306769425 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 53306769425 R n hRn hbound
-- Prefix-22 exclusion, case 112211111112212121123 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=58372259857. (D_22-31381059609)*n <= 58372259857 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58372259857. -/
theorem prefix22_excl_112211111112212121123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 58372259857) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58372259857 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 58372259857 R n hRn hbound
-- Prefix-22 exclusion, case 112211111121311113331 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=71777460241. (D_22-31381059609)*n <= 71777460241 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71777460241. -/
theorem prefix22_excl_112211111121311113331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 71777460241) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71777460241 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 71777460241 R n hRn hbound
-- Prefix-22 exclusion, case 112211111222111122123 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=66148601873. (D_22-31381059609)*n <= 66148601873 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66148601873. -/
theorem prefix22_excl_112211111222111122123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 66148601873) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66148601873 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 66148601873 R n hRn hbound
-- Prefix-22 exclusion, case 112211112121121121311 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=63627466769. (D_22-31381059609)*n <= 63627466769 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63627466769. -/
theorem prefix22_excl_112211112121121121311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 63627466769) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63627466769 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 63627466769 R n hRn hbound
-- Prefix-22 exclusion, case 112211112311132211131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=107031148561. (D_22-31381059609)*n <= 107031148561 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>107031148561. -/
theorem prefix22_excl_112211112311132211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 107031148561) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 107031148561 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 107031148561 R n hRn hbound
-- Prefix-22 exclusion, case 112211113111121111262 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=79473444881. (D_22-31381059609)*n <= 79473444881 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79473444881. -/
theorem prefix22_excl_112211113111121111262 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 79473444881) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79473444881 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 79473444881 R n hRn hbound
-- Prefix-22 exclusion, case 112211113131211211223 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=107324442641. (D_22-31381059609)*n <= 107324442641 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>107324442641. -/
theorem prefix22_excl_112211113131211211223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 107324442641) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 107324442641 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 107324442641 R n hRn hbound
-- Prefix-22 exclusion, case 112211121111152121122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=90884842513. (D_22-31381059609)*n <= 90884842513 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>90884842513. -/
theorem prefix22_excl_112211121111152121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 90884842513) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 90884842513 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 90884842513 R n hRn hbound
-- Prefix-22 exclusion, case 112211121122112231112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=81254310929. (D_22-31381059609)*n <= 81254310929 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81254310929. -/
theorem prefix22_excl_112211121122112231112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 81254310929) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81254310929 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 81254310929 R n hRn hbound
-- Prefix-22 exclusion, case 112211122112112124122 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=97100289041. (D_22-31381059609)*n <= 97100289041 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97100289041. -/
theorem prefix22_excl_112211122112112124122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 97100289041) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97100289041 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 97100289041 R n hRn hbound
-- Prefix-22 exclusion, case 112211122121122222111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=99181483025. (D_22-31381059609)*n <= 99181483025 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99181483025. -/
theorem prefix22_excl_112211122121122222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 99181483025) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99181483025 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 99181483025 R n hRn hbound
-- Prefix-22 exclusion, case 112211123111122121212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=92218733585. (D_22-31381059609)*n <= 92218733585 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92218733585. -/
theorem prefix22_excl_112211123111122121212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 92218733585) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92218733585 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 92218733585 R n hRn hbound
-- Prefix-22 exclusion, case 112211131122111211122 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=85043047441. (D_22-31381059609)*n <= 85043047441 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>85043047441. -/
theorem prefix22_excl_112211131122111211122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 85043047441) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 85043047441 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 85043047441 R n hRn hbound
-- Prefix-22 exclusion, case 112211211121131112512 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=92728481297. (D_22-31381059609)*n <= 92728481297 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92728481297. -/
theorem prefix22_excl_112211211121131112512 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 92728481297) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92728481297 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 92728481297 R n hRn hbound
-- Prefix-22 exclusion, case 112211212131112312122 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=123540555281. (D_22-31381059609)*n <= 123540555281 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>123540555281. -/
theorem prefix22_excl_112211212131112312122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 123540555281) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 123540555281 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 123540555281 R n hRn hbound
-- Prefix-22 exclusion, case 112211221111212112112 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=76182412817. (D_22-31381059609)*n <= 76182412817 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76182412817. -/
theorem prefix22_excl_112211221111212112112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 76182412817) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76182412817 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 76182412817 R n hRn hbound
-- Prefix-22 exclusion, case 112211221211111112321 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=82591718929. (D_22-31381059609)*n <= 82591718929 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>82591718929. -/
theorem prefix22_excl_112211221211111112321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 82591718929) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 82591718929 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 82591718929 R n hRn hbound
-- Prefix-22 exclusion, case 112212111111123211112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=71185596689. (D_22-31381059609)*n <= 71185596689 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71185596689. -/
theorem prefix22_excl_112212111111123211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 71185596689) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71185596689 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 71185596689 R n hRn hbound
-- Prefix-22 exclusion, case 112212111113111112117 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=78768079121. (D_22-31381059609)*n <= 78768079121 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78768079121. -/
theorem prefix22_excl_112212111113111112117 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 78768079121) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78768079121 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 78768079121 R n hRn hbound
-- Prefix-22 exclusion, case 112212111141111121141 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=90612384017. (D_22-31381059609)*n <= 90612384017 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>90612384017. -/
theorem prefix22_excl_112212111141111121141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 90612384017) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 90612384017 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 90612384017 R n hRn hbound
-- Prefix-22 exclusion, case 112212111311111111312 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=78247780625. (D_22-31381059609)*n <= 78247780625 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78247780625. -/
theorem prefix22_excl_112212111311111111312 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 78247780625) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78247780625 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 78247780625 R n hRn hbound
-- Prefix-22 exclusion, case 112212112111231121211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=89079623953. (D_22-31381059609)*n <= 89079623953 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>89079623953. -/
theorem prefix22_excl_112212112111231121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 89079623953) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 89079623953 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 89079623953 R n hRn hbound
-- Prefix-22 exclusion, case 112212121211111311412 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=97721780497. (D_22-31381059609)*n <= 97721780497 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97721780497. -/
theorem prefix22_excl_112212121211111311412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 97721780497) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97721780497 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 97721780497 R n hRn hbound
-- Prefix-22 exclusion, case 112212211222112111111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=122685025553. (D_22-31381059609)*n <= 122685025553 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>122685025553. -/
theorem prefix22_excl_112212211222112111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 122685025553) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 122685025553 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 122685025553 R n hRn hbound
-- Prefix-22 exclusion, case 121111111111113242212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=54975686237. (D_22-31381059609)*n <= 54975686237 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54975686237. -/
theorem prefix22_excl_121111111111113242212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 54975686237) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54975686237 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 54975686237 R n hRn hbound
-- Prefix-22 exclusion, case 121111111111121311111 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=46049388125. (D_22-31381059609)*n <= 46049388125 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46049388125. -/
theorem prefix22_excl_121111111111121311111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 46049388125) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46049388125 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 46049388125 R n hRn hbound
-- Prefix-22 exclusion, case 121111111111133213112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52761912925. (D_22-31381059609)*n <= 52761912925 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52761912925. -/
theorem prefix22_excl_121111111111133213112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52761912925) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52761912925 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52761912925 R n hRn hbound
-- Prefix-22 exclusion, case 121111111111215121412 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=62525023837. (D_22-31381059609)*n <= 62525023837 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62525023837. -/
theorem prefix22_excl_121111111111215121412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 62525023837) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62525023837 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 62525023837 R n hRn hbound
-- Prefix-22 exclusion, case 121111111111231111121 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=46957405789. (D_22-31381059609)*n <= 46957405789 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46957405789. -/
theorem prefix22_excl_121111111111231111121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 46957405789) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46957405789 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 46957405789 R n hRn hbound
-- Prefix-22 exclusion, case 121111111112221211131 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=48450373213. (D_22-31381059609)*n <= 48450373213 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48450373213. -/
theorem prefix22_excl_121111111112221211131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 48450373213) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48450373213 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 48450373213 R n hRn hbound
-- Prefix-22 exclusion, case 121111111113122411211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=60964128349. (D_22-31381059609)*n <= 60964128349 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60964128349. -/
theorem prefix22_excl_121111111113122411211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 60964128349) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60964128349 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 60964128349 R n hRn hbound
-- Prefix-22 exclusion, case 121111111113211311111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=50094130781. (D_22-31381059609)*n <= 50094130781 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50094130781. -/
theorem prefix22_excl_121111111113211311111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 50094130781) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50094130781 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 50094130781 R n hRn hbound
-- Prefix-22 exclusion, case 121111111121211151221 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=52601198173. (D_22-31381059609)*n <= 52601198173 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52601198173. -/
theorem prefix22_excl_121111111121211151221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 52601198173) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52601198173 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 52601198173 R n hRn hbound
-- Prefix-22 exclusion, case 121111111121411141321 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=69648488029. (D_22-31381059609)*n <= 69648488029 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69648488029. -/
theorem prefix22_excl_121111111121411141321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 69648488029) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69648488029 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 69648488029 R n hRn hbound
-- Prefix-22 exclusion, case 121111111131111312151 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=54095803997. (D_22-31381059609)*n <= 54095803997 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54095803997. -/
theorem prefix22_excl_121111111131111312151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 54095803997) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54095803997 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 54095803997 R n hRn hbound
-- Prefix-22 exclusion, case 121111111143212111112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=80972494429. (D_22-31381059609)*n <= 80972494429 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80972494429. -/
theorem prefix22_excl_121111111143212111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 80972494429) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80972494429 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 80972494429 R n hRn hbound
-- Prefix-22 exclusion, case 121111111211111211121 with a22>=11 (run 719): P_22=31381059609, D_22=2^(25+a)>=68719476736, S_22=46616079965. (D_22-31381059609)*n <= 46616079965 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>46616079965. -/
theorem prefix22_excl_121111111211111211121 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 31381059609) * n <= 46616079965) := by
  have hD : (68719476736 : Nat) <= 2 ^ (25 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 25 + a)
  have hd : 37338417127 <= 2 ^ (25 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (25 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 46616079965 < (2 ^ (25 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (25 + a)) 46616079965 R n hRn hbound
-- Prefix-22 exclusion, case 121111111211231232121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=63258259037. (D_22-31381059609)*n <= 63258259037 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63258259037. -/
theorem prefix22_excl_121111111211231232121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 63258259037) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63258259037 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 63258259037 R n hRn hbound
-- Prefix-22 exclusion, case 121111111211341121131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=67420647005. (D_22-31381059609)*n <= 67420647005 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67420647005. -/
theorem prefix22_excl_121111111211341121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 67420647005) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67420647005 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 67420647005 R n hRn hbound
-- Prefix-22 exclusion, case 121111111212111111311 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=47589568093. (D_22-31381059609)*n <= 47589568093 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>47589568093. -/
theorem prefix22_excl_121111111212111111311 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 47589568093) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 47589568093 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 47589568093 R n hRn hbound
-- Prefix-22 exclusion, case 121111111213112221242 with a22>=3 (run 719): P_22=31381059609, D_22=2^(33+a)>=68719476736, S_22=68461243997. (D_22-31381059609)*n <= 68461243997 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>68461243997. -/
theorem prefix22_excl_121111111213112221242 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 68461243997) := by
  have hD : (68719476736 : Nat) <= 2 ^ (33 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 33 + a)
  have hd : 37338417127 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 68461243997 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 68461243997 R n hRn hbound
-- Prefix-22 exclusion, case 121111111222211311212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=58244124253. (D_22-31381059609)*n <= 58244124253 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58244124253. -/
theorem prefix22_excl_121111111222211311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 58244124253) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58244124253 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 58244124253 R n hRn hbound
-- Prefix-22 exclusion, case 121111111232111121111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=55390768733. (D_22-31381059609)*n <= 55390768733 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55390768733. -/
theorem prefix22_excl_121111111232111121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 55390768733) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55390768733 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 55390768733 R n hRn hbound
-- Prefix-22 exclusion, case 121111111311122111121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=50633506397. (D_22-31381059609)*n <= 50633506397 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50633506397. -/
theorem prefix22_excl_121111111311122111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 50633506397) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50633506397 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 50633506397 R n hRn hbound
-- Prefix-22 exclusion, case 121111112111112211314 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=48980210269. (D_22-31381059609)*n <= 48980210269 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>48980210269. -/
theorem prefix22_excl_121111112111112211314 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 48980210269) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 48980210269 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 48980210269 R n hRn hbound
-- Prefix-22 exclusion, case 121111112112122211511 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=60758225501. (D_22-31381059609)*n <= 60758225501 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60758225501. -/
theorem prefix22_excl_121111112112122211511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 60758225501) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60758225501 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 60758225501 R n hRn hbound
-- Prefix-22 exclusion, case 121111112114112111223 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=58677031517. (D_22-31381059609)*n <= 58677031517 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>58677031517. -/
theorem prefix22_excl_121111112114112111223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 58677031517) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 58677031517 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 58677031517 R n hRn hbound
-- Prefix-22 exclusion, case 121111112121111232222 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=54836073053. (D_22-31381059609)*n <= 54836073053 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54836073053. -/
theorem prefix22_excl_121111112121111232222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 54836073053) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54836073053 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 54836073053 R n hRn hbound
-- Prefix-22 exclusion, case 121111112312112211111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=62174978653. (D_22-31381059609)*n <= 62174978653 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62174978653. -/
theorem prefix22_excl_121111112312112211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 62174978653) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62174978653 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 62174978653 R n hRn hbound
-- Prefix-22 exclusion, case 121111113111111212111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=50813684317. (D_22-31381059609)*n <= 50813684317 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>50813684317. -/
theorem prefix22_excl_121111113111111212111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 50813684317) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 50813684317 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 50813684317 R n hRn hbound
-- Prefix-22 exclusion, case 121111113111231141122 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=73629059677. (D_22-31381059609)*n <= 73629059677 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73629059677. -/
theorem prefix22_excl_121111113111231141122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 73629059677) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73629059677 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 73629059677 R n hRn hbound
-- Prefix-22 exclusion, case 121111114122111112242 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=86088088157. (D_22-31381059609)*n <= 86088088157 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86088088157. -/
theorem prefix22_excl_121111114122111112242 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 86088088157) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86088088157 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 86088088157 R n hRn hbound
-- Prefix-22 exclusion, case 121111115112111121323 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=92010240605. (D_22-31381059609)*n <= 92010240605 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92010240605. -/
theorem prefix22_excl_121111115112111121323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 92010240605) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92010240605 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 92010240605 R n hRn hbound
-- Prefix-22 exclusion, case 121111121111111441112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=55712438365. (D_22-31381059609)*n <= 55712438365 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55712438365. -/
theorem prefix22_excl_121111121111111441112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 55712438365) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55712438365 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 55712438365 R n hRn hbound
-- Prefix-22 exclusion, case 121111121111322141121 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=68531050589. (D_22-31381059609)*n <= 68531050589 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>68531050589. -/
theorem prefix22_excl_121111121111322141121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 68531050589) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 68531050589 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 68531050589 R n hRn hbound
-- Prefix-22 exclusion, case 121111121112111311321 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=51384326237. (D_22-31381059609)*n <= 51384326237 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51384326237. -/
theorem prefix22_excl_121111121112111311321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 51384326237) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51384326237 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 51384326237 R n hRn hbound
-- Prefix-22 exclusion, case 121111121113111212111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=51854907485. (D_22-31381059609)*n <= 51854907485 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51854907485. -/
theorem prefix22_excl_121111121113111212111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 51854907485) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51854907485 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 51854907485 R n hRn hbound
-- Prefix-22 exclusion, case 121111121132132112114 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=86297507933. (D_22-31381059609)*n <= 86297507933 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>86297507933. -/
theorem prefix22_excl_121111121132132112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 86297507933) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 86297507933 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 86297507933 R n hRn hbound
-- Prefix-22 exclusion, case 121111121141113211121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=71198832733. (D_22-31381059609)*n <= 71198832733 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71198832733. -/
theorem prefix22_excl_121111121141113211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 71198832733) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71198832733 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 71198832733 R n hRn hbound
-- Prefix-22 exclusion, case 121111121211121513111 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=74292488285. (D_22-31381059609)*n <= 74292488285 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>74292488285. -/
theorem prefix22_excl_121111121211121513111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 74292488285) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74292488285 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 74292488285 R n hRn hbound
-- Prefix-22 exclusion, case 121111121221211111144 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=60234410077. (D_22-31381059609)*n <= 60234410077 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60234410077. -/
theorem prefix22_excl_121111121221211111144 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 60234410077) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60234410077 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 60234410077 R n hRn hbound
-- Prefix-22 exclusion, case 121111121231231111112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=83923019869. (D_22-31381059609)*n <= 83923019869 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83923019869. -/
theorem prefix22_excl_121111121231231111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 83923019869) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83923019869 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 83923019869 R n hRn hbound
-- Prefix-22 exclusion, case 121111121311111221122 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=56426596445. (D_22-31381059609)*n <= 56426596445 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>56426596445. -/
theorem prefix22_excl_121111121311111221122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 56426596445) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 56426596445 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 56426596445 R n hRn hbound
-- Prefix-22 exclusion, case 121111122113221111122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=69557579869. (D_22-31381059609)*n <= 69557579869 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69557579869. -/
theorem prefix22_excl_121111122113221111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 69557579869) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69557579869 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 69557579869 R n hRn hbound
-- Prefix-22 exclusion, case 121111122131112111411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=66236919901. (D_22-31381059609)*n <= 66236919901 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66236919901. -/
theorem prefix22_excl_121111122131112111411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 66236919901) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66236919901 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 66236919901 R n hRn hbound
-- Prefix-22 exclusion, case 121111123121112211232 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=75640447069. (D_22-31381059609)*n <= 75640447069 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75640447069. -/
theorem prefix22_excl_121111123121112211232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 75640447069) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75640447069 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 75640447069 R n hRn hbound
-- Prefix-22 exclusion, case 121111124111112311112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=81562599517. (D_22-31381059609)*n <= 81562599517 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81562599517. -/
theorem prefix22_excl_121111124111112311112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 81562599517) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81562599517 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 81562599517 R n hRn hbound
-- Prefix-22 exclusion, case 121111131111212124111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=63495814237. (D_22-31381059609)*n <= 63495814237 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>63495814237. -/
theorem prefix22_excl_121111131111212124111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 63495814237) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 63495814237 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 63495814237 R n hRn hbound
-- Prefix-22 exclusion, case 121111131211111111312 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=57573661789. (D_22-31381059609)*n <= 57573661789 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57573661789. -/
theorem prefix22_excl_121111131211111111312 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 57573661789) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57573661789 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 57573661789 R n hRn hbound
-- Prefix-22 exclusion, case 121111132211111141111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=73973083229. (D_22-31381059609)*n <= 73973083229 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73973083229. -/
theorem prefix22_excl_121111132211111141111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 73973083229) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73973083229 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 73973083229 R n hRn hbound
-- Prefix-22 exclusion, case 121111141111111122223 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=66310243421. (D_22-31381059609)*n <= 66310243421 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66310243421. -/
theorem prefix22_excl_121111141111111122223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 66310243421) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66310243421 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 66310243421 R n hRn hbound
-- Prefix-22 exclusion, case 121111211111113113322 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=54940782941. (D_22-31381059609)*n <= 54940782941 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54940782941. -/
theorem prefix22_excl_121111211111113113322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 54940782941) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54940782941 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 54940782941 R n hRn hbound
-- Prefix-22 exclusion, case 121111211111213111321 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=52859588957. (D_22-31381059609)*n <= 52859588957 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52859588957. -/
theorem prefix22_excl_121111211111213111321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 52859588957) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52859588957 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 52859588957 R n hRn hbound
-- Prefix-22 exclusion, case 121111211112151311121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=81751183709. (D_22-31381059609)*n <= 81751183709 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81751183709. -/
theorem prefix22_excl_121111211112151311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 81751183709) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81751183709 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 81751183709 R n hRn hbound
-- Prefix-22 exclusion, case 121111211121112121111 with a22>=10 (run 719): P_22=31381059609, D_22=2^(26+a)>=68719476736, S_22=51401404765. (D_22-31381059609)*n <= 51401404765 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>51401404765. -/
theorem prefix22_excl_121111211121112121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 51401404765) := by
  have hD : (68719476736 : Nat) <= 2 ^ (26 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 26 + a)
  have hd : 37338417127 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 51401404765 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 51401404765 R n hRn hbound
-- Prefix-22 exclusion, case 121111211121211211131 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=52876161373. (D_22-31381059609)*n <= 52876161373 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>52876161373. -/
theorem prefix22_excl_121111211121211211131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 52876161373) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 52876161373 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 52876161373 R n hRn hbound
-- Prefix-22 exclusion, case 121111211211323112111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=75535737181. (D_22-31381059609)*n <= 75535737181 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75535737181. -/
theorem prefix22_excl_121111211211323112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 75535737181) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75535737181 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 75535737181 R n hRn hbound
-- Prefix-22 exclusion, case 121111212211112124112 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=67225028957. (D_22-31381059609)*n <= 67225028957 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>67225028957. -/
theorem prefix22_excl_121111212211112124112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 67225028957) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 67225028957 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 67225028957 R n hRn hbound
-- Prefix-22 exclusion, case 121111212212121131122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=71387416925. (D_22-31381059609)*n <= 71387416925 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71387416925. -/
theorem prefix22_excl_121111212212121131122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 71387416925) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71387416925 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 71387416925 R n hRn hbound
-- Prefix-22 exclusion, case 121111213123111111221 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=89901177181. (D_22-31381059609)*n <= 89901177181 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>89901177181. -/
theorem prefix22_excl_121111213123111111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 89901177181) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 89901177181 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 89901177181 R n hRn hbound
-- Prefix-22 exclusion, case 121111214113111211111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=100118296925. (D_22-31381059609)*n <= 100118296925 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>100118296925. -/
theorem prefix22_excl_121111214113111211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 100118296925) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 100118296925 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 100118296925 R n hRn hbound
-- Prefix-22 exclusion, case 121111221111111231121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=55877416285. (D_22-31381059609)*n <= 55877416285 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>55877416285. -/
theorem prefix22_excl_121111221111111231121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 55877416285) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 55877416285 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 55877416285 R n hRn hbound
-- Prefix-22 exclusion, case 121111221211211123112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=65391940957. (D_22-31381059609)*n <= 65391940957 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>65391940957. -/
theorem prefix22_excl_121111221211211123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 65391940957) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 65391940957 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 65391940957 R n hRn hbound
-- Prefix-22 exclusion, case 121111223112112122113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=96402883933. (D_22-31381059609)*n <= 96402883933 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>96402883933. -/
theorem prefix22_excl_121111223112112122113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 96402883933) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 96402883933 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 96402883933 R n hRn hbound
-- Prefix-22 exclusion, case 121111231111211212122 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=69833555293. (D_22-31381059609)*n <= 69833555293 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69833555293. -/
theorem prefix22_excl_121111231111211212122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 69833555293) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69833555293 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 69833555293 R n hRn hbound
-- Prefix-22 exclusion, case 121111231112311211312 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=97883422045. (D_22-31381059609)*n <= 97883422045 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97883422045. -/
theorem prefix22_excl_121111231112311211312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 97883422045) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97883422045 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 97883422045 R n hRn hbound
-- Prefix-22 exclusion, case 121111232111222111211 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=99444317533. (D_22-31381059609)*n <= 99444317533 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99444317533. -/
theorem prefix22_excl_121111232111222111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 99444317533) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99444317533 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 99444317533 R n hRn hbound
-- Prefix-22 exclusion, case 121111311111114321211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=80640780125. (D_22-31381059609)*n <= 80640780125 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80640780125. -/
theorem prefix22_excl_121111311111114321211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 80640780125) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80640780125 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 80640780125 R n hRn hbound
-- Prefix-22 exclusion, case 121111312211111212122 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=75144501085. (D_22-31381059609)*n <= 75144501085 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75144501085. -/
theorem prefix22_excl_121111312211111212122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 75144501085) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75144501085 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 75144501085 R n hRn hbound
-- Prefix-22 exclusion, case 121111321111111115112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=70702886749. (D_22-31381059609)*n <= 70702886749 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70702886749. -/
theorem prefix22_excl_121111321111111115112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 70702886749) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70702886749 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 70702886749 R n hRn hbound
-- Prefix-22 exclusion, case 121111321112112133211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=100635078493. (D_22-31381059609)*n <= 100635078493 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>100635078493. -/
theorem prefix22_excl_121111321112112133211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 100635078493) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 100635078493 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 100635078493 R n hRn hbound
-- Prefix-22 exclusion, case 121112111111113322114 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=61432071901. (D_22-31381059609)*n <= 61432071901 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61432071901. -/
theorem prefix22_excl_121112111111113322114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 61432071901) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61432071901 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 61432071901 R n hRn hbound
-- Prefix-22 exclusion, case 121112111112141112311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=62472668893. (D_22-31381059609)*n <= 62472668893 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62472668893. -/
theorem prefix22_excl_121112111112141112311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 62472668893) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62472668893 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 62472668893 R n hRn hbound
-- Prefix-22 exclusion, case 121112111121112231141 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=60845483741. (D_22-31381059609)*n <= 60845483741 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60845483741. -/
theorem prefix22_excl_121112111121112231141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 60845483741) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60845483741 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 60845483741 R n hRn hbound
-- Prefix-22 exclusion, case 121112111211111221114 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=54242318045. (D_22-31381059609)*n <= 54242318045 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>54242318045. -/
theorem prefix22_excl_121112111211111221114 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 54242318045) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 54242318045 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 54242318045 R n hRn hbound
-- Prefix-22 exclusion, case 121112111212111124212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=62765962973. (D_22-31381059609)*n <= 62765962973 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62765962973. -/
theorem prefix22_excl_121112111212111124212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 62765962973) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62765962973 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 62765962973 R n hRn hbound
-- Prefix-22 exclusion, case 121112111311211111214 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=61072488157. (D_22-31381059609)*n <= 61072488157 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61072488157. -/
theorem prefix22_excl_121112111311211111214 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 61072488157) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61072488157 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 61072488157 R n hRn hbound
-- Prefix-22 exclusion, case 121112112111112431211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=75210923741. (D_22-31381059609)*n <= 75210923741 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>75210923741. -/
theorem prefix22_excl_121112112111112431211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 75210923741) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 75210923741 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 75210923741 R n hRn hbound
-- Prefix-22 exclusion, case 121112112221112115211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=92844801757. (D_22-31381059609)*n <= 92844801757 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92844801757. -/
theorem prefix22_excl_121112112221112115211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 92844801757) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92844801757 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 92844801757 R n hRn hbound
-- Prefix-22 exclusion, case 121112121112111212222 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=60691802845. (D_22-31381059609)*n <= 60691802845 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60691802845. -/
theorem prefix22_excl_121112121112111212222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 60691802845) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60691802845 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 60691802845 R n hRn hbound
-- Prefix-22 exclusion, case 121112121113111113212 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=64854190813. (D_22-31381059609)*n <= 64854190813 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64854190813. -/
theorem prefix22_excl_121112121113111113212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 64854190813) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64854190813 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 64854190813 R n hRn hbound
-- Prefix-22 exclusion, case 121112121132121121311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=89715976925. (D_22-31381059609)*n <= 89715976925 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>89715976925. -/
theorem prefix22_excl_121112121132121121311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 89715976925) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 89715976925 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 89715976925 R n hRn hbound
-- Prefix-22 exclusion, case 121112121211212131131 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=74030713565. (D_22-31381059609)*n <= 74030713565 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>74030713565. -/
theorem prefix22_excl_121112121211212131131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 74030713565) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 74030713565 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 74030713565 R n hRn hbound
-- Prefix-22 exclusion, case 121112121311111111131 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=69165730525. (D_22-31381059609)*n <= 69165730525 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>69165730525. -/
theorem prefix22_excl_121112121311111111131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 69165730525) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 69165730525 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 69165730525 R n hRn hbound
-- Prefix-22 exclusion, case 121112123112122212113 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=124369009373. (D_22-31381059609)*n <= 124369009373 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>124369009373. -/
theorem prefix22_excl_121112123112122212113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 124369009373) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 124369009373 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 124369009373 R n hRn hbound
-- Prefix-22 exclusion, case 121112123121111231121 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=102761593565. (D_22-31381059609)*n <= 102761593565 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>102761593565. -/
theorem prefix22_excl_121112123121111231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 102761593565) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 102761593565 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 102761593565 R n hRn hbound
-- Prefix-22 exclusion, case 121112132111211211411 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=95198188253. (D_22-31381059609)*n <= 95198188253 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>95198188253. -/
theorem prefix22_excl_121112132111211211411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 95198188253) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 95198188253 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 95198188253 R n hRn hbound
-- Prefix-22 exclusion, case 121112211111113511111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=80689618141. (D_22-31381059609)*n <= 80689618141 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80689618141. -/
theorem prefix22_excl_121112211111113511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 80689618141) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80689618141 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 80689618141 R n hRn hbound
-- Prefix-22 exclusion, case 121112211121112213231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=77368958173. (D_22-31381059609)*n <= 77368958173 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77368958173. -/
theorem prefix22_excl_121112211121112213231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 77368958173) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77368958173 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 77368958173 R n hRn hbound
-- Prefix-22 exclusion, case 121112211124112212111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=116156243165. (D_22-31381059609)*n <= 116156243165 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>116156243165. -/
theorem prefix22_excl_121112211124112212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 116156243165) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 116156243165 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 116156243165 R n hRn hbound
-- Prefix-22 exclusion, case 121112211212111131222 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=72619982045. (D_22-31381059609)*n <= 72619982045 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72619982045. -/
theorem prefix22_excl_121112211212111131222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 72619982045) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72619982045 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 72619982045 R n hRn hbound
-- Prefix-22 exclusion, case 121112212114111111241 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=101937450205. (D_22-31381059609)*n <= 101937450205 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>101937450205. -/
theorem prefix22_excl_121112212114111111241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 101937450205) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 101937450205 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 101937450205 R n hRn hbound
-- Prefix-22 exclusion, case 121112221112111222111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=77061596381. (D_22-31381059609)*n <= 77061596381 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77061596381. -/
theorem prefix22_excl_121112221112111222111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 77061596381) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77061596381 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 77061596381 R n hRn hbound
-- Prefix-22 exclusion, case 121112222111132121111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=106539779293. (D_22-31381059609)*n <= 106539779293 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>106539779293. -/
theorem prefix22_excl_121112222111132121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 106539779293) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 106539779293 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 106539779293 R n hRn hbound
-- Prefix-22 exclusion, case 121112311212111113111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=92328020189. (D_22-31381059609)*n <= 92328020189 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>92328020189. -/
theorem prefix22_excl_121112311212111113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 92328020189) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 92328020189 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 92328020189 R n hRn hbound
-- Prefix-22 exclusion, case 121113111121112111311 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=66729215965. (D_22-31381059609)*n <= 66729215965 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66729215965. -/
theorem prefix22_excl_121113111121112111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 66729215965) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66729215965 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 66729215965 R n hRn hbound
-- Prefix-22 exclusion, case 121113111311212114111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=99395479517. (D_22-31381059609)*n <= 99395479517 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99395479517. -/
theorem prefix22_excl_121113111311212114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 99395479517) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99395479517 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 99395479517 R n hRn hbound
-- Prefix-22 exclusion, case 121113112111112141112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=76132743133. (D_22-31381059609)*n <= 76132743133 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>76132743133. -/
theorem prefix22_excl_121113112111112141112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 76132743133) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 76132743133 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 76132743133 R n hRn hbound
-- Prefix-22 exclusion, case 121113121221221111132 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=121149542365. (D_22-31381059609)*n <= 121149542365 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>121149542365. -/
theorem prefix22_excl_121113121221221111132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 121149542365) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 121149542365 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 121149542365 R n hRn hbound
-- Prefix-22 exclusion, case 121113211212112211112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=103163114461. (D_22-31381059609)*n <= 103163114461 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>103163114461. -/
theorem prefix22_excl_121113211212112211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 103163114461) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 103163114461 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 103163114461 R n hRn hbound
-- Prefix-22 exclusion, case 121121111111511113112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=66807748381. (D_22-31381059609)*n <= 66807748381 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66807748381. -/
theorem prefix22_excl_121121111111511113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 66807748381) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66807748381 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 66807748381 R n hRn hbound
-- Prefix-22 exclusion, case 121121111112132121111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=60935313181. (D_22-31381059609)*n <= 60935313181 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60935313181. -/
theorem prefix22_excl_121121111112132121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 60935313181) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60935313181 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 60935313181 R n hRn hbound
-- Prefix-22 exclusion, case 121121111113222211111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=72143312669. (D_22-31381059609)*n <= 72143312669 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72143312669. -/
theorem prefix22_excl_121121111113222211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 72143312669) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72143312669 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 72143312669 R n hRn hbound
-- Prefix-22 exclusion, case 121121111121113231142 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=77024868125. (D_22-31381059609)*n <= 77024868125 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77024868125. -/
theorem prefix22_excl_121121111121113231142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 77024868125) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77024868125 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 77024868125 R n hRn hbound
-- Prefix-22 exclusion, case 121121111211121112121 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=57003206429. (D_22-31381059609)*n <= 57003206429 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>57003206429. -/
theorem prefix22_excl_121121111211121112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 57003206429) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 57003206429 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 57003206429 R n hRn hbound
-- Prefix-22 exclusion, case 121121111211311121221 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=61699188509. (D_22-31381059609)*n <= 61699188509 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61699188509. -/
theorem prefix22_excl_121121111211311121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 61699188509) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61699188509 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 61699188509 R n hRn hbound
-- Prefix-22 exclusion, case 121121112111113124213 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=78505406237. (D_22-31381059609)*n <= 78505406237 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78505406237. -/
theorem prefix22_excl_121121112111113124213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 78505406237) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78505406237 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 78505406237 R n hRn hbound
-- Prefix-22 exclusion, case 121121112121112111212 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=61226102557. (D_22-31381059609)*n <= 61226102557 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>61226102557. -/
theorem prefix22_excl_121121112121112111212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 61226102557) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 61226102557 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 61226102557 R n hRn hbound
-- Prefix-22 exclusion, case 121121112212111211121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=66677673757. (D_22-31381059609)*n <= 66677673757 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66677673757. -/
theorem prefix22_excl_121121112212111211121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 66677673757) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66677673757 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 66677673757 R n hRn hbound
-- Prefix-22 exclusion, case 121121112311212111113 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=79933722397. (D_22-31381059609)*n <= 79933722397 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>79933722397. -/
theorem prefix22_excl_121121112311212111113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 79933722397) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 79933722397 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 79933722397 R n hRn hbound
-- Prefix-22 exclusion, case 121121121121123111131 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=71469333277. (D_22-31381059609)*n <= 71469333277 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71469333277. -/
theorem prefix22_excl_121121121121123111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 71469333277) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71469333277 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 71469333277 R n hRn hbound
-- Prefix-22 exclusion, case 121121211111112121412 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=64656747805. (D_22-31381059609)*n <= 64656747805 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>64656747805. -/
theorem prefix22_excl_121121211111112121412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 64656747805) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 64656747805 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 64656747805 R n hRn hbound
-- Prefix-22 exclusion, case 121121211112121123122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=71032909085. (D_22-31381059609)*n <= 71032909085 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>71032909085. -/
theorem prefix22_excl_121121211112121123122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 71032909085) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 71032909085 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 71032909085 R n hRn hbound
-- Prefix-22 exclusion, case 121121211221111211111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=72358513949. (D_22-31381059609)*n <= 72358513949 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72358513949. -/
theorem prefix22_excl_121121211221111211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 72358513949) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72358513949 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 72358513949 R n hRn hbound
-- Prefix-22 exclusion, case 121121211321113111321 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=111314799901. (D_22-31381059609)*n <= 111314799901 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>111314799901. -/
theorem prefix22_excl_121121211321113111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 111314799901) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 111314799901 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 111314799901 R n hRn hbound
-- Prefix-22 exclusion, case 121121212111111122141 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=70739615005. (D_22-31381059609)*n <= 70739615005 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>70739615005. -/
theorem prefix22_excl_121121212111111122141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 70739615005) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 70739615005 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 70739615005 R n hRn hbound
-- Prefix-22 exclusion, case 121121212212211311111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=110434917661. (D_22-31381059609)*n <= 110434917661 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>110434917661. -/
theorem prefix22_excl_121121212212211311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 110434917661) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 110434917661 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 110434917661 R n hRn hbound
-- Prefix-22 exclusion, case 121121221121111115111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=84584756509. (D_22-31381059609)*n <= 84584756509 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84584756509. -/
theorem prefix22_excl_121121221121111115111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 84584756509) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84584756509 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 84584756509 R n hRn hbound
-- Prefix-22 exclusion, case 121121221221111132311 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=115756414237. (D_22-31381059609)*n <= 115756414237 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>115756414237. -/
theorem prefix22_excl_121121221221111132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 115756414237) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 115756414237 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 115756414237 R n hRn hbound
-- Prefix-22 exclusion, case 121121222111111111111 with a22>=11 (run 719): P_22=31381059609, D_22=2^(26+a)>=137438953472, S_22=83661804829. (D_22-31381059609)*n <= 83661804829 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>83661804829. -/
theorem prefix22_excl_121121222111111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 31381059609) * n <= 83661804829) := by
  have hD : (137438953472 : Nat) <= 2 ^ (26 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 26 + a)
  have hd : 106057893863 <= 2 ^ (26 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (26 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 83661804829 < (2 ^ (26 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (26 + a)) 83661804829 R n hRn hbound
-- Prefix-22 exclusion, case 121122111122112211125 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=84923504669. (D_22-31381059609)*n <= 84923504669 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84923504669. -/
theorem prefix22_excl_121122111122112211125 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 84923504669) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84923504669 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 84923504669 R n hRn hbound
-- Prefix-22 exclusion, case 121122113111122112231 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=104477861917. (D_22-31381059609)*n <= 104477861917 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>104477861917. -/
theorem prefix22_excl_121122113111122112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 104477861917) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 104477861917 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 104477861917 R n hRn hbound
-- Prefix-22 exclusion, case 121122121111411111211 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=93206077469. (D_22-31381059609)*n <= 93206077469 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>93206077469. -/
theorem prefix22_excl_121122121111411111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 93206077469) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 93206077469 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 93206077469 R n hRn hbound
-- Prefix-22 exclusion, case 121211111111111132422 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=62960668541. (D_22-31381059609)*n <= 62960668541 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>62960668541. -/
theorem prefix22_excl_121211111111111132422 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 62960668541) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 62960668541 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 62960668541 R n hRn hbound
-- Prefix-22 exclusion, case 121211111111311113121 with a22>=8 (run 719): P_22=31381059609, D_22=2^(28+a)>=68719476736, S_22=60746895229. (D_22-31381059609)*n <= 60746895229 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>60746895229. -/
theorem prefix22_excl_121211111111311113121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 60746895229) := by
  have hD : (68719476736 : Nat) <= 2 ^ (28 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 28 + a)
  have hd : 37338417127 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 60746895229 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 60746895229 R n hRn hbound
-- Prefix-22 exclusion, case 121211111112113411211 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=72591200125. (D_22-31381059609)*n <= 72591200125 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72591200125. -/
theorem prefix22_excl_121211111112113411211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 72591200125) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72591200125 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 72591200125 R n hRn hbound
-- Prefix-22 exclusion, case 121211111121121222115 with a22>=4 (run 719): P_22=31381059609, D_22=2^(32+a)>=68719476736, S_22=66669047677. (D_22-31381059609)*n <= 66669047677 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66669047677. -/
theorem prefix22_excl_121211111121121222115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 66669047677) := by
  have hD : (68719476736 : Nat) <= 2 ^ (32 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 32 + a)
  have hd : 37338417127 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66669047677 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 66669047677 R n hRn hbound
-- Prefix-22 exclusion, case 121211111123121122111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=72104046461. (D_22-31381059609)*n <= 72104046461 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72104046461. -/
theorem prefix22_excl_121211111123121122111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 72104046461) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72104046461 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 72104046461 R n hRn hbound
-- Prefix-22 exclusion, case 121211111141221111122 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=80594546557. (D_22-31381059609)*n <= 80594546557 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80594546557. -/
theorem prefix22_excl_121211111141221111122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 80594546557) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80594546557 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 80594546557 R n hRn hbound
-- Prefix-22 exclusion, case 121211111212212111111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(27+a)>=68719476736, S_22=66442043261. (D_22-31381059609)*n <= 66442043261 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>66442043261. -/
theorem prefix22_excl_121211111212212111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 66442043261) := by
  have hD : (68719476736 : Nat) <= 2 ^ (27 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 27 + a)
  have hd : 37338417127 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 66442043261 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 66442043261 R n hRn hbound
-- Prefix-22 exclusion, case 121211111221311121114 with a22>=5 (run 719): P_22=31381059609, D_22=2^(31+a)>=68719476736, S_22=73925091197. (D_22-31381059609)*n <= 73925091197 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73925091197. -/
theorem prefix22_excl_121211111221311121114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 73925091197) := by
  have hD : (68719476736 : Nat) <= 2 ^ (31 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 31 + a)
  have hd : 37338417127 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73925091197 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 73925091197 R n hRn hbound
-- Prefix-22 exclusion, case 121211111322111111411 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=81994727293. (D_22-31381059609)*n <= 81994727293 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81994727293. -/
theorem prefix22_excl_121211111322111111411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 81994727293) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81994727293 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 81994727293 R n hRn hbound
-- Prefix-22 exclusion, case 121211112111121513111 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=85329454973. (D_22-31381059609)*n <= 85329454973 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>85329454973. -/
theorem prefix22_excl_121211112111121513111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 85329454973) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 85329454973 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 85329454973 R n hRn hbound
-- Prefix-22 exclusion, case 121211112131231111112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=94959986557. (D_22-31381059609)*n <= 94959986557 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>94959986557. -/
theorem prefix22_excl_121211112131231111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 94959986557) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 94959986557 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 94959986557 R n hRn hbound
-- Prefix-22 exclusion, case 121211112311123112113 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=97760348029. (D_22-31381059609)*n <= 97760348029 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97760348029. -/
theorem prefix22_excl_121211112311123112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 97760348029) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97760348029 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 97760348029 R n hRn hbound
-- Prefix-22 exclusion, case 121211121122111131323 with a22>=4 (run 719): P_22=31381059609, D_22=2^(33+a)>=137438953472, S_22=84868412285. (D_22-31381059609)*n <= 84868412285 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84868412285. -/
theorem prefix22_excl_121211121122111131323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 31381059609) * n <= 84868412285) := by
  have hD : (137438953472 : Nat) <= 2 ^ (33 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 33 + a)
  have hd : 106057893863 <= 2 ^ (33 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (33 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84868412285 < (2 ^ (33 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (33 + a)) 84868412285 R n hRn hbound
-- Prefix-22 exclusion, case 121211121211131111132 with a22>=6 (run 719): P_22=31381059609, D_22=2^(30+a)>=68719476736, S_22=73411826557. (D_22-31381059609)*n <= 73411826557 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>73411826557. -/
theorem prefix22_excl_121211121211131111132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 73411826557) := by
  have hD : (68719476736 : Nat) <= 2 ^ (30 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 30 + a)
  have hd : 37338417127 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 73411826557 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 73411826557 R n hRn hbound
-- Prefix-22 exclusion, case 121211122121141111112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=98500617085. (D_22-31381059609)*n <= 98500617085 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>98500617085. -/
theorem prefix22_excl_121211122121141111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 98500617085) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 98500617085 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 98500617085 R n hRn hbound
-- Prefix-22 exclusion, case 121211132112121122111 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=107464203133. (D_22-31381059609)*n <= 107464203133 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>107464203133. -/
theorem prefix22_excl_121211132112121122111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 107464203133) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 107464203133 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 107464203133 R n hRn hbound
-- Prefix-22 exclusion, case 121211211111341112112 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=97383179645. (D_22-31381059609)*n <= 97383179645 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>97383179645. -/
theorem prefix22_excl_121211211111341112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 97383179645) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 97383179645 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 97383179645 R n hRn hbound
-- Prefix-22 exclusion, case 121211211211211231111 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=78576125309. (D_22-31381059609)*n <= 78576125309 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78576125309. -/
theorem prefix22_excl_121211211211211231111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 78576125309) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78576125309 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 78576125309 R n hRn hbound
-- Prefix-22 exclusion, case 121211212112211112111 with a22>=9 (run 719): P_22=31381059609, D_22=2^(28+a)>=137438953472, S_22=81454339453. (D_22-31381059609)*n <= 81454339453 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>81454339453. -/
theorem prefix22_excl_121211212112211112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 31381059609) * n <= 81454339453) := by
  have hD : (137438953472 : Nat) <= 2 ^ (28 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 28 + a)
  have hd : 106057893863 <= 2 ^ (28 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (28 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 81454339453 < (2 ^ (28 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (28 + a)) 81454339453 R n hRn hbound
-- Prefix-22 exclusion, case 121211221111211111112 with a22>=10 (run 719): P_22=31381059609, D_22=2^(27+a)>=137438953472, S_22=77380595069. (D_22-31381059609)*n <= 77380595069 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>77380595069. -/
theorem prefix22_excl_121211221111211111112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 31381059609) * n <= 77380595069) := by
  have hD : (137438953472 : Nat) <= 2 ^ (27 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 27 + a)
  have hd : 106057893863 <= 2 ^ (27 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (27 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 77380595069 < (2 ^ (27 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (27 + a)) 77380595069 R n hRn hbound
-- Prefix-22 exclusion, case 121211221211114111112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=99090722173. (D_22-31381059609)*n <= 99090722173 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99090722173. -/
theorem prefix22_excl_121211221211114111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 99090722173) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99090722173 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 99090722173 R n hRn hbound
-- Prefix-22 exclusion, case 121211312121111212112 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=109674459517. (D_22-31381059609)*n <= 109674459517 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>109674459517. -/
theorem prefix22_excl_121211312121111212112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 109674459517) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 109674459517 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 109674459517 R n hRn hbound
-- Prefix-22 exclusion, case 121212111111122141311 with a22>=6 (run 719): P_22=31381059609, D_22=2^(31+a)>=137438953472, S_22=84463374461. (D_22-31381059609)*n <= 84463374461 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>84463374461. -/
theorem prefix22_excl_121212111111122141311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 31381059609) * n <= 84463374461) := by
  have hD : (137438953472 : Nat) <= 2 ^ (31 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 31 + a)
  have hd : 106057893863 <= 2 ^ (31 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (31 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 84463374461 < (2 ^ (31 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (31 + a)) 84463374461 R n hRn hbound
-- Prefix-22 exclusion, case 121212111111211212221 with a22>=7 (run 719): P_22=31381059609, D_22=2^(29+a)>=68719476736, S_22=72519635069. (D_22-31381059609)*n <= 72519635069 impossible for n>=2 since D_22-31381059609>=37338417127 and 37338417127*2=74676834254>72519635069. -/
theorem prefix22_excl_121212111111211212221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 72519635069) := by
  have hD : (68719476736 : Nat) <= 2 ^ (29 + a) := by
    calc (68719476736 : Nat) = 2 ^ 36 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 36 <= 29 + a)
  have hd : 37338417127 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 37338417127 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 72519635069 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 72519635069 R n hRn hbound
-- Prefix-22 exclusion, case 121212111211112212212 with a22>=7 (run 719): P_22=31381059609, D_22=2^(30+a)>=137438953472, S_22=78408642685. (D_22-31381059609)*n <= 78408642685 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>78408642685. -/
theorem prefix22_excl_121212111211112212212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 31381059609) * n <= 78408642685) := by
  have hD : (137438953472 : Nat) <= 2 ^ (30 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 30 + a)
  have hd : 106057893863 <= 2 ^ (30 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (30 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 78408642685 < (2 ^ (30 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (30 + a)) 78408642685 R n hRn hbound
-- Prefix-22 exclusion, case 121212112111222113212 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=99136176253. (D_22-31381059609)*n <= 99136176253 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>99136176253. -/
theorem prefix22_excl_121212112111222113212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 99136176253) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 99136176253 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 99136176253 R n hRn hbound
-- Prefix-22 exclusion, case 121212113111311114211 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=128746938493. (D_22-31381059609)*n <= 128746938493 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>128746938493. -/
theorem prefix22_excl_121212113111311114211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 128746938493) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 128746938493 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 128746938493 R n hRn hbound
-- Prefix-22 exclusion, case 121212121111112112122 with a22>=8 (run 719): P_22=31381059609, D_22=2^(29+a)>=137438953472, S_22=80702773373. (D_22-31381059609)*n <= 80702773373 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>80702773373. -/
theorem prefix22_excl_121212121111112112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 31381059609) * n <= 80702773373) := by
  have hD : (137438953472 : Nat) <= 2 ^ (29 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 29 + a)
  have hd : 106057893863 <= 2 ^ (29 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (29 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 80702773373 < (2 ^ (29 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (29 + a)) 80702773373 R n hRn hbound
-- Prefix-22 exclusion, case 121212121114121121122 with a22>=5 (run 719): P_22=31381059609, D_22=2^(32+a)>=137438953472, S_22=130227476605. (D_22-31381059609)*n <= 130227476605 impossible for n>=2 since D_22-31381059609>=106057893863 and 106057893863*2=212115787726>130227476605. -/
theorem prefix22_excl_121212121114121121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 31381059609) * n <= 130227476605) := by
  have hD : (137438953472 : Nat) <= 2 ^ (32 + a) := by
    calc (137438953472 : Nat) = 2 ^ 37 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 37 <= 32 + a)
  have hd : 106057893863 <= 2 ^ (32 + a) - 31381059609 := by omega
  have hdiff : 106057893863 * R <= (2 ^ (32 + a) - 31381059609) * R := Nat.mul_le_mul_right R hd
  have hbound : 130227476605 < (2 ^ (32 + a) - 31381059609) * R := by omega
  exact fullU_exclusion 31381059609 (2 ^ (32 + a)) 130227476605 R n hRn hbound
-- Prefix-22 residual (run 719): surviving prefixes have A_22 in (25, 26, 27, 28, 29, 30, 31, 32, 33, 34), D_22 < 31381059609 = P_22: no eligible bound at prefix 22. Residual count in run 718 census: 758 of 870. -/
theorem prefix22_residual (A : Nat) (hA : A = 25 ∨ A = 26 ∨ A = 27 ∨ A = 28 ∨ A = 29 ∨ A = 30 ∨ A = 31 ∨ A = 32 ∨ A = 33 ∨ A = 34) : 2 ^ A < 31381059609 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
