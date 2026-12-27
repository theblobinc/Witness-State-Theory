-- PrefixResidue721.lean -- run 721: m=46 pinning + step-3 descent forcing + prefix-24 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue720
namespace CollatzLab
theorem t_form_5908625413101667397286 (x : Nat) : x = 5908625413101667397286 * (x / 5908625413101667397286) + x % 5908625413101667397286 :=
  (Nat.div_add_mod x 5908625413101667397286).symm
theorem pin46_t_form (x G : Nat)
    (hpin : G % 8862938119652501095929 = (2 ^ (x % 5908625413101667397286)) % 8862938119652501095929) :
    G % 8862938119652501095929 = (2 ^ (x % 5908625413101667397286)) % 8862938119652501095929 ∧ x = 5908625413101667397286 * (x / 5908625413101667397286) + x % 5908625413101667397286 :=
  ⟨hpin, t_form_5908625413101667397286 x⟩
theorem gap_ratio44 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 44 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 43 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 43 <= y)
  have h2 : (3 : Nat) ^ 43 = 328256967394537077627 := by decide
  have h10 : 328256967394537077627 <= 3 ^ y := by omega
  rw [h]; omega
theorem descent_step3_closed (n q A S : Nat) (hn : 5 <= n) (hA : 32 <= 2 ^ A) (hS : S <= 23) (h : 2 ^ A * q = 27 * n + S) : q < n := by
  have h1 : 32 * q <= 2 ^ A * q := Nat.mul_le_mul_right q hA
  have h2 : 32 * q <= 27 * n + 23 := by omega
  omega
-- Prefix-24 exclusion, case 11111111111111173141211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=640105036001. (D_24-282429536481)*n <= 640105036001 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>640105036001. -/
theorem prefix24_excl_11111111111111173141211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 640105036001) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 640105036001 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 640105036001 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111111253141211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=461267286241. (D_24-282429536481)*n <= 461267286241 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>461267286241. -/
theorem prefix24_excl_11111111111111253141211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 461267286241) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 461267286241 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 461267286241 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111112531412111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=567866030305. (D_24-282429536481)*n <= 567866030305 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>567866030305. -/
theorem prefix24_excl_11111111111112531412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 567866030305) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 567866030305 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 567866030305 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111113114312131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=334386919649. (D_24-282429536481)*n <= 334386919649 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>334386919649. -/
theorem prefix24_excl_11111111111113114312131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 334386919649) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 334386919649 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 334386919649 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111114111213141 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=303128934625. (D_24-282429536481)*n <= 303128934625 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>303128934625. -/
theorem prefix24_excl_11111111111114111213141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 303128934625) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 303128934625 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 303128934625 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111121114312131 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=308408228065. (D_24-282429536481)*n <= 308408228065 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>308408228065. -/
theorem prefix24_excl_11111111111121114312131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 308408228065) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 308408228065 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 308408228065 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111122111213141 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=292779235553. (D_24-282429536481)*n <= 292779235553 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>292779235553. -/
theorem prefix24_excl_11111111111122111213141 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 292779235553) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 292779235553 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 292779235553 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111132422121111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=415006972129. (D_24-282429536481)*n <= 415006972129 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>415006972129. -/
theorem prefix24_excl_11111111111132422121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 415006972129) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 415006972129 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 415006972129 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111141112131412 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=322068568289. (D_24-282429536481)*n <= 322068568289 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>322068568289. -/
theorem prefix24_excl_11111111111141112131412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 322068568289) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 322068568289 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 322068568289 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111152212212111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=396276226273. (D_24-282429536481)*n <= 396276226273 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>396276226273. -/
theorem prefix24_excl_11111111111152212212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 396276226273) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 396276226273 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 396276226273 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111211143121313 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=338577443041. (D_24-282429536481)*n <= 338577443041 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>338577443041. -/
theorem prefix24_excl_11111111111211143121313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 338577443041) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 338577443041 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 338577443041 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111212422121111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=348718254305. (D_24-282429536481)*n <= 348718254305 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>348718254305. -/
theorem prefix24_excl_11111111111212422121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 348718254305) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 348718254305 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 348718254305 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111213111112321 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=294076893409. (D_24-282429536481)*n <= 294076893409 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>294076893409. -/
theorem prefix24_excl_11111111111213111112321 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 294076893409) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 294076893409 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 294076893409 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111221112131412 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=302249052385. (D_24-282429536481)*n <= 302249052385 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>302249052385. -/
theorem prefix24_excl_11111111111221112131412 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 302249052385) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 302249052385 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 302249052385 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111232212212111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=339352881377. (D_24-282429536481)*n <= 339352881377 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>339352881377. -/
theorem prefix24_excl_11111111111232212212111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 339352881377) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 339352881377 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 339352881377 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111311131112111 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=294941747425. (D_24-282429536481)*n <= 294941747425 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>294941747425. -/
theorem prefix24_excl_11111111111311131112111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 294941747425) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 294941747425 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 294941747425 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111324221211113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=498475559137. (D_24-282429536481)*n <= 498475559137 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>498475559137. -/
theorem prefix24_excl_11111111111324221211113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 498475559137) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 498475559137 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 498475559137 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111411121314121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=350478018785. (D_24-282429536481)*n <= 350478018785 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>350478018785. -/
theorem prefix24_excl_11111111111411121314121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 350478018785) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 350478018785 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 350478018785 R n hRn hbound
-- Prefix-24 exclusion, case 11111111111511111211322 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=326259091681. (D_24-282429536481)*n <= 326259091681 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>326259091681. -/
theorem prefix24_excl_11111111111511111211322 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 326259091681) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 326259091681 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 326259091681 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112111131112111 with a24>=12 (run 721): P_24=282429536481, D_24=2^(27+a)>=549755813888, S_24=288685641953. (D_24-282429536481)*n <= 288685641953 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>288685641953. -/
theorem prefix24_excl_11111111112111131112111 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 282429536481) * n <= 288685641953) := by
  have hD : (549755813888 : Nat) <= 2 ^ (27 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 27 + a)
  have hd : 267326277407 <= 2 ^ (27 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (27 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 288685641953 < (2 ^ (27 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (27 + a)) 288685641953 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112111431213131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=383831265505. (D_24-282429536481)*n <= 383831265505 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>383831265505. -/
theorem prefix24_excl_11111111112111431213131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 383831265505) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 383831265505 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 383831265505 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112113132131421 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=445511684321. (D_24-282429536481)*n <= 445511684321 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>445511684321. -/
theorem prefix24_excl_11111111112113132131421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 445511684321) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 445511684321 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 445511684321 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112124221211113 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=390452547809. (D_24-282429536481)*n <= 390452547809 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>390452547809. -/
theorem prefix24_excl_11111111112124221211113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 390452547809) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 390452547809 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 390452547809 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112151214121113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=552110428385. (D_24-282429536481)*n <= 552110428385 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>552110428385. -/
theorem prefix24_excl_11111111112151214121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 552110428385) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 552110428385 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 552110428385 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112211121314121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=316453777633. (D_24-282429536481)*n <= 316453777633 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>316453777633. -/
theorem prefix24_excl_11111111112211121314121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 316453777633) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 316453777633 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 316453777633 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112223111412111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=375032443105. (D_24-282429536481)*n <= 375032443105 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>375032443105. -/
theorem prefix24_excl_11111111112223111412111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 375032443105) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 375032443105 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 375032443105 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112311111211322 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=304344314081. (D_24-282429536481)*n <= 304344314081 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>304344314081. -/
theorem prefix24_excl_11111111112311111211322 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 304344314081) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 304344314081 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 304344314081 R n hRn hbound
-- Prefix-24 exclusion, case 11111111112322122121111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=369962037473. (D_24-282429536481)*n <= 369962037473 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>369962037473. -/
theorem prefix24_excl_11111111112322122121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 369962037473) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 369962037473 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 369962037473 R n hRn hbound
-- Prefix-24 exclusion, case 11111111113111311121112 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=301734723809. (D_24-282429536481)*n <= 301734723809 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>301734723809. -/
theorem prefix24_excl_11111111113111311121112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 301734723809) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 301734723809 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 301734723809 R n hRn hbound
-- Prefix-24 exclusion, case 11111111114212111311153 with a24>=3 (run 721): P_24=282429536481, D_24=2^(36+a)>=549755813888, S_24=446182678753. (D_24-282429536481)*n <= 446182678753 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>446182678753. -/
theorem prefix24_excl_11111111114212111311153 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 446182678753) := by
  have hD : (549755813888 : Nat) <= 2 ^ (36 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 36 + a)
  have hd : 267326277407 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 446182678753 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 446182678753 R n hRn hbound
-- Prefix-24 exclusion, case 11111111115111112113222 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=356763803873. (D_24-282429536481)*n <= 356763803873 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>356763803873. -/
theorem prefix24_excl_11111111115111112113222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 356763803873) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 356763803873 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 356763803873 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121111311121112 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=292082130145. (D_24-282429536481)*n <= 292082130145 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>292082130145. -/
theorem prefix24_excl_11111111121111311121112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 292082130145) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 292082130145 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 292082130145 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121112121211911 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=454813752545. (D_24-282429536481)*n <= 454813752545 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>454813752545. -/
theorem prefix24_excl_11111111121112121211911 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 454813752545) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 454813752545 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 454813752545 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121121312322131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=382574746849. (D_24-282429536481)*n <= 382574746849 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>382574746849. -/
theorem prefix24_excl_11111111121121312322131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 382574746849) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 382574746849 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 382574746849 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121131321314211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=561412496609. (D_24-282429536481)*n <= 561412496609 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>561412496609. -/
theorem prefix24_excl_11111111121131321314211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 561412496609) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 561412496609 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 561412496609 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121211211321212 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=305474223329. (D_24-282429536481)*n <= 305474223329 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>305474223329. -/
theorem prefix24_excl_11111111121211211321212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 305474223329) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 305474223329 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 305474223329 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121215312111121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=549094145249. (D_24-282429536481)*n <= 549094145249 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>549094145249. -/
theorem prefix24_excl_11111111121215312111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 549094145249) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 549094145249 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 549094145249 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121242212111131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=453053988065. (D_24-282429536481)*n <= 453053988065 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>453053988065. -/
theorem prefix24_excl_11111111121242212111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 453053988065) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 453053988065 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 453053988065 R n hRn hbound
-- Prefix-24 exclusion, case 11111111121312121113311 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=336314432737. (D_24-282429536481)*n <= 336314432737 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>336314432737. -/
theorem prefix24_excl_11111111121312121113311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 336314432737) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 336314432737 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 336314432737 R n hRn hbound
-- Prefix-24 exclusion, case 11111111122111213141215 with a24>=3 (run 721): P_24=282429536481, D_24=2^(36+a)>=549755813888, S_24=402185374945. (D_24-282429536481)*n <= 402185374945 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>402185374945. -/
theorem prefix24_excl_11111111122111213141215 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 402185374945) := by
  have hD : (549755813888 : Nat) <= 2 ^ (36 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 36 + a)
  have hd : 267326277407 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 402185374945 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 402185374945 R n hRn hbound
-- Prefix-24 exclusion, case 11111111122112211522112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=416263490785. (D_24-282429536481)*n <= 416263490785 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>416263490785. -/
theorem prefix24_excl_11111111122112211522112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 416263490785) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 416263490785 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 416263490785 R n hRn hbound
-- Prefix-24 exclusion, case 11111111122121122111332 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=323325086945. (D_24-282429536481)*n <= 323325086945 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>323325086945. -/
theorem prefix24_excl_11111111122121122111332 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 323325086945) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 323325086945 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 323325086945 R n hRn hbound
-- Prefix-24 exclusion, case 11111111122212111311153 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=364306107617. (D_24-282429536481)*n <= 364306107617 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>364306107617. -/
theorem prefix24_excl_11111111122212111311153 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 364306107617) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 364306107617 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 364306107617 R n hRn hbound
-- Prefix-24 exclusion, case 11111111122231114121112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=429923831009. (D_24-282429536481)*n <= 429923831009 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>429923831009. -/
theorem prefix24_excl_11111111122231114121112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 429923831009) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 429923831009 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 429923831009 R n hRn hbound
-- Prefix-24 exclusion, case 11111111123111112113222 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=319596670177. (D_24-282429536481)*n <= 319596670177 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>319596670177. -/
theorem prefix24_excl_11111111123111112113222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 319596670177) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 319596670177 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 319596670177 R n hRn hbound
-- Prefix-24 exclusion, case 11111111123122211124211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=462523804897. (D_24-282429536481)*n <= 462523804897 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>462523804897. -/
theorem prefix24_excl_11111111123122211124211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 462523804897) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 462523804897 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 462523804897 R n hRn hbound
-- Prefix-24 exclusion, case 11111111131111141314111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=386429773025. (D_24-282429536481)*n <= 386429773025 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>386429773025. -/
theorem prefix24_excl_11111111131111141314111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 386429773025) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 386429773025 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 386429773025 R n hRn hbound
-- Prefix-24 exclusion, case 11111111131211134121113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=417269982433. (D_24-282429536481)*n <= 417269982433 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>417269982433. -/
theorem prefix24_excl_11111111131211134121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 417269982433) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 417269982433 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 417269982433 R n hRn hbound
-- Prefix-24 exclusion, case 11111111131311122112116 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=375871186145. (D_24-282429536481)*n <= 375871186145 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>375871186145. -/
theorem prefix24_excl_11111111131311122112116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 375871186145) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 375871186145 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 375871186145 R n hRn hbound
-- Prefix-24 exclusion, case 11111111151111121132221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=402520872161. (D_24-282429536481)*n <= 402520872161 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>402520872161. -/
theorem prefix24_excl_11111111151111121132221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 402520872161) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 402520872161 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 402520872161 R n hRn hbound
-- Prefix-24 exclusion, case 11111111211111141314111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=334429654753. (D_24-282429536481)*n <= 334429654753 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>334429654753. -/
theorem prefix24_excl_11111111211111141314111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 334429654753) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 334429654753 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 334429654753 R n hRn hbound
-- Prefix-24 exclusion, case 11111111211111532212211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=503126593249. (D_24-282429536481)*n <= 503126593249 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>503126593249. -/
theorem prefix24_excl_11111111211111532212211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 503126593249) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 503126593249 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 503126593249 R n hRn hbound
-- Prefix-24 exclusion, case 11111111211113111211122 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=297445297889. (D_24-282429536481)*n <= 297445297889 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>297445297889. -/
theorem prefix24_excl_11111111211113111211122 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 297445297889) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 297445297889 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 297445297889 R n hRn hbound
-- Prefix-24 exclusion, case 11111111211211134121113 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=349849759457. (D_24-282429536481)*n <= 349849759457 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>349849759457. -/
theorem prefix24_excl_11111111211211134121113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 349849759457) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 349849759457 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 349849759457 R n hRn hbound
-- Prefix-24 exclusion, case 11111111211213123221311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=449827221217. (D_24-282429536481)*n <= 449827221217 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>449827221217. -/
theorem prefix24_excl_11111111211213123221311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 449827221217) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 449827221217 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 449827221217 R n hRn hbound
-- Prefix-24 exclusion, case 11111111211311122112116 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=329150361313. (D_24-282429536481)*n <= 329150361313 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>329150361313. -/
theorem prefix24_excl_11111111211311122112116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 329150361313) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 329150361313 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 329150361313 R n hRn hbound
-- Prefix-24 exclusion, case 11111111212111512212131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=423177535201. (D_24-282429536481)*n <= 423177535201 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>423177535201. -/
theorem prefix24_excl_11111111212111512212131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 423177535201) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 423177535201 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 423177535201 R n hRn hbound
-- Prefix-24 exclusion, case 11111111212153121111211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=691016384225. (D_24-282429536481)*n <= 691016384225 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>691016384225. -/
theorem prefix24_excl_11111111212153121111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 691016384225) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 691016384225 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 691016384225 R n hRn hbound
-- Prefix-24 exclusion, case 11111111212422121111311 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=546956148449. (D_24-282429536481)*n <= 546956148449 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>546956148449. -/
theorem prefix24_excl_11111111212422121111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 546956148449) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 546956148449 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 546956148449 R n hRn hbound
-- Prefix-24 exclusion, case 11111111221131212212112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=357433202401. (D_24-282429536481)*n <= 357433202401 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>357433202401. -/
theorem prefix24_excl_11111111221131212212112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 357433202401) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 357433202401 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 357433202401 R n hRn hbound
-- Prefix-24 exclusion, case 11111111221211221113321 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=352362796769. (D_24-282429536481)*n <= 352362796769 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>352362796769. -/
theorem prefix24_excl_11111111221211221113321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 352362796769) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 352362796769 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 352362796769 R n hRn hbound
-- Prefix-24 exclusion, case 11111111221312223112112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=534302299873. (D_24-282429536481)*n <= 534302299873 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>534302299873. -/
theorem prefix24_excl_11111111221312223112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 534302299873) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 534302299873 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 534302299873 R n hRn hbound
-- Prefix-24 exclusion, case 11111111222121113111531 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=439604131553. (D_24-282429536481)*n <= 439604131553 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>439604131553. -/
theorem prefix24_excl_11111111222121113111531 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 439604131553) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 439604131553 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 439604131553 R n hRn hbound
-- Prefix-24 exclusion, case 11111111231111121132221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=342475204321. (D_24-282429536481)*n <= 342475204321 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>342475204321. -/
theorem prefix24_excl_11111111231111121132221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 342475204321) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 342475204321 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 342475204321 R n hRn hbound
-- Prefix-24 exclusion, case 11111111232141221111212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=720850101985. (D_24-282429536481)*n <= 720850101985 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>720850101985. -/
theorem prefix24_excl_11111111232141221111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 720850101985) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 720850101985 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 720850101985 R n hRn hbound
-- Prefix-24 exclusion, case 11111111311111413141112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=455609760481. (D_24-282429536481)*n <= 455609760481 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>455609760481. -/
theorem prefix24_excl_11111111311111413141112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 455609760481) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 455609760481 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 455609760481 R n hRn hbound
-- Prefix-24 exclusion, case 11111111311113121511322 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=544610859745. (D_24-282429536481)*n <= 544610859745 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>544610859745. -/
theorem prefix24_excl_11111111311113121511322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 544610859745) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 544610859745 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 544610859745 R n hRn hbound
-- Prefix-24 exclusion, case 11111111312111341211131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=501870074593. (D_24-282429536481)*n <= 501870074593 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>501870074593. -/
theorem prefix24_excl_11111111312111341211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 501870074593) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 501870074593 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 501870074593 R n hRn hbound
-- Prefix-24 exclusion, case 11111111322112121511111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=545699629793. (D_24-282429536481)*n <= 545699629793 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>545699629793. -/
theorem prefix24_excl_11111111322112121511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 545699629793) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 545699629793 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 545699629793 R n hRn hbound
-- Prefix-24 exclusion, case 11111111422113112122131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=678194787041. (D_24-282429536481)*n <= 678194787041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>678194787041. -/
theorem prefix24_excl_11111111422113112122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 678194787041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 678194787041 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 678194787041 R n hRn hbound
-- Prefix-24 exclusion, case 11111111432121111121221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=681714316001. (D_24-282429536481)*n <= 681714316001 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>681714316001. -/
theorem prefix24_excl_11111111432121111121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 681714316001) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 681714316001 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 681714316001 R n hRn hbound
-- Prefix-24 exclusion, case 11111111511111211322212 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=479746409185. (D_24-282429536481)*n <= 479746409185 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>479746409185. -/
theorem prefix24_excl_11111111511111211322212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 479746409185) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 479746409185 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 479746409185 R n hRn hbound
-- Prefix-24 exclusion, case 11111112111111413141112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=369019648481. (D_24-282429536481)*n <= 369019648481 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>369019648481. -/
theorem prefix24_excl_11111112111111413141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 369019648481) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 369019648481 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 369019648481 R n hRn hbound
-- Prefix-24 exclusion, case 11111112111112111211211 with a24>=12 (run 721): P_24=282429536481, D_24=2^(27+a)>=549755813888, S_24=296333375969. (D_24-282429536481)*n <= 296333375969 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>296333375969. -/
theorem prefix24_excl_11111112111112111211211 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 282429536481) * n <= 296333375969) := by
  have hD : (549755813888 : Nat) <= 2 ^ (27 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 27 + a)
  have hd : 267326277407 <= 2 ^ (27 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (27 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 296333375969 < (2 ^ (27 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (27 + a)) 296333375969 R n hRn hbound
-- Prefix-24 exclusion, case 11111112111113121511322 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=413520198113. (D_24-282429536481)*n <= 413520198113 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>413520198113. -/
theorem prefix24_excl_11111112111113121511322 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 413520198113) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 413520198113 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 413520198113 R n hRn hbound
-- Prefix-24 exclusion, case 11111112111131112111221 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=305490049505. (D_24-282429536481)*n <= 305490049505 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>305490049505. -/
theorem prefix24_excl_11111112111131112111221 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 305490049505) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 305490049505 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 305490049505 R n hRn hbound
-- Prefix-24 exclusion, case 11111112112111341211131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=392149805537. (D_24-282429536481)*n <= 392149805537 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>392149805537. -/
theorem prefix24_excl_11111112112111341211131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 392149805537) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 392149805537 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 392149805537 R n hRn hbound
-- Prefix-24 exclusion, case 11111112112121414122111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=588167424481. (D_24-282429536481)*n <= 588167424481 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>588167424481. -/
theorem prefix24_excl_11111112112121414122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 588167424481) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 588167424481 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 588167424481 R n hRn hbound
-- Prefix-24 exclusion, case 11111112113111221121163 with a24>=3 (run 721): P_24=282429536481, D_24=2^(36+a)>=549755813888, S_24=421230250465. (D_24-282429536481)*n <= 421230250465 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>421230250465. -/
theorem prefix24_excl_11111112113111221121163 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 421230250465) := by
  have hD : (549755813888 : Nat) <= 2 ^ (36 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 36 + a)
  have hd : 267326277407 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 421230250465 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 421230250465 R n hRn hbound
-- Prefix-24 exclusion, case 11111112113121111412121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=357998954977. (D_24-282429536481)*n <= 357998954977 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>357998954977. -/
theorem prefix24_excl_11111112113121111412121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 357998954977) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 357998954977 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 357998954977 R n hRn hbound
-- Prefix-24 exclusion, case 11111112113411211311223 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=634427738593. (D_24-282429536481)*n <= 634427738593 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>634427738593. -/
theorem prefix24_excl_11111112113411211311223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 634427738593) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 634427738593 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 634427738593 R n hRn hbound
-- Prefix-24 exclusion, case 11111112114123211231111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=748065540577. (D_24-282429536481)*n <= 748065540577 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>748065540577. -/
theorem prefix24_excl_11111112114123211231111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 748065540577) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 748065540577 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 748065540577 R n hRn hbound
-- Prefix-24 exclusion, case 11111112121111113113334 with a24>=3 (run 721): P_24=282429536481, D_24=2^(36+a)>=549755813888, S_24=393574072801. (D_24-282429536481)*n <= 393574072801 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>393574072801. -/
theorem prefix24_excl_11111112121111113113334 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 393574072801) := by
  have hD : (549755813888 : Nat) <= 2 ^ (36 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 36 + a)
  have hd : 267326277407 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 393574072801 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 393574072801 R n hRn hbound
-- Prefix-24 exclusion, case 11111112121122311413122 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=606771560929. (D_24-282429536481)*n <= 606771560929 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>606771560929. -/
theorem prefix24_excl_11111112121122311413122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 606771560929) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 606771560929 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 606771560929 R n hRn hbound
-- Prefix-24 exclusion, case 11111112122112121511111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=414064583137. (D_24-282429536481)*n <= 414064583137 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>414064583137. -/
theorem prefix24_excl_11111112122112121511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 414064583137) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 414064583137 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 414064583137 R n hRn hbound
-- Prefix-24 exclusion, case 11111112122312122221213 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=653031875041. (D_24-282429536481)*n <= 653031875041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>653031875041. -/
theorem prefix24_excl_11111112122312122221213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 653031875041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 653031875041 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 653031875041 R n hRn hbound
-- Prefix-24 exclusion, case 11111112131122212421211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=737842450913. (D_24-282429536481)*n <= 737842450913 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>737842450913. -/
theorem prefix24_excl_11111112131122212421211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 737842450913) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 737842450913 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 737842450913 R n hRn hbound
-- Prefix-24 exclusion, case 11111112133112112122121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=490703000033. (D_24-282429536481)*n <= 490703000033 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>490703000033. -/
theorem prefix24_excl_11111112133112112122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 490703000033) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 490703000033 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 490703000033 R n hRn hbound
-- Prefix-24 exclusion, case 11111112213122231121121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=677418550753. (D_24-282429536481)*n <= 677418550753 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>677418550753. -/
theorem prefix24_excl_11111112213122231121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 677418550753) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 677418550753 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 677418550753 R n hRn hbound
-- Prefix-24 exclusion, case 11111112221211131115311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=552551167457. (D_24-282429536481)*n <= 552551167457 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>552551167457. -/
theorem prefix24_excl_11111112221211131115311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 552551167457) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 552551167457 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 552551167457 R n hRn hbound
-- Prefix-24 exclusion, case 11111112222113112122131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=480312161761. (D_24-282429536481)*n <= 480312161761 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>480312161761. -/
theorem prefix24_excl_11111112222113112122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 480312161761) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 480312161761 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 480312161761 R n hRn hbound
-- Prefix-24 exclusion, case 11111112232121111121221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=482071926241. (D_24-282429536481)*n <= 482071926241 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>482071926241. -/
theorem prefix24_excl_11111112232121111121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 482071926241) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 482071926241 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 482071926241 R n hRn hbound
-- Prefix-24 exclusion, case 11111112311111211322212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=381087972833. (D_24-282429536481)*n <= 381087972833 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>381087972833. -/
theorem prefix24_excl_11111112311111211322212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 381087972833) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 381087972833 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 381087972833 R n hRn hbound
-- Prefix-24 exclusion, case 11111112312122111311111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=450225225185. (D_24-282429536481)*n <= 450225225185 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>450225225185. -/
theorem prefix24_excl_11111112312122111311111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 450225225185) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 450225225185 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 450225225185 R n hRn hbound
-- Prefix-24 exclusion, case 11111112321111211111221 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=389111356897. (D_24-282429536481)*n <= 389111356897 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>389111356897. -/
theorem prefix24_excl_11111112321111211111221 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 389111356897) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 389111356897 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 389111356897 R n hRn hbound
-- Prefix-24 exclusion, case 11111112331212111111213 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=596045225441. (D_24-282429536481)*n <= 596045225441 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>596045225441. -/
theorem prefix24_excl_11111112331212111111213 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 596045225441) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 596045225441 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 596045225441 R n hRn hbound
-- Prefix-24 exclusion, case 11111113111111111124351 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=407862672353. (D_24-282429536481)*n <= 407862672353 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>407862672353. -/
theorem prefix24_excl_11111113111111111124351 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 407862672353) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 407862672353 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 407862672353 R n hRn hbound
-- Prefix-24 exclusion, case 11111113111211221511122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=438702881761. (D_24-282429536481)*n <= 438702881761 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>438702881761. -/
theorem prefix24_excl_11111113111211221511122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 438702881761) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 438702881761 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 438702881761 R n hRn hbound
-- Prefix-24 exclusion, case 11111113121113412111311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=628770212833. (D_24-282429536481)*n <= 628770212833 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>628770212833. -/
theorem prefix24_excl_11111113121113412111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 628770212833) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 628770212833 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 628770212833 R n hRn hbound
-- Prefix-24 exclusion, case 11111113211112322221112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=553347175393. (D_24-282429536481)*n <= 553347175393 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>553347175393. -/
theorem prefix24_excl_11111113211112322221112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 553347175393) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 553347175393 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 553347175393 R n hRn hbound
-- Prefix-24 exclusion, case 11111113231111111111152 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=476246651873. (D_24-282429536481)*n <= 476246651873 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>476246651873. -/
theorem prefix24_excl_11111113231111111111152 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 476246651873) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 476246651873 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 476246651873 R n hRn hbound
-- Prefix-24 exclusion, case 11111114113111421111112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=688187621345. (D_24-282429536481)*n <= 688187621345 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>688187621345. -/
theorem prefix24_excl_11111114113111421111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 688187621345) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 688187621345 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 688187621345 R n hRn hbound
-- Prefix-24 exclusion, case 11111114221131121221311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=910437150689. (D_24-282429536481)*n <= 910437150689 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>910437150689. -/
theorem prefix24_excl_11111114221131121221311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 910437150689) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 910437150689 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 910437150689 R n hRn hbound
-- Prefix-24 exclusion, case 11111115111112113222123 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=647124322273. (D_24-282429536481)*n <= 647124322273 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>647124322273. -/
theorem prefix24_excl_11111115111112113222123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 647124322273) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 647124322273 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 647124322273 R n hRn hbound
-- Prefix-24 exclusion, case 11111121111111111124351 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=345146104417. (D_24-282429536481)*n <= 345146104417 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>345146104417. -/
theorem prefix24_excl_11111121111111111124351 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 345146104417) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 345146104417 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 345146104417 R n hRn hbound
-- Prefix-24 exclusion, case 11111121111114131411121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=420904639073. (D_24-282429536481)*n <= 420904639073 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>420904639073. -/
theorem prefix24_excl_11111121111114131411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 420904639073) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 420904639073 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 420904639073 R n hRn hbound
-- Prefix-24 exclusion, case 11111121111122113141151 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=417385110113. (D_24-282429536481)*n <= 417385110113 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>417385110113. -/
theorem prefix24_excl_11111121111122113141151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 417385110113) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 417385110113 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 417385110113 R n hRn hbound
-- Prefix-24 exclusion, case 11111121111131215113222 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=547785005665. (D_24-282429536481)*n <= 547785005665 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>547785005665. -/
theorem prefix24_excl_11111121111131215113222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 547785005665) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 547785005665 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 547785005665 R n hRn hbound
-- Prefix-24 exclusion, case 11111121111211221511122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=360566209121. (D_24-282429536481)*n <= 360566209121 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>360566209121. -/
theorem prefix24_excl_11111121111211221511122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 360566209121) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 360566209121 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 360566209121 R n hRn hbound
-- Prefix-24 exclusion, case 11111121111221111213122 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=316065659489. (D_24-282429536481)*n <= 316065659489 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>316065659489. -/
theorem prefix24_excl_11111121111221111213122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 316065659489) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 316065659489 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 316065659489 R n hRn hbound
-- Prefix-24 exclusion, case 11111121112211142121211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=378834848353. (D_24-282429536481)*n <= 378834848353 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>378834848353. -/
theorem prefix24_excl_11111121112211142121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 378834848353) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 378834848353 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 378834848353 R n hRn hbound
-- Prefix-24 exclusion, case 11111121121113412111311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=455599874657. (D_24-282429536481)*n <= 455599874657 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>455599874657. -/
theorem prefix24_excl_11111121121113412111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 455599874657) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 455599874657 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 455599874657 R n hRn hbound
-- Prefix-24 exclusion, case 11111121121222115111113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=486440084065. (D_24-282429536481)*n <= 486440084065 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>486440084065. -/
theorem prefix24_excl_11111121121222115111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 486440084065) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 486440084065 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 486440084065 R n hRn hbound
-- Prefix-24 exclusion, case 11111121121321111311115 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=390399926881. (D_24-282429536481)*n <= 390399926881 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>390399926881. -/
theorem prefix24_excl_11111121121321111311115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 390399926881) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 390399926881 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 390399926881 R n hRn hbound
-- Prefix-24 exclusion, case 11111121122111221141142 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=412859089505. (D_24-282429536481)*n <= 412859089505 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>412859089505. -/
theorem prefix24_excl_11111121122111221141142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 412859089505) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 412859089505 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 412859089505 R n hRn hbound
-- Prefix-24 exclusion, case 11111121122212221111211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=405820031585. (D_24-282429536481)*n <= 405820031585 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>405820031585. -/
theorem prefix24_excl_11111121122212221111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 405820031585) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 405820031585 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 405820031585 R n hRn hbound
-- Prefix-24 exclusion, case 11111121211112322221112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=417888355937. (D_24-282429536481)*n <= 417888355937 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>417888355937. -/
theorem prefix24_excl_11111121211112322221112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 417888355937) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 417888355937 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 417888355937 R n hRn hbound
-- Prefix-24 exclusion, case 11111121211211121211112 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=328588953185. (D_24-282429536481)*n <= 328588953185 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>328588953185. -/
theorem prefix24_excl_11111121211211121211112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 328588953185) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 328588953185 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 328588953185 R n hRn hbound
-- Prefix-24 exclusion, case 11111121221121215111111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=484177073761. (D_24-282429536481)*n <= 484177073761 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>484177073761. -/
theorem prefix24_excl_11111121221121215111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 484177073761) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 484177073761 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 484177073761 R n hRn hbound
-- Prefix-24 exclusion, case 11111121222121211311321 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=487696602721. (D_24-282429536481)*n <= 487696602721 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>487696602721. -/
theorem prefix24_excl_11111121222121211311321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 487696602721) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 487696602721 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 487696602721 R n hRn hbound
-- Prefix-24 exclusion, case 11111121231111111111152 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=379338094177. (D_24-282429536481)*n <= 379338094177 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>379338094177. -/
theorem prefix24_excl_11111121231111111111152 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 379338094177) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 379338094177 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 379338094177 R n hRn hbound
-- Prefix-24 exclusion, case 11111121312141111211115 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=584072257121. (D_24-282429536481)*n <= 584072257121 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>584072257121. -/
theorem prefix24_excl_11111121312141111211115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 584072257121) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 584072257121 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 584072257121 R n hRn hbound
-- Prefix-24 exclusion, case 11111122111126111112211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=600288369761. (D_24-282429536481)*n <= 600288369761 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>600288369761. -/
theorem prefix24_excl_11111122111126111112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 600288369761) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 600288369761 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 600288369761 R n hRn hbound
-- Prefix-24 exclusion, case 11111122113111421111112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=485308578913. (D_24-282429536481)*n <= 485308578913 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>485308578913. -/
theorem prefix24_excl_11111122113111421111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 485308578913) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 485308578913 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 485308578913 R n hRn hbound
-- Prefix-24 exclusion, case 11111122131123221112113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=740575857761. (D_24-282429536481)*n <= 740575857761 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>740575857761. -/
theorem prefix24_excl_11111122131123221112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 740575857761) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 740575857761 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 740575857761 R n hRn hbound
-- Prefix-24 exclusion, case 11111122221131121221311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=596433343585. (D_24-282429536481)*n <= 596433343585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>596433343585. -/
theorem prefix24_excl_11111122221131121221311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 596433343585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 596433343585 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 596433343585 R n hRn hbound
-- Prefix-24 exclusion, case 11111122321211111212212 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=590483055713. (D_24-282429536481)*n <= 590483055713 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>590483055713. -/
theorem prefix24_excl_11111122321211111212212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 590483055713) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 590483055713 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 590483055713 R n hRn hbound
-- Prefix-24 exclusion, case 11111123111112113222123 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=464776929377. (D_24-282429536481)*n <= 464776929377 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>464776929377. -/
theorem prefix24_excl_11111123111112113222123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 464776929377) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 464776929377 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 464776929377 R n hRn hbound
-- Prefix-24 exclusion, case 11111123111131122112214 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=478855045217. (D_24-282429536481)*n <= 478855045217 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>478855045217. -/
theorem prefix24_excl_11111123111131122112214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 478855045217) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 478855045217 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 478855045217 R n hRn hbound
-- Prefix-24 exclusion, case 11111123121122111111211 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=459915411553. (D_24-282429536481)*n <= 459915411553 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>459915411553. -/
theorem prefix24_excl_11111123121122111111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 459915411553) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 459915411553 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 459915411553 R n hRn hbound
-- Prefix-24 exclusion, case 11111123211112111112212 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=444599750753. (D_24-282429536481)*n <= 444599750753 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>444599750753. -/
theorem prefix24_excl_11111123211112111112212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 444599750753) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 444599750753 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 444599750753 R n hRn hbound
-- Prefix-24 exclusion, case 11111123312121111112131 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=761443004513. (D_24-282429536481)*n <= 761443004513 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>761443004513. -/
theorem prefix24_excl_11111123312121111112131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 761443004513) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 761443004513 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 761443004513 R n hRn hbound
-- Prefix-24 exclusion, case 11111124111122212121121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=620149024865. (D_24-282429536481)*n <= 620149024865 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>620149024865. -/
theorem prefix24_excl_11111124111122212121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 620149024865) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 620149024865 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 620149024865 R n hRn hbound
-- Prefix-24 exclusion, case 11111131111111111243511 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=504938978657. (D_24-282429536481)*n <= 504938978657 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>504938978657. -/
theorem prefix24_excl_11111131111111111243511 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 504938978657) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 504938978657 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 504938978657 R n hRn hbound
-- Prefix-24 exclusion, case 11111131111112121111113 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=339463265633. (D_24-282429536481)*n <= 339463265633 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>339463265633. -/
theorem prefix24_excl_11111131111112121111113 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 339463265633) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 339463265633 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 339463265633 R n hRn hbound
-- Prefix-24 exclusion, case 11111131111131311114122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=429180444001. (D_24-282429536481)*n <= 429180444001 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>429180444001. -/
theorem prefix24_excl_11111131111131311114122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 429180444001) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 429180444001 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 429180444001 R n hRn hbound
-- Prefix-24 exclusion, case 11111131111211211161131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=432699972961. (D_24-282429536481)*n <= 432699972961 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>432699972961. -/
theorem prefix24_excl_11111131111211211161131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 432699972961) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 432699972961 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 432699972961 R n hRn hbound
-- Prefix-24 exclusion, case 11111131112112215111222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=551199292769. (D_24-282429536481)*n <= 551199292769 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>551199292769. -/
theorem prefix24_excl_11111131112112215111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 551199292769) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 551199292769 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 551199292769 R n hRn hbound
-- Prefix-24 exclusion, case 11111131112231121121221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=492620627297. (D_24-282429536481)*n <= 492620627297 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>492620627297. -/
theorem prefix24_excl_11111131112231121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 492620627297) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 492620627297 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 492620627297 R n hRn hbound
-- Prefix-24 exclusion, case 11111131131112121112113 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=426540797281. (D_24-282429536481)*n <= 426540797281 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>426540797281. -/
theorem prefix24_excl_11111131131112121112113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 426540797281) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 426540797281 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 426540797281 R n hRn hbound
-- Prefix-24 exclusion, case 11111131211112231231121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=547344266593. (D_24-282429536481)*n <= 547344266593 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>547344266593. -/
theorem prefix24_excl_11111131211112231231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 547344266593) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 547344266593 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 547344266593 R n hRn hbound
-- Prefix-24 exclusion, case 11111131212122122113111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=553965548897. (D_24-282429536481)*n <= 553965548897 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>553965548897. -/
theorem prefix24_excl_11111131212122122113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 553965548897) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 553965548897 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 553965548897 R n hRn hbound
-- Prefix-24 exclusion, case 11111131311221111121411 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=543153743201. (D_24-282429536481)*n <= 543153743201 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>543153743201. -/
theorem prefix24_excl_11111131311221111121411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 543153743201) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 543153743201 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 543153743201 R n hRn hbound
-- Prefix-24 exclusion, case 11111132111123222211121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=705985864033. (D_24-282429536481)*n <= 705985864033 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>705985864033. -/
theorem prefix24_excl_11111132111123222211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 705985864033) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 705985864033 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 705985864033 R n hRn hbound
-- Prefix-24 exclusion, case 11111133111112211221311 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=555222067553. (D_24-282429536481)*n <= 555222067553 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>555222067553. -/
theorem prefix24_excl_11111133111112211221311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 555222067553) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 555222067553 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 555222067553 R n hRn hbound
-- Prefix-24 exclusion, case 11111141111112111113221 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=414116406113. (D_24-282429536481)*n <= 414116406113 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>414116406113. -/
theorem prefix24_excl_11111141111112111113221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 414116406113) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 414116406113 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 414116406113 R n hRn hbound
-- Prefix-24 exclusion, case 11111141111121221134111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=576131949409. (D_24-282429536481)*n <= 576131949409 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>576131949409. -/
theorem prefix24_excl_11111141111121221134111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 576131949409) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 576131949409 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 576131949409 R n hRn hbound
-- Prefix-24 exclusion, case 11111141212121111131141 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=613340222305. (D_24-282429536481)*n <= 613340222305 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>613340222305. -/
theorem prefix24_excl_11111141212121111131141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 613340222305) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 613340222305 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 613340222305 R n hRn hbound
-- Prefix-24 exclusion, case 11111141221111122421122 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=912019280737. (D_24-282429536481)*n <= 912019280737 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>912019280737. -/
theorem prefix24_excl_11111141221111122421122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 912019280737) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 912019280737 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 912019280737 R n hRn hbound
-- Prefix-24 exclusion, case 11111141311121114111212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=769718809441. (D_24-282429536481)*n <= 769718809441 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>769718809441. -/
theorem prefix24_excl_11111141311121114111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 769718809441) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 769718809441 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 769718809441 R n hRn hbound
-- Prefix-24 exclusion, case 11111151121111213231111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=894671662945. (D_24-282429536481)*n <= 894671662945 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>894671662945. -/
theorem prefix24_excl_11111151121111213231111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 894671662945) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 894671662945 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 894671662945 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111111111243511 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=393684257569. (D_24-282429536481)*n <= 393684257569 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>393684257569. -/
theorem prefix24_excl_11111211111111111243511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 393684257569) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 393684257569 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 393684257569 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111112121111113 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=310946401057. (D_24-282429536481)*n <= 310946401057 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>310946401057. -/
theorem prefix24_excl_11111211111112121111113 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 310946401057) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 310946401057 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 310946401057 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111114411121111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=405018282785. (D_24-282429536481)*n <= 405018282785 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>405018282785. -/
theorem prefix24_excl_11111211111114411121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 405018282785) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 405018282785 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 405018282785 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111131311114122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=355804990241. (D_24-282429536481)*n <= 355804990241 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>355804990241. -/
theorem prefix24_excl_11111211111131311114122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 355804990241) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 355804990241 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 355804990241 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111141314111212 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=507322059553. (D_24-282429536481)*n <= 507322059553 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>507322059553. -/
theorem prefix24_excl_11111211111141314111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 507322059553) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 507322059553 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 507322059553 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111211211161131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=357564754721. (D_24-282429536481)*n <= 357564754721 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>357564754721. -/
theorem prefix24_excl_11111211111211211161131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 357564754721) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 357564754721 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 357564754721 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111221131411511 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=519222635297. (D_24-282429536481)*n <= 519222635297 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>519222635297. -/
theorem prefix24_excl_11111211111221131411511 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 519222635297) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 519222635297 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 519222635297 R n hRn hbound
-- Prefix-24 exclusion, case 11111211111331223121131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=625821379361. (D_24-282429536481)*n <= 625821379361 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>625821379361. -/
theorem prefix24_excl_11111211111331223121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 625821379361) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 625821379361 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 625821379361 R n hRn hbound
-- Prefix-24 exclusion, case 11111211112111122312222 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=344993184545. (D_24-282429536481)*n <= 344993184545 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>344993184545. -/
theorem prefix24_excl_11111211112111122312222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 344993184545) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 344993184545 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 344993184545 R n hRn hbound
-- Prefix-24 exclusion, case 11111211112112215111222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=416814414625. (D_24-282429536481)*n <= 416814414625 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>416814414625. -/
theorem prefix24_excl_11111211112112215111222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 416814414625) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 416814414625 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 416814414625 R n hRn hbound
-- Prefix-24 exclusion, case 11111211112211112131223 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=341473655585. (D_24-282429536481)*n <= 341473655585 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>341473655585. -/
theorem prefix24_excl_11111211112211112131223 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 341473655585) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 341473655585 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 341473655585 R n hRn hbound
-- Prefix-24 exclusion, case 11111211112231121121221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=387525081889. (D_24-282429536481)*n <= 387525081889 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>387525081889. -/
theorem prefix24_excl_11111211112231121121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 387525081889) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 387525081889 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 387525081889 R n hRn hbound
-- Prefix-24 exclusion, case 11111211122111421212114 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=461397242657. (D_24-282429536481)*n <= 461397242657 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>461397242657. -/
theorem prefix24_excl_11111211122111421212114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 461397242657) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 461397242657 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 461397242657 R n hRn hbound
-- Prefix-24 exclusion, case 11111211131112121112113 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=354485166881. (D_24-282429536481)*n <= 354485166881 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>354485166881. -/
theorem prefix24_excl_11111211131112121112113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 354485166881) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 354485166881 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 354485166881 R n hRn hbound
-- Prefix-24 exclusion, case 11111211211111121111134 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=325885802273. (D_24-282429536481)*n <= 325885802273 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>325885802273. -/
theorem prefix24_excl_11111211211111121111134 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 325885802273) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 325885802273 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 325885802273 R n hRn hbound
-- Prefix-24 exclusion, case 11111211211112231231121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=414886901537. (D_24-282429536481)*n <= 414886901537 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>414886901537. -/
theorem prefix24_excl_11111211211112231231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 414886901537) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 414886901537 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 414886901537 R n hRn hbound
-- Prefix-24 exclusion, case 11111211211134121113112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=559364912929. (D_24-282429536481)*n <= 559364912929 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>559364912929. -/
theorem prefix24_excl_11111211211134121113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 559364912929) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 559364912929 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 559364912929 R n hRn hbound
-- Prefix-24 exclusion, case 11111211211211111124124 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=356726011681. (D_24-282429536481)*n <= 356726011681 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>356726011681. -/
theorem prefix24_excl_11111211211211111124124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 356726011681) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 356726011681 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 356726011681 R n hRn hbound
-- Prefix-24 exclusion, case 11111211212122122113111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=418197542689. (D_24-282429536481)*n <= 418197542689 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>418197542689. -/
theorem prefix24_excl_11111211212122122113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 418197542689) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 418197542689 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 418197542689 R n hRn hbound
-- Prefix-24 exclusion, case 11111211212221151111131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=605625227041. (D_24-282429536481)*n <= 605625227041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>605625227041. -/
theorem prefix24_excl_11111211212221151111131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 605625227041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 605625227041 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 605625227041 R n hRn hbound
-- Prefix-24 exclusion, case 11111211213211113111153 with a24>=3 (run 721): P_24=282429536481, D_24=2^(36+a)>=549755813888, S_24=513104598817. (D_24-282429536481)*n <= 513104598817 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>513104598817. -/
theorem prefix24_excl_11111211213211113111153 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 513104598817) := by
  have hD : (549755813888 : Nat) <= 2 ^ (36 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 36 + a)
  have hd : 267326277407 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 513104598817 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 513104598817 R n hRn hbound
-- Prefix-24 exclusion, case 11111211221121122112421 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=429636011809. (D_24-282429536481)*n <= 429636011809 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>429636011809. -/
theorem prefix24_excl_11111211221121122112421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 429636011809) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 429636011809 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 429636011809 R n hRn hbound
-- Prefix-24 exclusion, case 11111211222122211112116 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=536234755873. (D_24-282429536481)*n <= 536234755873 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>536234755873. -/
theorem prefix24_excl_11111211222122211112116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 536234755873) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 536234755873 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 536234755873 R n hRn hbound
-- Prefix-24 exclusion, case 11111211311114122211114 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=540089782049. (D_24-282429536481)*n <= 540089782049 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>540089782049. -/
theorem prefix24_excl_11111211311114122211114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 540089782049) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 540089782049 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 540089782049 R n hRn hbound
-- Prefix-24 exclusion, case 11111211311221111121411 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=412791639841. (D_24-282429536481)*n <= 412791639841 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>412791639841. -/
theorem prefix24_excl_11111211311221111121411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 412791639841) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 412791639841 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 412791639841 R n hRn hbound
-- Prefix-24 exclusion, case 11111211321113311111112 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=558611640097. (D_24-282429536481)*n <= 558611640097 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>558611640097. -/
theorem prefix24_excl_11111211321113311111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 558611640097) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 558611640097 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 558611640097 R n hRn hbound
-- Prefix-24 exclusion, case 11111212111123222211121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=494207700257. (D_24-282429536481)*n <= 494207700257 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>494207700257. -/
theorem prefix24_excl_11111212111123222211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 494207700257) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 494207700257 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 494207700257 R n hRn hbound
-- Prefix-24 exclusion, case 11111212112111212111121 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=352205532449. (D_24-282429536481)*n <= 352205532449 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>352205532449. -/
theorem prefix24_excl_11111212112111212111121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 352205532449) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 352205532449 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 352205532449 R n hRn hbound
-- Prefix-24 exclusion, case 11111212112212112124111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=451466915105. (D_24-282429536481)*n <= 451466915105 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>451466915105. -/
theorem prefix24_excl_11111212112212112124111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 451466915105) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 451466915105 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 451466915105 R n hRn hbound
-- Prefix-24 exclusion, case 11111212121311141113221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=629215894817. (D_24-282429536481)*n <= 629215894817 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>629215894817. -/
theorem prefix24_excl_11111212121311141113221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 629215894817) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 629215894817 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 629215894817 R n hRn hbound
-- Prefix-24 exclusion, case 11111212211212151111113 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=602230711585. (D_24-282429536481)*n <= 602230711585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>602230711585. -/
theorem prefix24_excl_11111212211212151111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 602230711585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 602230711585 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 602230711585 R n hRn hbound
-- Prefix-24 exclusion, case 11111212213311221211131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=983707362593. (D_24-282429536481)*n <= 983707362593 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>983707362593. -/
theorem prefix24_excl_11111212213311221211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 983707362593) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 983707362593 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 983707362593 R n hRn hbound
-- Prefix-24 exclusion, case 11111212221212113113212 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=624689874209. (D_24-282429536481)*n <= 624689874209 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>624689874209. -/
theorem prefix24_excl_11111212221212113113212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 624689874209) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 624689874209 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 624689874209 R n hRn hbound
-- Prefix-24 exclusion, case 11111212222111113122221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=548931339553. (D_24-282429536481)*n <= 548931339553 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>548931339553. -/
theorem prefix24_excl_11111212222111113122221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 548931339553) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 548931339553 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 548931339553 R n hRn hbound
-- Prefix-24 exclusion, case 11111212311111111111522 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=436382307617. (D_24-282429536481)*n <= 436382307617 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>436382307617. -/
theorem prefix24_excl_11111212311111111111522 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 436382307617) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 436382307617 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 436382307617 R n hRn hbound
-- Prefix-24 exclusion, case 11111213111112211221311 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=418825802017. (D_24-282429536481)*n <= 418825802017 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>418825802017. -/
theorem prefix24_excl_11111213111112211221311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 418825802017) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 418825802017 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 418825802017 R n hRn hbound
-- Prefix-24 exclusion, case 11111213113131122121111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=767493591329. (D_24-282429536481)*n <= 767493591329 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>767493591329. -/
theorem prefix24_excl_11111213113131122121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 767493591329) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 767493591329 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 767493591329 R n hRn hbound
-- Prefix-24 exclusion, case 11111213114112112212111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=730032099617. (D_24-282429536481)*n <= 730032099617 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>730032099617. -/
theorem prefix24_excl_11111213114112112212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 730032099617) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 730032099617 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 730032099617 R n hRn hbound
-- Prefix-24 exclusion, case 11111213121121112311121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=482683760929. (D_24-282429536481)*n <= 482683760929 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>482683760929. -/
theorem prefix24_excl_11111213121121112311121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 482683760929) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 482683760929 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 482683760929 R n hRn hbound
-- Prefix-24 exclusion, case 11111214111121121212121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=522658289953. (D_24-282429536481)*n <= 522658289953 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>522658289953. -/
theorem prefix24_excl_11111214111121121212121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 522658289953) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 522658289953 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 522658289953 R n hRn hbound
-- Prefix-24 exclusion, case 11111221111111113211111 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=346244959777. (D_24-282429536481)*n <= 346244959777 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>346244959777. -/
theorem prefix24_excl_11111221111111113211111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 346244959777) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 346244959777 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 346244959777 R n hRn hbound
-- Prefix-24 exclusion, case 11111221111112111113221 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=348272971297. (D_24-282429536481)*n <= 348272971297 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>348272971297. -/
theorem prefix24_excl_11111221111112111113221 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 348272971297) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 348272971297 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 348272971297 R n hRn hbound
-- Prefix-24 exclusion, case 11111221111121221134111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=429280742945. (D_24-282429536481)*n <= 429280742945 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>429280742945. -/
theorem prefix24_excl_11111221111121221134111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 429280742945) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 429280742945 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 429280742945 R n hRn hbound
-- Prefix-24 exclusion, case 11111221112112122112331 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=427938754081. (D_24-282429536481)*n <= 427938754081 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>427938754081. -/
theorem prefix24_excl_11111221112112122112331 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 427938754081) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 427938754081 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 427938754081 R n hRn hbound
-- Prefix-24 exclusion, case 11111221121221211312112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=475287838241. (D_24-282429536481)*n <= 475287838241 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>475287838241. -/
theorem prefix24_excl_11111221121221211312112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 475287838241) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 475287838241 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 475287838241 R n hRn hbound
-- Prefix-24 exclusion, case 11111221131114211111123 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=603927969313. (D_24-282429536481)*n <= 603927969313 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>603927969313. -/
theorem prefix24_excl_11111221131114211111123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 603927969313) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 603927969313 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 603927969313 R n hRn hbound
-- Prefix-24 exclusion, case 11111221211241111214111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=691922576929. (D_24-282429536481)*n <= 691922576929 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>691922576929. -/
theorem prefix24_excl_11111221211241111214111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 691922576929) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 691922576929 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 691922576929 R n hRn hbound
-- Prefix-24 exclusion, case 11111221212121111131141 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=447884879393. (D_24-282429536481)*n <= 447884879393 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>447884879393. -/
theorem prefix24_excl_11111221212121111131141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 447884879393) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 447884879393 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 447884879393 R n hRn hbound
-- Prefix-24 exclusion, case 11111221221111122421122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=597224408609. (D_24-282429536481)*n <= 597224408609 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>597224408609. -/
theorem prefix24_excl_11111221221111122421122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 597224408609) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 597224408609 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 597224408609 R n hRn hbound
-- Prefix-24 exclusion, case 11111221311121114111212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=526074172961. (D_24-282429536481)*n <= 526074172961 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>526074172961. -/
theorem prefix24_excl_11111221311121114111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 526074172961) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 526074172961 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 526074172961 R n hRn hbound
-- Prefix-24 exclusion, case 11111221321111311111114 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=574094251553. (D_24-282429536481)*n <= 574094251553 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>574094251553. -/
theorem prefix24_excl_11111221321111311111114 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 574094251553) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 574094251553 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 574094251553 R n hRn hbound
-- Prefix-24 exclusion, case 11111222211311212213111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=770615116321. (D_24-282429536481)*n <= 770615116321 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>770615116321. -/
theorem prefix24_excl_11111222211311212213111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 770615116321) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 770615116321 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 770615116321 R n hRn hbound
-- Prefix-24 exclusion, case 11111223212111112122121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=753099749921. (D_24-282429536481)*n <= 753099749921 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>753099749921. -/
theorem prefix24_excl_11111223212111112122121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 753099749921) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 753099749921 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 753099749921 R n hRn hbound
-- Prefix-24 exclusion, case 11111231111121132221232 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=624670102561. (D_24-282429536481)*n <= 624670102561 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>624670102561. -/
theorem prefix24_excl_11111231111121132221232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 624670102561) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 624670102561 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 624670102561 R n hRn hbound
-- Prefix-24 exclusion, case 11111231111231212132212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=837867590689. (D_24-282429536481)*n <= 837867590689 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>837867590689. -/
theorem prefix24_excl_11111231111231212132212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 837867590689) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 837867590689 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 837867590689 R n hRn hbound
-- Prefix-24 exclusion, case 11111231121111213231111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=588550599713. (D_24-282429536481)*n <= 588550599713 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>588550599713. -/
theorem prefix24_excl_11111231121111213231111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 588550599713) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 588550599713 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 588550599713 R n hRn hbound
-- Prefix-24 exclusion, case 11111231211122112321131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=723558794273. (D_24-282429536481)*n <= 723558794273 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>723558794273. -/
theorem prefix24_excl_11111231211122112321131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 723558794273) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 723558794273 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 723558794273 R n hRn hbound
-- Prefix-24 exclusion, case 11111232111111222111512 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=628525128737. (D_24-282429536481)*n <= 628525128737 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>628525128737. -/
theorem prefix24_excl_11111232111111222111512 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 628525128737) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 628525128737 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 628525128737 R n hRn hbound
-- Prefix-24 exclusion, case 11111241111123111123121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=740570914849. (D_24-282429536481)*n <= 740570914849 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>740570914849. -/
theorem prefix24_excl_11111241111123111123121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 740570914849) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 740570914849 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 740570914849 R n hRn hbound
-- Prefix-24 exclusion, case 11111241121112231121211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=943209816097. (D_24-282429536481)*n <= 943209816097 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>943209816097. -/
theorem prefix24_excl_11111241121112231121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 943209816097) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 943209816097 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 943209816097 R n hRn hbound
-- Prefix-24 exclusion, case 11111311111112112511111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=404547088289. (D_24-282429536481)*n <= 404547088289 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>404547088289. -/
theorem prefix24_excl_11111311111112112511111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 404547088289) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 404547088289 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 404547088289 R n hRn hbound
-- Prefix-24 exclusion, case 11111311111121211111131 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=368517001121. (D_24-282429536481)*n <= 368517001121 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>368517001121. -/
theorem prefix24_excl_11111311111121211111131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 368517001121) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 368517001121 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 368517001121 R n hRn hbound
-- Prefix-24 exclusion, case 11111311111313111141222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=536915636129. (D_24-282429536481)*n <= 536915636129 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>536915636129. -/
theorem prefix24_excl_11111311111313111141222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 536915636129) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 536915636129 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 536915636129 R n hRn hbound
-- Prefix-24 exclusion, case 11111311121111111311332 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=396628148129. (D_24-282429536481)*n <= 396628148129 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>396628148129. -/
theorem prefix24_excl_11111311121111111311332 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 396628148129) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 396628148129 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 396628148129 R n hRn hbound
-- Prefix-24 exclusion, case 11111311121122151112221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=719943909281. (D_24-282429536481)*n <= 719943909281 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>719943909281. -/
theorem prefix24_excl_11111311121122151112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 719943909281) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 719943909281 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 719943909281 R n hRn hbound
-- Prefix-24 exclusion, case 11111311122311211212211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=606306107297. (D_24-282429536481)*n <= 606306107297 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>606306107297. -/
theorem prefix24_excl_11111311122311211212211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 606306107297) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 606306107297 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 606306107297 R n hRn hbound
-- Prefix-24 exclusion, case 11111311131113121124121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=666644537249. (D_24-282429536481)*n <= 666644537249 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>666644537249. -/
theorem prefix24_excl_11111311131113121124121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 666644537249) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 666644537249 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 666644537249 R n hRn hbound
-- Prefix-24 exclusion, case 11111311211121211112421 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=438362441633. (D_24-282429536481)*n <= 438362441633 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>438362441633. -/
theorem prefix24_excl_11111311211121211112421 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 438362441633) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 438362441633 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 438362441633 R n hRn hbound
-- Prefix-24 exclusion, case 11111311221111111351111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=539681892257. (D_24-282429536481)*n <= 539681892257 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>539681892257. -/
theorem prefix24_excl_11111311221111111351111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 539681892257) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 539681892257 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 539681892257 R n hRn hbound
-- Prefix-24 exclusion, case 11111311222311212112122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=907498203041. (D_24-282429536481)*n <= 907498203041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>907498203041. -/
theorem prefix24_excl_11111311222311212112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 907498203041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 907498203041 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 907498203041 R n hRn hbound
-- Prefix-24 exclusion, case 11111311311121211121131 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=502891394977. (D_24-282429536481)*n <= 502891394977 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>502891394977. -/
theorem prefix24_excl_11111311311121211121131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 502891394977) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 502891394977 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 502891394977 R n hRn hbound
-- Prefix-24 exclusion, case 11111312111122312311213 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=748521108385. (D_24-282429536481)*n <= 748521108385 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>748521108385. -/
theorem prefix24_excl_11111312111122312311213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 748521108385) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 748521108385 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 748521108385 R n hRn hbound
-- Prefix-24 exclusion, case 11111312121221221131111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=698323489697. (D_24-282429536481)*n <= 698323489697 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>698323489697. -/
theorem prefix24_excl_11111312121221221131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 698323489697) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 698323489697 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 698323489697 R n hRn hbound
-- Prefix-24 exclusion, case 11111312123112111122111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=688182678433. (D_24-282429536481)*n <= 688182678433 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>688182678433. -/
theorem prefix24_excl_11111312123112111122111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 688182678433) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 688182678433 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 688182678433 R n hRn hbound
-- Prefix-24 exclusion, case 11111322111111411111121 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=583867514273. (D_24-282429536481)*n <= 583867514273 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>583867514273. -/
theorem prefix24_excl_11111322111111411111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 583867514273) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 583867514273 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 583867514273 R n hRn hbound
-- Prefix-24 exclusion, case 11111322121211311222211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=1031319551393. (D_24-282429536481)*n <= 1031319551393 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1031319551393. -/
theorem prefix24_excl_11111322121211311222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 1031319551393) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1031319551393 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 1031319551393 R n hRn hbound
-- Prefix-24 exclusion, case 11111331111122112213111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=700208267681. (D_24-282429536481)*n <= 700208267681 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>700208267681. -/
theorem prefix24_excl_11111331111122112213111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 700208267681) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 700208267681 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 700208267681 R n hRn hbound
-- Prefix-24 exclusion, case 11111411111212211341112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=757342894241. (D_24-282429536481)*n <= 757342894241 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>757342894241. -/
theorem prefix24_excl_11111411111212211341112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 757342894241) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 757342894241 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 757342894241 R n hRn hbound
-- Prefix-24 exclusion, case 11111412111111321311213 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=713595617441. (D_24-282429536481)*n <= 713595617441 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>713595617441. -/
theorem prefix24_excl_11111412111111321311213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 713595617441) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 713595617441 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 713595617441 R n hRn hbound
-- Prefix-24 exclusion, case 11111412112111231121211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=744018051233. (D_24-282429536481)*n <= 744018051233 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>744018051233. -/
theorem prefix24_excl_11111412112111231121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 744018051233) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 744018051233 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 744018051233 R n hRn hbound
-- Prefix-24 exclusion, case 11111412121211111311412 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=813155303585. (D_24-282429536481)*n <= 813155303585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>813155303585. -/
theorem prefix24_excl_11111412121211111311412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 813155303585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 813155303585 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 813155303585 R n hRn hbound
-- Prefix-24 exclusion, case 11112111111111112435111 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=466491487297. (D_24-282429536481)*n <= 466491487297 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>466491487297. -/
theorem prefix24_excl_11112111111111112435111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 466491487297) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 466491487297 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 466491487297 R n hRn hbound
-- Prefix-24 exclusion, case 11112111111112112511111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=343488312385. (D_24-282429536481)*n <= 343488312385 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>343488312385. -/
theorem prefix24_excl_11112111111112112511111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 343488312385) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 343488312385 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 343488312385 R n hRn hbound
-- Prefix-24 exclusion, case 11112111111121211111131 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=325473268801. (D_24-282429536481)*n <= 325473268801 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>325473268801. -/
theorem prefix24_excl_11112111111121211111131 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 325473268801) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 325473268801 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 325473268801 R n hRn hbound
-- Prefix-24 exclusion, case 11112111111313111141222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=409672586305. (D_24-282429536481)*n <= 409672586305 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>409672586305. -/
theorem prefix24_excl_11112111111313111141222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 409672586305) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 409672586305 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 409672586305 R n hRn hbound
-- Prefix-24 exclusion, case 11112111112112111611311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=403722298433. (D_24-282429536481)*n <= 403722298433 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>403722298433. -/
theorem prefix24_excl_11112111112112111611311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 403722298433) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 403722298433 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 403722298433 R n hRn hbound
-- Prefix-24 exclusion, case 11112111112121241112314 with a24>=3 (run 721): P_24=282429536481, D_24=2^(36+a)>=549755813888, S_24=482582586433. (D_24-282429536481)*n <= 482582586433 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>482582586433. -/
theorem prefix24_excl_11112111112121241112314 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 482582586433) := by
  have hD : (549755813888 : Nat) <= 2 ^ (36 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 36 + a)
  have hd : 267326277407 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 482582586433 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 482582586433 R n hRn hbound
-- Prefix-24 exclusion, case 11112111112131113213111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=393581487169. (D_24-282429536481)*n <= 393581487169 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>393581487169. -/
theorem prefix24_excl_11112111112131113213111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 393581487169) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 393581487169 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 393581487169 R n hRn hbound
-- Prefix-24 exclusion, case 11112111121111111311332 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=339528842305. (D_24-282429536481)*n <= 339528842305 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>339528842305. -/
theorem prefix24_excl_11112111121111111311332 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 339528842305) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 339528842305 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 339528842305 R n hRn hbound
-- Prefix-24 exclusion, case 11112111121114211221221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=422326434881. (D_24-282429536481)*n <= 422326434881 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>422326434881. -/
theorem prefix24_excl_11112111121114211221221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 422326434881) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 422326434881 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 422326434881 R n hRn hbound
-- Prefix-24 exclusion, case 11112111121122151112221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=501186722881. (D_24-282429536481)*n <= 501186722881 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>501186722881. -/
theorem prefix24_excl_11112111121122151112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 501186722881) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 501186722881 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 501186722881 R n hRn hbound
-- Prefix-24 exclusion, case 11112111121221121121311 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=367267298369. (D_24-282429536481)*n <= 367267298369 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>367267298369. -/
theorem prefix24_excl_11112111121221121121311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 367267298369) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 367267298369 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 367267298369 R n hRn hbound
-- Prefix-24 exclusion, case 11112111121513111212111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=721005493313. (D_24-282429536481)*n <= 721005493313 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>721005493313. -/
theorem prefix24_excl_11112111121513111212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 721005493313) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 721005493313 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 721005493313 R n hRn hbound
-- Prefix-24 exclusion, case 11112111122211111211224 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=372546591809. (D_24-282429536481)*n <= 372546591809 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>372546591809. -/
theorem prefix24_excl_11112111122211111211224 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 372546591809) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 372546591809 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 372546591809 R n hRn hbound
-- Prefix-24 exclusion, case 11112111122311211212211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=444367821889. (D_24-282429536481)*n <= 444367821889 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>444367821889. -/
theorem prefix24_excl_11112111122311211212211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 444367821889) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 444367821889 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 444367821889 R n hRn hbound
-- Prefix-24 exclusion, case 11112111123221114111111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=569697311809. (D_24-282429536481)*n <= 569697311809 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>569697311809. -/
theorem prefix24_excl_11112111123221114111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 569697311809) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 569697311809 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 569697311809 R n hRn hbound
-- Prefix-24 exclusion, case 11112111131113121124121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=474537036865. (D_24-282429536481)*n <= 474537036865 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>474537036865. -/
theorem prefix24_excl_11112111131113121124121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 474537036865) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 474537036865 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 474537036865 R n hRn hbound
-- Prefix-24 exclusion, case 11112111141131111212211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=486855388225. (D_24-282429536481)*n <= 486855388225 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>486855388225. -/
theorem prefix24_excl_11112111141131111212211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 486855388225) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 486855388225 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 486855388225 R n hRn hbound
-- Prefix-24 exclusion, case 11112111211121211112421 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=360395989057. (D_24-282429536481)*n <= 360395989057 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>360395989057. -/
theorem prefix24_excl_11112111211121211112421 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 360395989057) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 360395989057 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 360395989057 R n hRn hbound
-- Prefix-24 exclusion, case 11112111212112111311321 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=376233869377. (D_24-282429536481)*n <= 376233869377 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>376233869377. -/
theorem prefix24_excl_11112111212112111311321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 376233869377) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 376233869377 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 376233869377 R n hRn hbound
-- Prefix-24 exclusion, case 11112111221111111351111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=411055714369. (D_24-282429536481)*n <= 411055714369 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>411055714369. -/
theorem prefix24_excl_11112111221111111351111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 411055714369) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 411055714369 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 411055714369 R n hRn hbound
-- Prefix-24 exclusion, case 11112111222311212112122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=594963869761. (D_24-282429536481)*n <= 594963869761 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>594963869761. -/
theorem prefix24_excl_11112111222311212112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 594963869761) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 594963869761 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 594963869761 R n hRn hbound
-- Prefix-24 exclusion, case 11112111311121211121131 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=392660465729. (D_24-282429536481)*n <= 392660465729 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>392660465729. -/
theorem prefix24_excl_11112111311121211121131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 392660465729) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 392660465729 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 392660465729 R n hRn hbound
-- Prefix-24 exclusion, case 11112111421111111211212 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=509504464961. (D_24-282429536481)*n <= 509504464961 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>509504464961. -/
theorem prefix24_excl_11112111421111111211212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 509504464961) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 509504464961 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 509504464961 R n hRn hbound
-- Prefix-24 exclusion, case 11112112111122312311213 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=515475322433. (D_24-282429536481)*n <= 515475322433 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>515475322433. -/
theorem prefix24_excl_11112112111122312311213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 515475322433) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 515475322433 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 515475322433 R n hRn hbound
-- Prefix-24 exclusion, case 11112112111341211131123 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=766552077889. (D_24-282429536481)*n <= 766552077889 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>766552077889. -/
theorem prefix24_excl_11112112111341211131123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 766552077889) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 766552077889 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 766552077889 R n hRn hbound
-- Prefix-24 exclusion, case 11112112112131311111521 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=568774694465. (D_24-282429536481)*n <= 568774694465 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>568774694465. -/
theorem prefix24_excl_11112112112131311111521 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 568774694465) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 568774694465 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 568774694465 R n hRn hbound
-- Prefix-24 exclusion, case 11112112112211211141212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=421194929729. (D_24-282429536481)*n <= 421194929729 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>421194929729. -/
theorem prefix24_excl_11112112112211211141212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 421194929729) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 421194929729 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 421194929729 R n hRn hbound
-- Prefix-24 exclusion, case 11112112121221221131111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=490376513089. (D_24-282429536481)*n <= 490376513089 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>490376513089. -/
theorem prefix24_excl_11112112121221221131111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 490376513089) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 490376513089 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 490376513089 R n hRn hbound
-- Prefix-24 exclusion, case 11112112123112111122111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=485306107457. (D_24-282429536481)*n <= 485306107457 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>485306107457. -/
theorem prefix24_excl_11112112123112111122111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 485306107457) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 485306107457 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 485306107457 R n hRn hbound
-- Prefix-24 exclusion, case 11112112131141112112111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=612813137473. (D_24-282429536481)*n <= 612813137473 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>612813137473. -/
theorem prefix24_excl_11112112131141112112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 612813137473) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 612813137473 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 612813137473 R n hRn hbound
-- Prefix-24 exclusion, case 11112112211131212151212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=771078098497. (D_24-282429536481)*n <= 771078098497 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>771078098497. -/
theorem prefix24_excl_11112112211131212151212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 771078098497) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 771078098497 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 771078098497 R n hRn hbound
-- Prefix-24 exclusion, case 11112112211211221124213 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=571958726209. (D_24-282429536481)*n <= 571958726209 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>571958726209. -/
theorem prefix24_excl_11112112211211221124213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 571958726209) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 571958726209 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 571958726209 R n hRn hbound
-- Prefix-24 exclusion, case 11112113112211111214112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=486562626113. (D_24-282429536481)*n <= 486562626113 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>486562626113. -/
theorem prefix24_excl_11112113112211111214112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 486562626113) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 486562626113 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 486562626113 R n hRn hbound
-- Prefix-24 exclusion, case 11112113211133111111122 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=705292626497. (D_24-282429536481)*n <= 705292626497 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>705292626497. -/
theorem prefix24_excl_11112113211133111111122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 705292626497) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 705292626497 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 705292626497 R n hRn hbound
-- Prefix-24 exclusion, case 11112113211211112111111 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=487442508353. (D_24-282429536481)*n <= 487442508353 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>487442508353. -/
theorem prefix24_excl_11112113211211112111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 487442508353) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 487442508353 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 487442508353 R n hRn hbound
-- Prefix-24 exclusion, case 11112121111232222111211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=608686716737. (D_24-282429536481)*n <= 608686716737 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>608686716737. -/
theorem prefix24_excl_11112121111232222111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 608686716737) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 608686716737 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 608686716737 R n hRn hbound
-- Prefix-24 exclusion, case 11112121111311132311115 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=547006297921. (D_24-282429536481)*n <= 547006297921 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>547006297921. -/
theorem prefix24_excl_11112121111311132311115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 547006297921) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 547006297921 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 547006297921 R n hRn hbound
-- Prefix-24 exclusion, case 11112121114111211111121 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=465014200129. (D_24-282429536481)*n <= 465014200129 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>465014200129. -/
theorem prefix24_excl_11112121114111211111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 465014200129) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 465014200129 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 465014200129 R n hRn hbound
-- Prefix-24 exclusion, case 11112121121111311223133 with a24>=3 (run 721): P_24=282429536481, D_24=2^(36+a)>=549755813888, S_24=509798025025. (D_24-282429536481)*n <= 509798025025 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>509798025025. -/
theorem prefix24_excl_11112121121111311223133 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 509798025025) := by
  have hD : (549755813888 : Nat) <= 2 ^ (36 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 36 + a)
  have hd : 267326277407 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 509798025025 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 509798025025 R n hRn hbound
-- Prefix-24 exclusion, case 11112121122121121241111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=544575539009. (D_24-282429536481)*n <= 544575539009 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>544575539009. -/
theorem prefix24_excl_11112121122121121241111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 544575539009) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 544575539009 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 544575539009 R n hRn hbound
-- Prefix-24 exclusion, case 11112121211113111111512 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=428171480897. (D_24-282429536481)*n <= 428171480897 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>428171480897. -/
theorem prefix24_excl_11112121211113111111512 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 428171480897) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 428171480897 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 428171480897 R n hRn hbound
-- Prefix-24 exclusion, case 11112121213111411132212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=871328550721. (D_24-282429536481)*n <= 871328550721 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>871328550721. -/
theorem prefix24_excl_11112121213111411132212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 871328550721) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 871328550721 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 871328550721 R n hRn hbound
-- Prefix-24 exclusion, case 11112122111111411111121 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=433148525377. (D_24-282429536481)*n <= 433148525377 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>433148525377. -/
theorem prefix24_excl_11112122111111411111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 433148525377) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 433148525377 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 433148525377 R n hRn hbound
-- Prefix-24 exclusion, case 11112122121211311222211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=656874543937. (D_24-282429536481)*n <= 656874543937 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>656874543937. -/
theorem prefix24_excl_11112122121211311222211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 656874543937) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 656874543937 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 656874543937 R n hRn hbound
-- Prefix-24 exclusion, case 11112123111111111115221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=521948627777. (D_24-282429536481)*n <= 521948627777 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>521948627777. -/
theorem prefix24_excl_11112123111111111115221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 521948627777) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 521948627777 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 521948627777 R n hRn hbound
-- Prefix-24 exclusion, case 11112131111122112213111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=491318902081. (D_24-282429536481)*n <= 491318902081 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>491318902081. -/
theorem prefix24_excl_11112131111122112213111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 491318902081) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 491318902081 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 491318902081 R n hRn hbound
-- Prefix-24 exclusion, case 11112131111221111111113 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=459703254337. (D_24-282429536481)*n <= 459703254337 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>459703254337. -/
theorem prefix24_excl_11112131111221111111113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 459703254337) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 459703254337 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 459703254337 R n hRn hbound
-- Prefix-24 exclusion, case 11112131112132211213111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=804076076353. (D_24-282429536481)*n <= 804076076353 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>804076076353. -/
theorem prefix24_excl_11112131112132211213111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 804076076353) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 804076076353 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 804076076353 R n hRn hbound
-- Prefix-24 exclusion, case 11112131131311221211111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=1018615553345. (D_24-282429536481)*n <= 1018615553345 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1018615553345. -/
theorem prefix24_excl_11112131131311221211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 1018615553345) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1018615553345 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 1018615553345 R n hRn hbound
-- Prefix-24 exclusion, case 11112132111113112121212 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=598253143361. (D_24-282429536481)*n <= 598253143361 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>598253143361. -/
theorem prefix24_excl_11112132111113112121212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 598253143361) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 598253143361 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 598253143361 R n hRn hbound
-- Prefix-24 exclusion, case 11112211111112311211111 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=393602455745. (D_24-282429536481)*n <= 393602455745 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>393602455745. -/
theorem prefix24_excl_11112211111112311211111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 393602455745) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 393602455745 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 393602455745 R n hRn hbound
-- Prefix-24 exclusion, case 11112211111121111132211 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=382268430529. (D_24-282429536481)*n <= 382268430529 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>382268430529. -/
theorem prefix24_excl_11112211111121111132211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 382268430529) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 382268430529 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 382268430529 R n hRn hbound
-- Prefix-24 exclusion, case 11112211111212211341112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=519886215361. (D_24-282429536481)*n <= 519886215361 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>519886215361. -/
theorem prefix24_excl_11112211111212211341112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 519886215361) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 519886215361 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 519886215361 R n hRn hbound
-- Prefix-24 exclusion, case 11112211112123131311111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=652463651009. (D_24-282429536481)*n <= 652463651009 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>652463651009. -/
theorem prefix24_excl_11112211112123131311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 652463651009) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 652463651009 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 652463651009 R n hRn hbound
-- Prefix-24 exclusion, case 11112211112222111212114 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=487704017089. (D_24-282429536481)*n <= 487704017089 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>487704017089. -/
theorem prefix24_excl_11112211112222111212114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 487704017089) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 487704017089 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 487704017089 R n hRn hbound
-- Prefix-24 exclusion, case 11112211121421111112221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=631093258433. (D_24-282429536481)*n <= 631093258433 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>631093258433. -/
theorem prefix24_excl_11112211121421111112221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 631093258433) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 631093258433 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 631093258433 R n hRn hbound
-- Prefix-24 exclusion, case 11112211311142111111231 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=781857054913. (D_24-282429536481)*n <= 781857054913 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>781857054913. -/
theorem prefix24_excl_11112211311142111111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 781857054913) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 781857054913 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 781857054913 R n hRn hbound
-- Prefix-24 exclusion, case 11112212111111321311213 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=498012576961. (D_24-282429536481)*n <= 498012576961 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>498012576961. -/
theorem prefix24_excl_11112212111111321311213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 498012576961) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 498012576961 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 498012576961 R n hRn hbound
-- Prefix-24 exclusion, case 11112212112111231121211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=513223793857. (D_24-282429536481)*n <= 513223793857 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>513223793857. -/
theorem prefix24_excl_11112212112111231121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 513223793857) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 513223793857 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 513223793857 R n hRn hbound
-- Prefix-24 exclusion, case 11112212112411112141111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=913848966337. (D_24-282429536481)*n <= 913848966337 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>913848966337. -/
theorem prefix24_excl_11112212112411112141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 913848966337) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 913848966337 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 913848966337 R n hRn hbound
-- Prefix-24 exclusion, case 11112212121211111311412 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=547792420033. (D_24-282429536481)*n <= 547792420033 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>547792420033. -/
theorem prefix24_excl_11112212121211111311412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 547792420033) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 547792420033 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 547792420033 R n hRn hbound
-- Prefix-24 exclusion, case 11112212132122111121214 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=956589751489. (D_24-282429536481)*n <= 956589751489 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>956589751489. -/
theorem prefix24_excl_11112212132122111121214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 956589751489) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 956589751489 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 956589751489 R n hRn hbound
-- Prefix-24 exclusion, case 11112212211111224211221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=788981583041. (D_24-282429536481)*n <= 788981583041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>788981583041. -/
theorem prefix24_excl_11112212211111224211221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 788981583041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 788981583041 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 788981583041 R n hRn hbound
-- Prefix-24 exclusion, case 11112213111211141112121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=656486425793. (D_24-282429536481)*n <= 656486425793 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>656486425793. -/
theorem prefix24_excl_11112213111211141112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 656486425793) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 656486425793 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 656486425793 R n hRn hbound
-- Prefix-24 exclusion, case 11112213211113111111143 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=754286347457. (D_24-282429536481)*n <= 754286347457 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>754286347457. -/
theorem prefix24_excl_11112213211113111111143 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 754286347457) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 754286347457 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 754286347457 R n hRn hbound
-- Prefix-24 exclusion, case 11112221111122214112311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=760193900225. (D_24-282429536481)*n <= 760193900225 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>760193900225. -/
theorem prefix24_excl_11112221111122214112311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 760193900225) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 760193900225 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 760193900225 R n hRn hbound
-- Prefix-24 exclusion, case 11112221112131121111112 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=557554998977. (D_24-282429536481)*n <= 557554998977 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>557554998977. -/
theorem prefix24_excl_11112221112131121111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 557554998977) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 557554998977 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 557554998977 R n hRn hbound
-- Prefix-24 exclusion, case 11112221121114121112112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=655354920641. (D_24-282429536481)*n <= 655354920641 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>655354920641. -/
theorem prefix24_excl_11112221121114121112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 655354920641) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 655354920641 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 655354920641 R n hRn hbound
-- Prefix-24 exclusion, case 11112221122211131211212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=748293324481. (D_24-282429536481)*n <= 748293324481 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>748293324481. -/
theorem prefix24_excl_11112221122211131211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 748293324481) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 748293324481 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 748293324481 R n hRn hbound
-- Prefix-24 exclusion, case 11112222113112122131111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=1031887775425. (D_24-282429536481)*n <= 1031887775425 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1031887775425. -/
theorem prefix24_excl_11112222113112122131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 1031887775425) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1031887775425 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 1031887775425 R n hRn hbound
-- Prefix-24 exclusion, case 11112222212112112111312 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=879028717249. (D_24-282429536481)*n <= 879028717249 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>879028717249. -/
theorem prefix24_excl_11112222212112112111312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 879028717249) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 879028717249 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 879028717249 R n hRn hbound
-- Prefix-24 exclusion, case 11112311111111113111311 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=478559412673. (D_24-282429536481)*n <= 478559412673 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>478559412673. -/
theorem prefix24_excl_11112311111111113111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 478559412673) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 478559412673 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 478559412673 R n hRn hbound
-- Prefix-24 exclusion, case 11112311112112121221221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=568932557249. (D_24-282429536481)*n <= 568932557249 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>568932557249. -/
theorem prefix24_excl_11112311112112121221221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 568932557249) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 568932557249 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 568932557249 R n hRn hbound
-- Prefix-24 exclusion, case 11112311123112113122122 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1031447036353. (D_24-282429536481)*n <= 1031447036353 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1031447036353. -/
theorem prefix24_excl_11112311123112113122122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1031447036353) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1031447036353 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1031447036353 R n hRn hbound
-- Prefix-24 exclusion, case 11112311211112132311111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=750201065921. (D_24-282429536481)*n <= 750201065921 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>750201065921. -/
theorem prefix24_excl_11112311211112132311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 750201065921) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 750201065921 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 750201065921 R n hRn hbound
-- Prefix-24 exclusion, case 11112312111221123211312 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1012842899905. (D_24-282429536481)*n <= 1012842899905 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1012842899905. -/
theorem prefix24_excl_11112312111221123211312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1012842899905) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1012842899905 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1012842899905 R n hRn hbound
-- Prefix-24 exclusion, case 11112321111112221115121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=835932663233. (D_24-282429536481)*n <= 835932663233 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>835932663233. -/
theorem prefix24_excl_11112321111112221115121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 835932663233) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 835932663233 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 835932663233 R n hRn hbound
-- Prefix-24 exclusion, case 11112321111311211111121 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=746931563969. (D_24-282429536481)*n <= 746931563969 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>746931563969. -/
theorem prefix24_excl_11112321111311211111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 746931563969) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 746931563969 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 746931563969 R n hRn hbound
-- Prefix-24 exclusion, case 11112321112221112111222 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=877331459521. (D_24-282429536481)*n <= 877331459521 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>877331459521. -/
theorem prefix24_excl_11112321112221112111222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 877331459521) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 877331459521 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 877331459521 R n hRn hbound
-- Prefix-24 exclusion, case 11113111111111215121412 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=531581250305. (D_24-282429536481)*n <= 531581250305 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>531581250305. -/
theorem prefix24_excl_11113111111111215121412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 531581250305) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 531581250305 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 531581250305 R n hRn hbound
-- Prefix-24 exclusion, case 11113111111121125111112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=469900831489. (D_24-282429536481)*n <= 469900831489 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>469900831489. -/
theorem prefix24_excl_11113111111121125111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 469900831489) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 469900831489 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 469900831489 R n hRn hbound
-- Prefix-24 exclusion, case 11113111111143212111112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=679161015041. (D_24-282429536481)*n <= 679161015041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>679161015041. -/
theorem prefix24_excl_11113111111143212111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 679161015041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 679161015041 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 679161015041 R n hRn hbound
-- Prefix-24 exclusion, case 11113111111212111111311 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=412097604353. (D_24-282429536481)*n <= 412097604353 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>412097604353. -/
theorem prefix24_excl_11113111111212111111311 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 412097604353) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 412097604353 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 412097604353 R n hRn hbound
-- Prefix-24 exclusion, case 11113111112111112211314 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=423222741761. (D_24-282429536481)*n <= 423222741761 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>423222741761. -/
theorem prefix24_excl_11113111112111112211314 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 423222741761) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 423222741761 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 423222741761 R n hRn hbound
-- Prefix-24 exclusion, case 11113111121141113211121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=600971721473. (D_24-282429536481)*n <= 600971721473 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>600971721473. -/
theorem prefix24_excl_11113111121141113211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 600971721473) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 600971721473 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 600971721473 R n hRn hbound
-- Prefix-24 exclusion, case 11113111211111113113322 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=470907323137. (D_24-282429536481)*n <= 470907323137 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>470907323137. -/
theorem prefix24_excl_11113111211111113113322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 470907323137) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 470907323137 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 470907323137 R n hRn hbound
-- Prefix-24 exclusion, case 11113111211211323112111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=635666957057. (D_24-282429536481)*n <= 635666957057 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>635666957057. -/
theorem prefix24_excl_11113111211211323112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 635666957057) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 635666957057 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 635666957057 R n hRn hbound
-- Prefix-24 exclusion, case 11113111212312122221112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=955463189249. (D_24-282429536481)*n <= 955463189249 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>955463189249. -/
theorem prefix24_excl_11113111212312122221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 955463189249) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 955463189249 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 955463189249 R n hRn hbound
-- Prefix-24 exclusion, case 11113111223112112122113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=802604131073. (D_24-282429536481)*n <= 802604131073 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>802604131073. -/
theorem prefix24_excl_11113111223112112122113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 802604131073) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 802604131073 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 802604131073 R n hRn hbound
-- Prefix-24 exclusion, case 11113112111212111124212 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=533508763393. (D_24-282429536481)*n <= 533508763393 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>533508763393. -/
theorem prefix24_excl_11113112111212111124212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 533508763393) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 533508763393 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 533508763393 R n hRn hbound
-- Prefix-24 exclusion, case 11113112112111112431211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=633068449537. (D_24-282429536481)*n <= 633068449537 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>633068449537. -/
theorem prefix24_excl_11113112112111112431211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 633068449537) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 633068449537 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 633068449537 R n hRn hbound
-- Prefix-24 exclusion, case 11113112132111211211411 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=792966565633. (D_24-282429536481)*n <= 792966565633 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>792966565633. -/
theorem prefix24_excl_11113112132111211211411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 792966565633) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 792966565633 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 792966565633 R n hRn hbound
-- Prefix-24 exclusion, case 11113112211111113511111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=676898004737. (D_24-282429536481)*n <= 676898004737 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>676898004737. -/
theorem prefix24_excl_11113112211111113511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 676898004737) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 676898004737 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 676898004737 R n hRn hbound
-- Prefix-24 exclusion, case 11113113111212111211314 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=647482062593. (D_24-282429536481)*n <= 647482062593 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>647482062593. -/
theorem prefix24_excl_11113113111212111211314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 647482062593) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 647482062593 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 647482062593 R n hRn hbound
-- Prefix-24 exclusion, case 11113113112111112141112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=640443004673. (D_24-282429536481)*n <= 640443004673 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>640443004673. -/
theorem prefix24_excl_11113113112111112141112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 640443004673) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 640443004673 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 640443004673 R n hRn hbound
-- Prefix-24 exclusion, case 11113121111211121112121 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=487406711041. (D_24-282429536481)*n <= 487406711041 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>487406711041. -/
theorem prefix24_excl_11113121111211121112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 487406711041) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 487406711041 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 487406711041 R n hRn hbound
-- Prefix-24 exclusion, case 11113121121112112431211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=852508987649. (D_24-282429536481)*n <= 852508987649 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>852508987649. -/
theorem prefix24_excl_11113121121112112431211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 852508987649) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 852508987649 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 852508987649 R n hRn hbound
-- Prefix-24 exclusion, case 11113121211321113111321 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=921899458817. (D_24-282429536481)*n <= 921899458817 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>921899458817. -/
theorem prefix24_excl_11113121211321113111321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 921899458817) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 921899458817 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 921899458817 R n hRn hbound
-- Prefix-24 exclusion, case 11113121212212211311111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=914860400897. (D_24-282429536481)*n <= 914860400897 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>914860400897. -/
theorem prefix24_excl_11113121212212211311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 914860400897) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 914860400897 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 914860400897 R n hRn hbound
-- Prefix-24 exclusion, case 11113211111111151123131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=673565996033. (D_24-282429536481)*n <= 673565996033 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>673565996033. -/
theorem prefix24_excl_11113211111111151123131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 673565996033) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 673565996033 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 673565996033 R n hRn hbound
-- Prefix-24 exclusion, case 11113211122121141111112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=819385996289. (D_24-282429536481)*n <= 819385996289 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>819385996289. -/
theorem prefix24_excl_11113211122121141111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 819385996289) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 819385996289 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 819385996289 R n hRn hbound
-- Prefix-24 exclusion, case 11113212121111112112122 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=677003246593. (D_24-282429536481)*n <= 677003246593 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>677003246593. -/
theorem prefix24_excl_11113212121111112112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 677003246593) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 677003246593 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 677003246593 R n hRn hbound
-- Prefix-24 exclusion, case 11113221111114111111211 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=736733986817. (D_24-282429536481)*n <= 736733986817 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>736733986817. -/
theorem prefix24_excl_11113221111114111111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 736733986817) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 736733986817 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 736733986817 R n hRn hbound
-- Prefix-24 exclusion, case 11113221112211121133111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=919866703873. (D_24-282429536481)*n <= 919866703873 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>919866703873. -/
theorem prefix24_excl_11113221112211121133111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 919866703873) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 919866703873 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 919866703873 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111111124351112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=592882201073. (D_24-282429536481)*n <= 592882201073 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>592882201073. -/
theorem prefix24_excl_11121111111111124351112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 592882201073) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 592882201073 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 592882201073 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111111215121412 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=407005393393. (D_24-282429536481)*n <= 407005393393 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>407005393393. -/
theorem prefix24_excl_11121111111111215121412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 407005393393) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 407005393393 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 407005393393 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111112211112326 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=379684712945. (D_24-282429536481)*n <= 379684712945 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>379684712945. -/
theorem prefix24_excl_11121111111112211112326 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 379684712945) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 379684712945 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 379684712945 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111121125111112 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=376165183985. (D_24-282429536481)*n <= 376165183985 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>376165183985. -/
theorem prefix24_excl_11121111111121125111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 376165183985) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 376165183985 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 376165183985 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111143212111112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=480795275761. (D_24-282429536481)*n <= 480795275761 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>480795275761. -/
theorem prefix24_excl_11121111111143212111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 480795275761) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 480795275761 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 480795275761 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111211113611112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=436503613937. (D_24-282429536481)*n <= 436503613937 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>436503613937. -/
theorem prefix24_excl_11121111111211113611112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 436503613937) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 436503613937 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 436503613937 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111212111111311 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=347263570417. (D_24-282429536481)*n <= 347263570417 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>347263570417. -/
theorem prefix24_excl_11121111111212111111311 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 347263570417) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 347263570417 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 347263570417 R n hRn hbound
-- Prefix-24 exclusion, case 11121111111231111222114 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=377924948465. (D_24-282429536481)*n <= 377924948465 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>377924948465. -/
theorem prefix24_excl_11121111111231111222114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 377924948465) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 377924948465 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 377924948465 R n hRn hbound
-- Prefix-24 exclusion, case 11121111112111112211314 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=352826139121. (D_24-282429536481)*n <= 352826139121 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>352826139121. -/
theorem prefix24_excl_11121111112111112211314 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 352826139121) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 352826139121 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 352826139121 R n hRn hbound
-- Prefix-24 exclusion, case 11121111112221212131211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=414924333553. (D_24-282429536481)*n <= 414924333553 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>414924333553. -/
theorem prefix24_excl_11121111112221212131211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 414924333553) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 414924333553 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 414924333553 R n hRn hbound
-- Prefix-24 exclusion, case 11121111113131111412221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=490473980401. (D_24-282429536481)*n <= 490473980401 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>490473980401. -/
theorem prefix24_excl_11121111113131111412221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 490473980401) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 490473980401 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 490473980401 R n hRn hbound
-- Prefix-24 exclusion, case 11121111114112122121131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=459633770993. (D_24-282429536481)*n <= 459633770993 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>459633770993. -/
theorem prefix24_excl_11121111114112122121131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 459633770993) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 459633770993 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 459633770993 R n hRn hbound
-- Prefix-24 exclusion, case 11121111121121116113111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=472958614001. (D_24-282429536481)*n <= 472958614001 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>472958614001. -/
theorem prefix24_excl_11121111121121116113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 472958614001) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 472958614001 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 472958614001 R n hRn hbound
-- Prefix-24 exclusion, case 11121111121141113211121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=441700628977. (D_24-282429536481)*n <= 441700628977 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>441700628977. -/
theorem prefix24_excl_11121111121141113211121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 441700628977) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 441700628977 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 441700628977 R n hRn hbound
-- Prefix-24 exclusion, case 11121111121232221211211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=579557358065. (D_24-282429536481)*n <= 579557358065 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>579557358065. -/
theorem prefix24_excl_11121111121232221211211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 579557358065) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 579557358065 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 579557358065 R n hRn hbound
-- Prefix-24 exclusion, case 11121111121411123112114 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=520978692593. (D_24-282429536481)*n <= 520978692593 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>520978692593. -/
theorem prefix24_excl_11121111121411123112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 520978692593) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 520978692593 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 520978692593 R n hRn hbound
-- Prefix-24 exclusion, case 11121111131111311213112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=403359255025. (D_24-282429536481)*n <= 403359255025 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>403359255025. -/
theorem prefix24_excl_11121111131111311213112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 403359255025) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 403359255025 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 403359255025 R n hRn hbound
-- Prefix-24 exclusion, case 11121111211111113113322 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=376668429809. (D_24-282429536481)*n <= 376668429809 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>376668429809. -/
theorem prefix24_excl_11121111211111113113322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 376668429809) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 376668429809 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 376668429809 R n hRn hbound
-- Prefix-24 exclusion, case 11121111211115122121214 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=579725106673. (D_24-282429536481)*n <= 579725106673 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>579725106673. -/
theorem prefix24_excl_11121111211115122121214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 579725106673) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 579725106673 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 579725106673 R n hRn hbound
-- Prefix-24 exclusion, case 11121111211211323112111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=459048246769. (D_24-282429536481)*n <= 459048246769 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>459048246769. -/
theorem prefix24_excl_11121111211211323112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 459048246769) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 459048246769 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 459048246769 R n hRn hbound
-- Prefix-24 exclusion, case 11121111212211211213114 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=426866048497. (D_24-282429536481)*n <= 426866048497 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>426866048497. -/
theorem prefix24_excl_11121111212211211213114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 426866048497) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 426866048497 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 426866048497 R n hRn hbound
-- Prefix-24 exclusion, case 11121111212312122221112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=618946362865. (D_24-282429536481)*n <= 618946362865 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>618946362865. -/
theorem prefix24_excl_11121111212312122221112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 618946362865) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 618946362865 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 618946362865 R n hRn hbound
-- Prefix-24 exclusion, case 11121111223112112122113 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=542516833777. (D_24-282429536481)*n <= 542516833777 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>542516833777. -/
theorem prefix24_excl_11121111223112112122113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 542516833777) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 542516833777 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 542516833777 R n hRn hbound
-- Prefix-24 exclusion, case 11121111232211141111111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=717626166769. (D_24-282429536481)*n <= 717626166769 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>717626166769. -/
theorem prefix24_excl_11121111232211141111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 717626166769) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 717626166769 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 717626166769 R n hRn hbound
-- Prefix-24 exclusion, case 11121111311131211241211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=587770656241. (D_24-282429536481)*n <= 587770656241 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>587770656241. -/
theorem prefix24_excl_11121111311131211241211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 587770656241) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 587770656241 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 587770656241 R n hRn hbound
-- Prefix-24 exclusion, case 11121111311211222121141 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=491730499057. (D_24-282429536481)*n <= 491730499057 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>491730499057. -/
theorem prefix24_excl_11121111311211222121141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 491730499057) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 491730499057 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 491730499057 R n hRn hbound
-- Prefix-24 exclusion, case 11121111312112412111311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=694369400305. (D_24-282429536481)*n <= 694369400305 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>694369400305. -/
theorem prefix24_excl_11121111312112412111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 694369400305) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 694369400305 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 694369400305 R n hRn hbound
-- Prefix-24 exclusion, case 11121112111212111124212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=407969149937. (D_24-282429536481)*n <= 407969149937 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>407969149937. -/
theorem prefix24_excl_11121112111212111124212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 407969149937) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 407969149937 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 407969149937 R n hRn hbound
-- Prefix-24 exclusion, case 11121112111231111111111 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=403256783857. (D_24-282429536481)*n <= 403256783857 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>403256783857. -/
theorem prefix24_excl_11121112111231111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 403256783857) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 403256783857 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 403256783857 R n hRn hbound
-- Prefix-24 exclusion, case 11121112112111112431211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=457748993009. (D_24-282429536481)*n <= 457748993009 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>457748993009. -/
theorem prefix24_excl_11121112112111112431211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 457748993009) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 457748993009 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 457748993009 R n hRn hbound
-- Prefix-24 exclusion, case 11121112132111211211411 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=537698051057. (D_24-282429536481)*n <= 537698051057 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>537698051057. -/
theorem prefix24_excl_11121112132111211211411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 537698051057) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 537698051057 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 537698051057 R n hRn hbound
-- Prefix-24 exclusion, case 11121112211111113511111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=479663770609. (D_24-282429536481)*n <= 479663770609 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>479663770609. -/
theorem prefix24_excl_11121112211111113511111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 479663770609) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 479663770609 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 479663770609 R n hRn hbound
-- Prefix-24 exclusion, case 11121112223112121121221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=768410905585. (D_24-282429536481)*n <= 768410905585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>768410905585. -/
theorem prefix24_excl_11121112223112121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 768410905585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 768410905585 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 768410905585 R n hRn hbound
-- Prefix-24 exclusion, case 11121113111111213211111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=433340151793. (D_24-282429536481)*n <= 433340151793 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>433340151793. -/
theorem prefix24_excl_11121113111111213211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 433340151793) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 433340151793 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 433340151793 R n hRn hbound
-- Prefix-24 exclusion, case 11121113111212111211314 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=464955799537. (D_24-282429536481)*n <= 464955799537 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>464955799537. -/
theorem prefix24_excl_11121113111212111211314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 464955799537) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 464955799537 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 464955799537 R n hRn hbound
-- Prefix-24 exclusion, case 11121113112111112141112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=461436270577. (D_24-282429536481)*n <= 461436270577 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>461436270577. -/
theorem prefix24_excl_11121113112111112141112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 461436270577) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 461436270577 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 461436270577 R n hRn hbound
-- Prefix-24 exclusion, case 11121114112111113222312 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=812408209393. (D_24-282429536481)*n <= 812408209393 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>812408209393. -/
theorem prefix24_excl_11121114112111113222312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 812408209393) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 812408209393 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 812408209393 R n hRn hbound
-- Prefix-24 exclusion, case 11121114122111122131132 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=919006953457. (D_24-282429536481)*n <= 919006953457 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>919006953457. -/
theorem prefix24_excl_11121114122111122131132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 919006953457) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 919006953457 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 919006953457 R n hRn hbound
-- Prefix-24 exclusion, case 11121114211111112112121 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=625189412849. (D_24-282429536481)*n <= 625189412849 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>625189412849. -/
theorem prefix24_excl_11121114211111112112121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 625189412849) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 625189412849 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 625189412849 R n hRn hbound
-- Prefix-24 exclusion, case 11121121111124312111111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=619888751857. (D_24-282429536481)*n <= 619888751857 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>619888751857. -/
theorem prefix24_excl_11121121111124312111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 619888751857) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 619888751857 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 619888751857 R n hRn hbound
-- Prefix-24 exclusion, case 11121121111211121112121 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=384918123761. (D_24-282429536481)*n <= 384918123761 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>384918123761. -/
theorem prefix24_excl_11121121111211121112121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 384918123761) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 384918123761 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 384918123761 R n hRn hbound
-- Prefix-24 exclusion, case 11121121111223123112131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=666357953777. (D_24-282429536481)*n <= 666357953777 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>666357953777. -/
theorem prefix24_excl_11121121111223123112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 666357953777) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 666357953777 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 666357953777 R n hRn hbound
-- Prefix-24 exclusion, case 11121121121112112431211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=567469262065. (D_24-282429536481)*n <= 567469262065 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>567469262065. -/
theorem prefix24_excl_11121121121112112431211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 567469262065) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 567469262065 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 567469262065 R n hRn hbound
-- Prefix-24 exclusion, case 11121121121313111115212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=780666750193. (D_24-282429536481)*n <= 780666750193 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>780666750193. -/
theorem prefix24_excl_11121121121313111115212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 780666750193) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 780666750193 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 780666750193 R n hRn hbound
-- Prefix-24 exclusion, case 11121121124121113111232 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=887265494257. (D_24-282429536481)*n <= 887265494257 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>887265494257. -/
theorem prefix24_excl_11121121124121113111232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 887265494257) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 887265494257 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 887265494257 R n hRn hbound
-- Prefix-24 exclusion, case 11121121211321113111321 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=602164497649. (D_24-282429536481)*n <= 602164497649 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>602164497649. -/
theorem prefix24_excl_11121121211321113111321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 602164497649) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 602164497649 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 602164497649 R n hRn hbound
-- Prefix-24 exclusion, case 11121121212111222222113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=578363346161. (D_24-282429536481)*n <= 578363346161 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>578363346161. -/
theorem prefix24_excl_11121121212111222222113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 578363346161) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 578363346161 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 578363346161 R n hRn hbound
-- Prefix-24 exclusion, case 11121121212212211311111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=598644968689. (D_24-282429536481)*n <= 598644968689 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>598644968689. -/
theorem prefix24_excl_11121121212212211311111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 598644968689) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 598644968689 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 598644968689 R n hRn hbound
-- Prefix-24 exclusion, case 11121121231121111221116 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=655463869681. (D_24-282429536481)*n <= 655463869681 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>655463869681. -/
theorem prefix24_excl_11121121231121111221116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 655463869681) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 655463869681 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 655463869681 R n hRn hbound
-- Prefix-24 exclusion, case 11121121311111251122113 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=845531200753. (D_24-282429536481)*n <= 845531200753 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>845531200753. -/
theorem prefix24_excl_11121121311111251122113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 845531200753) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 845531200753 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 845531200753 R n hRn hbound
-- Prefix-24 exclusion, case 11121122111112121223222 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=527326984433. (D_24-282429536481)*n <= 527326984433 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>527326984433. -/
theorem prefix24_excl_11121122111112121223222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 527326984433) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 527326984433 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 527326984433 R n hRn hbound
-- Prefix-24 exclusion, case 11121122212122113111211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=756615571697. (D_24-282429536481)*n <= 756615571697 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>756615571697. -/
theorem prefix24_excl_11121122212122113111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 756615571697) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 756615571697 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 756615571697 R n hRn hbound
-- Prefix-24 exclusion, case 11121131112111111212112 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=468757805809. (D_24-282429536481)*n <= 468757805809 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>468757805809. -/
theorem prefix24_excl_11121131112111111212112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 468757805809) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 468757805809 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 468757805809 R n hRn hbound
-- Prefix-24 exclusion, case 11121131122111112141122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=605809040113. (D_24-282429536481)*n <= 605809040113 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>605809040113. -/
theorem prefix24_excl_11121131122111112141122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 605809040113) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 605809040113 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 605809040113 R n hRn hbound
-- Prefix-24 exclusion, case 11121131211111111141111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=508292393713. (D_24-282429536481)*n <= 508292393713 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>508292393713. -/
theorem prefix24_excl_11121131211111111141111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 508292393713) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 508292393713 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 508292393713 R n hRn hbound
-- Prefix-24 exclusion, case 11121132112111121111114 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=594243961585. (D_24-282429536481)*n <= 594243961585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>594243961585. -/
theorem prefix24_excl_11121132112111121111114 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 594243961585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 594243961585 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 594243961585 R n hRn hbound
-- Prefix-24 exclusion, case 11121141212211113121111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=1089108387569. (D_24-282429536481)*n <= 1089108387569 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1089108387569. -/
theorem prefix24_excl_11121141212211113121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 1089108387569) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1089108387569 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 1089108387569 R n hRn hbound
-- Prefix-24 exclusion, case 11121211111111151123131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=477997766257. (D_24-282429536481)*n <= 477997766257 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>477997766257. -/
theorem prefix24_excl_11121211111111151123131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 477997766257) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 477997766257 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 477997766257 R n hRn hbound
-- Prefix-24 exclusion, case 11121211112151111313111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=744494626417. (D_24-282429536481)*n <= 744494626417 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>744494626417. -/
theorem prefix24_excl_11121211112151111313111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 744494626417) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 744494626417 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 744494626417 R n hRn hbound
-- Prefix-24 exclusion, case 11121211112322221112114 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=840534783601. (D_24-282429536481)*n <= 840534783601 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>840534783601. -/
theorem prefix24_excl_11121211112322221112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 840534783601) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 840534783601 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 840534783601 R n hRn hbound
-- Prefix-24 exclusion, case 11121211121112122223312 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=664545568369. (D_24-282429536481)*n <= 664545568369 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>664545568369. -/
theorem prefix24_excl_11121211121112122223312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 664545568369) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 664545568369 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 664545568369 R n hRn hbound
-- Prefix-24 exclusion, case 11121211121121332113112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=719186929265. (D_24-282429536481)*n <= 719186929265 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>719186929265. -/
theorem prefix24_excl_11121211121121332113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 719186929265) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 719186929265 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 719186929265 R n hRn hbound
-- Prefix-24 exclusion, case 11121211122121141111112 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=550907766385. (D_24-282429536481)*n <= 550907766385 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>550907766385. -/
theorem prefix24_excl_11121211122121141111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 550907766385) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 550907766385 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 550907766385 R n hRn hbound
-- Prefix-24 exclusion, case 11121211212213211112212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=695721274993. (D_24-282429536481)*n <= 695721274993 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>695721274993. -/
theorem prefix24_excl_11121211212213211112212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 695721274993) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 695721274993 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 695721274993 R n hRn hbound
-- Prefix-24 exclusion, case 11121211221312113112111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=759161458289. (D_24-282429536481)*n <= 759161458289 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>759161458289. -/
theorem prefix24_excl_11121211221312113112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 759161458289) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 759161458289 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 759161458289 R n hRn hbound
-- Prefix-24 exclusion, case 11121211321211213112111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=801649024625. (D_24-282429536481)*n <= 801649024625 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>801649024625. -/
theorem prefix24_excl_11121211321211213112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 801649024625) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 801649024625 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 801649024625 R n hRn hbound
-- Prefix-24 exclusion, case 11121212111112111121213 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=444014664305. (D_24-282429536481)*n <= 444014664305 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>444014664305. -/
theorem prefix24_excl_11121212111112111121213 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 444014664305) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 444014664305 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 444014664305 R n hRn hbound
-- Prefix-24 exclusion, case 11121212121111112112122 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=479716391537. (D_24-282429536481)*n <= 479716391537 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>479716391537. -/
theorem prefix24_excl_11121212121111112112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 479716391537) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 479716391537 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 479716391537 R n hRn hbound
-- Prefix-24 exclusion, case 11121212221111121124121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=671334599281. (D_24-282429536481)*n <= 671334599281 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>671334599281. -/
theorem prefix24_excl_11121212221111121124121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 671334599281) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 671334599281 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 671334599281 R n hRn hbound
-- Prefix-24 exclusion, case 11121212311121111212211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=683652950641. (D_24-282429536481)*n <= 683652950641 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>683652950641. -/
theorem prefix24_excl_11121212311121111212211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 683652950641) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 683652950641 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 683652950641 R n hRn hbound
-- Prefix-24 exclusion, case 11121213111111111311322 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=545460724337. (D_24-282429536481)*n <= 545460724337 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>545460724337. -/
theorem prefix24_excl_11121213111111111311322 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 545460724337) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 545460724337 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 545460724337 R n hRn hbound
-- Prefix-24 exclusion, case 11121213112311211212113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=964816642673. (D_24-282429536481)*n <= 964816642673 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>964816642673. -/
theorem prefix24_excl_11121213112311211212113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 964816642673) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 964816642673 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 964816642673 R n hRn hbound
-- Prefix-24 exclusion, case 11121221111114111111211 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=509581761649. (D_24-282429536481)*n <= 509581761649 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>509581761649. -/
theorem prefix24_excl_11121221111114111111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 509581761649) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 509581761649 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 509581761649 R n hRn hbound
-- Prefix-24 exclusion, case 11121221111141113111111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=585936903281. (D_24-282429536481)*n <= 585936903281 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>585936903281. -/
theorem prefix24_excl_11121221111141113111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 585936903281) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 585936903281 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 585936903281 R n hRn hbound
-- Prefix-24 exclusion, case 11121221112211121133111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=601148120177. (D_24-282429536481)*n <= 601148120177 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>601148120177. -/
theorem prefix24_excl_11121221112211121133111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 601148120177) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 601148120177 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 601148120177 R n hRn hbound
-- Prefix-24 exclusion, case 11121221212113112222111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=861276916849. (D_24-282429536481)*n <= 861276916849 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>861276916849. -/
theorem prefix24_excl_11121221212113112222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 861276916849) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 861276916849 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 861276916849 R n hRn hbound
-- Prefix-24 exclusion, case 11121222121131112112111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=809610699889. (D_24-282429536481)*n <= 809610699889 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>809610699889. -/
theorem prefix24_excl_11121222121131112112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 809610699889) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 809610699889 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 809610699889 R n hRn hbound
-- Prefix-24 exclusion, case 11121311111221122131113 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=612943454065. (D_24-282429536481)*n <= 612943454065 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>612943454065. -/
theorem prefix24_excl_11121311111221122131113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 612943454065) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 612943454065 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 612943454065 R n hRn hbound
-- Prefix-24 exclusion, case 11121311121322112131111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=1082079215473. (D_24-282429536481)*n <= 1082079215473 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1082079215473. -/
theorem prefix24_excl_11121311121322112131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 1082079215473) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1082079215473 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 1082079215473 R n hRn hbound
-- Prefix-24 exclusion, case 11121321112112114111312 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=900642958193. (D_24-282429536481)*n <= 900642958193 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>900642958193. -/
theorem prefix24_excl_11121321112112114111312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 900642958193) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 900642958193 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 900642958193 R n hRn hbound
-- Prefix-24 exclusion, case 11122111111111121223111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=423896246449. (D_24-282429536481)*n <= 423896246449 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>423896246449. -/
theorem prefix24_excl_11122111111111121223111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 423896246449) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 423896246449 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 423896246449 R n hRn hbound
-- Prefix-24 exclusion, case 11122111111135111111211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=668112775345. (D_24-282429536481)*n <= 668112775345 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>668112775345. -/
theorem prefix24_excl_11122111111135111111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 668112775345) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 668112775345 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 668112775345 R n hRn hbound
-- Prefix-24 exclusion, case 11122111111211111322111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=433261619377. (D_24-282429536481)*n <= 433261619377 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>433261619377. -/
theorem prefix24_excl_11122111111211111322111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 433261619377) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 433261619377 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 433261619377 R n hRn hbound
-- Prefix-24 exclusion, case 11122111112122113411121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=655794423985. (D_24-282429536481)*n <= 655794423985 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>655794423985. -/
theorem prefix24_excl_11122111112122113411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 655794423985) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 655794423985 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 655794423985 R n hRn hbound
-- Prefix-24 exclusion, case 11122111113211141112111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=596082657457. (D_24-282429536481)*n <= 596082657457 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>596082657457. -/
theorem prefix24_excl_11122111113211141112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 596082657457) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 596082657457 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 596082657457 R n hRn hbound
-- Prefix-24 exclusion, case 11122111122122111211111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=522576050353. (D_24-282429536481)*n <= 522576050353 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>522576050353. -/
theorem prefix24_excl_11122111122122111211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 522576050353) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 522576050353 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 522576050353 R n hRn hbound
-- Prefix-24 exclusion, case 11122111131111211112621 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=605343586481. (D_24-282429536481)*n <= 605343586481 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>605343586481. -/
theorem prefix24_excl_11122111131111211112621 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 605343586481) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 605343586481 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 605343586481 R n hRn hbound
-- Prefix-24 exclusion, case 11122111211221122311121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=590258978993. (D_24-282429536481)*n <= 590258978993 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>590258978993. -/
theorem prefix24_excl_11122111211221122311121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 590258978993) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 590258978993 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 590258978993 R n hRn hbound
-- Prefix-24 exclusion, case 11122111212211111112612 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=600817565873. (D_24-282429536481)*n <= 600817565873 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>600817565873. -/
theorem prefix24_excl_11122111212211111112612 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 600817565873) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 600817565873 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 600817565873 R n hRn hbound
-- Prefix-24 exclusion, case 11122111221322111121311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=887596048561. (D_24-282429536481)*n <= 887596048561 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>887596048561. -/
theorem prefix24_excl_11122111221322111121311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 887596048561) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 887596048561 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 887596048561 R n hRn hbound
-- Prefix-24 exclusion, case 11122111311211113123111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=627467251889. (D_24-282429536481)*n <= 627467251889 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>627467251889. -/
theorem prefix24_excl_11122111311211113123111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 627467251889) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 627467251889 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 627467251889 R n hRn hbound
-- Prefix-24 exclusion, case 11122121113111111113122 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=567924829873. (D_24-282429536481)*n <= 567924829873 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>567924829873. -/
theorem prefix24_excl_11122121113111111113122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 567924829873) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 567924829873 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 567924829873 R n hRn hbound
-- Prefix-24 exclusion, case 11122121121112311212111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=632915889841. (D_24-282429536481)*n <= 632915889841 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>632915889841. -/
theorem prefix24_excl_11122121121112311212111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 632915889841) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 632915889841 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 632915889841 R n hRn hbound
-- Prefix-24 exclusion, case 11122121212111113114121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=697653730993. (D_24-282429536481)*n <= 697653730993 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>697653730993. -/
theorem prefix24_excl_11122121212111113114121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 697653730993) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 697653730993 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 697653730993 R n hRn hbound
-- Prefix-24 exclusion, case 11122121311111112131116 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=750953103025. (D_24-282429536481)*n <= 750953103025 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>750953103025. -/
theorem prefix24_excl_11122121311111112131116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 750953103025) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 750953103025 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 750953103025 R n hRn hbound
-- Prefix-24 exclusion, case 11122122112221121111112 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=834548299441. (D_24-282429536481)*n <= 834548299441 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>834548299441. -/
theorem prefix24_excl_11122122112221121111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 834548299441) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 834548299441 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 834548299441 R n hRn hbound
-- Prefix-24 exclusion, case 11122131112111411121211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=852104805041. (D_24-282429536481)*n <= 852104805041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>852104805041. -/
theorem prefix24_excl_11122131112111411121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 852104805041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 852104805041 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 852104805041 R n hRn hbound
-- Prefix-24 exclusion, case 11122131122112221112121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=1096142502577. (D_24-282429536481)*n <= 1096142502577 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1096142502577. -/
theorem prefix24_excl_11122131122112221112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 1096142502577) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1096142502577 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 1096142502577 R n hRn hbound
-- Prefix-24 exclusion, case 11122211111123112112112 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=596900032945. (D_24-282429536481)*n <= 596900032945 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>596900032945. -/
theorem prefix24_excl_11122211111123112112112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 596900032945) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 596900032945 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 596900032945 R n hRn hbound
-- Prefix-24 exclusion, case 11122211122221112111211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=808337756593. (D_24-282429536481)*n <= 808337756593 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>808337756593. -/
theorem prefix24_excl_11122211122221112111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 808337756593) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 808337756593 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 808337756593 R n hRn hbound
-- Prefix-24 exclusion, case 11122211211141211121121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=850407547313. (D_24-282429536481)*n <= 850407547313 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>850407547313. -/
theorem prefix24_excl_11122211211141211121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 850407547313) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 850407547313 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 850407547313 R n hRn hbound
-- Prefix-24 exclusion, case 11122221111321211112122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=956420767153. (D_24-282429536481)*n <= 956420767153 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>956420767153. -/
theorem prefix24_excl_11122221111321211112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 956420767153) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 956420767153 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 956420767153 R n hRn hbound
-- Prefix-24 exclusion, case 11131111111111332131124 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=607719253009. (D_24-282429536481)*n <= 607719253009 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>607719253009. -/
theorem prefix24_excl_11131111111111332131124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 607719253009) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 607719253009 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 607719253009 R n hRn hbound
-- Prefix-24 exclusion, case 11131111111112151214121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=690516845585. (D_24-282429536481)*n <= 690516845585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>690516845585. -/
theorem prefix24_excl_11131111111112151214121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 690516845585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 690516845585 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 690516845585 R n hRn hbound
-- Prefix-24 exclusion, case 11131111111214111413211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=775998415889. (D_24-282429536481)*n <= 775998415889 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>775998415889. -/
theorem prefix24_excl_11131111111214111413211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 775998415889) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 775998415889 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 775998415889 R n hRn hbound
-- Prefix-24 exclusion, case 11131111111432121111121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=886116688913. (D_24-282429536481)*n <= 886116688913 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>886116688913. -/
theorem prefix24_excl_11131111111432121111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 886116688913) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 886116688913 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 886116688913 R n hRn hbound
-- Prefix-24 exclusion, case 11131111112121111113113 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=479079121937. (D_24-282429536481)*n <= 479079121937 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>479079121937. -/
theorem prefix24_excl_11131111112121111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 479079121937) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 479079121937 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 479079121937 R n hRn hbound
-- Prefix-24 exclusion, case 11131111121111122113141 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=502209278993. (D_24-282429536481)*n <= 502209278993 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>502209278993. -/
theorem prefix24_excl_11131111121111122113141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 502209278993) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 502209278993 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 502209278993 R n hRn hbound
-- Prefix-24 exclusion, case 11131111121211112322221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=581069566993. (D_24-282429536481)*n <= 581069566993 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>581069566993. -/
theorem prefix24_excl_11131111121211112322221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 581069566993) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 581069566993 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 581069566993 R n hRn hbound
-- Prefix-24 exclusion, case 11131111211121113113211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=526763703313. (D_24-282429536481)*n <= 526763703313 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>526763703313. -/
theorem prefix24_excl_11131111211121113113211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 526763703313) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 526763703313 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 526763703313 R n hRn hbound
-- Prefix-24 exclusion, case 11131111211411132111213 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=794602552337. (D_24-282429536481)*n <= 794602552337 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>794602552337. -/
theorem prefix24_excl_11131111211411132111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 794602552337) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 794602552337 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 794602552337 R n hRn hbound
-- Prefix-24 exclusion, case 11131111231211122112321 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=847901924369. (D_24-282429536481)*n <= 847901924369 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>847901924369. -/
theorem prefix24_excl_11131111231211122112321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 847901924369) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 847901924369 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 847901924369 R n hRn hbound
-- Prefix-24 exclusion, case 11131112111111131133221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=582326085649. (D_24-282429536481)*n <= 582326085649 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>582326085649. -/
theorem prefix24_excl_11131112111111131133221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 582326085649) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 582326085649 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 582326085649 R n hRn hbound
-- Prefix-24 exclusion, case 11131112111211121211112 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=523747420177. (D_24-282429536481)*n <= 523747420177 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>523747420177. -/
theorem prefix24_excl_11131112111211121211112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 523747420177) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 523747420177 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 523747420177 R n hRn hbound
-- Prefix-24 exclusion, case 11131112122121211311222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=796865562641. (D_24-282429536481)*n <= 796865562641 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>796865562641. -/
theorem prefix24_excl_11131112122121211311222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 796865562641) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 796865562641 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 796865562641 R n hRn hbound
-- Prefix-24 exclusion, case 11131121111121411123112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=672708717073. (D_24-282429536481)*n <= 672708717073 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>672708717073. -/
theorem prefix24_excl_11131121111121411123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 672708717073) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 672708717073 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 672708717073 R n hRn hbound
-- Prefix-24 exclusion, case 11131121112121111242121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=676228246033. (D_24-282429536481)*n <= 676228246033 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>676228246033. -/
theorem prefix24_excl_11131121112121111242121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 676228246033) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 676228246033 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 676228246033 R n hRn hbound
-- Prefix-24 exclusion, case 11131121121111124312111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=825567775249. (D_24-282429536481)*n <= 825567775249 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>825567775249. -/
theorem prefix24_excl_11131121121111124312111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 825567775249) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 825567775249 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 825567775249 R n hRn hbound
-- Prefix-24 exclusion, case 11131121211121112122223 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=668518193681. (D_24-282429536481)*n <= 668518193681 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>668518193681. -/
theorem prefix24_excl_11131121211121112122223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 668518193681) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 668518193681 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 668518193681 R n hRn hbound
-- Prefix-24 exclusion, case 11131122111211122132312 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=903003795985. (D_24-282429536481)*n <= 903003795985 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>903003795985. -/
theorem prefix24_excl_11131122111211122132312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 903003795985) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 903003795985 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 903003795985 R n hRn hbound
-- Prefix-24 exclusion, case 11131131121111121411123 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=853809477137. (D_24-282429536481)*n <= 853809477137 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>853809477137. -/
theorem prefix24_excl_11131131121111121411123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 853809477137) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 853809477137 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 853809477137 R n hRn hbound
-- Prefix-24 exclusion, case 11131211112111211121211 with a24>=10 (run 721): P_24=282429536481, D_24=2^(30+a)>=1099511627776, S_24=590969040145. (D_24-282429536481)*n <= 590969040145 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>590969040145. -/
theorem prefix24_excl_11131211112111211121211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 590969040145) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (30 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 30 + a)
  have hd : 817082091295 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 590969040145 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 590969040145 R n hRn hbound
-- Prefix-24 exclusion, case 11131211121211121112122 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=644865019153. (D_24-282429536481)*n <= 644865019153 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>644865019153. -/
theorem prefix24_excl_11131211121211121112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 644865019153) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 644865019153 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 644865019153 R n hRn hbound
-- Prefix-24 exclusion, case 11131212113211131113212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1310353896721. (D_24-282429536481)*n <= 1310353896721 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1310353896721. -/
theorem prefix24_excl_11131212113211131113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1310353896721) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1310353896721 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1310353896721 R n hRn hbound
-- Prefix-24 exclusion, case 11211111111111111112221 with a24>=12 (run 721): P_24=282429536481, D_24=2^(27+a)>=549755813888, S_24=366542278265. (D_24-282429536481)*n <= 366542278265 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>366542278265. -/
theorem prefix24_excl_11211111111111111112221 (a R n : Nat) (ha : 12 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 282429536481) * n <= 366542278265) := by
  have hD : (549755813888 : Nat) <= 2 ^ (27 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 27 + a)
  have hd : 267326277407 <= 2 ^ (27 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (27 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 366542278265 < (2 ^ (27 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (27 + a)) 366542278265 R n hRn hbound
-- Prefix-24 exclusion, case 11211111111111332131124 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=445074394745. (D_24-282429536481)*n <= 445074394745 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>445074394745. -/
theorem prefix24_excl_11211111111111332131124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 445074394745) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 445074394745 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 445074394745 R n hRn hbound
-- Prefix-24 exclusion, case 11211111111112151214121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=486473191033. (D_24-282429536481)*n <= 486473191033 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>486473191033. -/
theorem prefix24_excl_11211111111112151214121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 486473191033) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 486473191033 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 486473191033 R n hRn hbound
-- Prefix-24 exclusion, case 11211111111131224112111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=464222916217. (D_24-282429536481)*n <= 464222916217 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>464222916217. -/
theorem prefix24_excl_11211111111131224112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 464222916217) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 464222916217 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 464222916217 R n hRn hbound
-- Prefix-24 exclusion, case 11211111111211251111124 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=440212876921. (D_24-282429536481)*n <= 440212876921 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>440212876921. -/
theorem prefix24_excl_11211111111211251111124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 440212876921) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 440212876921 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 440212876921 R n hRn hbound
-- Prefix-24 exclusion, case 11211111111214111413211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=529213976185. (D_24-282429536481)*n <= 529213976185 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>529213976185. -/
theorem prefix24_excl_11211111111214111413211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 529213976185) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 529213976185 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 529213976185 R n hRn hbound
-- Prefix-24 exclusion, case 11211111111432121111121 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=584273112697. (D_24-282429536481)*n <= 584273112697 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>584273112697. -/
theorem prefix24_excl_11211111111432121111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 584273112697) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 584273112697 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 584273112697 R n hRn hbound
-- Prefix-24 exclusion, case 11211111112112312321211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=482282667641. (D_24-282429536481)*n <= 482282667641 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>482282667641. -/
theorem prefix24_excl_11211111112112312321211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 482282667641) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 482282667641 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 482282667641 R n hRn hbound
-- Prefix-24 exclusion, case 11211111112121111113113 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=380754329209. (D_24-282429536481)*n <= 380754329209 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>380754329209. -/
theorem prefix24_excl_11211111112121111113113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 380754329209) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 380754329209 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 380754329209 R n hRn hbound
-- Prefix-24 exclusion, case 11211111112132111112112 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=407717346937. (D_24-282429536481)*n <= 407717346937 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>407717346937. -/
theorem prefix24_excl_11211111112132111112112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 407717346937) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 407717346937 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 407717346937 R n hRn hbound
-- Prefix-24 exclusion, case 11211111112311112221141 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=434262589049. (D_24-282429536481)*n <= 434262589049 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>434262589049. -/
theorem prefix24_excl_11211111112311112221141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 434262589049) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 434262589049 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 434262589049 R n hRn hbound
-- Prefix-24 exclusion, case 11211111113222121211311 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=535582039673. (D_24-282429536481)*n <= 535582039673 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>535582039673. -/
theorem prefix24_excl_11211111113222121211311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 535582039673) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 535582039673 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 535582039673 R n hRn hbound
-- Prefix-24 exclusion, case 11211111115111131122112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=539101568633. (D_24-282429536481)*n <= 539101568633 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>539101568633. -/
theorem prefix24_excl_11211111115111131122112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 539101568633) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 539101568633 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 539101568633 R n hRn hbound
-- Prefix-24 exclusion, case 11211111121111122113141 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=392319407737. (D_24-282429536481)*n <= 392319407737 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>392319407737. -/
theorem prefix24_excl_11211111121111122113141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 392319407737) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 392319407737 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 392319407737 R n hRn hbound
-- Prefix-24 exclusion, case 11211111121113213311121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=500886804089. (D_24-282429536481)*n <= 500886804089 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>500886804089. -/
theorem prefix24_excl_11211111121113213311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 500886804089) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 500886804089 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 500886804089 R n hRn hbound
-- Prefix-24 exclusion, case 11211111121211112322221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=431749551737. (D_24-282429536481)*n <= 431749551737 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>431749551737. -/
theorem prefix24_excl_11211111121211112322221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 431749551737) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 431749551737 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 431749551737 R n hRn hbound
-- Prefix-24 exclusion, case 11211111123111111112111 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=415912048249. (D_24-282429536481)*n <= 415912048249 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>415912048249. -/
theorem prefix24_excl_11211111123111111112111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 415912048249) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 415912048249 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 415912048249 R n hRn hbound
-- Prefix-24 exclusion, case 11211111131112311411222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=570277275257. (D_24-282429536481)*n <= 570277275257 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>570277275257. -/
theorem prefix24_excl_11211111131112311411222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 570277275257) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 570277275257 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 570277275257 R n hRn hbound
-- Prefix-24 exclusion, case 11211111131311114122211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=611676071545. (D_24-282429536481)*n <= 611676071545 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>611676071545. -/
theorem prefix24_excl_11211111131311114122211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 611676071545) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 611676071545 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 611676071545 R n hRn hbound
-- Prefix-24 exclusion, case 11211111132222111113122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=608156542585. (D_24-282429536481)*n <= 608156542585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>608156542585. -/
theorem prefix24_excl_11211111132222111113122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 608156542585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 608156542585 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 608156542585 R n hRn hbound
-- Prefix-24 exclusion, case 11211111151111112231112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=579076097657. (D_24-282429536481)*n <= 579076097657 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>579076097657. -/
theorem prefix24_excl_11211111151111112231112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 579076097657) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 579076097657 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 579076097657 R n hRn hbound
-- Prefix-24 exclusion, case 11211111211121113113211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=404596619897. (D_24-282429536481)*n <= 404596619897 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>404596619897. -/
theorem prefix24_excl_11211111211121113113211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 404596619897) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 404596619897 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 404596619897 R n hRn hbound
-- Prefix-24 exclusion, case 11211111211411132111213 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=538516044409. (D_24-282429536481)*n <= 538516044409 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>538516044409. -/
theorem prefix24_excl_11211111211411132111213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 538516044409) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 538516044409 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 538516044409 R n hRn hbound
-- Prefix-24 exclusion, case 11211111214111231121141 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=674613009017. (D_24-282429536481)*n <= 674613009017 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>674613009017. -/
theorem prefix24_excl_11211111214111231121141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 674613009017) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 674613009017 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 674613009017 R n hRn hbound
-- Prefix-24 exclusion, case 11211111231211122112321 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=565165730425. (D_24-282429536481)*n <= 565165730425 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>565165730425. -/
theorem prefix24_excl_11211111231211122112321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 565165730425) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 565165730425 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 565165730425 R n hRn hbound
-- Prefix-24 exclusion, case 11211111313111331131111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=876916413049. (D_24-282429536481)*n <= 876916413049 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>876916413049. -/
theorem prefix24_excl_11211111313111331131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 876916413049) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 876916413049 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 876916413049 R n hRn hbound
-- Prefix-24 exclusion, case 11211112111111131133221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=432377811065. (D_24-282429536481)*n <= 432377811065 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>432377811065. -/
theorem prefix24_excl_11211112111111131133221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 432377811065) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 432377811065 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 432377811065 R n hRn hbound
-- Prefix-24 exclusion, case 11211112111113131214213 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=583894880377. (D_24-282429536481)*n <= 583894880377 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>583894880377. -/
theorem prefix24_excl_11211112111113131214213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 583894880377) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 583894880377 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 583894880377 R n hRn hbound
-- Prefix-24 exclusion, case 11211112111211121211112 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=403088478329. (D_24-282429536481)*n <= 403088478329 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>403088478329. -/
theorem prefix24_excl_11211112111211121211112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 403088478329) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 403088478329 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 403088478329 R n hRn hbound
-- Prefix-24 exclusion, case 11211112112113231121115 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=616077078649. (D_24-282429536481)*n <= 616077078649 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>616077078649. -/
theorem prefix24_excl_11211112112113231121115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 616077078649) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 616077078649 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 616077078649 R n hRn hbound
-- Prefix-24 exclusion, case 11211112113111212212311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=496235769977. (D_24-282429536481)*n <= 496235769977 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>496235769977. -/
theorem prefix24_excl_11211112113111212212311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 496235769977) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 496235769977 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 496235769977 R n hRn hbound
-- Prefix-24 exclusion, case 11211112122121211311222 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=539647549561. (D_24-282429536481)*n <= 539647549561 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>539647549561. -/
theorem prefix24_excl_11211112122121211311222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 539647549561) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 539647549561 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 539647549561 R n hRn hbound
-- Prefix-24 exclusion, case 11211112123121222211122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=821564514425. (D_24-282429536481)*n <= 821564514425 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>821564514425. -/
theorem prefix24_excl_11211112123121222211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 821564514425) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 821564514425 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 821564514425 R n hRn hbound
-- Prefix-24 exclusion, case 11211112141113221113211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=988501688441. (D_24-282429536481)*n <= 988501688441 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>988501688441. -/
theorem prefix24_excl_11211112141113221113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 988501688441) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 988501688441 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 988501688441 R n hRn hbound
-- Prefix-24 exclusion, case 11211112212111241212122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=664179435641. (D_24-282429536481)*n <= 664179435641 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>664179435641. -/
theorem prefix24_excl_11211112212111241212122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 664179435641) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 664179435641 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 664179435641 R n hRn hbound
-- Prefix-24 exclusion, case 11211112231121121221133 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=741279959161. (D_24-282429536481)*n <= 741279959161 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>741279959161. -/
theorem prefix24_excl_11211112231121121221133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 741279959161) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 741279959161 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 741279959161 R n hRn hbound
-- Prefix-24 exclusion, case 11211112411111121125211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=826090535033. (D_24-282429536481)*n <= 826090535033 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>826090535033. -/
theorem prefix24_excl_11211112411111121125211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 826090535033) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 826090535033 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 826090535033 R n hRn hbound
-- Prefix-24 exclusion, case 11211113111312112412111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=757621085305. (D_24-282429536481)*n <= 757621085305 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>757621085305. -/
theorem prefix24_excl_11211113111312112412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 757621085305) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 757621085305 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 757621085305 R n hRn hbound
-- Prefix-24 exclusion, case 11211113211121121332113 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=766673126521. (D_24-282429536481)*n <= 766673126521 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>766673126521. -/
theorem prefix24_excl_11211113211121121332113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 766673126521) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 766673126521 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 766673126521 R n hRn hbound
-- Prefix-24 exclusion, case 11211121111111361221112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=831307321721. (D_24-282429536481)*n <= 831307321721 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>831307321721. -/
theorem prefix24_excl_11211121111111361221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 831307321721) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 831307321721 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 831307321721 R n hRn hbound
-- Prefix-24 exclusion, case 11211121111121411123112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=477569126777. (D_24-282429536481)*n <= 477569126777 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>477569126777. -/
theorem prefix24_excl_11211121111121411123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 477569126777) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 477569126777 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 477569126777 R n hRn hbound
-- Prefix-24 exclusion, case 11211121111312311122221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=574027059577. (D_24-282429536481)*n <= 574027059577 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>574027059577. -/
theorem prefix24_excl_11211121111312311122221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 574027059577) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 574027059577 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 574027059577 R n hRn hbound
-- Prefix-24 exclusion, case 11211121112121111242121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=479328891257. (D_24-282429536481)*n <= 479328891257 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>479328891257. -/
theorem prefix24_excl_11211121112121111242121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 479328891257) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 479328891257 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 479328891257 R n hRn hbound
-- Prefix-24 exclusion, case 11211121121111124312111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=553998655865. (D_24-282429536481)*n <= 553998655865 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>553998655865. -/
theorem prefix24_excl_11211121121111124312111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 553998655865) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 553998655865 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 553998655865 R n hRn hbound
-- Prefix-24 exclusion, case 11211121211121112122223 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=475473865081. (D_24-282429536481)*n <= 475473865081 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>475473865081. -/
theorem prefix24_excl_11211121211121112122223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 475473865081) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 475473865081 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 475473865081 R n hRn hbound
-- Prefix-24 exclusion, case 11211121231211112311212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=727892609401. (D_24-282429536481)*n <= 727892609401 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>727892609401. -/
theorem prefix24_excl_11211121231211112311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 727892609401) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 727892609401 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 727892609401 R n hRn hbound
-- Prefix-24 exclusion, case 11211121321112112114111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=673922242937. (D_24-282429536481)*n <= 673922242937 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>673922242937. -/
theorem prefix24_excl_11211121321112112114111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 673922242937) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 673922242937 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 673922242937 R n hRn hbound
-- Prefix-24 exclusion, case 11211122111111135111111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=582575854969. (D_24-282429536481)*n <= 582575854969 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>582575854969. -/
theorem prefix24_excl_11211122111111135111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 582575854969) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 582575854969 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 582575854969 R n hRn hbound
-- Prefix-24 exclusion, case 11211122111211122132312 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=592716666233. (D_24-282429536481)*n <= 592716666233 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>592716666233. -/
theorem prefix24_excl_11211122111211122132312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 592716666233) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 592716666233 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 592716666233 R n hRn hbound
-- Prefix-24 exclusion, case 11211122112321131211111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=912512898425. (D_24-282429536481)*n <= 912512898425 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>912512898425. -/
theorem prefix24_excl_11211122112321131211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 912512898425) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 912512898425 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 912512898425 R n hRn hbound
-- Prefix-24 exclusion, case 11211122311212111121131 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=779264468345. (D_24-282429536481)*n <= 779264468345 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>779264468345. -/
theorem prefix24_excl_11211122311212111121131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 779264468345) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 779264468345 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 779264468345 R n hRn hbound
-- Prefix-24 exclusion, case 11211123112121111131114 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=665291169145. (D_24-282429536481)*n <= 665291169145 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>665291169145. -/
theorem prefix24_excl_11211123112121111131114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 665291169145) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 665291169145 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 665291169145 R n hRn hbound
-- Prefix-24 exclusion, case 11211131112411111121125 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=817018722169. (D_24-282429536481)*n <= 817018722169 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>817018722169. -/
theorem prefix24_excl_11211131112411111121125 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 817018722169) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 817018722169 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 817018722169 R n hRn hbound
-- Prefix-24 exclusion, case 11211131121111121411123 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=568119506809. (D_24-282429536481)*n <= 568119506809 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>568119506809. -/
theorem prefix24_excl_11211131121111121411123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 568119506809) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 568119506809 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 568119506809 R n hRn hbound
-- Prefix-24 exclusion, case 11211131123211121114111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=973397309305. (D_24-282429536481)*n <= 973397309305 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>973397309305. -/
theorem prefix24_excl_11211131123211121114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 973397309305) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 973397309305 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 973397309305 R n hRn hbound
-- Prefix-24 exclusion, case 11211131211121111131242 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=617228355449. (D_24-282429536481)*n <= 617228355449 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>617228355449. -/
theorem prefix24_excl_11211131211121111131242 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 617228355449) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 617228355449 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 617228355449 R n hRn hbound
-- Prefix-24 exclusion, case 11211141111121331211222 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1046557336441. (D_24-282429536481)*n <= 1046557336441 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1046557336441. -/
theorem prefix24_excl_11211141111121331211222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1046557336441) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1046557336441 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1046557336441 R n hRn hbound
-- Prefix-24 exclusion, case 11211211111121321211111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=460828799737. (D_24-282429536481)*n <= 460828799737 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>460828799737. -/
theorem prefix24_excl_11211211111121321211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 460828799737) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 460828799737 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 460828799737 R n hRn hbound
-- Prefix-24 exclusion, case 11211211111243121111111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=792913326841. (D_24-282429536481)*n <= 792913326841 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>792913326841. -/
theorem prefix24_excl_11211211111243121111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 792913326841) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 792913326841 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 792913326841 R n hRn hbound
-- Prefix-24 exclusion, case 11211211112111211121211 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=436699288313. (D_24-282429536481)*n <= 436699288313 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>436699288313. -/
theorem prefix24_excl_11211211112111211121211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 436699288313) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 436699288313 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 436699288313 R n hRn hbound
-- Prefix-24 exclusion, case 11211211121111131242131 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=599535354617. (D_24-282429536481)*n <= 599535354617 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>599535354617. -/
theorem prefix24_excl_11211211121111131242131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 599535354617) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 599535354617 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 599535354617 R n hRn hbound
-- Prefix-24 exclusion, case 11211211121211121112122 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=463647277817. (D_24-282429536481)*n <= 463647277817 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>463647277817. -/
theorem prefix24_excl_11211211121211121112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 463647277817) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 463647277817 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 463647277817 R n hRn hbound
-- Prefix-24 exclusion, case 11211211212122221111211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=627609307897. (D_24-282429536481)*n <= 627609307897 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>627609307897. -/
theorem prefix24_excl_11211211212122221111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 627609307897) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 627609307897 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 627609307897 R n hRn hbound
-- Prefix-24 exclusion, case 11211212111111121214122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=490673600249. (D_24-282429536481)*n <= 490673600249 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>490673600249. -/
theorem prefix24_excl_11211212111111121214122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 490673600249) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 490673600249 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 490673600249 R n hRn hbound
-- Prefix-24 exclusion, case 11211212113211131113212 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=796391716601. (D_24-282429536481)*n <= 796391716601 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>796391716601. -/
theorem prefix24_excl_11211212113211131113212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 796391716601) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 796391716601 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 796391716601 R n hRn hbound
-- Prefix-24 exclusion, case 11211212122122113111113 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=773932553977. (D_24-282429536481)*n <= 773932553977 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>773932553977. -/
theorem prefix24_excl_11211212122122113111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 773932553977) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 773932553977 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 773932553977 R n hRn hbound
-- Prefix-24 exclusion, case 11211212212211111323113 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=857401140985. (D_24-282429536481)*n <= 857401140985 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>857401140985. -/
theorem prefix24_excl_11211212212211111323113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 857401140985) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 857401140985 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 857401140985 R n hRn hbound
-- Prefix-24 exclusion, case 11211221111121212232221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=684135446777. (D_24-282429536481)*n <= 684135446777 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>684135446777. -/
theorem prefix24_excl_11211221111121212232221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 684135446777) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 684135446777 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 684135446777 R n hRn hbound
-- Prefix-24 exclusion, case 11211221112121212122122 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=618935499001. (D_24-282429536481)*n <= 618935499001 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>618935499001. -/
theorem prefix24_excl_11211221112121212122122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 618935499001) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 618935499001 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 618935499001 R n hRn hbound
-- Prefix-24 exclusion, case 11211221121111111141113 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=536346794233. (D_24-282429536481)*n <= 536346794233 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>536346794233. -/
theorem prefix24_excl_11211221121111111141113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 536346794233) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 536346794233 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 536346794233 R n hRn hbound
-- Prefix-24 exclusion, case 11211222111111112215112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=653630734585. (D_24-282429536481)*n <= 653630734585 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>653630734585. -/
theorem prefix24_excl_11211222111111112215112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 653630734585) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 653630734585 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 653630734585 R n hRn hbound
-- Prefix-24 exclusion, case 11211222121221131112114 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1062428066041. (D_24-282429536481)*n <= 1062428066041 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1062428066041. -/
theorem prefix24_excl_11211222121221131112114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1062428066041) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1062428066041 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1062428066041 R n hRn hbound
-- Prefix-24 exclusion, case 11211311112111311121211 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=583068417017. (D_24-282429536481)*n <= 583068417017 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>583068417017. -/
theorem prefix24_excl_11211311112111311121211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 583068417017) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 583068417017 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 583068417017 R n hRn hbound
-- Prefix-24 exclusion, case 11211311211111321112124 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=674142612473. (D_24-282429536481)*n <= 674142612473 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>674142612473. -/
theorem prefix24_excl_11211311211111321112124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 674142612473) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 674142612473 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 674142612473 R n hRn hbound
-- Prefix-24 exclusion, case 11211312211112211221112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=845605807097. (D_24-282429536481)*n <= 845605807097 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>845605807097. -/
theorem prefix24_excl_11211312211112211221112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 845605807097) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 845605807097 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 845605807097 R n hRn hbound
-- Prefix-24 exclusion, case 11211321111111211341121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=794233948153. (D_24-282429536481)*n <= 794233948153 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>794233948153. -/
theorem prefix24_excl_11211321111111211341121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 794233948153) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 794233948153 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 794233948153 R n hRn hbound
-- Prefix-24 exclusion, case 11212111111111511231311 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=592961750329. (D_24-282429536481)*n <= 592961750329 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>592961750329. -/
theorem prefix24_excl_11212111111111511231311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 592961750329) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 592961750329 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 592961750329 R n hRn hbound
-- Prefix-24 exclusion, case 11212111111113111131215 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=475804419385. (D_24-282429536481)*n <= 475804419385 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>475804419385. -/
theorem prefix24_excl_11212111111113111131215 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 475804419385) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 475804419385 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 475804419385 R n hRn hbound
-- Prefix-24 exclusion, case 11212111112213111211141 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=546283660601. (D_24-282429536481)*n <= 546283660601 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>546283660601. -/
theorem prefix24_excl_11212111112213111211141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 546283660601) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 546283660601 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 546283660601 R n hRn hbound
-- Prefix-24 exclusion, case 11212111121312311111122 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=672493032761. (D_24-282429536481)*n <= 672493032761 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>672493032761. -/
theorem prefix24_excl_11212111121312311111122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 672493032761) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 672493032761 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 672493032761 R n hRn hbound
-- Prefix-24 exclusion, case 11212111211213321131121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=971925364025. (D_24-282429536481)*n <= 971925364025 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>971925364025. -/
theorem prefix24_excl_11212111211213321131121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 971925364025) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 971925364025 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 971925364025 R n hRn hbound
-- Prefix-24 exclusion, case 11212111212111311111321 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=538909105465. (D_24-282429536481)*n <= 538909105465 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>538909105465. -/
theorem prefix24_excl_11212111212111311111321 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 538909105465) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 538909105465 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 538909105465 R n hRn hbound
-- Prefix-24 exclusion, case 11212111221211411111124 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=719506619705. (D_24-282429536481)*n <= 719506619705 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>719506619705. -/
theorem prefix24_excl_11212111221211411111124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 719506619705) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 719506619705 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 719506619705 R n hRn hbound
-- Prefix-24 exclusion, case 11212111222112113311123 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=849906515257. (D_24-282429536481)*n <= 849906515257 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>849906515257. -/
theorem prefix24_excl_11212111222112113311123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 849906515257) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 849906515257 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 849906515257 R n hRn hbound
-- Prefix-24 exclusion, case 11212112112112112311113 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=574189865273. (D_24-282429536481)*n <= 574189865273 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>574189865273. -/
theorem prefix24_excl_11212112112112112311113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 574189865273) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 574189865273 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 574189865273 R n hRn hbound
-- Prefix-24 exclusion, case 11212112121122111121111 with a24>=10 (run 721): P_24=282429536481, D_24=2^(30+a)>=1099511627776, S_24=583942957369. (D_24-282429536481)*n <= 583942957369 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>583942957369. -/
theorem prefix24_excl_11212112121122111121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 583942957369) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (30 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 30 + a)
  have hd : 817082091295 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 583942957369 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 583942957369 R n hRn hbound
-- Prefix-24 exclusion, case 11212112122132111122121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=919547013433. (D_24-282429536481)*n <= 919547013433 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>919547013433. -/
theorem prefix24_excl_11212112122132111122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 919547013433) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 919547013433 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 919547013433 R n hRn hbound
-- Prefix-24 exclusion, case 11212112211112111111121 with a24>=11 (run 721): P_24=282429536481, D_24=2^(29+a)>=1099511627776, S_24=558963620153. (D_24-282429536481)*n <= 558963620153 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>558963620153. -/
theorem prefix24_excl_11212112211112111111121 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 558963620153) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (29 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 29 + a)
  have hd : 817082091295 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 558963620153 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 558963620153 R n hRn hbound
-- Prefix-24 exclusion, case 11212112213121131121111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=1006117353785. (D_24-282429536481)*n <= 1006117353785 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1006117353785. -/
theorem prefix24_excl_11212112213121131121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 1006117353785) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1006117353785 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 1006117353785 R n hRn hbound
-- Prefix-24 exclusion, case 11212112312121111311232 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1042236856633. (D_24-282429536481)*n <= 1042236856633 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1042236856633. -/
theorem prefix24_excl_11212112312121111311232 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1042236856633) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1042236856633 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1042236856633 R n hRn hbound
-- Prefix-24 exclusion, case 11212113211131113212122 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1167439737145. (D_24-282429536481)*n <= 1167439737145 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1167439737145. -/
theorem prefix24_excl_11212113211131113212122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1167439737145) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1167439737145 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1167439737145 R n hRn hbound
-- Prefix-24 exclusion, case 11212121111111221413111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=609513360185. (D_24-282429536481)*n <= 609513360185 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>609513360185. -/
theorem prefix24_excl_11212121111111221413111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 609513360185) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 609513360185 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 609513360185 R n hRn hbound
-- Prefix-24 exclusion, case 11212121211111121121222 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=582654786361. (D_24-282429536481)*n <= 582654786361 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>582654786361. -/
theorem prefix24_excl_11212121211111121121222 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 582654786361) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 582654786361 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 582654786361 R n hRn hbound
-- Prefix-24 exclusion, case 11212131111111113113223 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=711336056633. (D_24-282429536481)*n <= 711336056633 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>711336056633. -/
theorem prefix24_excl_11212131111111113113223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 711336056633) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 711336056633 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 711336056633 R n hRn hbound
-- Prefix-24 exclusion, case 11212211111141111112111 with a24>=10 (run 721): P_24=282429536481, D_24=2^(30+a)>=1099511627776, S_24=624231616057. (D_24-282429536481)*n <= 624231616057 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>624231616057. -/
theorem prefix24_excl_11212211111141111112111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 624231616057) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (30 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 30 + a)
  have hd : 817082091295 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 624231616057 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 624231616057 R n hRn hbound
-- Prefix-24 exclusion, case 11212211122111211331112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=777687281209. (D_24-282429536481)*n <= 777687281209 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>777687281209. -/
theorem prefix24_excl_11212211122111211331112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 777687281209) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 777687281209 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 777687281209 R n hRn hbound
-- Prefix-24 exclusion, case 11212211211111151111112 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=699497987641. (D_24-282429536481)*n <= 699497987641 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>699497987641. -/
theorem prefix24_excl_11212211211111151111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 699497987641) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 699497987641 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 699497987641 R n hRn hbound
-- Prefix-24 exclusion, case 11212212121131122221111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=1167880476217. (D_24-282429536481)*n <= 1167880476217 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1167880476217. -/
theorem prefix24_excl_11212212121131122221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 1167880476217) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1167880476217 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 1167880476217 R n hRn hbound
-- Prefix-24 exclusion, case 11212221111111111111311 with a24>=11 (run 721): P_24=282429536481, D_24=2^(29+a)>=1099511627776, S_24=673560435257. (D_24-282429536481)*n <= 673560435257 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>673560435257. -/
theorem prefix24_excl_11212221111111111111311 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 673560435257) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (29 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 29 + a)
  have hd : 817082091295 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 673560435257 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 673560435257 R n hRn hbound
-- Prefix-24 exclusion, case 11221111111111112211121 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=480432013465. (D_24-282429536481)*n <= 480432013465 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>480432013465. -/
theorem prefix24_excl_11221111111111112211121 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 480432013465) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 480432013465 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 480432013465 R n hRn hbound
-- Prefix-24 exclusion, case 11221111111221212112311 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=536087756953. (D_24-282429536481)*n <= 536087756953 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>536087756953. -/
theorem prefix24_excl_11221111111221212112311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 536087756953) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 536087756953 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 536087756953 R n hRn hbound
-- Prefix-24 exclusion, case 11221111212112112131132 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=602711971993. (D_24-282429536481)*n <= 602711971993 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>602711971993. -/
theorem prefix24_excl_11221111212112112131132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 602711971993) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 602711971993 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 602711971993 R n hRn hbound
-- Prefix-24 exclusion, case 11221111231113221113113 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=1057769617561. (D_24-282429536481)*n <= 1057769617561 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1057769617561. -/
theorem prefix24_excl_11221111231113221113113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 1057769617561) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1057769617561 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 1057769617561 R n hRn hbound
-- Prefix-24 exclusion, case 11221111311112111126212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=835520088217. (D_24-282429536481)*n <= 835520088217 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>835520088217. -/
theorem prefix24_excl_11221111311112111126212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 835520088217) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 835520088217 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 835520088217 R n hRn hbound
-- Prefix-24 exclusion, case 11221112111115212112211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=860913255577. (D_24-282429536481)*n <= 860913255577 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>860913255577. -/
theorem prefix24_excl_11221112111115212112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 860913255577) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 860913255577 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 860913255577 R n hRn hbound
-- Prefix-24 exclusion, case 11221112112211223111212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=761353569433. (D_24-282429536481)*n <= 761353569433 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>761353569433. -/
theorem prefix24_excl_11221112112211223111212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 761353569433) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 761353569433 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 761353569433 R n hRn hbound
-- Prefix-24 exclusion, case 11221112211211212412211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=959801947289. (D_24-282429536481)*n <= 959801947289 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>959801947289. -/
theorem prefix24_excl_11221112211211212412211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 959801947289) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 959801947289 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 959801947289 R n hRn hbound
-- Prefix-24 exclusion, case 11221112212112222211122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=952762889369. (D_24-282429536481)*n <= 952762889369 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>952762889369. -/
theorem prefix24_excl_11221112212112222211122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 952762889369) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 952762889369 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 952762889369 R n hRn hbound
-- Prefix-24 exclusion, case 11221112311112212121211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=851443438745. (D_24-282429536481)*n <= 851443438745 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>851443438745. -/
theorem prefix24_excl_11221112311112212121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 851443438745) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 851443438745 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 851443438745 R n hRn hbound
-- Prefix-24 exclusion, case 11221113112211121112213 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=789009747097. (D_24-282429536481)*n <= 789009747097 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>789009747097. -/
theorem prefix24_excl_11221113112211121112213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 789009747097) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 789009747097 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 789009747097 R n hRn hbound
-- Prefix-24 exclusion, case 11221121112113111251212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=954815415961. (D_24-282429536481)*n <= 954815415961 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>954815415961. -/
theorem prefix24_excl_11221121112113111251212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 954815415961) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 954815415961 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 954815415961 R n hRn hbound
-- Prefix-24 exclusion, case 11221122111121211211213 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=697452875417. (D_24-282429536481)*n <= 697452875417 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>697452875417. -/
theorem prefix24_excl_11221122111121211211213 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 697452875417) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 697452875417 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 697452875417 R n hRn hbound
-- Prefix-24 exclusion, case 11221122121111111232111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=754062888601. (D_24-282429536481)*n <= 754062888601 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>754062888601. -/
theorem prefix24_excl_11221122121111111232111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 754062888601) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 754062888601 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 754062888601 R n hRn hbound
-- Prefix-24 exclusion, case 11221211111112321111211 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=646039079321. (D_24-282429536481)*n <= 646039079321 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>646039079321. -/
theorem prefix24_excl_11221211111112321111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 646039079321) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 646039079321 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 646039079321 R n hRn hbound
-- Prefix-24 exclusion, case 11221211111311111211712 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=829171796377. (D_24-282429536481)*n <= 829171796377 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>829171796377. -/
theorem prefix24_excl_11221211111311111211712 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 829171796377) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 829171796377 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 829171796377 R n hRn hbound
-- Prefix-24 exclusion, case 11221211114111112114132 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=935770540441. (D_24-282429536481)*n <= 935770540441 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>935770540441. -/
theorem prefix24_excl_11221211114111112114132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 935770540441) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 935770540441 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 935770540441 R n hRn hbound
-- Prefix-24 exclusion, case 11221211131111111131224 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=745032214937. (D_24-282429536481)*n <= 745032214937 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>745032214937. -/
theorem prefix24_excl_11221211131111111131224 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 745032214937) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 745032214937 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 745032214937 R n hRn hbound
-- Prefix-24 exclusion, case 11221211211123112121111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=812454033817. (D_24-282429536481)*n <= 812454033817 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>812454033817. -/
theorem prefix24_excl_11221211211123112121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 812454033817) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 812454033817 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 812454033817 R n hRn hbound
-- Prefix-24 exclusion, case 11221212121111131141212 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=939625566617. (D_24-282429536481)*n <= 939625566617 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>939625566617. -/
theorem prefix24_excl_11221212121111131141212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 939625566617) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 939625566617 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 939625566617 R n hRn hbound
-- Prefix-24 exclusion, case 11221221122211211111121 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=1114902648217. (D_24-282429536481)*n <= 1114902648217 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1114902648217. -/
theorem prefix24_excl_11221221122211211111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 1114902648217) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1114902648217 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 1114902648217 R n hRn hbound
-- Prefix-24 exclusion, case 12111111111111324221211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=516256012613. (D_24-282429536481)*n <= 516256012613 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>516256012613. -/
theorem prefix24_excl_12111111111111324221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 516256012613) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 516256012613 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 516256012613 R n hRn hbound
-- Prefix-24 exclusion, case 12111111111112131111123 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=415920888133. (D_24-282429536481)*n <= 415920888133 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>415920888133. -/
theorem prefix24_excl_12111111111112131111123 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 415920888133) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 415920888133 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 415920888133 R n hRn hbound
-- Prefix-24 exclusion, case 12111111111121512141211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=605674887493. (D_24-282429536481)*n <= 605674887493 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>605674887493. -/
theorem prefix24_excl_12111111111121512141211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 605674887493) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 605674887493 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 605674887493 R n hRn hbound
-- Prefix-24 exclusion, case 12111111111123111112113 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=424093047109. (D_24-282429536481)*n <= 424093047109 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>424093047109. -/
theorem prefix24_excl_12111111111123111112113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 424093047109) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 424093047109 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 424093047109 R n hRn hbound
-- Prefix-24 exclusion, case 12111111111222121113111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=438737713477. (D_24-282429536481)*n <= 438737713477 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>438737713477. -/
theorem prefix24_excl_12111111111222121113111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 438737713477) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 438737713477 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 438737713477 R n hRn hbound
-- Prefix-24 exclusion, case 12111111111312241121111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=559414573381. (D_24-282429536481)*n <= 559414573381 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>559414573381. -/
theorem prefix24_excl_12111111111312241121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 559414573381) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 559414573381 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 559414573381 R n hRn hbound
-- Prefix-24 exclusion, case 12111111111321131111162 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=510976719173. (D_24-282429536481)*n <= 510976719173 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>510976719173. -/
theorem prefix24_excl_12111111111321131111162 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 510976719173) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 510976719173 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 510976719173 R n hRn hbound
-- Prefix-24 exclusion, case 12111111112121115122121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=494885620037. (D_24-282429536481)*n <= 494885620037 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>494885620037. -/
theorem prefix24_excl_12111111112121115122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 494885620037) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 494885620037 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 494885620037 R n hRn hbound
-- Prefix-24 exclusion, case 12111111112141114132112 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=686965934405. (D_24-282429536481)*n <= 686965934405 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>686965934405. -/
theorem prefix24_excl_12111111112141114132112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 686965934405) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 686965934405 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 686965934405 R n hRn hbound
-- Prefix-24 exclusion, case 12111111113111131215113 with a24>=4 (run 721): P_24=282429536481, D_24=2^(35+a)>=549755813888, S_24=534106876229. (D_24-282429536481)*n <= 534106876229 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>534106876229. -/
theorem prefix24_excl_12111111113111131215113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 534106876229) := by
  have hD : (549755813888 : Nat) <= 2 ^ (35 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 35 + a)
  have hd : 267326277407 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 534106876229 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 534106876229 R n hRn hbound
-- Prefix-24 exclusion, case 12111111114321211111212 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=743784835397. (D_24-282429536481)*n <= 743784835397 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>743784835397. -/
theorem prefix24_excl_12111111114321211111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 743784835397) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 743784835397 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 743784835397 R n hRn hbound
-- Prefix-24 exclusion, case 12111111121111121112112 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=420014481733. (D_24-282429536481)*n <= 420014481733 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>420014481733. -/
theorem prefix24_excl_12111111121111121112112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 420014481733) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 420014481733 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 420014481733 R n hRn hbound
-- Prefix-24 exclusion, case 12111111121134112113112 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=636850594117. (D_24-282429536481)*n <= 636850594117 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>636850594117. -/
theorem prefix24_excl_12111111121134112113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 636850594117) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 636850594117 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 636850594117 R n hRn hbound
-- Prefix-24 exclusion, case 12111111121211111131133 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=434211692869. (D_24-282429536481)*n <= 434211692869 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>434211692869. -/
theorem prefix24_excl_12111111121211111131133 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 434211692869) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 434211692869 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 434211692869 R n hRn hbound
-- Prefix-24 exclusion, case 12111111121311222124212 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=736410280261. (D_24-282429536481)*n <= 736410280261 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>736410280261. -/
theorem prefix24_excl_12111111121311222124212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 736410280261) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 736410280261 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 736410280261 R n hRn hbound
-- Prefix-24 exclusion, case 12111111122221131121221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=545671954757. (D_24-282429536481)*n <= 545671954757 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>545671954757. -/
theorem prefix24_excl_12111111122221131121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 545671954757) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 545671954757 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 545671954757 R n hRn hbound
-- Prefix-24 exclusion, case 12111111123211112111112 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=500395966789. (D_24-282429536481)*n <= 500395966789 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>500395966789. -/
theorem prefix24_excl_12111111123211112111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 500395966789) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 500395966789 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 500395966789 R n hRn hbound
-- Prefix-24 exclusion, case 12111111131112211112131 with a24>=8 (run 721): P_24=282429536481, D_24=2^(31+a)>=549755813888, S_24=461070266693. (D_24-282429536481)*n <= 461070266693 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>461070266693. -/
theorem prefix24_excl_12111111131112211112131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 461070266693) := by
  have hD : (549755813888 : Nat) <= 2 ^ (31 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 31 + a)
  have hd : 267326277407 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 461070266693 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 461070266693 R n hRn hbound
-- Prefix-24 exclusion, case 12111111211111221131411 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=451559310661. (D_24-282429536481)*n <= 451559310661 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>451559310661. -/
theorem prefix24_excl_12111111211111221131411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 451559310661) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 451559310661 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 451559310661 R n hRn hbound
-- Prefix-24 exclusion, case 12111111211212221151111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=568298865989. (D_24-282429536481)*n <= 568298865989 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>568298865989. -/
theorem prefix24_excl_12111111211212221151111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 568298865989) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 568298865989 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 568298865989 R n hRn hbound
-- Prefix-24 exclusion, case 12111111211411211122312 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=558158054725. (D_24-282429536481)*n <= 558158054725 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>558158054725. -/
theorem prefix24_excl_12111111211411211122312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 558158054725) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 558158054725 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 558158054725 R n hRn hbound
-- Prefix-24 exclusion, case 12111111212111123222211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=514999493957. (D_24-282429536481)*n <= 514999493957 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>514999493957. -/
theorem prefix24_excl_12111111212111123222211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 514999493957) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 514999493957 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 514999493957 R n hRn hbound
-- Prefix-24 exclusion, case 12111111231211221111112 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=563332904261. (D_24-282429536481)*n <= 563332904261 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>563332904261. -/
theorem prefix24_excl_12111111231211221111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 563332904261) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 563332904261 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 563332904261 R n hRn hbound
-- Prefix-24 exclusion, case 12111111311111121211111 with a24>=11 (run 721): P_24=282429536481, D_24=2^(28+a)>=549755813888, S_24=457994247493. (D_24-282429536481)*n <= 457994247493 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>457994247493. -/
theorem prefix24_excl_12111111311111121211111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 282429536481) * n <= 457994247493) := by
  have hD : (549755813888 : Nat) <= 2 ^ (28 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 28 + a)
  have hd : 267326277407 <= 2 ^ (28 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (28 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 457994247493 < (2 ^ (28 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (28 + a)) 457994247493 R n hRn hbound
-- Prefix-24 exclusion, case 12111111412211111224211 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=860692139333. (D_24-282429536481)*n <= 860692139333 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>860692139333. -/
theorem prefix24_excl_12111111412211111224211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 860692139333) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 860692139333 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 860692139333 R n hRn hbound
-- Prefix-24 exclusion, case 12111111511211112132311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=913991511365. (D_24-282429536481)*n <= 913991511365 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>913991511365. -/
theorem prefix24_excl_12111111511211112132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 913991511365) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 913991511365 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 913991511365 R n hRn hbound
-- Prefix-24 exclusion, case 12111112111111144111211 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=512149363525. (D_24-282429536481)*n <= 512149363525 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>512149363525. -/
theorem prefix24_excl_12111112111111144111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 512149363525) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 512149363525 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 512149363525 R n hRn hbound
-- Prefix-24 exclusion, case 12111112111211131132114 with a24>=5 (run 721): P_24=282429536481, D_24=2^(34+a)>=549755813888, S_24=482860030789. (D_24-282429536481)*n <= 482860030789 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>482860030789. -/
theorem prefix24_excl_12111112111211131132114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 482860030789) := by
  have hD : (549755813888 : Nat) <= 2 ^ (34 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 34 + a)
  have hd : 267326277407 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 482860030789 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 482860030789 R n hRn hbound
-- Prefix-24 exclusion, case 12111112111311121211121 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=469378521925. (D_24-282429536481)*n <= 469378521925 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>469378521925. -/
theorem prefix24_excl_12111112111311121211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 469378521925) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 469378521925 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 469378521925 R n hRn hbound
-- Prefix-24 exclusion, case 12111112121112151311111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=690107231045. (D_24-282429536481)*n <= 690107231045 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>690107231045. -/
theorem prefix24_excl_12111112121112151311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 690107231045) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 690107231045 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 690107231045 R n hRn hbound
-- Prefix-24 exclusion, case 12111112122121111114421 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=628009036613. (D_24-282429536481)*n <= 628009036613 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>628009036613. -/
theorem prefix24_excl_12111112122121111114421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 628009036613) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 628009036613 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 628009036613 R n hRn hbound
-- Prefix-24 exclusion, case 12111112123123111111241 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=841206524741. (D_24-282429536481)*n <= 841206524741 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>841206524741. -/
theorem prefix24_excl_12111112123123111111241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 841206524741) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 841206524741 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 841206524741 R n hRn hbound
-- Prefix-24 exclusion, case 12111112131111122112213 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=519650528069. (D_24-282429536481)*n <= 519650528069 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>519650528069. -/
theorem prefix24_excl_12111112131111122112213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 519650528069) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 519650528069 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 519650528069 R n hRn hbound
-- Prefix-24 exclusion, case 12111112213111211141112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=611164664645. (D_24-282429536481)*n <= 611164664645 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>611164664645. -/
theorem prefix24_excl_12111112213111211141112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 611164664645) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 611164664645 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 611164664645 R n hRn hbound
-- Prefix-24 exclusion, case 12111112312111221123211 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=723713696581. (D_24-282429536481)*n <= 723713696581 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>723713696581. -/
theorem prefix24_excl_12111112312111221123211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 723713696581) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 723713696581 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 723713696581 R n hRn hbound
-- Prefix-24 exclusion, case 12111112411111231111231 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=777013068613. (D_24-282429536481)*n <= 777013068613 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>777013068613. -/
theorem prefix24_excl_12111112411111231111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 777013068613) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 777013068613 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 777013068613 R n hRn hbound
-- Prefix-24 exclusion, case 12111113111121212411123 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=618706968389. (D_24-282429536481)*n <= 618706968389 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>618706968389. -/
theorem prefix24_excl_12111113111121212411123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 618706968389) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 618706968389 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 618706968389 R n hRn hbound
-- Prefix-24 exclusion, case 12111113121111111131243 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=565407596357. (D_24-282429536481)*n <= 565407596357 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>565407596357. -/
theorem prefix24_excl_12111113121111111131243 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 565407596357) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 565407596357 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 565407596357 R n hRn hbound
-- Prefix-24 exclusion, case 12111113221111114111111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=671126458181. (D_24-282429536481)*n <= 671126458181 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>671126458181. -/
theorem prefix24_excl_12111113221111114111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 671126458181) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 671126458181 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 671126458181 R n hRn hbound
-- Prefix-24 exclusion, case 12111121111121311132131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(33+a)>=549755813888, S_24=497211137093. (D_24-282429536481)*n <= 497211137093 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>497211137093. -/
theorem prefix24_excl_12111121111121311132131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 497211137093) := by
  have hD : (549755813888 : Nat) <= 2 ^ (33 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 33 + a)
  have hd : 267326277407 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 497211137093 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 497211137093 R n hRn hbound
-- Prefix-24 exclusion, case 12111121111215131112121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=778710326341. (D_24-282429536481)*n <= 778710326341 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>778710326341. -/
theorem prefix24_excl_12111121111215131112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 778710326341) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 778710326341 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 778710326341 R n hRn hbound
-- Prefix-24 exclusion, case 12111121112111212111124 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=467712916549. (D_24-282429536481)*n <= 467712916549 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>467712916549. -/
theorem prefix24_excl_12111121112111212111124 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 467712916549) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 467712916549 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 467712916549 R n hRn hbound
-- Prefix-24 exclusion, case 12111121112121121113113 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=481791032389. (D_24-282429536481)*n <= 481791032389 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>481791032389. -/
theorem prefix24_excl_12111121112121121113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 481791032389) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 481791032389 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 481791032389 R n hRn hbound
-- Prefix-24 exclusion, case 12111121221111212411221 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=647974933573. (D_24-282429536481)*n <= 647974933573 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>647974933573. -/
theorem prefix24_excl_12111121221111212411221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 647974933573) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 647974933573 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 647974933573 R n hRn hbound
-- Prefix-24 exclusion, case 12111121221212113112222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=702616294469. (D_24-282429536481)*n <= 702616294469 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>702616294469. -/
theorem prefix24_excl_12111121221212113112222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 702616294469) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 702616294469 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 702616294469 R n hRn hbound
-- Prefix-24 exclusion, case 12111121312311111122121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=830585431109. (D_24-282429536481)*n <= 830585431109 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>830585431109. -/
theorem prefix24_excl_12111121312311111122121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 830585431109) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 830585431109 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 830585431109 R n hRn hbound
-- Prefix-24 exclusion, case 12111122111111123112111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(30+a)>=549755813888, S_24=505581101125. (D_24-282429536481)*n <= 505581101125 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>505581101125. -/
theorem prefix24_excl_12111122111111123112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 505581101125) := by
  have hD : (549755813888 : Nat) <= 2 ^ (30 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 30 + a)
  have hd : 267326277407 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 505581101125 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 505581101125 R n hRn hbound
-- Prefix-24 exclusion, case 12111122121121112311212 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=603559854149. (D_24-282429536481)*n <= 603559854149 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>603559854149. -/
theorem prefix24_excl_12111122121121112311212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 603559854149) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 603559854149 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 603559854149 R n hRn hbound
-- Prefix-24 exclusion, case 12111123111121121212212 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=643534383173. (D_24-282429536481)*n <= 643534383173 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>643534383173. -/
theorem prefix24_excl_12111123111121121212212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 643534383173) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 643534383173 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 643534383173 R n hRn hbound
-- Prefix-24 exclusion, case 12111123111231121131221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=966850144325. (D_24-282429536481)*n <= 966850144325 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>966850144325. -/
theorem prefix24_excl_12111123111231121131221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 966850144325) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 966850144325 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 966850144325 R n hRn hbound
-- Prefix-24 exclusion, case 12111123211122211121112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=910031243333. (D_24-282429536481)*n <= 910031243333 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>910031243333. -/
theorem prefix24_excl_12111123211122211121112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 910031243333) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 910031243333 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 910031243333 R n hRn hbound
-- Prefix-24 exclusion, case 12111131111111432121111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=747241857605. (D_24-282429536481)*n <= 747241857605 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>747241857605. -/
theorem prefix24_excl_12111131111111432121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 747241857605) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 747241857605 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 747241857605 R n hRn hbound
-- Prefix-24 exclusion, case 12111131221111121212232 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=736430051909. (D_24-282429536481)*n <= 736430051909 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>736430051909. -/
theorem prefix24_excl_12111131221111121212232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 736430051909) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 736430051909 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 736430051909 R n hRn hbound
-- Prefix-24 exclusion, case 12111132111111111511231 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=679275653701. (D_24-282429536481)*n <= 679275653701 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>679275653701. -/
theorem prefix24_excl_12111132111111111511231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 679275653701) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 679275653701 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 679275653701 R n hRn hbound
-- Prefix-24 exclusion, case 12111211111214111231121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=583728856517. (D_24-282429536481)*n <= 583728856517 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>583728856517. -/
theorem prefix24_excl_12111211111214111231121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 583728856517) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 583728856517 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 583728856517 R n hRn hbound
-- Prefix-24 exclusion, case 12111211121111122111421 with a24>=7 (run 721): P_24=282429536481, D_24=2^(32+a)>=549755813888, S_24=498918280645. (D_24-282429536481)*n <= 498918280645 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>498918280645. -/
theorem prefix24_excl_12111211121111122111421 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 498918280645) := by
  have hD : (549755813888 : Nat) <= 2 ^ (32 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 32 + a)
  have hd : 267326277407 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 498918280645 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 498918280645 R n hRn hbound
-- Prefix-24 exclusion, case 12111211121211112421213 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=612138307013. (D_24-282429536481)*n <= 612138307013 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>612138307013. -/
theorem prefix24_excl_12111211121211112421213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 612138307013) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 612138307013 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 612138307013 R n hRn hbound
-- Prefix-24 exclusion, case 12111211131121111121411 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=560389811653. (D_24-282429536481)*n <= 560389811653 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>560389811653. -/
theorem prefix24_excl_12111211131121111121411 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 560389811653) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 560389811653 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 560389811653 R n hRn hbound
-- Prefix-24 exclusion, case 12111211211111243121111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=698373150149. (D_24-282429536481)*n <= 698373150149 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>698373150149. -/
theorem prefix24_excl_12111211211111243121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 698373150149) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 698373150149 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 698373150149 R n hRn hbound
-- Prefix-24 exclusion, case 12111211222111211521113 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=930092496325. (D_24-282429536481)*n <= 930092496325 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>930092496325. -/
theorem prefix24_excl_12111211222111211521113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 930092496325) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 930092496325 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 930092496325 R n hRn hbound
-- Prefix-24 exclusion, case 12111212111211121222233 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=640715506117. (D_24-282429536481)*n <= 640715506117 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>640715506117. -/
theorem prefix24_excl_12111212111211121222233 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 640715506117) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 640715506117 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 640715506117 R n hRn hbound
-- Prefix-24 exclusion, case 12111212111311111321231 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=626637390277. (D_24-282429536481)*n <= 626637390277 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>626637390277. -/
theorem prefix24_excl_12111212111311111321231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 626637390277) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 626637390277 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 626637390277 R n hRn hbound
-- Prefix-24 exclusion, case 12111212113212112131121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=850393465285. (D_24-282429536481)*n <= 850393465285 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>850393465285. -/
theorem prefix24_excl_12111212113212112131121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 850393465285) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 850393465285 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 850393465285 R n hRn hbound
-- Prefix-24 exclusion, case 12111212131111111113113 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=628397154757. (D_24-282429536481)*n <= 628397154757 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>628397154757. -/
theorem prefix24_excl_12111212131111111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 628397154757) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 628397154757 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 628397154757 R n hRn hbound
-- Prefix-24 exclusion, case 12111212311212221211311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=1205220430277. (D_24-282429536481)*n <= 1205220430277 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1205220430277. -/
theorem prefix24_excl_12111212311212221211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 1205220430277) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1205220430277 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 1205220430277 R n hRn hbound
-- Prefix-24 exclusion, case 12111212312111123112122 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=984983884229. (D_24-282429536481)*n <= 984983884229 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>984983884229. -/
theorem prefix24_excl_12111212312111123112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 984983884229) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 984983884229 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 984983884229 R n hRn hbound
-- Prefix-24 exclusion, case 12111213211121121141113 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=904028334533. (D_24-282429536481)*n <= 904028334533 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>904028334533. -/
theorem prefix24_excl_12111213211121121141113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 904028334533) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 904028334533 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 904028334533 R n hRn hbound
-- Prefix-24 exclusion, case 12111221111111351111112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=741238948805. (D_24-282429536481)*n <= 741238948805 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>741238948805. -/
theorem prefix24_excl_12111221111111351111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 741238948805) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 741238948805 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 741238948805 R n hRn hbound
-- Prefix-24 exclusion, case 12111221112111221323121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=782219969477. (D_24-282429536481)*n <= 782219969477 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>782219969477. -/
theorem prefix24_excl_12111221112111221323121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 782219969477) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 782219969477 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 782219969477 R n hRn hbound
-- Prefix-24 exclusion, case 12111221211411111124111 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=960386724805. (D_24-282429536481)*n <= 960386724805 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>960386724805. -/
theorem prefix24_excl_12111221211411111124111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 960386724805) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 960386724805 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 960386724805 R n hRn hbound
-- Prefix-24 exclusion, case 12111222211113212111121 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=980332850117. (D_24-282429536481)*n <= 980332850117 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>980332850117. -/
theorem prefix24_excl_12111222211113212111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 980332850117) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 980332850117 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 980332850117 R n hRn hbound
-- Prefix-24 exclusion, case 12111231121211111311142 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=891081723845. (D_24-282429536481)*n <= 891081723845 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>891081723845. -/
theorem prefix24_excl_12111231121211111311142 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 891081723845) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 891081723845 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 891081723845 R n hRn hbound
-- Prefix-24 exclusion, case 12111311112111211131132 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=615595329221. (D_24-282429536481)*n <= 615595329221 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>615595329221. -/
theorem prefix24_excl_12111311112111211131132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 615595329221) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 615595329221 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 615595329221 R n hRn hbound
-- Prefix-24 exclusion, case 12111311131121211411111 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=916034152133. (D_24-282429536481)*n <= 916034152133 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>916034152133. -/
theorem prefix24_excl_12111311131121211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 916034152133) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 916034152133 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 916034152133 R n hRn hbound
-- Prefix-24 exclusion, case 12111311211111214111231 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=728144361157. (D_24-282429536481)*n <= 728144361157 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>728144361157. -/
theorem prefix24_excl_12111311211111214111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 728144361157) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 728144361157 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 728144361157 R n hRn hbound
-- Prefix-24 exclusion, case 12111321121211221111211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=939205448389. (D_24-282429536481)*n <= 939205448389 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>939205448389. -/
theorem prefix24_excl_12111321121211221111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 939205448389) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 939205448389 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 939205448389 R n hRn hbound
-- Prefix-24 exclusion, case 12112111111151111311221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=622744571909. (D_24-282429536481)*n <= 622744571909 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>622744571909. -/
theorem prefix24_excl_12112111111151111311221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 622744571909) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 622744571909 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 622744571909 R n hRn hbound
-- Prefix-24 exclusion, case 12112111111213212111111 with a24>=10 (run 721): P_24=282429536481, D_24=2^(30+a)>=1099511627776, S_24=551102173189. (D_24-282429536481)*n <= 551102173189 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>551102173189. -/
theorem prefix24_excl_12112111111213212111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 551102173189) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (30 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 30 + a)
  have hd : 817082091295 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 551102173189 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 551102173189 R n hRn hbound
-- Prefix-24 exclusion, case 12112111111322221111131 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=670764650501. (D_24-282429536481)*n <= 670764650501 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>670764650501. -/
theorem prefix24_excl_12112111111322221111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 670764650501) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 670764650501 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 670764650501 R n hRn hbound
-- Prefix-24 exclusion, case 12112111121112111212111 with a24>=10 (run 721): P_24=282429536481, D_24=2^(29+a)>=549755813888, S_24=514371035141. (D_24-282429536481)*n <= 514371035141 impossible for n>=2 since D_24-282429536481>=267326277407 and 267326277407*2=534652554814>514371035141. -/
theorem prefix24_excl_12112111121112111212111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 514371035141) := by
  have hD : (549755813888 : Nat) <= 2 ^ (29 + a) := by
    calc (549755813888 : Nat) = 2 ^ 39 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 39 <= 29 + a)
  have hd : 267326277407 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 267326277407 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 514371035141 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 514371035141 R n hRn hbound
-- Prefix-24 exclusion, case 12112111121131112122123 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=578915016709. (D_24-282429536481)*n <= 578915016709 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>578915016709. -/
theorem prefix24_excl_12112111121131112122123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 578915016709) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 578915016709 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 578915016709 R n hRn hbound
-- Prefix-24 exclusion, case 12112111211111312421311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=792448002053. (D_24-282429536481)*n <= 792448002053 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>792448002053. -/
theorem prefix24_excl_12112111211111312421311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 792448002053) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 792448002053 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 792448002053 R n hRn hbound
-- Prefix-24 exclusion, case 12112111212111211121222 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=558551115781. (D_24-282429536481)*n <= 558551115781 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>558551115781. -/
theorem prefix24_excl_12112111212111211121222 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 558551115781) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 558551115781 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 558551115781 R n hRn hbound
-- Prefix-24 exclusion, case 12112111221211121112117 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=670429153285. (D_24-282429536481)*n <= 670429153285 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>670429153285. -/
theorem prefix24_excl_12112111221211121112117 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 670429153285) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 670429153285 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 670429153285 R n hRn hbound
-- Prefix-24 exclusion, case 12112111231121211111311 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=730140919813. (D_24-282429536481)*n <= 730140919813 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>730140919813. -/
theorem prefix24_excl_12112111231121211111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 730140919813) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 730140919813 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 730140919813 R n hRn hbound
-- Prefix-24 exclusion, case 12112112112112311113111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=653961417733. (D_24-282429536481)*n <= 653961417733 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>653961417733. -/
theorem prefix24_excl_12112112112112311113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 653961417733) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 653961417733 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 653961417733 R n hRn hbound
-- Prefix-24 exclusion, case 12112121111111212141223 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=629155370501. (D_24-282429536481)*n <= 629155370501 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>629155370501. -/
theorem prefix24_excl_12112121111111212141223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 629155370501) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 629155370501 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 629155370501 R n hRn hbound
-- Prefix-24 exclusion, case 12112121122111121111111 with a24>=11 (run 721): P_24=282429536481, D_24=2^(29+a)>=1099511627776, S_24=652568802821. (D_24-282429536481)*n <= 652568802821 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>652568802821. -/
theorem prefix24_excl_12112121122111121111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 652568802821) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (29 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 29 + a)
  have hd : 817082091295 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 652568802821 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 652568802821 R n hRn hbound
-- Prefix-24 exclusion, case 12112121132111311132121 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=1087732545029. (D_24-282429536481)*n <= 1087732545029 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1087732545029. -/
theorem prefix24_excl_12112121132111311132121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 1087732545029) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1087732545029 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 1087732545029 R n hRn hbound
-- Prefix-24 exclusion, case 12112121211111112214131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=679606208005. (D_24-282429536481)*n <= 679606208005 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>679606208005. -/
theorem prefix24_excl_12112121211111112214131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 679606208005) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 679606208005 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 679606208005 R n hRn hbound
-- Prefix-24 exclusion, case 12112122112111111511111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=772000226821. (D_24-282429536481)*n <= 772000226821 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>772000226821. -/
theorem prefix24_excl_12112122112111111511111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 772000226821) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 772000226821 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 772000226821 R n hRn hbound
-- Prefix-24 exclusion, case 12112122211111111111113 with a24>=10 (run 721): P_24=282429536481, D_24=2^(30+a)>=1099511627776, S_24=754432638469. (D_24-282429536481)*n <= 754432638469 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>754432638469. -/
theorem prefix24_excl_12112122211111111111113 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 754432638469) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (30 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 30 + a)
  have hd : 817082091295 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 754432638469 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 754432638469 R n hRn hbound
-- Prefix-24 exclusion, case 12112212111141111121141 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=881804370181. (D_24-282429536481)*n <= 881804370181 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>881804370181. -/
theorem prefix24_excl_12112212111141111121141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 881804370181) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 881804370181 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 881804370181 R n hRn hbound
-- Prefix-24 exclusion, case 12121111111111113242212 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=596710787941. (D_24-282429536481)*n <= 596710787941 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>596710787941. -/
theorem prefix24_excl_12121111111111113242212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 596710787941) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 596710787941 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 596710787941 R n hRn hbound
-- Prefix-24 exclusion, case 12121111111131111312151 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=589671730021. (D_24-282429536481)*n <= 589671730021 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>589671730021. -/
theorem prefix24_excl_12121111111131111312151 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 589671730021) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 589671730021 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 589671730021 R n hRn hbound
-- Prefix-24 exclusion, case 12121111111211341121131 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=696270474085. (D_24-282429536481)*n <= 696270474085 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>696270474085. -/
theorem prefix24_excl_12121111111211341121131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 696270474085) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 696270474085 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 696270474085 R n hRn hbound
-- Prefix-24 exclusion, case 12121111112112122211511 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=642971102053. (D_24-282429536481)*n <= 642971102053 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>642971102053. -/
theorem prefix24_excl_12121111112112122211511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 642971102053) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 642971102053 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 642971102053 R n hRn hbound
-- Prefix-24 exclusion, case 12121111112312112211111 with a24>=9 (run 721): P_24=282429536481, D_24=2^(31+a)>=1099511627776, S_24=654305127269. (D_24-282429536481)*n <= 654305127269 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>654305127269. -/
theorem prefix24_excl_12121111112312112211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 282429536481) * n <= 654305127269) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (31 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 31 + a)
  have hd : 817082091295 <= 2 ^ (31 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (31 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 654305127269 < (2 ^ (31 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (31 + a)) 654305127269 R n hRn hbound
-- Prefix-24 exclusion, case 12121111114122111112242 with a24>=4 (run 721): P_24=282429536481, D_24=2^(36+a)>=1099511627776, S_24=845610003301. (D_24-282429536481)*n <= 845610003301 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>845610003301. -/
theorem prefix24_excl_12121111114122111112242 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (36 + a) - 282429536481) * n <= 845610003301) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (36 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (36 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 36 + a)
  have hd : 817082091295 <= 2 ^ (36 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (36 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 845610003301 < (2 ^ (36 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (36 + a)) 845610003301 R n hRn hbound
-- Prefix-24 exclusion, case 12121111121221211111144 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=638780578661. (D_24-282429536481)*n <= 638780578661 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>638780578661. -/
theorem prefix24_excl_12121111121221211111144 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 638780578661) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 638780578661 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 638780578661 R n hRn hbound
-- Prefix-24 exclusion, case 12121111122131112111411 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=686800657253. (D_24-282429536481)*n <= 686800657253 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>686800657253. -/
theorem prefix24_excl_12121111122131112111411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 686800657253) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 686800657253 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 686800657253 R n hRn hbound
-- Prefix-24 exclusion, case 12121111132211111141111 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=748689963877. (D_24-282429536481)*n <= 748689963877 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>748689963877. -/
theorem prefix24_excl_12121111132211111141111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 748689963877) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 748689963877 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 748689963877 R n hRn hbound
-- Prefix-24 exclusion, case 12121111211112151311121 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=810914767717. (D_24-282429536481)*n <= 810914767717 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>810914767717. -/
theorem prefix24_excl_12121111211112151311121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 810914767717) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 810914767717 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 810914767717 R n hRn hbound
-- Prefix-24 exclusion, case 12121111213123111111221 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=876114715493. (D_24-282429536481)*n <= 876114715493 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>876114715493. -/
theorem prefix24_excl_12121111213123111111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 876114715493) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 876114715493 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 876114715493 R n hRn hbound
-- Prefix-24 exclusion, case 12121111231112311211312 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=939972674405. (D_24-282429536481)*n <= 939972674405 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>939972674405. -/
theorem prefix24_excl_12121111231112311211312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 939972674405) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 939972674405 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 939972674405 R n hRn hbound
-- Prefix-24 exclusion, case 12121112112211113132311 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=849715056485. (D_24-282429536481)*n <= 849715056485 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>849715056485. -/
theorem prefix24_excl_12121112112211113132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 849715056485) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 849715056485 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 849715056485 R n hRn hbound
-- Prefix-24 exclusion, case 12121112121113111113212 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=675738824549. (D_24-282429536481)*n <= 675738824549 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>675738824549. -/
theorem prefix24_excl_12121112121113111113212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 675738824549) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 675738824549 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 675738824549 R n hRn hbound
-- Prefix-24 exclusion, case 12121112212114111111241 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=972404899685. (D_24-282429536481)*n <= 972404899685 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>972404899685. -/
theorem prefix24_excl_12121112212114111111241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 972404899685) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 972404899685 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 972404899685 R n hRn hbound
-- Prefix-24 exclusion, case 12121113211212112211112 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=982210213733. (D_24-282429536481)*n <= 982210213733 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>982210213733. -/
theorem prefix24_excl_12121113211212112211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 982210213733) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 982210213733 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 982210213733 R n hRn hbound
-- Prefix-24 exclusion, case 12121121111134111211222 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=936578158949. (D_24-282429536481)*n <= 936578158949 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>936578158949. -/
theorem prefix24_excl_12121121111134111211222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 936578158949) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 936578158949 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 936578158949 R n hRn hbound
-- Prefix-24 exclusion, case 12121121121121123111131 with a24>=7 (run 721): P_24=282429536481, D_24=2^(33+a)>=1099511627776, S_24=728659964261. (D_24-282429536481)*n <= 728659964261 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>728659964261. -/
theorem prefix24_excl_12121121121121123111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (33 + a) - 282429536481) * n <= 728659964261) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (33 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (33 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 33 + a)
  have hd : 817082091295 <= 2 ^ (33 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (33 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 728659964261 < (2 ^ (33 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (33 + a)) 728659964261 R n hRn hbound
-- Prefix-24 exclusion, case 12121121211221111211111 with a24>=10 (run 721): P_24=282429536481, D_24=2^(30+a)>=1099511627776, S_24=735773409637. (D_24-282429536481)*n <= 735773409637 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>735773409637. -/
theorem prefix24_excl_12121121211221111211111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 282429536481) * n <= 735773409637) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (30 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 30 + a)
  have hd : 817082091295 <= 2 ^ (30 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (30 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 735773409637 < (2 ^ (30 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (30 + a)) 735773409637 R n hRn hbound
-- Prefix-24 exclusion, case 12121122111121111111211 with a24>=11 (run 721): P_24=282429536481, D_24=2^(29+a)>=1099511627776, S_24=697767532901. (D_24-282429536481)*n <= 697767532901 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>697767532901. -/
theorem prefix24_excl_12121122111121111111211 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 282429536481) * n <= 697767532901) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (29 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 29 + a)
  have hd : 817082091295 <= 2 ^ (29 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (29 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 697767532901 < (2 ^ (29 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (29 + a)) 697767532901 R n hRn hbound
-- Prefix-24 exclusion, case 12121122121111411111211 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=902553917797. (D_24-282429536481)*n <= 902553917797 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>902553917797. -/
theorem prefix24_excl_12121122121111411111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 902553917797) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 902553917797 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 902553917797 R n hRn hbound
-- Prefix-24 exclusion, case 12121131212111121211231 with a24>=6 (run 721): P_24=282429536481, D_24=2^(34+a)>=1099511627776, S_24=1030019808613. (D_24-282429536481)*n <= 1030019808613 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1030019808613. -/
theorem prefix24_excl_12121131212111121211231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (34 + a) - 282429536481) * n <= 1030019808613) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (34 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (34 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 34 + a)
  have hd : 817082091295 <= 2 ^ (34 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (34 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1030019808613 < (2 ^ (34 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (34 + a)) 1030019808613 R n hRn hbound
-- Prefix-24 exclusion, case 12121211111121121222115 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=690257679461. (D_24-282429536481)*n <= 690257679461 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>690257679461. -/
theorem prefix24_excl_12121211111121121222115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 690257679461) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 690257679461 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 690257679461 R n hRn hbound
-- Prefix-24 exclusion, case 12121212111111211212221 with a24>=8 (run 721): P_24=282429536481, D_24=2^(32+a)>=1099511627776, S_24=737062378597. (D_24-282429536481)*n <= 737062378597 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>737062378597. -/
theorem prefix24_excl_12121212111111211212221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (32 + a) - 282429536481) * n <= 737062378597) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (32 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (32 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 32 + a)
  have hd : 817082091295 <= 2 ^ (32 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (32 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 737062378597 < (2 ^ (32 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (32 + a)) 737062378597 R n hRn hbound
-- Prefix-24 exclusion, case 12121212111412112112221 with a24>=5 (run 721): P_24=282429536481, D_24=2^(35+a)>=1099511627776, S_24=1257946635365. (D_24-282429536481)*n <= 1257946635365 impossible for n>=2 since D_24-282429536481>=817082091295 and 817082091295*2=1634164182590>1257946635365. -/
theorem prefix24_excl_12121212111412112112221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (35 + a) - 282429536481) * n <= 1257946635365) := by
  have hD : (1099511627776 : Nat) <= 2 ^ (35 + a) := by
    calc (1099511627776 : Nat) = 2 ^ 40 := by decide
    _ <= 2 ^ (35 + a) := Nat.pow_le_pow_right (by omega) (by omega : 40 <= 35 + a)
  have hd : 817082091295 <= 2 ^ (35 + a) - 282429536481 := by omega
  have hdiff : 817082091295 * R <= (2 ^ (35 + a) - 282429536481) * R := Nat.mul_le_mul_right R hd
  have hbound : 1257946635365 < (2 ^ (35 + a) - 282429536481) * R := by omega
  exact fullU_exclusion 282429536481 (2 ^ (35 + a)) 1257946635365 R n hRn hbound
-- Prefix-24 residual (run 721): surviving prefixes have A_24 in (28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38), D_24 < 282429536481 = P_24: no eligible bound at prefix 24. Residual count in run 721 census: 647 of 698. -/
theorem prefix24_residual (A : Nat) (hA : A = 28 ∨ A = 29 ∨ A = 30 ∨ A = 31 ∨ A = 32 ∨ A = 33 ∨ A = 34 ∨ A = 35 ∨ A = 36 ∨ A = 37 ∨ A = 38) : 2 ^ A < 282429536481 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
