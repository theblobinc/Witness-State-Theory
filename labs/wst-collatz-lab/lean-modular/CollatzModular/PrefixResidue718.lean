-- PrefixResidue718.lean -- run 718: m=43 pinning + prefix-21 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue717
namespace CollatzLab
theorem t_form_218837978263024718418 (x : Nat) : x = 218837978263024718418 * (x / 218837978263024718418) + x % 218837978263024718418 :=
  (Nat.div_add_mod x 218837978263024718418).symm
theorem pin43_t_form (x G : Nat)
    (hpin : G % 328256967394537077627 = (2 ^ (x % 218837978263024718418)) % 328256967394537077627) :
    G % 328256967394537077627 = (2 ^ (x % 218837978263024718418)) % 328256967394537077627 ∧ x = 218837978263024718418 * (x / 218837978263024718418) + x % 218837978263024718418 :=
  ⟨hpin, t_form_218837978263024718418 x⟩
theorem gap_ratio41 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 41 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 40 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 40 <= y)
  have h2 : (3 : Nat) ^ 40 = 12157665459056928801 := by decide
  have h10 : 12157665459056928801 <= 3 ^ y := by omega
  rw [h]; omega
-- Prefix-21 exclusion, case 11111111111111173141 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=17662825139. (D_21-10460353203)*n <= 17662825139 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17662825139. -/
theorem prefix21_excl_11111111111111173141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 17662825139) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17662825139 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 17662825139 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111111253141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=14061589171. (D_21-10460353203)*n <= 14061589171 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14061589171. -/
theorem prefix21_excl_11111111111111253141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 14061589171) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14061589171 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 14061589171 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111112531412 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18009690803. (D_21-10460353203)*n <= 18009690803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18009690803. -/
theorem prefix21_excl_11111111111112531412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18009690803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18009690803 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18009690803 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111113114312 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=11410379443. (D_21-10460353203)*n <= 11410379443 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11410379443. -/
theorem prefix21_excl_11111111111113114312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 11410379443) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11410379443 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 11410379443 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111114111213 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=10784576179. (D_21-10460353203)*n <= 10784576179 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10784576179. -/
theorem prefix21_excl_11111111111114111213 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 10784576179) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10784576179 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 10784576179 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111121114312 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=10935366323. (D_21-10460353203)*n <= 10935366323 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10935366323. -/
theorem prefix21_excl_11111111111121114312 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 10935366323) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10935366323 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 10935366323 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111122111213 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=10622464691. (D_21-10460353203)*n <= 10622464691 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10622464691. -/
theorem prefix21_excl_11111111111122111213 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 10622464691) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10622464691 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 10622464691 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111132422121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14615032499. (D_21-10460353203)*n <= 14615032499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14615032499. -/
theorem prefix21_excl_11111111111132422121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14615032499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14615032499 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14615032499 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111141112131 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11013796531. (D_21-10460353203)*n <= 11013796531 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11013796531. -/
theorem prefix21_excl_11111111111141112131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11013796531) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11013796531 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11013796531 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111152212212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=13921301171. (D_21-10460353203)*n <= 13921301171 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13921301171. -/
theorem prefix21_excl_11111111111152212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13921301171) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13921301171 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13921301171 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111211143121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=11307090611. (D_21-10460353203)*n <= 11307090611 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11307090611. -/
theorem prefix21_excl_11111111111211143121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 11307090611) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11307090611 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 11307090611 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111212422121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12537692851. (D_21-10460353203)*n <= 12537692851 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12537692851. -/
theorem prefix21_excl_11111111111212422121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12537692851) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12537692851 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12537692851 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111213111112 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=10747577011. (D_21-10460353203)*n <= 10747577011 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10747577011. -/
theorem prefix21_excl_11111111111213111112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 10747577011) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10747577011 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 10747577011 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111221112131 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=10737074867. (D_21-10460353203)*n <= 10737074867 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10737074867. -/
theorem prefix21_excl_11111111111221112131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 10737074867) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10737074867 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 10737074867 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111232212212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12190827187. (D_21-10460353203)*n <= 12190827187 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12190827187. -/
theorem prefix21_excl_11111111111232212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12190827187) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12190827187 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12190827187 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111311131112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=10876543667. (D_21-10460353203)*n <= 10876543667 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10876543667. -/
theorem prefix21_excl_11111111111311131112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 10876543667) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10876543667 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 10876543667 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111324221211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17229243059. (D_21-10460353203)*n <= 17229243059 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17229243059. -/
theorem prefix21_excl_11111111111324221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17229243059) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17229243059 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17229243059 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111332131124 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=15395480243. (D_21-10460353203)*n <= 15395480243 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15395480243. -/
theorem prefix21_excl_11111111111332131124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 15395480243) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15395480243 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 15395480243 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111411121314 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=11827389107. (D_21-10460353203)*n <= 11827389107 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11827389107. -/
theorem prefix21_excl_11111111111411121314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 11827389107) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11827389107 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 11827389107 R n hRn hbound
-- Prefix-21 exclusion, case 11111111111511111211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=11715814067. (D_21-10460353203)*n <= 11715814067 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11715814067. -/
theorem prefix21_excl_11111111111511111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 11715814067) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11715814067 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 11715814067 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112111131112 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=10668448435. (D_21-10460353203)*n <= 10668448435 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10668448435. -/
theorem prefix21_excl_11111111112111131112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 10668448435) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10668448435 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 10668448435 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112111431213 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=12267330227. (D_21-10460353203)*n <= 12267330227 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12267330227. -/
theorem prefix21_excl_11111111112111431213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 12267330227) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12267330227 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 12267330227 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112113132131 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=11887319731. (D_21-10460353203)*n <= 11887319731 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11887319731. -/
theorem prefix21_excl_11111111112113132131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 11887319731) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11887319731 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 11887319731 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112124221211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=13844798131. (D_21-10460353203)*n <= 13844798131 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13844798131. -/
theorem prefix21_excl_11111111112124221211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13844798131) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13844798131 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13844798131 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112132131124 with a21>=4 (run 718): P_21=10460353203, D_21=2^(30+a)>=17179869184, S_21=12927916723. (D_21-10460353203)*n <= 12927916723 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12927916723. -/
theorem prefix21_excl_11111111112132131124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 12927916723) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 6719515981 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12927916723 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 12927916723 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112151214121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17982905011. (D_21-10460353203)*n <= 17982905011 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17982905011. -/
theorem prefix21_excl_11111111112151214121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17982905011) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17982905011 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17982905011 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112211121314 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=11143871155. (D_21-10460353203)*n <= 11143871155 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11143871155. -/
theorem prefix21_excl_11111111112211121314 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 11143871155) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11143871155 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 11143871155 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112223111412 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=13134494387. (D_21-10460353203)*n <= 13134494387 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13134494387. -/
theorem prefix21_excl_11111111112223111412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13134494387) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13134494387 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13134494387 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112311111211 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=11088083635. (D_21-10460353203)*n <= 11088083635 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11088083635. -/
theorem prefix21_excl_11111111112311111211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 11088083635) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11088083635 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 11088083635 R n hRn hbound
-- Prefix-21 exclusion, case 11111111112322122121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=13324499635. (D_21-10460353203)*n <= 13324499635 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13324499635. -/
theorem prefix21_excl_11111111112322122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13324499635) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13324499635 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13324499635 R n hRn hbound
-- Prefix-21 exclusion, case 11111111113111311121 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=11118193331. (D_21-10460353203)*n <= 11118193331 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11118193331. -/
theorem prefix21_excl_11111111113111311121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 11118193331) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11118193331 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 11118193331 R n hRn hbound
-- Prefix-21 exclusion, case 11111111113113223112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=13914942131. (D_21-10460353203)*n <= 13914942131 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13914942131. -/
theorem prefix21_excl_11111111113113223112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13914942131) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13914942131 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13914942131 R n hRn hbound
-- Prefix-21 exclusion, case 11111111114111213141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=13047777971. (D_21-10460353203)*n <= 13047777971 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13047777971. -/
theorem prefix21_excl_11111111114111213141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13047777971) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13047777971 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13047777971 R n hRn hbound
-- Prefix-21 exclusion, case 11111111114212111311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12936202931. (D_21-10460353203)*n <= 12936202931 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12936202931. -/
theorem prefix21_excl_11111111114212111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12936202931) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12936202931 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12936202931 R n hRn hbound
-- Prefix-21 exclusion, case 11111111115111112113 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12477762227. (D_21-10460353203)*n <= 12477762227 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12477762227. -/
theorem prefix21_excl_11111111115111112113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12477762227) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12477762227 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12477762227 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121111311121 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=10789273267. (D_21-10460353203)*n <= 10789273267 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10789273267. -/
theorem prefix21_excl_11111111121111311121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 10789273267) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10789273267 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 10789273267 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121112121211 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=10800185011. (D_21-10460353203)*n <= 10800185011 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10800185011. -/
theorem prefix21_excl_11111111121112121211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 10800185011) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10800185011 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 10800185011 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121113223112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12187647667. (D_21-10460353203)*n <= 12187647667 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12187647667. -/
theorem prefix21_excl_11111111121113223112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12187647667) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12187647667 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12187647667 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121121312322 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=12220792499. (D_21-10460353203)*n <= 12220792499 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12220792499. -/
theorem prefix21_excl_11111111121121312322 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 12220792499) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12220792499 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 12220792499 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121131321314 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=14748286643. (D_21-10460353203)*n <= 14748286643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14748286643. -/
theorem prefix21_excl_11111111121131321314 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 14748286643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14748286643 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 14748286643 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121211211321 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11085192883. (D_21-10460353203)*n <= 11085192883 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11085192883. -/
theorem prefix21_excl_11111111121211211321 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11085192883) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11085192883 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11085192883 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121215312111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19183541939. (D_21-10460353203)*n <= 19183541939 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19183541939. -/
theorem prefix21_excl_11111111121215312111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19183541939) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19183541939 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19183541939 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121242212111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15805456051. (D_21-10460353203)*n <= 15805456051 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15805456051. -/
theorem prefix21_excl_11111111121242212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15805456051) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15805456051 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15805456051 R n hRn hbound
-- Prefix-21 exclusion, case 11111111121312121113 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=11700494003. (D_21-10460353203)*n <= 11700494003 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11700494003. -/
theorem prefix21_excl_11111111121312121113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 11700494003) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11700494003 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 11700494003 R n hRn hbound
-- Prefix-21 exclusion, case 11111111122111213141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=11754065587. (D_21-10460353203)*n <= 11754065587 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11754065587. -/
theorem prefix21_excl_11111111122111213141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 11754065587) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11754065587 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 11754065587 R n hRn hbound
-- Prefix-21 exclusion, case 11111111122112211522 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=13587828403. (D_21-10460353203)*n <= 13587828403 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13587828403. -/
theorem prefix21_excl_11111111122112211522 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 13587828403) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13587828403 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 13587828403 R n hRn hbound
-- Prefix-21 exclusion, case 11111111122121122111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=11328769715. (D_21-10460353203)*n <= 11328769715 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11328769715. -/
theorem prefix21_excl_11111111122121122111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 11328769715) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11328769715 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 11328769715 R n hRn hbound
-- Prefix-21 exclusion, case 11111111122212111311 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11698278067. (D_21-10460353203)*n <= 11698278067 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11698278067. -/
theorem prefix21_excl_11111111122212111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11698278067) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11698278067 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11698278067 R n hRn hbound
-- Prefix-21 exclusion, case 11111111122231114121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15008435891. (D_21-10460353203)*n <= 15008435891 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15008435891. -/
theorem prefix21_excl_11111111122231114121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15008435891) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15008435891 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15008435891 R n hRn hbound
-- Prefix-21 exclusion, case 11111111123111112113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11469057715. (D_21-10460353203)*n <= 11469057715 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11469057715. -/
theorem prefix21_excl_11111111123111112113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11469057715) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11469057715 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11469057715 R n hRn hbound
-- Prefix-21 exclusion, case 11111111123122211124 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=14108126899. (D_21-10460353203)*n <= 14108126899 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14108126899. -/
theorem prefix21_excl_11111111123122211124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 14108126899) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14108126899 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 14108126899 R n hRn hbound
-- Prefix-21 exclusion, case 11111111131111141314 with a21>=4 (run 718): P_21=10460353203, D_21=2^(30+a)>=17179869184, S_21=12801021619. (D_21-10460353203)*n <= 12801021619 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12801021619. -/
theorem prefix21_excl_11111111131111141314 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 12801021619) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 6719515981 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12801021619 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 12801021619 R n hRn hbound
-- Prefix-21 exclusion, case 11111111131211134121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14221629107. (D_21-10460353203)*n <= 14221629107 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14221629107. -/
theorem prefix21_excl_11111111131211134121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14221629107) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14221629107 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14221629107 R n hRn hbound
-- Prefix-21 exclusion, case 11111111131311122112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12499441331. (D_21-10460353203)*n <= 12499441331 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12499441331. -/
theorem prefix21_excl_11111111131311122112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12499441331) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12499441331 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12499441331 R n hRn hbound
-- Prefix-21 exclusion, case 11111111132113111116 with a21>=4 (run 718): P_21=10460353203, D_21=2^(30+a)>=17179869184, S_21=13321320115. (D_21-10460353203)*n <= 13321320115 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13321320115. -/
theorem prefix21_excl_11111111132113111116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 13321320115) := by
  have hD : (17179869184 : Nat) <= 2 ^ (30 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 30 + a)
  have hd : 6719515981 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13321320115 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 13321320115 R n hRn hbound
-- Prefix-21 exclusion, case 11111111141112131412 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15415232179. (D_21-10460353203)*n <= 15415232179 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15415232179. -/
theorem prefix21_excl_11111111141112131412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15415232179) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15415232179 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15415232179 R n hRn hbound
-- Prefix-21 exclusion, case 11111111142121113111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=14308345523. (D_21-10460353203)*n <= 14308345523 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14308345523. -/
theorem prefix21_excl_11111111142121113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 14308345523) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14308345523 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 14308345523 R n hRn hbound
-- Prefix-21 exclusion, case 11111111151111121132 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=13754902195. (D_21-10460353203)*n <= 13754902195 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13754902195. -/
theorem prefix21_excl_11111111151111121132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13754902195) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13754902195 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13754902195 R n hRn hbound
-- Prefix-21 exclusion, case 11111111211111141314 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=11630687411. (D_21-10460353203)*n <= 11630687411 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11630687411. -/
theorem prefix21_excl_11111111211111141314 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 11630687411) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11630687411 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 11630687411 R n hRn hbound
-- Prefix-21 exclusion, case 11111111211111532212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15611933875. (D_21-10460353203)*n <= 15611933875 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15611933875. -/
theorem prefix21_excl_11111111211111532212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15611933875) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15611933875 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15611933875 R n hRn hbound
-- Prefix-21 exclusion, case 11111111211113111211 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=10970510515. (D_21-10460353203)*n <= 10970510515 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10970510515. -/
theorem prefix21_excl_11111111211113111211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 10970510515) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10970510515 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 10970510515 R n hRn hbound
-- Prefix-21 exclusion, case 11111111211211134121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12340991155. (D_21-10460353203)*n <= 12340991155 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12340991155. -/
theorem prefix21_excl_11111111211211134121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12340991155) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12340991155 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12340991155 R n hRn hbound
-- Prefix-21 exclusion, case 11111111211213123221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=13637883059. (D_21-10460353203)*n <= 13637883059 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13637883059. -/
theorem prefix21_excl_11111111211213123221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13637883059) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13637883059 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13637883059 R n hRn hbound
-- Prefix-21 exclusion, case 11111111211224112111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13526308019. (D_21-10460353203)*n <= 13526308019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13526308019. -/
theorem prefix21_excl_11111111211224112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13526308019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13526308019 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13526308019 R n hRn hbound
-- Prefix-21 exclusion, case 11111111211311122112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11479897267. (D_21-10460353203)*n <= 11479897267 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11479897267. -/
theorem prefix21_excl_11111111211311122112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11479897267) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11479897267 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11479897267 R n hRn hbound
-- Prefix-21 exclusion, case 11111111212111512212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=13724599475. (D_21-10460353203)*n <= 13724599475 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13724599475. -/
theorem prefix21_excl_11111111212111512212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13724599475) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13724599475 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13724599475 R n hRn hbound
-- Prefix-21 exclusion, case 11111111212113111116 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=11890836659. (D_21-10460353203)*n <= 11890836659 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11890836659. -/
theorem prefix21_excl_11111111212113111116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 11890836659) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11890836659 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 11890836659 R n hRn hbound
-- Prefix-21 exclusion, case 11111111212153121111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=24082007219. (D_21-10460353203)*n <= 24082007219 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24082007219. -/
theorem prefix21_excl_11111111212153121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 24082007219) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24082007219 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 24082007219 R n hRn hbound
-- Prefix-21 exclusion, case 11111111212323111115 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=17986421939. (D_21-10460353203)*n <= 17986421939 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17986421939. -/
theorem prefix21_excl_11111111212323111115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 17986421939) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17986421939 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 17986421939 R n hRn hbound
-- Prefix-21 exclusion, case 11111111212422121111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18746442931. (D_21-10460353203)*n <= 18746442931 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18746442931. -/
theorem prefix21_excl_11111111212422121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18746442931) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18746442931 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18746442931 R n hRn hbound
-- Prefix-21 exclusion, case 11111111214111413211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20654204083. (D_21-10460353203)*n <= 20654204083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20654204083. -/
theorem prefix21_excl_11111111214111413211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20654204083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20654204083 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20654204083 R n hRn hbound
-- Prefix-21 exclusion, case 11111111221112131412 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=12937792691. (D_21-10460353203)*n <= 12937792691 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12937792691. -/
theorem prefix21_excl_11111111221112131412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 12937792691) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12937792691 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 12937792691 R n hRn hbound
-- Prefix-21 exclusion, case 11111111221131212212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12780932275. (D_21-10460353203)*n <= 12780932275 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12780932275. -/
theorem prefix21_excl_11111111221131212212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12780932275) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12780932275 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12780932275 R n hRn hbound
-- Prefix-21 exclusion, case 11111111221211221113 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=11897195699. (D_21-10460353203)*n <= 11897195699 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11897195699. -/
theorem prefix21_excl_11111111221211221113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 11897195699) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11897195699 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 11897195699 R n hRn hbound
-- Prefix-21 exclusion, case 11111111221312223112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17959636147. (D_21-10460353203)*n <= 17959636147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17959636147. -/
theorem prefix21_excl_11111111221312223112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17959636147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17959636147 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17959636147 R n hRn hbound
-- Prefix-21 exclusion, case 11111111222121113111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=12384349363. (D_21-10460353203)*n <= 12384349363 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12384349363. -/
theorem prefix21_excl_11111111222121113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 12384349363) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12384349363 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 12384349363 R n hRn hbound
-- Prefix-21 exclusion, case 11111111223124111114 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22774901939. (D_21-10460353203)*n <= 22774901939 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22774901939. -/
theorem prefix21_excl_11111111223124111114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22774901939) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22774901939 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22774901939 R n hRn hbound
-- Prefix-21 exclusion, case 11111111231111121132 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12107627699. (D_21-10460353203)*n <= 12107627699 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12107627699. -/
theorem prefix21_excl_11111111231111121132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12107627699) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12107627699 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12107627699 R n hRn hbound
-- Prefix-21 exclusion, case 11111111231123131123 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18773228723. (D_21-10460353203)*n <= 18773228723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18773228723. -/
theorem prefix21_excl_11111111231123131123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18773228723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18773228723 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18773228723 R n hRn hbound
-- Prefix-21 exclusion, case 11111111232141221111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=24868814003. (D_21-10460353203)*n <= 24868814003 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24868814003. -/
theorem prefix21_excl_11111111232141221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 24868814003) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24868814003 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 24868814003 R n hRn hbound
-- Prefix-21 exclusion, case 11111111311111413141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15045097651. (D_21-10460353203)*n <= 15045097651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15045097651. -/
theorem prefix21_excl_11111111311111413141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15045097651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15045097651 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15045097651 R n hRn hbound
-- Prefix-21 exclusion, case 11111111311113121511 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14285076659. (D_21-10460353203)*n <= 14285076659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14285076659. -/
theorem prefix21_excl_11111111311113121511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14285076659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14285076659 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14285076659 R n hRn hbound
-- Prefix-21 exclusion, case 11111111311213241211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21834414259. (D_21-10460353203)*n <= 21834414259 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21834414259. -/
theorem prefix21_excl_11111111311213241211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21834414259) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21834414259 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21834414259 R n hRn hbound
-- Prefix-21 exclusion, case 11111111312111341211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16639137971. (D_21-10460353203)*n <= 16639137971 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16639137971. -/
theorem prefix21_excl_11111111312111341211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16639137971) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16639137971 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16639137971 R n hRn hbound
-- Prefix-21 exclusion, case 11111111313111221121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13653203123. (D_21-10460353203)*n <= 13653203123 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13653203123. -/
theorem prefix21_excl_11111111313111221121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13653203123) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13653203123 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13653203123 R n hRn hbound
-- Prefix-21 exclusion, case 11111111313411211311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=28103432371. (D_21-10460353203)*n <= 28103432371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28103432371. -/
theorem prefix21_excl_11111111313411211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 28103432371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28103432371 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 28103432371 R n hRn hbound
-- Prefix-21 exclusion, case 11111111321131111162 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=16899287219. (D_21-10460353203)*n <= 16899287219 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16899287219. -/
theorem prefix21_excl_11111111321131111162 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 16899287219) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16899287219 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 16899287219 R n hRn hbound
-- Prefix-21 exclusion, case 11111111321211323112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18353039539. (D_21-10460353203)*n <= 18353039539 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18353039539. -/
theorem prefix21_excl_11111111321211323112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18353039539) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18353039539 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18353039539 R n hRn hbound
-- Prefix-21 exclusion, case 11111111322112121511 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18699905203. (D_21-10460353203)*n <= 18699905203 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18699905203. -/
theorem prefix21_excl_11111111322112121511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18699905203) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18699905203 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18699905203 R n hRn hbound
-- Prefix-21 exclusion, case 11111111411111311116 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=13911425203. (D_21-10460353203)*n <= 13911425203 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13911425203. -/
theorem prefix21_excl_11111111411111311116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 13911425203) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13911425203 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 13911425203 R n hRn hbound
-- Prefix-21 exclusion, case 11111111421211131115 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18379825331. (D_21-10460353203)*n <= 18379825331 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18379825331. -/
theorem prefix21_excl_11111111421211131115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18379825331) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18379825331 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18379825331 R n hRn hbound
-- Prefix-21 exclusion, case 11111111422113112122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21221040307. (D_21-10460353203)*n <= 21221040307 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21221040307. -/
theorem prefix21_excl_11111111422113112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21221040307) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21221040307 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21221040307 R n hRn hbound
-- Prefix-21 exclusion, case 11111111432121111121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24095400115. (D_21-10460353203)*n <= 24095400115 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24095400115. -/
theorem prefix21_excl_11111111432121111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24095400115) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24095400115 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24095400115 R n hRn hbound
-- Prefix-21 exclusion, case 11111111511111211322 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15939047603. (D_21-10460353203)*n <= 15939047603 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15939047603. -/
theorem prefix21_excl_11111111511111211322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15939047603) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15939047603 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15939047603 R n hRn hbound
-- Prefix-21 exclusion, case 11111112111111413141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=12752725427. (D_21-10460353203)*n <= 12752725427 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12752725427. -/
theorem prefix21_excl_11111112111111413141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 12752725427) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12752725427 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 12752725427 R n hRn hbound
-- Prefix-21 exclusion, case 11111112111112111211 with a21>=11 (run 718): P_21=10460353203, D_21=2^(23+a)>=17179869184, S_21=10951697843. (D_21-10460353203)*n <= 10951697843 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>10951697843. -/
theorem prefix21_excl_11111112111112111211 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 10460353203) * n <= 10951697843) := by
  have hD : (17179869184 : Nat) <= 2 ^ (23 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 23 + a)
  have hd : 6719515981 <= 2 ^ (23 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (23 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 10951697843 < (2 ^ (23 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (23 + a)) 10951697843 R n hRn hbound
-- Prefix-21 exclusion, case 11111112111113121511 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12372714931. (D_21-10460353203)*n <= 12372714931 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12372714931. -/
theorem prefix21_excl_11111112111113121511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12372714931) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12372714931 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12372714931 R n hRn hbound
-- Prefix-21 exclusion, case 11111112111131112111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=11242366387. (D_21-10460353203)*n <= 11242366387 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11242366387. -/
theorem prefix21_excl_11111112111131112111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 11242366387) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11242366387 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 11242366387 R n hRn hbound
-- Prefix-21 exclusion, case 11111112111211311523 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=14759921075. (D_21-10460353203)*n <= 14759921075 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14759921075. -/
theorem prefix21_excl_11111112111211311523 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 14759921075) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14759921075 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 14759921075 R n hRn hbound
-- Prefix-21 exclusion, case 11111112111213241211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16147383731. (D_21-10460353203)*n <= 16147383731 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16147383731. -/
theorem prefix21_excl_11111112111213241211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16147383731) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16147383731 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16147383731 R n hRn hbound
-- Prefix-21 exclusion, case 11111112112111341211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=13549745587. (D_21-10460353203)*n <= 13549745587 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13549745587. -/
theorem prefix21_excl_11111112112111341211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13549745587) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13549745587 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13549745587 R n hRn hbound
-- Prefix-21 exclusion, case 11111112112112141313 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=13772895667. (D_21-10460353203)*n <= 13772895667 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13772895667. -/
theorem prefix21_excl_11111112112112141313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 13772895667) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13772895667 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 13772895667 R n hRn hbound
-- Prefix-21 exclusion, case 11111112112121414122 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18761594291. (D_21-10460353203)*n <= 18761594291 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18761594291. -/
theorem prefix21_excl_11111112112121414122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18761594291) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18761594291 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18761594291 R n hRn hbound
-- Prefix-21 exclusion, case 11111112112241121111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15193503155. (D_21-10460353203)*n <= 15193503155 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15193503155. -/
theorem prefix21_excl_11111112112241121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15193503155) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15193503155 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15193503155 R n hRn hbound
-- Prefix-21 exclusion, case 11111112113111221121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=12056778163. (D_21-10460353203)*n <= 12056778163 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12056778163. -/
theorem prefix21_excl_11111112113111221121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 12056778163) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12056778163 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 12056778163 R n hRn hbound
-- Prefix-21 exclusion, case 11111112113121111412 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12682581427. (D_21-10460353203)*n <= 12682581427 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12682581427. -/
theorem prefix21_excl_11111112113121111412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12682581427) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12682581427 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12682581427 R n hRn hbound
-- Prefix-21 exclusion, case 11111112113411211311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19281892787. (D_21-10460353203)*n <= 19281892787 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19281892787. -/
theorem prefix21_excl_11111112113411211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19281892787) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19281892787 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19281892787 R n hRn hbound
-- Prefix-21 exclusion, case 11111112114123211231 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24683746739. (D_21-10460353203)*n <= 24683746739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24683746739. -/
theorem prefix21_excl_11111112114123211231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24683746739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24683746739 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24683746739 R n hRn hbound
-- Prefix-21 exclusion, case 11111112121111113113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11375476147. (D_21-10460353203)*n <= 11375476147 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11375476147. -/
theorem prefix21_excl_11111112121111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11375476147) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11375476147 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11375476147 R n hRn hbound
-- Prefix-21 exclusion, case 11111112121122311413 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=16587324851. (D_21-10460353203)*n <= 16587324851 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16587324851. -/
theorem prefix21_excl_11111112121122311413 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 16587324851) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16587324851 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 16587324851 R n hRn hbound
-- Prefix-21 exclusion, case 11111112121131111162 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=13679820211. (D_21-10460353203)*n <= 13679820211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13679820211. -/
theorem prefix21_excl_11111112121131111162 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 13679820211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13679820211 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 13679820211 R n hRn hbound
-- Prefix-21 exclusion, case 11111112121211323112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14406696371. (D_21-10460353203)*n <= 14406696371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14406696371. -/
theorem prefix21_excl_11111112121211323112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14406696371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14406696371 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14406696371 R n hRn hbound
-- Prefix-21 exclusion, case 11111112122112121511 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14580129203. (D_21-10460353203)*n <= 14580129203 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14580129203. -/
theorem prefix21_excl_11111112122112121511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14580129203) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14580129203 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14580129203 R n hRn hbound
-- Prefix-21 exclusion, case 11111112122312122221 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19255106995. (D_21-10460353203)*n <= 19255106995 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19255106995. -/
theorem prefix21_excl_11111112122312122221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19255106995) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19255106995 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19255106995 R n hRn hbound
-- Prefix-21 exclusion, case 11111112123231111151 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23896939955. (D_21-10460353203)*n <= 23896939955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23896939955. -/
theorem prefix21_excl_11111112123231111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23896939955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23896939955 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23896939955 R n hRn hbound
-- Prefix-21 exclusion, case 11111112131122212421 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=21282729395. (D_21-10460353203)*n <= 21282729395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21282729395. -/
theorem prefix21_excl_11111112131122212421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 21282729395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21282729395 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 21282729395 R n hRn hbound
-- Prefix-21 exclusion, case 11111112133112112122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17020906931. (D_21-10460353203)*n <= 17020906931 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17020906931. -/
theorem prefix21_excl_11111112133112112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17020906931) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17020906931 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17020906931 R n hRn hbound
-- Prefix-21 exclusion, case 11111112142211141111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23983656371. (D_21-10460353203)*n <= 23983656371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23983656371. -/
theorem prefix21_excl_11111112142211141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23983656371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23983656371 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23983656371 R n hRn hbound
-- Prefix-21 exclusion, case 11111112211111311116 with a21>=5 (run 718): P_21=10460353203, D_21=2^(29+a)>=17179869184, S_21=12185889203. (D_21-10460353203)*n <= 12185889203 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12185889203. -/
theorem prefix21_excl_11111112211111311116 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 12185889203) := by
  have hD : (17179869184 : Nat) <= 2 ^ (29 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 29 + a)
  have hd : 6719515981 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12185889203 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 12185889203 R n hRn hbound
-- Prefix-21 exclusion, case 11111112211121314121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14713383347. (D_21-10460353203)*n <= 14713383347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14713383347. -/
theorem prefix21_excl_11111112211121314121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14713383347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14713383347 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14713383347 R n hRn hbound
-- Prefix-21 exclusion, case 11111112212121123112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=13466208691. (D_21-10460353203)*n <= 13466208691 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13466208691. -/
theorem prefix21_excl_11111112212121123112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13466208691) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13466208691 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13466208691 R n hRn hbound
-- Prefix-21 exclusion, case 11111112213122231121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22783019443. (D_21-10460353203)*n <= 22783019443 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22783019443. -/
theorem prefix21_excl_11111112213122231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22783019443) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22783019443 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22783019443 R n hRn hbound
-- Prefix-21 exclusion, case 11111112221111143112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14800099763. (D_21-10460353203)*n <= 14800099763 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14800099763. -/
theorem prefix21_excl_11111112221111143112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14800099763) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14800099763 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14800099763 R n hRn hbound
-- Prefix-21 exclusion, case 11111112221211131115 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=14420089267. (D_21-10460353203)*n <= 14420089267 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14420089267. -/
theorem prefix21_excl_11111112221211131115 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 14420089267) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14420089267 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 14420089267 R n hRn hbound
-- Prefix-21 exclusion, case 11111112222113112122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15840696755. (D_21-10460353203)*n <= 15840696755 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15840696755. -/
theorem prefix21_excl_11111112222113112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15840696755) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15840696755 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15840696755 R n hRn hbound
-- Prefix-21 exclusion, case 11111112232121111121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=17277876659. (D_21-10460353203)*n <= 17277876659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17277876659. -/
theorem prefix21_excl_11111112232121111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 17277876659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17277876659 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 17277876659 R n hRn hbound
-- Prefix-21 exclusion, case 11111112311111211322 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=13199700403. (D_21-10460353203)*n <= 13199700403 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13199700403. -/
theorem prefix21_excl_11111112311111211322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13199700403) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13199700403 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13199700403 R n hRn hbound
-- Prefix-21 exclusion, case 11111112312122111311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16297210291. (D_21-10460353203)*n <= 16297210291 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16297210291. -/
theorem prefix21_excl_11111112312122111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16297210291) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16297210291 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16297210291 R n hRn hbound
-- Prefix-21 exclusion, case 11111112321111211111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=14267371955. (D_21-10460353203)*n <= 14267371955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14267371955. -/
theorem prefix21_excl_11111112321111211111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 14267371955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14267371955 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 14267371955 R n hRn hbound
-- Prefix-21 exclusion, case 11111112331212111111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=21459341747. (D_21-10460353203)*n <= 21459341747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21459341747. -/
theorem prefix21_excl_11111112331212111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 21459341747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21459341747 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 21459341747 R n hRn hbound
-- Prefix-21 exclusion, case 11111112421113111211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21389197747. (D_21-10460353203)*n <= 21389197747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21389197747. -/
theorem prefix21_excl_11111112421113111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21389197747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21389197747 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21389197747 R n hRn hbound
-- Prefix-21 exclusion, case 11111113111111111124 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11745610675. (D_21-10460353203)*n <= 11745610675 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11745610675. -/
theorem prefix21_excl_11111113111111111124 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11745610675) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11745610675 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11745610675 R n hRn hbound
-- Prefix-21 exclusion, case 11111113111122113141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=13736233907. (D_21-10460353203)*n <= 13736233907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13736233907. -/
theorem prefix21_excl_11111113111122113141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13736233907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13736233907 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13736233907 R n hRn hbound
-- Prefix-21 exclusion, case 11111113111131215113 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18344922035. (D_21-10460353203)*n <= 18344922035 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18344922035. -/
theorem prefix21_excl_11111113111131215113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18344922035) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18344922035 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18344922035 R n hRn hbound
-- Prefix-21 exclusion, case 11111113111211221511 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14776830899. (D_21-10460353203)*n <= 14776830899 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14776830899. -/
theorem prefix21_excl_11111113111211221511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14776830899) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14776830899 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14776830899 R n hRn hbound
-- Prefix-21 exclusion, case 11111113111312232111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18691787699. (D_21-10460353203)*n <= 18691787699 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18691787699. -/
theorem prefix21_excl_11111113111312232111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18691787699) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18691787699 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18691787699 R n hRn hbound
-- Prefix-21 exclusion, case 11111113115111212123 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23573343155. (D_21-10460353203)*n <= 23573343155 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23573343155. -/
theorem prefix21_excl_11111113115111212123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23573343155) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23573343155 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23573343155 R n hRn hbound
-- Prefix-21 exclusion, case 11111113121113412111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20265401267. (D_21-10460353203)*n <= 20265401267 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20265401267. -/
theorem prefix21_excl_11111113121113412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20265401267) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20265401267 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20265401267 R n hRn hbound
-- Prefix-21 exclusion, case 11111113131112211211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15383845811. (D_21-10460353203)*n <= 15383845811 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15383845811. -/
theorem prefix21_excl_11111113131112211211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15383845811) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15383845811 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15383845811 R n hRn hbound
-- Prefix-21 exclusion, case 11111113131311311113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22586317747. (D_21-10460353203)*n <= 22586317747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22586317747. -/
theorem prefix21_excl_11111113131311311113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22586317747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22586317747 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22586317747 R n hRn hbound
-- Prefix-21 exclusion, case 11111113211112322221 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18665001907. (D_21-10460353203)*n <= 18665001907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18665001907. -/
theorem prefix21_excl_11111113211112322221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18665001907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18665001907 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18665001907 R n hRn hbound
-- Prefix-21 exclusion, case 11111113231111111111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=17059640243. (D_21-10460353203)*n <= 17059640243 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17059640243. -/
theorem prefix21_excl_11111113231111111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 17059640243) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17059640243 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 17059640243 R n hRn hbound
-- Prefix-21 exclusion, case 11111113412111122131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27027932083. (D_21-10460353203)*n <= 27027932083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27027932083. -/
theorem prefix21_excl_11111113412111122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27027932083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27027932083 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27027932083 R n hRn hbound
-- Prefix-21 exclusion, case 11111114111113111161 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=16710703027. (D_21-10460353203)*n <= 16710703027 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16710703027. -/
theorem prefix21_excl_11111114111113111161 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 16710703027) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16710703027 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 16710703027 R n hRn hbound
-- Prefix-21 exclusion, case 11111114113111421111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=24573761459. (D_21-10460353203)*n <= 24573761459 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24573761459. -/
theorem prefix21_excl_11111114113111421111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 24573761459) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24573761459 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 24573761459 R n hRn hbound
-- Prefix-21 exclusion, case 11111114221131121221 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27675125683. (D_21-10460353203)*n <= 27675125683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27675125683. -/
theorem prefix21_excl_11111114221131121221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27675125683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27675125683 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27675125683 R n hRn hbound
-- Prefix-21 exclusion, case 11111114311111321121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=24313612211. (D_21-10460353203)*n <= 24313612211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24313612211. -/
theorem prefix21_excl_11111114311111321121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 24313612211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24313612211 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 24313612211 R n hRn hbound
-- Prefix-21 exclusion, case 11111115111112113222 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19752136627. (D_21-10460353203)*n <= 19752136627 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19752136627. -/
theorem prefix21_excl_11111115111112113222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19752136627) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19752136627 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19752136627 R n hRn hbound
-- Prefix-21 exclusion, case 11111121111111111124 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=11102981939. (D_21-10460353203)*n <= 11102981939 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11102981939. -/
theorem prefix21_excl_11111121111111111124 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 11102981939) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11102981939 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 11102981939 R n hRn hbound
-- Prefix-21 exclusion, case 11111121111114131411 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14435782451. (D_21-10460353203)*n <= 14435782451 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14435782451. -/
theorem prefix21_excl_11111121111114131411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14435782451) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14435782451 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14435782451 R n hRn hbound
-- Prefix-21 exclusion, case 11111121111122113141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12098293555. (D_21-10460353203)*n <= 12098293555 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12098293555. -/
theorem prefix21_excl_11111121111122113141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12098293555) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12098293555 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12098293555 R n hRn hbound
-- Prefix-21 exclusion, case 11111121111131215113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=14402637619. (D_21-10460353203)*n <= 14402637619 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14402637619. -/
theorem prefix21_excl_11111121111131215113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 14402637619) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14402637619 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 14402637619 R n hRn hbound
-- Prefix-21 exclusion, case 11111121111211221511 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12618592051. (D_21-10460353203)*n <= 12618592051 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12618592051. -/
theorem prefix21_excl_11111121111211221511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12618592051) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12618592051 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12618592051 R n hRn hbound
-- Prefix-21 exclusion, case 11111121111221111213 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=11522207539. (D_21-10460353203)*n <= 11522207539 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11522207539. -/
theorem prefix21_excl_11111121111221111213 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 11522207539) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11522207539 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 11522207539 R n hRn hbound
-- Prefix-21 exclusion, case 11111121111312232111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14576070451. (D_21-10460353203)*n <= 14576070451 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14576070451. -/
theorem prefix21_excl_11111121111312232111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14576070451) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14576070451 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14576070451 R n hRn hbound
-- Prefix-21 exclusion, case 11111121112211142121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=13275324211. (D_21-10460353203)*n <= 13275324211 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13275324211. -/
theorem prefix21_excl_11111121112211142121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13275324211) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13275324211 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13275324211 R n hRn hbound
-- Prefix-21 exclusion, case 11111121113113131122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14522498867. (D_21-10460353203)*n <= 14522498867 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14522498867. -/
theorem prefix21_excl_11111121113113131122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14522498867) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14522498867 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14522498867 R n hRn hbound
-- Prefix-21 exclusion, case 11111121115111212123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17016848179. (D_21-10460353203)*n <= 17016848179 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17016848179. -/
theorem prefix21_excl_11111121115111212123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17016848179) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17016848179 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17016848179 R n hRn hbound
-- Prefix-21 exclusion, case 11111121121113412111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15362877235. (D_21-10460353203)*n <= 15362877235 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15362877235. -/
theorem prefix21_excl_11111121121113412111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15362877235) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15362877235 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15362877235 R n hRn hbound
-- Prefix-21 exclusion, case 11111121121161122212 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=25406564147. (D_21-10460353203)*n <= 25406564147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25406564147. -/
theorem prefix21_excl_11111121121161122212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 25406564147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25406564147 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 25406564147 R n hRn hbound
-- Prefix-21 exclusion, case 11111121121214141221 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=25059698483. (D_21-10460353203)*n <= 25059698483 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25059698483. -/
theorem prefix21_excl_11111121121214141221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 25059698483) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25059698483 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 25059698483 R n hRn hbound
-- Prefix-21 exclusion, case 11111121121222115111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16783484723. (D_21-10460353203)*n <= 16783484723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16783484723. -/
theorem prefix21_excl_11111121121222115111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16783484723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16783484723 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16783484723 R n hRn hbound
-- Prefix-21 exclusion, case 11111121121321111311 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13673834291. (D_21-10460353203)*n <= 13673834291 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13673834291. -/
theorem prefix21_excl_11111121121321111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13673834291) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13673834291 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13673834291 R n hRn hbound
-- Prefix-21 exclusion, case 11111121122111221141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12885100339. (D_21-10460353203)*n <= 12885100339 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12885100339. -/
theorem prefix21_excl_11111121122111221141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12885100339) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12885100339 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12885100339 R n hRn hbound
-- Prefix-21 exclusion, case 11111121122212221111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=14652573491. (D_21-10460353203)*n <= 14652573491 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14652573491. -/
theorem prefix21_excl_11111121122212221111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 14652573491) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14652573491 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 14652573491 R n hRn hbound
-- Prefix-21 exclusion, case 11111121123111123331 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=19831277363. (D_21-10460353203)*n <= 19831277363 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19831277363. -/
theorem prefix21_excl_11111121123111123331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 19831277363) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19831277363 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 19831277363 R n hRn hbound
-- Prefix-21 exclusion, case 11111121131112211211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=12922099507. (D_21-10460353203)*n <= 12922099507 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12922099507. -/
theorem prefix21_excl_11111121131112211211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 12922099507) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12922099507 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 12922099507 R n hRn hbound
-- Prefix-21 exclusion, case 11111121131311311113 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16523335475. (D_21-10460353203)*n <= 16523335475 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16523335475. -/
theorem prefix21_excl_11111121131311311113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16523335475) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16523335475 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16523335475 R n hRn hbound
-- Prefix-21 exclusion, case 11111121134112113112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24766404403. (D_21-10460353203)*n <= 24766404403 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24766404403. -/
theorem prefix21_excl_11111121134112113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24766404403) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24766404403 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24766404403 R n hRn hbound
-- Prefix-21 exclusion, case 11111121141121112231 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16003036979. (D_21-10460353203)*n <= 16003036979 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16003036979. -/
theorem prefix21_excl_11111121141121112231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16003036979) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16003036979 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16003036979 R n hRn hbound
-- Prefix-21 exclusion, case 11111121211111131133 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12101473075. (D_21-10460353203)*n <= 12101473075 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12101473075. -/
theorem prefix21_excl_11111121211111131133 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12101473075) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12101473075 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12101473075 R n hRn hbound
-- Prefix-21 exclusion, case 11111121211112322221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14562677555. (D_21-10460353203)*n <= 14562677555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14562677555. -/
theorem prefix21_excl_11111121211112322221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14562677555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14562677555 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14562677555 R n hRn hbound
-- Prefix-21 exclusion, case 11111121211211121211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=12112794419. (D_21-10460353203)*n <= 12112794419 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12112794419. -/
theorem prefix21_excl_11111121211211121211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 12112794419) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12112794419 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 12112794419 R n hRn hbound
-- Prefix-21 exclusion, case 11111121212113231121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16916738867. (D_21-10460353203)*n <= 16916738867 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16916738867. -/
theorem prefix21_excl_11111121212113231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16916738867) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16916738867 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16916738867 R n hRn hbound
-- Prefix-21 exclusion, case 11111121221121215111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17176888115. (D_21-10460353203)*n <= 17176888115 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17176888115. -/
theorem prefix21_excl_11111121221121215111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17176888115) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17176888115 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17176888115 R n hRn hbound
-- Prefix-21 exclusion, case 11111121222121211311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15756280627. (D_21-10460353203)*n <= 15756280627 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15756280627. -/
theorem prefix21_excl_11111121222121211311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15756280627) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15756280627 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15756280627 R n hRn hbound
-- Prefix-21 exclusion, case 11111121223121222212 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=25799967539. (D_21-10460353203)*n <= 25799967539 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25799967539. -/
theorem prefix21_excl_11111121223121222212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 25799967539) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25799967539 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 25799967539 R n hRn hbound
-- Prefix-21 exclusion, case 11111121231111111111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=13759996723. (D_21-10460353203)*n <= 13759996723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13759996723. -/
theorem prefix21_excl_11111121231111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 13759996723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13759996723 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 13759996723 R n hRn hbound
-- Prefix-21 exclusion, case 11111121312141111211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20061461299. (D_21-10460353203)*n <= 20061461299 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20061461299. -/
theorem prefix21_excl_11111121312141111211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20061461299) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20061461299 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20061461299 R n hRn hbound
-- Prefix-21 exclusion, case 11111121322221122111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=25793608499. (D_21-10460353203)*n <= 25793608499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25793608499. -/
theorem prefix21_excl_11111121322221122111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 25793608499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25793608499 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 25793608499 R n hRn hbound
-- Prefix-21 exclusion, case 11111121412111122131 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18744142643. (D_21-10460353203)*n <= 18744142643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18744142643. -/
theorem prefix21_excl_11111121412111122131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18744142643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18744142643 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18744142643 R n hRn hbound
-- Prefix-21 exclusion, case 11111121511111121124 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20718193459. (D_21-10460353203)*n <= 20718193459 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20718193459. -/
theorem prefix21_excl_11111121511111121124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20718193459) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20718193459 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20718193459 R n hRn hbound
-- Prefix-21 exclusion, case 11111122111113111161 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=13585528115. (D_21-10460353203)*n <= 13585528115 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13585528115. -/
theorem prefix21_excl_11111122111113111161 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13585528115) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13585528115 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13585528115 R n hRn hbound
-- Prefix-21 exclusion, case 11111122111126111112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20721710387. (D_21-10460353203)*n <= 20721710387 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20721710387. -/
theorem prefix21_excl_11111122111126111112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20721710387) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20721710387 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20721710387 R n hRn hbound
-- Prefix-21 exclusion, case 11111122112213111311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15559578931. (D_21-10460353203)*n <= 15559578931 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15559578931. -/
theorem prefix21_excl_11111122112213111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15559578931) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15559578931 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15559578931 R n hRn hbound
-- Prefix-21 exclusion, case 11111122113111421111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17517057331. (D_21-10460353203)*n <= 17517057331 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17517057331. -/
theorem prefix21_excl_11111122113111421111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17517057331) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17517057331 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17517057331 R n hRn hbound
-- Prefix-21 exclusion, case 11111122131123221112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24963106099. (D_21-10460353203)*n <= 24963106099 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24963106099. -/
theorem prefix21_excl_11111122131123221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24963106099) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24963106099 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24963106099 R n hRn hbound
-- Prefix-21 exclusion, case 11111122211111431121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17506843955. (D_21-10460353203)*n <= 17506843955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17506843955. -/
theorem prefix21_excl_11111122211111431121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17506843955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17506843955 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17506843955 R n hRn hbound
-- Prefix-21 exclusion, case 11111122221131121221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19067739443. (D_21-10460353203)*n <= 19067739443 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19067739443. -/
theorem prefix21_excl_11111122221131121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19067739443) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19067739443 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19067739443 R n hRn hbound
-- Prefix-21 exclusion, case 11111122311111321121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17386982707. (D_21-10460353203)*n <= 17386982707 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17386982707. -/
theorem prefix21_excl_11111122311111321121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17386982707) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17386982707 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17386982707 R n hRn hbound
-- Prefix-21 exclusion, case 11111122321211111212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20955073843. (D_21-10460353203)*n <= 20955073843 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20955073843. -/
theorem prefix21_excl_11111122321211111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20955073843) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20955073843 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20955073843 R n hRn hbound
-- Prefix-21 exclusion, case 11111123111112113222 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15106244915. (D_21-10460353203)*n <= 15106244915 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15106244915. -/
theorem prefix21_excl_11111123111112113222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15106244915) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15106244915 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15106244915 R n hRn hbound
-- Prefix-21 exclusion, case 11111123111131122112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15866265907. (D_21-10460353203)*n <= 15866265907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15866265907. -/
theorem prefix21_excl_11111123111131122112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15866265907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15866265907 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15866265907 R n hRn hbound
-- Prefix-21 exclusion, case 11111123112112112231 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16593142067. (D_21-10460353203)*n <= 16593142067 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16593142067. -/
theorem prefix21_excl_11111123112112112231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16593142067) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16593142067 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16593142067 R n hRn hbound
-- Prefix-21 exclusion, case 11111123121122111111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=16845005107. (D_21-10460353203)*n <= 16845005107 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16845005107. -/
theorem prefix21_excl_11111123121122111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 16845005107) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16845005107 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 16845005107 R n hRn hbound
-- Prefix-21 exclusion, case 11111123211112111112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=16237990195. (D_21-10460353203)*n <= 16237990195 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16237990195. -/
theorem prefix21_excl_11111123211112111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 16237990195) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16237990195 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 16237990195 R n hRn hbound
-- Prefix-21 exclusion, case 11111123312121111112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=27227271475. (D_21-10460353203)*n <= 27227271475 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27227271475. -/
theorem prefix21_excl_11111123312121111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 27227271475) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27227271475 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 27227271475 R n hRn hbound
-- Prefix-21 exclusion, case 11111124111122212121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21815204147. (D_21-10460353203)*n <= 21815204147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21815204147. -/
theorem prefix21_excl_11111124111122212121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21815204147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21815204147 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21815204147 R n hRn hbound
-- Prefix-21 exclusion, case 11111131111111111243 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12656674867. (D_21-10460353203)*n <= 12656674867 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12656674867. -/
theorem prefix21_excl_11111131111111111243 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12656674867) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12656674867 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12656674867 R n hRn hbound
-- Prefix-21 exclusion, case 11111131111112121111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=12534188083. (D_21-10460353203)*n <= 12534188083 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12534188083. -/
theorem prefix21_excl_11111131111112121111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 12534188083) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12534188083 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 12534188083 R n hRn hbound
-- Prefix-21 exclusion, case 11111131111131311114 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14424148019. (D_21-10460353203)*n <= 14424148019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14424148019. -/
theorem prefix21_excl_11111131111131311114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14424148019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14424148019 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14424148019 R n hRn hbound
-- Prefix-21 exclusion, case 11111131111211211161 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14077282355. (D_21-10460353203)*n <= 14077282355 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14077282355. -/
theorem prefix21_excl_11111131111211211161 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14077282355) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14077282355 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14077282355 R n hRn hbound
-- Prefix-21 exclusion, case 11111131112112215111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17471940659. (D_21-10460353203)*n <= 17471940659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17471940659. -/
theorem prefix21_excl_11111131112112215111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17471940659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17471940659 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17471940659 R n hRn hbound
-- Prefix-21 exclusion, case 11111131112231121121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17091930163. (D_21-10460353203)*n <= 17091930163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17091930163. -/
theorem prefix21_excl_11111131112231121121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17091930163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17091930163 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17091930163 R n hRn hbound
-- Prefix-21 exclusion, case 11111131112311411222 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23220660275. (D_21-10460353203)*n <= 23220660275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23220660275. -/
theorem prefix21_excl_11111131112311411222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23220660275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23220660275 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23220660275 R n hRn hbound
-- Prefix-21 exclusion, case 11111131113122321113 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24954988595. (D_21-10460353203)*n <= 24954988595 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24954988595. -/
theorem prefix21_excl_11111131113122321113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24954988595) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24954988595 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24954988595 R n hRn hbound
-- Prefix-21 exclusion, case 11111131131112121112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15489603635. (D_21-10460353203)*n <= 15489603635 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15489603635. -/
theorem prefix21_excl_11111131131112121112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15489603635) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15489603635 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15489603635 R n hRn hbound
-- Prefix-21 exclusion, case 11111131211112231231 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17965453363. (D_21-10460353203)*n <= 17965453363 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17965453363. -/
theorem prefix21_excl_11111131211112231231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17965453363) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17965453363 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17965453363 R n hRn hbound
-- Prefix-21 exclusion, case 11111131212122122113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19006050355. (D_21-10460353203)*n <= 19006050355 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19006050355. -/
theorem prefix21_excl_11111131212122122113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19006050355) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19006050355 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19006050355 R n hRn hbound
-- Prefix-21 exclusion, case 11111131311221111121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=18605613107. (D_21-10460353203)*n <= 18605613107 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18605613107. -/
theorem prefix21_excl_11111131311221111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 18605613107) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18605613107 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 18605613107 R n hRn hbound
-- Prefix-21 exclusion, case 11111131411132111213 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=32010813491. (D_21-10460353203)*n <= 32010813491 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32010813491. -/
theorem prefix21_excl_11111131411132111213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 32010813491) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32010813491 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 32010813491 R n hRn hbound
-- Prefix-21 exclusion, case 11111132111123222211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23841068083. (D_21-10460353203)*n <= 23841068083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23841068083. -/
theorem prefix21_excl_11111132111123222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23841068083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23841068083 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23841068083 R n hRn hbound
-- Prefix-21 exclusion, case 11111133111112211221 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19052588083. (D_21-10460353203)*n <= 19052588083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19052588083. -/
theorem prefix21_excl_11111133111112211221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19052588083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19052588083 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19052588083 R n hRn hbound
-- Prefix-21 exclusion, case 11111141111112111113 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=15049325107. (D_21-10460353203)*n <= 15049325107 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15049325107. -/
theorem prefix21_excl_11111141111112111113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 15049325107) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15049325107 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 15049325107 R n hRn hbound
-- Prefix-21 exclusion, case 11111141111121221134 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18315835955. (D_21-10460353203)*n <= 18315835955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18315835955. -/
theorem prefix21_excl_11111141111121221134 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18315835955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18315835955 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18315835955 R n hRn hbound
-- Prefix-21 exclusion, case 11111141212121111131 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20946618931. (D_21-10460353203)*n <= 20946618931 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20946618931. -/
theorem prefix21_excl_11111141212121111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20946618931) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20946618931 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20946618931 R n hRn hbound
-- Prefix-21 exclusion, case 11111141221111122421 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=27892795955. (D_21-10460353203)*n <= 27892795955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27892795955. -/
theorem prefix21_excl_11111141221111122421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 27892795955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27892795955 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 27892795955 R n hRn hbound
-- Prefix-21 exclusion, case 11111141311121114111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26678766131. (D_21-10460353203)*n <= 26678766131 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26678766131. -/
theorem prefix21_excl_11111141311121114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26678766131) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26678766131 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26678766131 R n hRn hbound
-- Prefix-21 exclusion, case 11111151111121132221 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25471770163. (D_21-10460353203)*n <= 25471770163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25471770163. -/
theorem prefix21_excl_11111151111121132221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25471770163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25471770163 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25471770163 R n hRn hbound
-- Prefix-21 exclusion, case 11111151121111213231 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=30113603123. (D_21-10460353203)*n <= 30113603123 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30113603123. -/
theorem prefix21_excl_11111151121111213231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 30113603123) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30113603123 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 30113603123 R n hRn hbound
-- Prefix-21 exclusion, case 11111151211122112321 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=35342024243. (D_21-10460353203)*n <= 35342024243 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35342024243. -/
theorem prefix21_excl_11111151211122112321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 35342024243) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35342024243 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 35342024243 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111111111243 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=11558514035. (D_21-10460353203)*n <= 11558514035 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11558514035. -/
theorem prefix21_excl_11111211111111111243 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 11558514035) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11558514035 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 11558514035 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111112121111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(23+a)>=17179869184, S_21=11497270643. (D_21-10460353203)*n <= 11497270643 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11497270643. -/
theorem prefix21_excl_11111211111112121111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 10460353203) * n <= 11497270643) := by
  have hD : (17179869184 : Nat) <= 2 ^ (23 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 23 + a)
  have hd : 6719515981 <= 2 ^ (23 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (23 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11497270643 < (2 ^ (23 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (23 + a)) 11497270643 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111114411121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14622879091. (D_21-10460353203)*n <= 14622879091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14622879091. -/
theorem prefix21_excl_11111211111114411121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14622879091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14622879091 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14622879091 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111122121141 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12016954739. (D_21-10460353203)*n <= 12016954739 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12016954739. -/
theorem prefix21_excl_11111211111122121141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12016954739) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12016954739 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12016954739 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111131311114 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12442250611. (D_21-10460353203)*n <= 12442250611 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12442250611. -/
theorem prefix21_excl_11111211111131311114 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12442250611) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12442250611 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12442250611 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111141314111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16960367987. (D_21-10460353203)*n <= 16960367987 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16960367987. -/
theorem prefix21_excl_11111211111141314111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16960367987) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16960367987 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16960367987 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111211211161 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=12268817779. (D_21-10460353203)*n <= 12268817779 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12268817779. -/
theorem prefix21_excl_11111211111211211161 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 12268817779) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12268817779 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 12268817779 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111221131411 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=13185699187. (D_21-10460353203)*n <= 13185699187 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13185699187. -/
theorem prefix21_excl_11111211111221131411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13185699187) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13185699187 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13185699187 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111312151132 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18521263475. (D_21-10460353203)*n <= 18521263475 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18521263475. -/
theorem prefix21_excl_11111211111312151132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18521263475) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18521263475 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18521263475 R n hRn hbound
-- Prefix-21 exclusion, case 11111211111331223121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19281284467. (D_21-10460353203)*n <= 19281284467 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19281284467. -/
theorem prefix21_excl_11111211111331223121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19281284467) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19281284467 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19281284467 R n hRn hbound
-- Prefix-21 exclusion, case 11111211112111122312 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12041813363. (D_21-10460353203)*n <= 12041813363 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12041813363. -/
theorem prefix21_excl_11111211112111122312 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12041813363) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12041813363 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12041813363 R n hRn hbound
-- Prefix-21 exclusion, case 11111211112112215111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=13966146931. (D_21-10460353203)*n <= 13966146931 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13966146931. -/
theorem prefix21_excl_11111211112112215111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13966146931) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13966146931 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13966146931 R n hRn hbound
-- Prefix-21 exclusion, case 11111211112133113231 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=20788608371. (D_21-10460353203)*n <= 20788608371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20788608371. -/
theorem prefix21_excl_11111211112133113231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 20788608371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20788608371 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 20788608371 R n hRn hbound
-- Prefix-21 exclusion, case 11111211112211112131 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=12120243571. (D_21-10460353203)*n <= 12120243571 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12120243571. -/
theorem prefix21_excl_11111211112211112131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 12120243571) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12120243571 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 12120243571 R n hRn hbound
-- Prefix-21 exclusion, case 11111211112231121121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13776141683. (D_21-10460353203)*n <= 13776141683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13776141683. -/
theorem prefix21_excl_11111211112231121121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13776141683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13776141683 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13776141683 R n hRn hbound
-- Prefix-21 exclusion, case 11111211112311411222 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=16840506739. (D_21-10460353203)*n <= 16840506739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16840506739. -/
theorem prefix21_excl_11111211112311411222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 16840506739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16840506739 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 16840506739 R n hRn hbound
-- Prefix-21 exclusion, case 11111211113122321113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17707670899. (D_21-10460353203)*n <= 17707670899 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17707670899. -/
theorem prefix21_excl_11111211113122321113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17707670899) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17707670899 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17707670899 R n hRn hbound
-- Prefix-21 exclusion, case 11111211121113113211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12865619315. (D_21-10460353203)*n <= 12865619315 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12865619315. -/
theorem prefix21_excl_11111211121113113211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12865619315) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12865619315 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12865619315 R n hRn hbound
-- Prefix-21 exclusion, case 11111211122111421212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15219680627. (D_21-10460353203)*n <= 15219680627 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15219680627. -/
theorem prefix21_excl_11111211122111421212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15219680627) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15219680627 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15219680627 R n hRn hbound
-- Prefix-21 exclusion, case 11111211131112121112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=12974978419. (D_21-10460353203)*n <= 12974978419 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12974978419. -/
theorem prefix21_excl_11111211131112121112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 12974978419) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12974978419 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 12974978419 R n hRn hbound
-- Prefix-21 exclusion, case 11111211131131311222 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17627313523. (D_21-10460353203)*n <= 17627313523 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17627313523. -/
theorem prefix21_excl_11111211131131311222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17627313523) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17627313523 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17627313523 R n hRn hbound
-- Prefix-21 exclusion, case 11111211211111121111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(23+a)>=17179869184, S_21=11969802611. (D_21-10460353203)*n <= 11969802611 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>11969802611. -/
theorem prefix21_excl_11111211211111121111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 10460353203) * n <= 11969802611) := by
  have hD : (17179869184 : Nat) <= 2 ^ (23 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 23 + a)
  have hd : 6719515981 <= 2 ^ (23 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (23 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 11969802611 < (2 ^ (23 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (23 + a)) 11969802611 R n hRn hbound
-- Prefix-21 exclusion, case 11111211211112231231 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14212903283. (D_21-10460353203)*n <= 14212903283 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14212903283. -/
theorem prefix21_excl_11111211211112231231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14212903283) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14212903283 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14212903283 R n hRn hbound
-- Prefix-21 exclusion, case 11111211211134121113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18887881075. (D_21-10460353203)*n <= 18887881075 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18887881075. -/
theorem prefix21_excl_11111211211134121113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18887881075) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18887881075 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18887881075 R n hRn hbound
-- Prefix-21 exclusion, case 11111211211211111124 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12366999923. (D_21-10460353203)*n <= 12366999923 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12366999923. -/
theorem prefix21_excl_11111211211211111124 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12366999923) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12366999923 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12366999923 R n hRn hbound
-- Prefix-21 exclusion, case 11111211212122122113 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14733201779. (D_21-10460353203)*n <= 14733201779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14733201779. -/
theorem prefix21_excl_11111211212122122113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14733201779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14733201779 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14733201779 R n hRn hbound
-- Prefix-21 exclusion, case 11111211212221151111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20481921395. (D_21-10460353203)*n <= 20481921395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20481921395. -/
theorem prefix21_excl_11111211212221151111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20481921395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20481921395 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20481921395 R n hRn hbound
-- Prefix-21 exclusion, case 11111211213211113111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15414792563. (D_21-10460353203)*n <= 15414792563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15414792563. -/
theorem prefix21_excl_11111211213211113111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15414792563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15414792563 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15414792563 R n hRn hbound
-- Prefix-21 exclusion, case 11111211221121122112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13605888371. (D_21-10460353203)*n <= 13605888371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13605888371. -/
theorem prefix21_excl_11111211221121122112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13605888371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13605888371 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13605888371 R n hRn hbound
-- Prefix-21 exclusion, case 11111211222122211112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17017119091. (D_21-10460353203)*n <= 17017119091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17017119091. -/
theorem prefix21_excl_11111211222122211112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17017119091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17017119091 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17017119091 R n hRn hbound
-- Prefix-21 exclusion, case 11111211311114122211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18134219123. (D_21-10460353203)*n <= 18134219123 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18134219123. -/
theorem prefix21_excl_11111211311114122211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18134219123) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18134219123 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18134219123 R n hRn hbound
-- Prefix-21 exclusion, case 11111211311122112116 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=16300456307. (D_21-10460353203)*n <= 16300456307 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16300456307. -/
theorem prefix21_excl_11111211311122112116 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 16300456307) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16300456307 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 16300456307 R n hRn hbound
-- Prefix-21 exclusion, case 11111211311221111121 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=14532983155. (D_21-10460353203)*n <= 14532983155 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14532983155. -/
theorem prefix21_excl_11111211311221111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 14532983155) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14532983155 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 14532983155 R n hRn hbound
-- Prefix-21 exclusion, case 11111211321113311111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20231985523. (D_21-10460353203)*n <= 20231985523 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20231985523. -/
theorem prefix21_excl_11111211321113311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20231985523) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20231985523 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20231985523 R n hRn hbound
-- Prefix-21 exclusion, case 11111211411132111213 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21235583347. (D_21-10460353203)*n <= 21235583347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21235583347. -/
theorem prefix21_excl_11111211411132111213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21235583347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21235583347 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21235583347 R n hRn hbound
-- Prefix-21 exclusion, case 11111211411211122312 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19848120691. (D_21-10460353203)*n <= 19848120691 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19848120691. -/
theorem prefix21_excl_11111211411211122312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19848120691) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19848120691 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19848120691 R n hRn hbound
-- Prefix-21 exclusion, case 11111212111123222211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17150710643. (D_21-10460353203)*n <= 17150710643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17150710643. -/
theorem prefix21_excl_11111212111123222211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17150710643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17150710643 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17150710643 R n hRn hbound
-- Prefix-21 exclusion, case 11111212112111212111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=12972569459. (D_21-10460353203)*n <= 12972569459 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12972569459. -/
theorem prefix21_excl_11111212112111212111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 12972569459) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12972569459 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 12972569459 R n hRn hbound
-- Prefix-21 exclusion, case 11111212112212112124 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15209804659. (D_21-10460353203)*n <= 15209804659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15209804659. -/
theorem prefix21_excl_11111212112212112124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15209804659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15209804659 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15209804659 R n hRn hbound
-- Prefix-21 exclusion, case 11111212121132311213 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22292415347. (D_21-10460353203)*n <= 22292415347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22292415347. -/
theorem prefix21_excl_11111212121132311213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22292415347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22292415347 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22292415347 R n hRn hbound
-- Prefix-21 exclusion, case 11111212121311141113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18691179379. (D_21-10460353203)*n <= 18691179379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18691179379. -/
theorem prefix21_excl_11111212121311141113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18691179379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18691179379 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18691179379 R n hRn hbound
-- Prefix-21 exclusion, case 11111212211212151111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21072026483. (D_21-10460353203)*n <= 21072026483 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21072026483. -/
theorem prefix21_excl_11111212211212151111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21072026483) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21072026483 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21072026483 R n hRn hbound
-- Prefix-21 exclusion, case 11111212212111111442 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18197666675. (D_21-10460353203)*n <= 18197666675 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18197666675. -/
theorem prefix21_excl_11111212212111111442 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18197666675) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18197666675 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18197666675 R n hRn hbound
-- Prefix-21 exclusion, case 11111212213311221211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=32536320883. (D_21-10460353203)*n <= 32536320883 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32536320883. -/
theorem prefix21_excl_11111212213311221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 32536320883) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32536320883 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 32536320883 R n hRn hbound
-- Prefix-21 exclusion, case 11111212221212113113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19477986163. (D_21-10460353203)*n <= 19477986163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19477986163. -/
theorem prefix21_excl_11111212221212113113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19477986163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19477986163 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19477986163 R n hRn hbound
-- Prefix-21 exclusion, case 11111212222111113122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18024233843. (D_21-10460353203)*n <= 18024233843 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18024233843. -/
theorem prefix21_excl_11111212222111113122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18024233843) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18024233843 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18024233843 R n hRn hbound
-- Prefix-21 exclusion, case 11111212311111111111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=15426595699. (D_21-10460353203)*n <= 15426595699 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15426595699. -/
theorem prefix21_excl_11111212311111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 15426595699) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15426595699 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 15426595699 R n hRn hbound
-- Prefix-21 exclusion, case 11111212312311111124 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=27080895347. (D_21-10460353203)*n <= 27080895347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27080895347. -/
theorem prefix21_excl_11111212312311111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 27080895347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27080895347 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 27080895347 R n hRn hbound
-- Prefix-21 exclusion, case 11111212411311121111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=29054946163. (D_21-10460353203)*n <= 29054946163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29054946163. -/
theorem prefix21_excl_11111212411311121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 29054946163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29054946163 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 29054946163 R n hRn hbound
-- Prefix-21 exclusion, case 11111213111112211221 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=14756470643. (D_21-10460353203)*n <= 14756470643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14756470643. -/
theorem prefix21_excl_11111213111112211221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 14756470643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14756470643 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 14756470643 R n hRn hbound
-- Prefix-21 exclusion, case 11111213111311311331 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23726415731. (D_21-10460353203)*n <= 23726415731 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23726415731. -/
theorem prefix21_excl_11111213111311311331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23726415731) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23726415731 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23726415731 R n hRn hbound
-- Prefix-21 exclusion, case 11111213113131122121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26914496371. (D_21-10460353203)*n <= 26914496371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26914496371. -/
theorem prefix21_excl_11111213113131122121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26914496371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26914496371 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26914496371 R n hRn hbound
-- Prefix-21 exclusion, case 11111213114112112212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25527033715. (D_21-10460353203)*n <= 25527033715 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25527033715. -/
theorem prefix21_excl_11111213114112112212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25527033715) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25527033715 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25527033715 R n hRn hbound
-- Prefix-21 exclusion, case 11111213121121112311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17300537203. (D_21-10460353203)*n <= 17300537203 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17300537203. -/
theorem prefix21_excl_11111213121121112311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17300537203) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17300537203 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17300537203 R n hRn hbound
-- Prefix-21 exclusion, case 11111213121411112111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=25130450803. (D_21-10460353203)*n <= 25130450803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25130450803. -/
theorem prefix21_excl_11111213121411112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 25130450803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25130450803 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 25130450803 R n hRn hbound
-- Prefix-21 exclusion, case 11111213222211221111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=33997107059. (D_21-10460353203)*n <= 33997107059 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33997107059. -/
theorem prefix21_excl_11111213222211221111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 33997107059) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33997107059 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 33997107059 R n hRn hbound
-- Prefix-21 exclusion, case 11111214111121121212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18781075315. (D_21-10460353203)*n <= 18781075315 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18781075315. -/
theorem prefix21_excl_11111214111121121212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18781075315) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18781075315 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18781075315 R n hRn hbound
-- Prefix-21 exclusion, case 11111221111111113211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=12776662643. (D_21-10460353203)*n <= 12776662643 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12776662643. -/
theorem prefix21_excl_11111221111111113211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 12776662643) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12776662643 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 12776662643 R n hRn hbound
-- Prefix-21 exclusion, case 11111221111112111113 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=12754839155. (D_21-10460353203)*n <= 12754839155 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12754839155. -/
theorem prefix21_excl_11111221111112111113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 12754839155) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12754839155 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 12754839155 R n hRn hbound
-- Prefix-21 exclusion, case 11111221111121221134 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=14388094579. (D_21-10460353203)*n <= 14388094579 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14388094579. -/
theorem prefix21_excl_11111221111121221134 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 14388094579) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14388094579 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 14388094579 R n hRn hbound
-- Prefix-21 exclusion, case 11111221112112122112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13900940915. (D_21-10460353203)*n <= 13900940915 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13900940915. -/
theorem prefix21_excl_11111221112112122112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13900940915) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13900940915 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13900940915 R n hRn hbound
-- Prefix-21 exclusion, case 11111221121221211312 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16688584307. (D_21-10460353203)*n <= 16688584307 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16688584307. -/
theorem prefix21_excl_11111221121221211312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16688584307) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16688584307 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16688584307 R n hRn hbound
-- Prefix-21 exclusion, case 11111221131114211111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21313844851. (D_21-10460353203)*n <= 21313844851 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21313844851. -/
theorem prefix21_excl_11111221131114211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21313844851) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21313844851 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21313844851 R n hRn hbound
-- Prefix-21 exclusion, case 11111221132211111222 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20083242611. (D_21-10460353203)*n <= 20083242611 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20083242611. -/
theorem prefix21_excl_11111221132211111222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20083242611) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20083242611 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20083242611 R n hRn hbound
-- Prefix-21 exclusion, case 11111221211241111214 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22604377715. (D_21-10460353203)*n <= 22604377715 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22604377715. -/
theorem prefix21_excl_11111221211241111214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22604377715) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22604377715 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22604377715 R n hRn hbound
-- Prefix-21 exclusion, case 11111221212121111131 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15703486067. (D_21-10460353203)*n <= 15703486067 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15703486067. -/
theorem prefix21_excl_11111221212121111131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15703486067) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15703486067 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15703486067 R n hRn hbound
-- Prefix-21 exclusion, case 11111221221111122421 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19176574579. (D_21-10460353203)*n <= 19176574579 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19176574579. -/
theorem prefix21_excl_11111221221111122421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19176574579) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19176574579 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19176574579 R n hRn hbound
-- Prefix-21 exclusion, case 11111221311121114111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18569559667. (D_21-10460353203)*n <= 18569559667 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18569559667. -/
theorem prefix21_excl_11111221311121114111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18569559667) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18569559667 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18569559667 R n hRn hbound
-- Prefix-21 exclusion, case 11111221321111311111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20795473523. (D_21-10460353203)*n <= 20795473523 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20795473523. -/
theorem prefix21_excl_11111221321111311111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20795473523) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20795473523 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20795473523 R n hRn hbound
-- Prefix-21 exclusion, case 11111222122213121212 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=33708413555. (D_21-10460353203)*n <= 33708413555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33708413555. -/
theorem prefix21_excl_11111222122213121212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 33708413555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33708413555 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 33708413555 R n hRn hbound
-- Prefix-21 exclusion, case 11111222211311212213 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=25518916211. (D_21-10460353203)*n <= 25518916211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25518916211. -/
theorem prefix21_excl_11111222211311212213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 25518916211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25518916211 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 25518916211 R n hRn hbound
-- Prefix-21 exclusion, case 11111223111113211214 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22997781107. (D_21-10460353203)*n <= 22997781107 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22997781107. -/
theorem prefix21_excl_11111223111113211214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22997781107) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22997781107 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22997781107 R n hRn hbound
-- Prefix-21 exclusion, case 11111223113111111241 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25838996083. (D_21-10460353203)*n <= 25838996083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25838996083. -/
theorem prefix21_excl_11111223113111111241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25838996083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25838996083 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25838996083 R n hRn hbound
-- Prefix-21 exclusion, case 11111223121311111311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29787097715. (D_21-10460353203)*n <= 29787097715 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29787097715. -/
theorem prefix21_excl_11111223121311111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29787097715) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29787097715 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29787097715 R n hRn hbound
-- Prefix-21 exclusion, case 11111223212111112122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26739305075. (D_21-10460353203)*n <= 26739305075 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26739305075. -/
theorem prefix21_excl_11111223212111112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26739305075) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26739305075 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26739305075 R n hRn hbound
-- Prefix-21 exclusion, case 11111231111112231112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17115469939. (D_21-10460353203)*n <= 17115469939 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17115469939. -/
theorem prefix21_excl_11111231111112231112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17115469939) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17115469939 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17115469939 R n hRn hbound
-- Prefix-21 exclusion, case 11111231111121132221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17966061683. (D_21-10460353203)*n <= 17966061683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17966061683. -/
theorem prefix21_excl_11111231111121132221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17966061683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17966061683 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17966061683 R n hRn hbound
-- Prefix-21 exclusion, case 11111231111231212132 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23714781299. (D_21-10460353203)*n <= 23714781299 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23714781299. -/
theorem prefix21_excl_11111231111231212132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23714781299) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23714781299 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23714781299 R n hRn hbound
-- Prefix-21 exclusion, case 11111231121111213231 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20286978163. (D_21-10460353203)*n <= 20286978163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20286978163. -/
theorem prefix21_excl_11111231121111213231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20286978163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20286978163 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20286978163 R n hRn hbound
-- Prefix-21 exclusion, case 11111231211122112321 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22901188723. (D_21-10460353203)*n <= 22901188723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22901188723. -/
theorem prefix21_excl_11111231211122112321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22901188723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22901188723 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22901188723 R n hRn hbound
-- Prefix-21 exclusion, case 11111232111111222111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=19620032627. (D_21-10460353203)*n <= 19620032627 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19620032627. -/
theorem prefix21_excl_11111232111111222111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 19620032627) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19620032627 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 19620032627 R n hRn hbound
-- Prefix-21 exclusion, case 11111241111123111123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25121995891. (D_21-10460353203)*n <= 25121995891 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25121995891. -/
theorem prefix21_excl_11111241111123111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25121995891) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25121995891 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25121995891 R n hRn hbound
-- Prefix-21 exclusion, case 11111241121112231121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31911312499. (D_21-10460353203)*n <= 31911312499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31911312499. -/
theorem prefix21_excl_11111241121112231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31911312499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31911312499 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31911312499 R n hRn hbound
-- Prefix-21 exclusion, case 11111311111112112511 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14605427443. (D_21-10460353203)*n <= 14605427443 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14605427443. -/
theorem prefix21_excl_11111311111112112511 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14605427443) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14605427443 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14605427443 R n hRn hbound
-- Prefix-21 exclusion, case 11111311111121211111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=13587882739. (D_21-10460353203)*n <= 13587882739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13587882739. -/
theorem prefix21_excl_11111311111121211111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 13587882739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13587882739 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 13587882739 R n hRn hbound
-- Prefix-21 exclusion, case 11111311111131133221 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18743534323. (D_21-10460353203)*n <= 18743534323 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18743534323. -/
theorem prefix21_excl_11111311111131133221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18743534323) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18743534323 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18743534323 R n hRn hbound
-- Prefix-21 exclusion, case 11111311111313111141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16942916339. (D_21-10460353203)*n <= 16942916339 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16942916339. -/
theorem prefix21_excl_11111311111313111141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16942916339) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16942916339 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16942916339 R n hRn hbound
-- Prefix-21 exclusion, case 11111311112121241112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17810080499. (D_21-10460353203)*n <= 17810080499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17810080499. -/
theorem prefix21_excl_11111311112121241112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17810080499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17810080499 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17810080499 R n hRn hbound
-- Prefix-21 exclusion, case 11111311121111111311 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=14043697907. (D_21-10460353203)*n <= 14043697907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14043697907. -/
theorem prefix21_excl_11111311121111111311 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 14043697907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14043697907 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 14043697907 R n hRn hbound
-- Prefix-21 exclusion, case 11111311121122151112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22051476211. (D_21-10460353203)*n <= 22051476211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22051476211. -/
theorem prefix21_excl_11111311121122151112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22051476211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22051476211 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22051476211 R n hRn hbound
-- Prefix-21 exclusion, case 11111311122311211212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20944589555. (D_21-10460353203)*n <= 20944589555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20944589555. -/
theorem prefix21_excl_11111311122311211212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20944589555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20944589555 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20944589555 R n hRn hbound
-- Prefix-21 exclusion, case 11111311131113121124 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=20077425395. (D_21-10460353203)*n <= 20077425395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20077425395. -/
theorem prefix21_excl_11111311131113121124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 20077425395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20077425395 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 20077425395 R n hRn hbound
-- Prefix-21 exclusion, case 11111311211121211112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=15082367731. (D_21-10460353203)*n <= 15082367731 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15082367731. -/
theorem prefix21_excl_11111311211121211112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 15082367731) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15082367731 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 15082367731 R n hRn hbound
-- Prefix-21 exclusion, case 11111311221111111351 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18477026035. (D_21-10460353203)*n <= 18477026035 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18477026035. -/
theorem prefix21_excl_11111311221111111351 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18477026035) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18477026035 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18477026035 R n hRn hbound
-- Prefix-21 exclusion, case 11111311222311212112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=30668196595. (D_21-10460353203)*n <= 30668196595 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30668196595. -/
theorem prefix21_excl_11111311222311212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 30668196595) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30668196595 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 30668196595 R n hRn hbound
-- Prefix-21 exclusion, case 11111311311121211121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=18138446579. (D_21-10460353203)*n <= 18138446579 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18138446579. -/
theorem prefix21_excl_11111311311121211121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 18138446579) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18138446579 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 18138446579 R n hRn hbound
-- Prefix-21 exclusion, case 11111312111111113124 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15589273331. (D_21-10460353203)*n <= 15589273331 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15589273331. -/
theorem prefix21_excl_11111312111111113124 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15589273331) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15589273331 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15589273331 R n hRn hbound
-- Prefix-21 exclusion, case 11111312111122312311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22791745267. (D_21-10460353203)*n <= 22791745267 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22791745267. -/
theorem prefix21_excl_11111312111122312311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22791745267) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22791745267 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22791745267 R n hRn hbound
-- Prefix-21 exclusion, case 11111312121221221131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24352640755. (D_21-10460353203)*n <= 24352640755 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24352640755. -/
theorem prefix21_excl_11111312121221221131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24352640755) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24352640755 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24352640755 R n hRn hbound
-- Prefix-21 exclusion, case 11111312123112111122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=24732651251. (D_21-10460353203)*n <= 24732651251 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24732651251. -/
theorem prefix21_excl_11111312123112111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 24732651251) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24732651251 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 24732651251 R n hRn hbound
-- Prefix-21 exclusion, case 11111321121111311223 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19587429619. (D_21-10460353203)*n <= 19587429619 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19587429619. -/
theorem prefix21_excl_11111321121111311223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19587429619) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19587429619 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19587429619 R n hRn hbound
-- Prefix-21 exclusion, case 11111322111111411111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=21336403187. (D_21-10460353203)*n <= 21336403187 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21336403187. -/
theorem prefix21_excl_11111322111111411111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 21336403187) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21336403187 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 21336403187 R n hRn hbound
-- Prefix-21 exclusion, case 11111322121211311222 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=32152251635. (D_21-10460353203)*n <= 32152251635 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32152251635. -/
theorem prefix21_excl_11111322121211311222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 32152251635) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32152251635 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 32152251635 R n hRn hbound
-- Prefix-21 exclusion, case 11111331111122112213 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24422447347. (D_21-10460353203)*n <= 24422447347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24422447347. -/
theorem prefix21_excl_11111331111122112213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24422447347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24422447347 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24422447347 R n hRn hbound
-- Prefix-21 exclusion, case 11111411111111222232 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19402362355. (D_21-10460353203)*n <= 19402362355 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19402362355. -/
theorem prefix21_excl_11111411111111222232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19402362355) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19402362355 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19402362355 R n hRn hbound
-- Prefix-21 exclusion, case 11111411111212211341 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24391060979. (D_21-10460353203)*n <= 24391060979 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24391060979. -/
theorem prefix21_excl_11111411111212211341 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24391060979) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24391060979 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24391060979 R n hRn hbound
-- Prefix-21 exclusion, case 11111411132112111313 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=30660079091. (D_21-10460353203)*n <= 30660079091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30660079091. -/
theorem prefix21_excl_11111411132112111313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 30660079091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30660079091 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 30660079091 R n hRn hbound
-- Prefix-21 exclusion, case 11111412111111321311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23963837939. (D_21-10460353203)*n <= 23963837939 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23963837939. -/
theorem prefix21_excl_11111412111111321311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23963837939) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23963837939 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23963837939 R n hRn hbound
-- Prefix-21 exclusion, case 11111412112111231121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26045031923. (D_21-10460353203)*n <= 26045031923 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26045031923. -/
theorem prefix21_excl_11111412112111231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26045031923) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26045031923 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26045031923 R n hRn hbound
-- Prefix-21 exclusion, case 11111412121211111311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=26458187251. (D_21-10460353203)*n <= 26458187251 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26458187251. -/
theorem prefix21_excl_11111412121211111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 26458187251) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26458187251 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 26458187251 R n hRn hbound
-- Prefix-21 exclusion, case 11112111111111112435 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=14255078099. (D_21-10460353203)*n <= 14255078099 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14255078099. -/
theorem prefix21_excl_11112111111111112435 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 14255078099) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14255078099 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 14255078099 R n hRn hbound
-- Prefix-21 exclusion, case 11112111111112112511 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12532890323. (D_21-10460353203)*n <= 12532890323 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12532890323. -/
theorem prefix21_excl_11112111111112112511 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12532890323) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12532890323 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12532890323 R n hRn hbound
-- Prefix-21 exclusion, case 11112111111121211111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(23+a)>=17179869184, S_21=12024117971. (D_21-10460353203)*n <= 12024117971 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12024117971. -/
theorem prefix21_excl_11112111111121211111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 10460353203) * n <= 12024117971) := by
  have hD : (17179869184 : Nat) <= 2 ^ (23 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 23 + a)
  have hd : 6719515981 <= 2 ^ (23 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (23 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12024117971 < (2 ^ (23 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (23 + a)) 12024117971 R n hRn hbound
-- Prefix-21 exclusion, case 11112111111131133221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14601943763. (D_21-10460353203)*n <= 14601943763 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14601943763. -/
theorem prefix21_excl_11112111111131133221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14601943763) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14601943763 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14601943763 R n hRn hbound
-- Prefix-21 exclusion, case 11112111111221211411 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12929473235. (D_21-10460353203)*n <= 12929473235 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12929473235. -/
theorem prefix21_excl_11112111111221211411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12929473235) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12929473235 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12929473235 R n hRn hbound
-- Prefix-21 exclusion, case 11112111111313111141 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=13701634771. (D_21-10460353203)*n <= 13701634771 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13701634771. -/
theorem prefix21_excl_11112111111313111141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13701634771) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13701634771 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13701634771 R n hRn hbound
-- Prefix-21 exclusion, case 11112111112112111611 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=13441485523. (D_21-10460353203)*n <= 13441485523 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13441485523. -/
theorem prefix21_excl_11112111112112111611 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13441485523) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13441485523 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13441485523 R n hRn hbound
-- Prefix-21 exclusion, case 11112111112121241112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14135216851. (D_21-10460353203)*n <= 14135216851 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14135216851. -/
theorem prefix21_excl_11112111112121241112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14135216851) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14135216851 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14135216851 R n hRn hbound
-- Prefix-21 exclusion, case 11112111112131113213 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=13821496019. (D_21-10460353203)*n <= 13821496019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13821496019. -/
theorem prefix21_excl_11112111112131113213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 13821496019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13821496019 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 13821496019 R n hRn hbound
-- Prefix-21 exclusion, case 11112111113112131121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13648063187. (D_21-10460353203)*n <= 13648063187 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13648063187. -/
theorem prefix21_excl_11112111113112131121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13648063187) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13648063187 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13648063187 R n hRn hbound
-- Prefix-21 exclusion, case 11112111114121114311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20057369299. (D_21-10460353203)*n <= 20057369299 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20057369299. -/
theorem prefix21_excl_11112111114121114311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20057369299) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20057369299 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20057369299 R n hRn hbound
-- Prefix-21 exclusion, case 11112111121111111311 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=12252025555. (D_21-10460353203)*n <= 12252025555 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12252025555. -/
theorem prefix21_excl_11112111121111111311 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 12252025555) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12252025555 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 12252025555 R n hRn hbound
-- Prefix-21 exclusion, case 11112111121114211221 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14488441555. (D_21-10460353203)*n <= 14488441555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14488441555. -/
theorem prefix21_excl_11112111121114211221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14488441555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14488441555 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14488441555 R n hRn hbound
-- Prefix-21 exclusion, case 11112111121122151112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16255914707. (D_21-10460353203)*n <= 16255914707 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16255914707. -/
theorem prefix21_excl_11112111121122151112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16255914707) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16255914707 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16255914707 R n hRn hbound
-- Prefix-21 exclusion, case 11112111121221121121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=13224694483. (D_21-10460353203)*n <= 13224694483 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13224694483. -/
theorem prefix21_excl_11112111121221121121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 13224694483) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13224694483 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 13224694483 R n hRn hbound
-- Prefix-21 exclusion, case 11112111121513111212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25192714963. (D_21-10460353203)*n <= 25192714963 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25192714963. -/
theorem prefix21_excl_11112111121513111212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25192714963) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25192714963 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25192714963 R n hRn hbound
-- Prefix-21 exclusion, case 11112111122211111211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=13375484627. (D_21-10460353203)*n <= 13375484627 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13375484627. -/
theorem prefix21_excl_11112111122211111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 13375484627) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13375484627 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 13375484627 R n hRn hbound
-- Prefix-21 exclusion, case 11112111122311211212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15702471379. (D_21-10460353203)*n <= 15702471379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15702471379. -/
theorem prefix21_excl_11112111122311211212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15702471379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15702471379 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15702471379 R n hRn hbound
-- Prefix-21 exclusion, case 11112111123221114111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20344304339. (D_21-10460353203)*n <= 20344304339 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20344304339. -/
theorem prefix21_excl_11112111123221114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20344304339) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20344304339 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20344304339 R n hRn hbound
-- Prefix-21 exclusion, case 11112111131113121124 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15268889299. (D_21-10460353203)*n <= 15268889299 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15268889299. -/
theorem prefix21_excl_11112111131113121124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15268889299) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15268889299 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15268889299 R n hRn hbound
-- Prefix-21 exclusion, case 11112111131223211131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22405071571. (D_21-10460353203)*n <= 22405071571 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22405071571. -/
theorem prefix21_excl_11112111131223211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22405071571) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22405071571 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22405071571 R n hRn hbound
-- Prefix-21 exclusion, case 11112111141131111212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17276084947. (D_21-10460353203)*n <= 17276084947 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17276084947. -/
theorem prefix21_excl_11112111141131111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17276084947) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17276084947 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17276084947 R n hRn hbound
-- Prefix-21 exclusion, case 11112111211112112312 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=12882935507. (D_21-10460353203)*n <= 12882935507 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12882935507. -/
theorem prefix21_excl_11112111211112112312 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 12882935507) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12882935507 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 12882935507 R n hRn hbound
-- Prefix-21 exclusion, case 11112111211121211112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(25+a)>=17179869184, S_21=12771360467. (D_21-10460353203)*n <= 12771360467 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12771360467. -/
theorem prefix21_excl_11112111211121211112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 12771360467) := by
  have hD : (17179869184 : Nat) <= 2 ^ (25 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 25 + a)
  have hd : 6719515981 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12771360467 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 12771360467 R n hRn hbound
-- Prefix-21 exclusion, case 11112111211131132114 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15141994195. (D_21-10460353203)*n <= 15141994195 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15141994195. -/
theorem prefix21_excl_11112111211131132114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15141994195) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15141994195 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15141994195 R n hRn hbound
-- Prefix-21 exclusion, case 11112111211313111321 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16562601683. (D_21-10460353203)*n <= 16562601683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16562601683. -/
theorem prefix21_excl_11112111211313111321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16562601683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16562601683 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16562601683 R n hRn hbound
-- Prefix-21 exclusion, case 11112111212112111311 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=13357948627. (D_21-10460353203)*n <= 13357948627 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13357948627. -/
theorem prefix21_excl_11112111212112111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 13357948627) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13357948627 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 13357948627 R n hRn hbound
-- Prefix-21 exclusion, case 11112111212121251211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22798474963. (D_21-10460353203)*n <= 22798474963 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22798474963. -/
theorem prefix21_excl_11112111212121251211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22798474963) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22798474963 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22798474963 R n hRn hbound
-- Prefix-21 exclusion, case 11112111214121112211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18536652499. (D_21-10460353203)*n <= 18536652499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18536652499. -/
theorem prefix21_excl_11112111214121112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18536652499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18536652499 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18536652499 R n hRn hbound
-- Prefix-21 exclusion, case 11112111221111111351 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14468689619. (D_21-10460353203)*n <= 14468689619 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14468689619. -/
theorem prefix21_excl_11112111221111111351 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14468689619) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14468689619 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14468689619 R n hRn hbound
-- Prefix-21 exclusion, case 11112111222311212112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20564274899. (D_21-10460353203)*n <= 20564274899 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20564274899. -/
theorem prefix21_excl_11112111222311212112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20564274899) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20564274899 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20564274899 R n hRn hbound
-- Prefix-21 exclusion, case 11112111311112112252 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=17609557715. (D_21-10460353203)*n <= 17609557715 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17609557715. -/
theorem prefix21_excl_11112111311112112252 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 17609557715) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17609557715 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 17609557715 R n hRn hbound
-- Prefix-21 exclusion, case 11112111311121211121 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=14299399891. (D_21-10460353203)*n <= 14299399891 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14299399891. -/
theorem prefix21_excl_11112111311121211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 14299399891) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14299399891 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 14299399891 R n hRn hbound
-- Prefix-21 exclusion, case 11112111421111111211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=18641868499. (D_21-10460353203)*n <= 18641868499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18641868499. -/
theorem prefix21_excl_11112111421111111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 18641868499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18641868499 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 18641868499 R n hRn hbound
-- Prefix-21 exclusion, case 11112112111111113124 with a21>=6 (run 718): P_21=10460353203, D_21=2^(28+a)>=17179869184, S_21=13024813267. (D_21-10460353203)*n <= 13024813267 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13024813267. -/
theorem prefix21_excl_11112112111111113124 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 13024813267) := by
  have hD : (17179869184 : Nat) <= 2 ^ (28 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 28 + a)
  have hd : 6719515981 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13024813267 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 13024813267 R n hRn hbound
-- Prefix-21 exclusion, case 11112112111122312311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16626049235. (D_21-10460353203)*n <= 16626049235 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16626049235. -/
theorem prefix21_excl_11112112111122312311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16626049235) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16626049235 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16626049235 R n hRn hbound
-- Prefix-21 exclusion, case 11112112111341211131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24175386835. (D_21-10460353203)*n <= 24175386835 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24175386835. -/
theorem prefix21_excl_11112112111341211131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24175386835) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24175386835 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24175386835 R n hRn hbound
-- Prefix-21 exclusion, case 11112112112131311111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=16452616403. (D_21-10460353203)*n <= 16452616403 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16452616403. -/
theorem prefix21_excl_11112112112131311111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 16452616403) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16452616403 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 16452616403 R n hRn hbound
-- Prefix-21 exclusion, case 11112112112211211141 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14685143251. (D_21-10460353203)*n <= 14685143251 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14685143251. -/
theorem prefix21_excl_11112112112211211141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14685143251) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14685143251 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14685143251 R n hRn hbound
-- Prefix-21 exclusion, case 11112112121221221131 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17406496979. (D_21-10460353203)*n <= 17406496979 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17406496979. -/
theorem prefix21_excl_11112112121221221131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17406496979) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17406496979 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17406496979 R n hRn hbound
-- Prefix-21 exclusion, case 11112112123112111122 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17596502227. (D_21-10460353203)*n <= 17596502227 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17596502227. -/
theorem prefix21_excl_11112112123112111122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17596502227) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17596502227 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17596502227 R n hRn hbound
-- Prefix-21 exclusion, case 11112112131141112112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21941186771. (D_21-10460353203)*n <= 21941186771 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21941186771. -/
theorem prefix21_excl_11112112131141112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21941186771) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21941186771 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21941186771 R n hRn hbound
-- Prefix-21 exclusion, case 11112112211131212151 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=21241096403. (D_21-10460353203)*n <= 21241096403 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21241096403. -/
theorem prefix21_excl_11112112211131212151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 21241096403) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21241096403 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 21241096403 R n hRn hbound
-- Prefix-21 exclusion, case 11112112211211221124 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=16252397779. (D_21-10460353203)*n <= 16252397779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16252397779. -/
theorem prefix21_excl_11112112211211221124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 16252397779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16252397779 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 16252397779 R n hRn hbound
-- Prefix-21 exclusion, case 11112113111331131111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26422979795. (D_21-10460353203)*n <= 26422979795 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26422979795. -/
theorem prefix21_excl_11112113111331131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26422979795) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26422979795 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26422979795 R n hRn hbound
-- Prefix-21 exclusion, case 11112113112211111214 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17106169043. (D_21-10460353203)*n <= 17106169043 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17106169043. -/
theorem prefix21_excl_11112113112211111214 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17106169043) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17106169043 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17106169043 R n hRn hbound
-- Prefix-21 exclusion, case 11112113211133111111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=25386237139. (D_21-10460353203)*n <= 25386237139 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25386237139. -/
theorem prefix21_excl_11112113211133111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 25386237139) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25386237139 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 25386237139 R n hRn hbound
-- Prefix-21 exclusion, case 11112113211211112111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17958976723. (D_21-10460353203)*n <= 17958976723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17958976723. -/
theorem prefix21_excl_11112113211211112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17958976723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17958976723 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17958976723 R n hRn hbound
-- Prefix-21 exclusion, case 11112114112212212211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31611897043. (D_21-10460353203)*n <= 31611897043 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31611897043. -/
theorem prefix21_excl_11112114112212212211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31611897043) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31611897043 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31611897043 R n hRn hbound
-- Prefix-21 exclusion, case 11112121111232222111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21032760275. (D_21-10460353203)*n <= 21032760275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21032760275. -/
theorem prefix21_excl_11112121111232222111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21032760275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21032760275 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21032760275 R n hRn hbound
-- Prefix-21 exclusion, case 11112121111311132311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17117803475. (D_21-10460353203)*n <= 17117803475 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17117803475. -/
theorem prefix21_excl_11112121111311132311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17117803475) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17117803475 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17117803475 R n hRn hbound
-- Prefix-21 exclusion, case 11112121114111211111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17078588371. (D_21-10460353203)*n <= 17078588371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17078588371. -/
theorem prefix21_excl_11112121114111211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17078588371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17078588371 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17078588371 R n hRn hbound
-- Prefix-21 exclusion, case 11112121121111311223 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15023891411. (D_21-10460353203)*n <= 15023891411 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15023891411. -/
theorem prefix21_excl_11112121121111311223 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15023891411) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15023891411 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15023891411 R n hRn hbound
-- Prefix-21 exclusion, case 11112121121121311321 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16857654227. (D_21-10460353203)*n <= 16857654227 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16857654227. -/
theorem prefix21_excl_11112121121121311321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16857654227) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16857654227 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16857654227 R n hRn hbound
-- Prefix-21 exclusion, case 11112121122121121241 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18658272211. (D_21-10460353203)*n <= 18658272211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18658272211. -/
theorem prefix21_excl_11112121122121121241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18658272211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18658272211 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18658272211 R n hRn hbound
-- Prefix-21 exclusion, case 11112121131211141231 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24861000659. (D_21-10460353203)*n <= 24861000659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24861000659. -/
theorem prefix21_excl_11112121131211141231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24861000659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24861000659 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24861000659 R n hRn hbound
-- Prefix-21 exclusion, case 11112121211113111111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=14943534035. (D_21-10460353203)*n <= 14943534035 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14943534035. -/
theorem prefix21_excl_11112121211113111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 14943534035) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14943534035 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 14943534035 R n hRn hbound
-- Prefix-21 exclusion, case 11112121213111411132 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24954076115. (D_21-10460353203)*n <= 24954076115 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24954076115. -/
theorem prefix21_excl_11112121213111411132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24954076115) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24954076115 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24954076115 R n hRn hbound
-- Prefix-21 exclusion, case 11112121312111312112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21646134227. (D_21-10460353203)*n <= 21646134227 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21646134227. -/
theorem prefix21_excl_11112121312111312112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21646134227) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21646134227 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21646134227 R n hRn hbound
-- Prefix-21 exclusion, case 11112122111111411111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=15898378195. (D_21-10460353203)*n <= 15898378195 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15898378195. -/
theorem prefix21_excl_11112122111111411111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 15898378195) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15898378195 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 15898378195 R n hRn hbound
-- Prefix-21 exclusion, case 11112122111121241122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19745406931. (D_21-10460353203)*n <= 19745406931 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19745406931. -/
theorem prefix21_excl_11112122111121241122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19745406931) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19745406931 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19745406931 R n hRn hbound
-- Prefix-21 exclusion, case 11112122121111114421 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24213807059. (D_21-10460353203)*n <= 24213807059 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24213807059. -/
theorem prefix21_excl_11112122121111114421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24213807059) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24213807059 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24213807059 R n hRn hbound
-- Prefix-21 exclusion, case 11112122121211311222 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21306302419. (D_21-10460353203)*n <= 21306302419 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21306302419. -/
theorem prefix21_excl_11112122121211311222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21306302419) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21306302419 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21306302419 R n hRn hbound
-- Prefix-21 exclusion, case 11112122221111131222 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22879915987. (D_21-10460353203)*n <= 22879915987 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22879915987. -/
theorem prefix21_excl_11112122221111131222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22879915987) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22879915987 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22879915987 R n hRn hbound
-- Prefix-21 exclusion, case 11112123111111111115 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18178152403. (D_21-10460353203)*n <= 18178152403 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18178152403. -/
theorem prefix21_excl_11112123111111111115 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18178152403) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18178152403 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18178152403 R n hRn hbound
-- Prefix-21 exclusion, case 11112131111122112213 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17441400275. (D_21-10460353203)*n <= 17441400275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17441400275. -/
theorem prefix21_excl_11112131111122112213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17441400275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17441400275 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17441400275 R n hRn hbound
-- Prefix-21 exclusion, case 11112131111221111111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=16948995539. (D_21-10460353203)*n <= 16948995539 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16948995539. -/
theorem prefix21_excl_11112131111221111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 16948995539) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16948995539 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 16948995539 R n hRn hbound
-- Prefix-21 exclusion, case 11112131112132211213 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=26758211027. (D_21-10460353203)*n <= 26758211027 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26758211027. -/
theorem prefix21_excl_11112131112132211213 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 26758211027) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26758211027 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 26758211027 R n hRn hbound
-- Prefix-21 exclusion, case 11112131131311221211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=36215309779. (D_21-10460353203)*n <= 36215309779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>36215309779. -/
theorem prefix21_excl_11112131131311221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 36215309779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 36215309779 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 36215309779 R n hRn hbound
-- Prefix-21 exclusion, case 11112132111113112121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21242854867. (D_21-10460353203)*n <= 21242854867 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21242854867. -/
theorem prefix21_excl_11112132111113112121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21242854867) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21242854867 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21242854867 R n hRn hbound
-- Prefix-21 exclusion, case 11112141111312112212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=29206022611. (D_21-10460353203)*n <= 29206022611 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29206022611. -/
theorem prefix21_excl_11112141111312112212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 29206022611) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29206022611 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 29206022611 R n hRn hbound
-- Prefix-21 exclusion, case 11112211111111222232 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=14931357779. (D_21-10460353203)*n <= 14931357779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14931357779. -/
theorem prefix21_excl_11112211111111222232 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 14931357779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14931357779 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 14931357779 R n hRn hbound
-- Prefix-21 exclusion, case 11112211111112311211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=14483419219. (D_21-10460353203)*n <= 14483419219 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14483419219. -/
theorem prefix21_excl_11112211111112311211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 14483419219) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14483419219 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 14483419219 R n hRn hbound
-- Prefix-21 exclusion, case 11112211111121111132 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=13969190995. (D_21-10460353203)*n <= 13969190995 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13969190995. -/
theorem prefix21_excl_11112211111121111132 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 13969190995) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13969190995 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 13969190995 R n hRn hbound
-- Prefix-21 exclusion, case 11112211111212211341 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17425707091. (D_21-10460353203)*n <= 17425707091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17425707091. -/
theorem prefix21_excl_11112211111212211341 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17425707091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17425707091 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17425707091 R n hRn hbound
-- Prefix-21 exclusion, case 11112211112123131311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22654128211. (D_21-10460353203)*n <= 22654128211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22654128211. -/
theorem prefix21_excl_11112211112123131311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22654128211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22654128211 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22654128211 R n hRn hbound
-- Prefix-21 exclusion, case 11112211112222111212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17128558675. (D_21-10460353203)*n <= 17128558675 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17128558675. -/
theorem prefix21_excl_11112211112222111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17128558675) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17128558675 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17128558675 R n hRn hbound
-- Prefix-21 exclusion, case 11112211121421111112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=22220546131. (D_21-10460353203)*n <= 22220546131 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22220546131. -/
theorem prefix21_excl_11112211121421111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 22220546131) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22220546131 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 22220546131 R n hRn hbound
-- Prefix-21 exclusion, case 11112211132112111313 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20560216147. (D_21-10460353203)*n <= 20560216147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20560216147. -/
theorem prefix21_excl_11112211132112111313 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20560216147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20560216147 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20560216147 R n hRn hbound
-- Prefix-21 exclusion, case 11112211311142111111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=27009026131. (D_21-10460353203)*n <= 27009026131 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27009026131. -/
theorem prefix21_excl_11112211311142111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 27009026131) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27009026131 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 27009026131 R n hRn hbound
-- Prefix-21 exclusion, case 11112212111111321311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17212095571. (D_21-10460353203)*n <= 17212095571 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17212095571. -/
theorem prefix21_excl_11112212111111321311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17212095571) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17212095571 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17212095571 R n hRn hbound
-- Prefix-21 exclusion, case 11112212112111231121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18252692563. (D_21-10460353203)*n <= 18252692563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18252692563. -/
theorem prefix21_excl_11112212112111231121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18252692563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18252692563 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18252692563 R n hRn hbound
-- Prefix-21 exclusion, case 11112212112411112141 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=30823873619. (D_21-10460353203)*n <= 30823873619 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30823873619. -/
theorem prefix21_excl_11112212112411112141 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 30823873619) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30823873619 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 30823873619 R n hRn hbound
-- Prefix-21 exclusion, case 11112212121211111311 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=18459270227. (D_21-10460353203)*n <= 18459270227 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18459270227. -/
theorem prefix21_excl_11112212121211111311 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 18459270227) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18459270227 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 18459270227 R n hRn hbound
-- Prefix-21 exclusion, case 11112212132122111121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=31691037779. (D_21-10460353203)*n <= 31691037779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31691037779. -/
theorem prefix21_excl_11112212132122111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 31691037779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31691037779 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 31691037779 R n hRn hbound
-- Prefix-21 exclusion, case 11112212211111224211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24608427091. (D_21-10460353203)*n <= 24608427091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24608427091. -/
theorem prefix21_excl_11112212211111224211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24608427091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24608427091 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24608427091 R n hRn hbound
-- Prefix-21 exclusion, case 11112213111211141112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23161033811. (D_21-10460353203)*n <= 23161033811 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23161033811. -/
theorem prefix21_excl_11112213111211141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23161033811) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23161033811 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23161033811 R n hRn hbound
-- Prefix-21 exclusion, case 11112213211113111111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=26097251411. (D_21-10460353203)*n <= 26097251411 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26097251411. -/
theorem prefix21_excl_11112213211113111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 26097251411) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26097251411 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 26097251411 R n hRn hbound
-- Prefix-21 exclusion, case 11112221111122214112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22110560851. (D_21-10460353203)*n <= 22110560851 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22110560851. -/
theorem prefix21_excl_11112221111122214112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22110560851) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22110560851 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22110560851 R n hRn hbound
-- Prefix-21 exclusion, case 11112221112131121111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20421517907. (D_21-10460353203)*n <= 20421517907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20421517907. -/
theorem prefix21_excl_11112221112131121111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20421517907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20421517907 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20421517907 R n hRn hbound
-- Prefix-21 exclusion, case 11112221121114121112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23357735507. (D_21-10460353203)*n <= 23357735507 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23357735507. -/
theorem prefix21_excl_11112221121114121112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23357735507) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23357735507 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23357735507 R n hRn hbound
-- Prefix-21 exclusion, case 11112221122211131211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=25885229651. (D_21-10460353203)*n <= 25885229651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25885229651. -/
theorem prefix21_excl_11112221122211131211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 25885229651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25885229651 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 25885229651 R n hRn hbound
-- Prefix-21 exclusion, case 11112222113112122131 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=35195681363. (D_21-10460353203)*n <= 35195681363 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35195681363. -/
theorem prefix21_excl_11112222113112122131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 35195681363) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35195681363 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 35195681363 R n hRn hbound
-- Prefix-21 exclusion, case 11112222212112112111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=30727281235. (D_21-10460353203)*n <= 30727281235 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30727281235. -/
theorem prefix21_excl_11112222212112112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 30727281235) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30727281235 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 30727281235 R n hRn hbound
-- Prefix-21 exclusion, case 11112311111111113111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=17535523667. (D_21-10460353203)*n <= 17535523667 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17535523667. -/
theorem prefix21_excl_11112311111111113111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 17535523667) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17535523667 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 17535523667 R n hRn hbound
-- Prefix-21 exclusion, case 11112311111211322212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22792657747. (D_21-10460353203)*n <= 22792657747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22792657747. -/
theorem prefix21_excl_11112311111211322212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22792657747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22792657747 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22792657747 R n hRn hbound
-- Prefix-21 exclusion, case 11112311112112121221 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19918297939. (D_21-10460353203)*n <= 19918297939 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19918297939. -/
theorem prefix21_excl_11112311112112121221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19918297939) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19918297939 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19918297939 R n hRn hbound
-- Prefix-21 exclusion, case 11112311122131121131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=29408541523. (D_21-10460353203)*n <= 29408541523 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29408541523. -/
theorem prefix21_excl_11112311122131121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 29408541523) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29408541523 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 29408541523 R n hRn hbound
-- Prefix-21 exclusion, case 11112311123112113122 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=32316046163. (D_21-10460353203)*n <= 32316046163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32316046163. -/
theorem prefix21_excl_11112311123112113122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 32316046163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32316046163 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 32316046163 R n hRn hbound
-- Prefix-21 exclusion, case 11112311211112132311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26274032467. (D_21-10460353203)*n <= 26274032467 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26274032467. -/
theorem prefix21_excl_11112311211112132311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26274032467) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26274032467 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26274032467 R n hRn hbound
-- Prefix-21 exclusion, case 11112311211312212221 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=35623988051. (D_21-10460353203)*n <= 35623988051 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35623988051. -/
theorem prefix21_excl_11112311211312212221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 35623988051) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35623988051 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 35623988051 R n hRn hbound
-- Prefix-21 exclusion, case 11112312111221123211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=30195348307. (D_21-10460353203)*n <= 30195348307 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30195348307. -/
theorem prefix21_excl_11112312111221123211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 30195348307) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30195348307 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 30195348307 R n hRn hbound
-- Prefix-21 exclusion, case 11112321111112221115 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=26347355987. (D_21-10460353203)*n <= 26347355987 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26347355987. -/
theorem prefix21_excl_11112321111112221115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 26347355987) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26347355987 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 26347355987 R n hRn hbound
-- Prefix-21 exclusion, case 11112321111311211111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=27375812435. (D_21-10460353203)*n <= 27375812435 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27375812435. -/
theorem prefix21_excl_11112321111311211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 27375812435) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27375812435 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 27375812435 R n hRn hbound
-- Prefix-21 exclusion, case 11112321112221112111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=31022333779. (D_21-10460353203)*n <= 31022333779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31022333779. -/
theorem prefix21_excl_11112321112221112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 31022333779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31022333779 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 31022333779 R n hRn hbound
-- Prefix-21 exclusion, case 11113111111111215121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16029518611. (D_21-10460353203)*n <= 16029518611 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16029518611. -/
theorem prefix21_excl_11113111111111215121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16029518611) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16029518611 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16029518611 R n hRn hbound
-- Prefix-21 exclusion, case 11113111111121125111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16946400019. (D_21-10460353203)*n <= 16946400019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16946400019. -/
theorem prefix21_excl_11113111111121125111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16946400019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16946400019 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16946400019 R n hRn hbound
-- Prefix-21 exclusion, case 11113111111143212111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=24239442707. (D_21-10460353203)*n <= 24239442707 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24239442707. -/
theorem prefix21_excl_11113111111143212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 24239442707) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24239442707 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 24239442707 R n hRn hbound
-- Prefix-21 exclusion, case 11113111111212111111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=15168424723. (D_21-10460353203)*n <= 15168424723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15168424723. -/
theorem prefix21_excl_11113111111212111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 15168424723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15168424723 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 15168424723 R n hRn hbound
-- Prefix-21 exclusion, case 11113111112111112211 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=15207639827. (D_21-10460353203)*n <= 15207639827 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15207639827. -/
theorem prefix21_excl_11113111112111112211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 15207639827) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15207639827 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 15207639827 R n hRn hbound
-- Prefix-21 exclusion, case 11113111121141113211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21104933651. (D_21-10460353203)*n <= 21104933651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21104933651. -/
theorem prefix21_excl_11113111121141113211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21104933651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21104933651 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21104933651 R n hRn hbound
-- Prefix-21 exclusion, case 11113111121212411123 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23632427795. (D_21-10460353203)*n <= 23632427795 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23632427795. -/
theorem prefix21_excl_11113111121212411123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23632427795) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23632427795 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23632427795 R n hRn hbound
-- Prefix-21 exclusion, case 11113111122111131412 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19684326163. (D_21-10460353203)*n <= 19684326163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19684326163. -/
theorem prefix21_excl_11113111122111131412 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19684326163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19684326163 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19684326163 R n hRn hbound
-- Prefix-21 exclusion, case 11113111211111113113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15969587987. (D_21-10460353203)*n <= 15969587987 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15969587987. -/
theorem prefix21_excl_11113111211111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15969587987) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15969587987 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15969587987 R n hRn hbound
-- Prefix-21 exclusion, case 11113111211211323112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22032028435. (D_21-10460353203)*n <= 22032028435 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22032028435. -/
theorem prefix21_excl_11113111211211323112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22032028435) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22032028435 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22032028435 R n hRn hbound
-- Prefix-21 exclusion, case 11113111212312122221 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=31728849683. (D_21-10460353203)*n <= 31728849683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31728849683. -/
theorem prefix21_excl_11113111212312122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 31728849683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31728849683 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 31728849683 R n hRn hbound
-- Prefix-21 exclusion, case 11113111223112112122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27260449555. (D_21-10460353203)*n <= 27260449555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27260449555. -/
theorem prefix21_excl_11113111223112112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27260449555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27260449555 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27260449555 R n hRn hbound
-- Prefix-21 exclusion, case 11113111311312211114 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=28420907795. (D_21-10460353203)*n <= 28420907795 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28420907795. -/
theorem prefix21_excl_11113111311312211114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 28420907795) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28420907795 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 28420907795 R n hRn hbound
-- Prefix-21 exclusion, case 11113112111212111124 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17930245907. (D_21-10460353203)*n <= 17930245907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17930245907. -/
theorem prefix21_excl_11113112111212111124 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17930245907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17930245907 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17930245907 R n hRn hbound
-- Prefix-21 exclusion, case 11113112112111112431 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20424595219. (D_21-10460353203)*n <= 20424595219 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20424595219. -/
theorem prefix21_excl_11113112112111112431 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20424595219) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20424595219 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20424595219 R n hRn hbound
-- Prefix-21 exclusion, case 11113112122111133211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26693613331. (D_21-10460353203)*n <= 26693613331 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26693613331. -/
theorem prefix21_excl_11113112122111133211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26693613331) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26693613331 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26693613331 R n hRn hbound
-- Prefix-21 exclusion, case 11113112132111211211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=26346747667. (D_21-10460353203)*n <= 26346747667 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26346747667. -/
theorem prefix21_excl_11113112132111211211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 26346747667) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26346747667 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 26346747667 R n hRn hbound
-- Prefix-21 exclusion, case 11113112211111113511 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23559104275. (D_21-10460353203)*n <= 23559104275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23559104275. -/
theorem prefix21_excl_11113112211111113511 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23559104275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23559104275 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23559104275 R n hRn hbound
-- Prefix-21 exclusion, case 11113113111212111211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=22111710995. (D_21-10460353203)*n <= 22111710995 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22111710995. -/
theorem prefix21_excl_11113113111212111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 22111710995) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22111710995 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 22111710995 R n hRn hbound
-- Prefix-21 exclusion, case 11113113112111112141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=22805442323. (D_21-10460353203)*n <= 22805442323 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22805442323. -/
theorem prefix21_excl_11113113112111112141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 22805442323) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22805442323 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 22805442323 R n hRn hbound
-- Prefix-21 exclusion, case 11113121111111131243 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=20301217043. (D_21-10460353203)*n <= 20301217043 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20301217043. -/
theorem prefix21_excl_11113121111111131243 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 20301217043) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20301217043 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 20301217043 R n hRn hbound
-- Prefix-21 exclusion, case 11113121111211121112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17907940627. (D_21-10460353203)*n <= 17907940627 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17907940627. -/
theorem prefix21_excl_11113121111211121112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17907940627) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17907940627 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17907940627 R n hRn hbound
-- Prefix-21 exclusion, case 11113121121112112431 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=25529638163. (D_21-10460353203)*n <= 25529638163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25529638163. -/
theorem prefix21_excl_11113121121112112431 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 25529638163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25529638163 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 25529638163 R n hRn hbound
-- Prefix-21 exclusion, case 11113121211321113111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29531311379. (D_21-10460353203)*n <= 29531311379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29531311379. -/
theorem prefix21_excl_11113121211321113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29531311379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29531311379 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29531311379 R n hRn hbound
-- Prefix-21 exclusion, case 11113121212212211311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=32372526355. (D_21-10460353203)*n <= 32372526355 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32372526355. -/
theorem prefix21_excl_11113121212212211311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 32372526355) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32372526355 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 32372526355 R n hRn hbound
-- Prefix-21 exclusion, case 11113211111111151123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21049603603. (D_21-10460353203)*n <= 21049603603 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21049603603. -/
theorem prefix21_excl_11113211111111151123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21049603603) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21049603603 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21049603603 R n hRn hbound
-- Prefix-21 exclusion, case 11113211122121141111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29432960531. (D_21-10460353203)*n <= 29432960531 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29432960531. -/
theorem prefix21_excl_11113211122121141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29432960531) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29432960531 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29432960531 R n hRn hbound
-- Prefix-21 exclusion, case 11113211131111132123 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=27252332051. (D_21-10460353203)*n <= 27252332051 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27252332051. -/
theorem prefix21_excl_11113211131111132123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 27252332051) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27252332051 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 27252332051 R n hRn hbound
-- Prefix-21 exclusion, case 11113211211113112231 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25224709651. (D_21-10460353203)*n <= 25224709651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25224709651. -/
theorem prefix21_excl_11113211211113112231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25224709651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25224709651 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25224709651 R n hRn hbound
-- Prefix-21 exclusion, case 11113211311213112121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=37242447379. (D_21-10460353203)*n <= 37242447379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>37242447379. -/
theorem prefix21_excl_11113211311213112121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 37242447379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 37242447379 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 37242447379 R n hRn hbound
-- Prefix-21 exclusion, case 11113212121111112112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=24706338323. (D_21-10460353203)*n <= 24706338323 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24706338323. -/
theorem prefix21_excl_11113212121111112112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 24706338323) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24706338323 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 24706338323 R n hRn hbound
-- Prefix-21 exclusion, case 11113221111114111111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=26908645907. (D_21-10460353203)*n <= 26908645907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26908645907. -/
theorem prefix21_excl_11113221111114111111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 26908645907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26908645907 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 26908645907 R n hRn hbound
-- Prefix-21 exclusion, case 11113221112211121133 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=31046752787. (D_21-10460353203)*n <= 31046752787 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31046752787. -/
theorem prefix21_excl_11113221112211121133 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 31046752787) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31046752787 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 31046752787 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111111124351 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18299924195. (D_21-10460353203)*n <= 18299924195 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18299924195. -/
theorem prefix21_excl_11121111111111124351 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18299924195) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18299924195 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18299924195 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111111215121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(27+a)>=17179869184, S_21=13244935907. (D_21-10460353203)*n <= 13244935907 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13244935907. -/
theorem prefix21_excl_11121111111111215121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13244935907) := by
  have hD : (17179869184 : Nat) <= 2 ^ (27 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 27 + a)
  have hd : 6719515981 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13244935907 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13244935907 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111112211112 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=12685422307. (D_21-10460353203)*n <= 12685422307 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12685422307. -/
theorem prefix21_excl_11121111111112211112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 12685422307) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12685422307 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 12685422307 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111121125111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13703376611. (D_21-10460353203)*n <= 13703376611 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13703376611. -/
theorem prefix21_excl_11121111111121125111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13703376611) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13703376611 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13703376611 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111133221142 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=18646789859. (D_21-10460353203)*n <= 18646789859 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18646789859. -/
theorem prefix21_excl_11121111111133221142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 18646789859) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18646789859 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 18646789859 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111143212111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17349897955. (D_21-10460353203)*n <= 17349897955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17349897955. -/
theorem prefix21_excl_11121111111143212111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17349897955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17349897955 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17349897955 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111211113611 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15252131555. (D_21-10460353203)*n <= 15252131555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15252131555. -/
theorem prefix21_excl_11121111111211113611 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15252131555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15252131555 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15252131555 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111212111111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(23+a)>=17179869184, S_21=12814388963. (D_21-10460353203)*n <= 12814388963 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12814388963. -/
theorem prefix21_excl_11121111111212111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (23 + a) - 10460353203) * n <= 12814388963) := by
  have hD : (17179869184 : Nat) <= 2 ^ (23 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (23 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 23 + a)
  have hd : 6719515981 <= 2 ^ (23 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (23 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12814388963 < (2 ^ (23 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (23 + a)) 12814388963 R n hRn hbound
-- Prefix-21 exclusion, case 11121111111231111222 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=13529943779. (D_21-10460353203)*n <= 13529943779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13529943779. -/
theorem prefix21_excl_11121111111231111222 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 13529943779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13529943779 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 13529943779 R n hRn hbound
-- Prefix-21 exclusion, case 11121111112111112211 with a21>=10 (run 718): P_21=10460353203, D_21=2^(24+a)>=17179869184, S_21=12833996515. (D_21-10460353203)*n <= 12833996515 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>12833996515. -/
theorem prefix21_excl_11121111112111112211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 12833996515) := by
  have hD : (17179869184 : Nat) <= 2 ^ (24 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 24 + a)
  have hd : 6719515981 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 12833996515 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 12833996515 R n hRn hbound
-- Prefix-21 exclusion, case 11121111112221212131 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14611971811. (D_21-10460353203)*n <= 14611971811 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14611971811. -/
theorem prefix21_excl_11121111112221212131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14611971811) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14611971811 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14611971811 R n hRn hbound
-- Prefix-21 exclusion, case 11121111113131111412 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15859146467. (D_21-10460353203)*n <= 15859146467 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15859146467. -/
theorem prefix21_excl_11121111113131111412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15859146467) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15859146467 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15859146467 R n hRn hbound
-- Prefix-21 exclusion, case 11121111113314121111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26216554211. (D_21-10460353203)*n <= 26216554211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26216554211. -/
theorem prefix21_excl_11121111113314121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26216554211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26216554211 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26216554211 R n hRn hbound
-- Prefix-21 exclusion, case 11121111114112122121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16049151715. (D_21-10460353203)*n <= 16049151715 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16049151715. -/
theorem prefix21_excl_11121111114112122121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16049151715) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16049151715 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16049151715 R n hRn hbound
-- Prefix-21 exclusion, case 11121111121121116113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=16005793507. (D_21-10460353203)*n <= 16005793507 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16005793507. -/
theorem prefix21_excl_11121111121121116113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 16005793507) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16005793507 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 16005793507 R n hRn hbound
-- Prefix-21 exclusion, case 11121111121141113211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15782643427. (D_21-10460353203)*n <= 15782643427 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15782643427. -/
theorem prefix21_excl_11121111121141113211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15782643427) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15782643427 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15782643427 R n hRn hbound
-- Prefix-21 exclusion, case 11121111121212411123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17046390499. (D_21-10460353203)*n <= 17046390499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17046390499. -/
theorem prefix21_excl_11121111121212411123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17046390499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17046390499 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17046390499 R n hRn hbound
-- Prefix-21 exclusion, case 11121111121232221211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19953895139. (D_21-10460353203)*n <= 19953895139 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19953895139. -/
theorem prefix21_excl_11121111121232221211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19953895139) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19953895139 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19953895139 R n hRn hbound
-- Prefix-21 exclusion, case 11121111121411123112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17426400995. (D_21-10460353203)*n <= 17426400995 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17426400995. -/
theorem prefix21_excl_11121111121411123112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17426400995) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17426400995 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17426400995 R n hRn hbound
-- Prefix-21 exclusion, case 11121111122111131412 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15072339683. (D_21-10460353203)*n <= 15072339683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15072339683. -/
theorem prefix21_excl_11121111122111131412 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15072339683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15072339683 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15072339683 R n hRn hbound
-- Prefix-21 exclusion, case 11121111131111311213 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14481897187. (D_21-10460353203)*n <= 14481897187 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14481897187. -/
theorem prefix21_excl_11121111131111311213 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14481897187) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14481897187 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14481897187 R n hRn hbound
-- Prefix-21 exclusion, case 11121111211111113113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(26+a)>=17179869184, S_21=13214970595. (D_21-10460353203)*n <= 13214970595 impossible for n>=2 since D_21-10460353203>=6719515981 and 6719515981*2=13439031962>13214970595. -/
theorem prefix21_excl_11121111211111113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 13214970595) := by
  have hD : (17179869184 : Nat) <= 2 ^ (26 + a) := by
    calc (17179869184 : Nat) = 2 ^ 34 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 34 <= 26 + a)
  have hd : 6719515981 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 6719515981 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13214970595 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 13214970595 R n hRn hbound
-- Prefix-21 exclusion, case 11121111211115122121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17733087971. (D_21-10460353203)*n <= 17733087971 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17733087971. -/
theorem prefix21_excl_11121111211115122121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17733087971) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17733087971 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17733087971 R n hRn hbound
-- Prefix-21 exclusion, case 11121111211211323112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16246190819. (D_21-10460353203)*n <= 16246190819 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16246190819. -/
theorem prefix21_excl_11121111211211323112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16246190819) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16246190819 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16246190819 R n hRn hbound
-- Prefix-21 exclusion, case 11121111211221511122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20227437283. (D_21-10460353203)*n <= 20227437283 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20227437283. -/
theorem prefix21_excl_11121111211221511122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20227437283) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20227437283 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20227437283 R n hRn hbound
-- Prefix-21 exclusion, case 11121111212211211213 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14875300579. (D_21-10460353203)*n <= 14875300579 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14875300579. -/
theorem prefix21_excl_11121111212211211213 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14875300579) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14875300579 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14875300579 R n hRn hbound
-- Prefix-21 exclusion, case 11121111212312122221 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21094601443. (D_21-10460353203)*n <= 21094601443 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21094601443. -/
theorem prefix21_excl_11121111212312122221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21094601443) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21094601443 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21094601443 R n hRn hbound
-- Prefix-21 exclusion, case 11121111213112211125 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=17906520803. (D_21-10460353203)*n <= 17906520803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17906520803. -/
theorem prefix21_excl_11121111213112211125 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 17906520803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17906520803 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 17906520803 R n hRn hbound
-- Prefix-21 exclusion, case 11121111223112112122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18860401379. (D_21-10460353203)*n <= 18860401379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18860401379. -/
theorem prefix21_excl_11121111223112112122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18860401379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18860401379 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18860401379 R n hRn hbound
-- Prefix-21 exclusion, case 11121111232211141111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=25823150819. (D_21-10460353203)*n <= 25823150819 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25823150819. -/
theorem prefix21_excl_11121111232211141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 25823150819) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25823150819 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 25823150819 R n hRn hbound
-- Prefix-21 exclusion, case 11121111311131211241 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18746899171. (D_21-10460353203)*n <= 18746899171 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18746899171. -/
theorem prefix21_excl_11121111311131211241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18746899171) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18746899171 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18746899171 R n hRn hbound
-- Prefix-21 exclusion, case 11121111311211222121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16442555107. (D_21-10460353203)*n <= 16442555107 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16442555107. -/
theorem prefix21_excl_11121111311211222121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16442555107) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16442555107 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16442555107 R n hRn hbound
-- Prefix-21 exclusion, case 11121111311312211114 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19440630499. (D_21-10460353203)*n <= 19440630499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19440630499. -/
theorem prefix21_excl_11121111311312211114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19440630499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19440630499 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19440630499 R n hRn hbound
-- Prefix-21 exclusion, case 11121111312112412111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=22695000803. (D_21-10460353203)*n <= 22695000803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22695000803. -/
theorem prefix21_excl_11121111312112412111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 22695000803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22695000803 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 22695000803 R n hRn hbound
-- Prefix-21 exclusion, case 11121112111121123121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=14228444387. (D_21-10460353203)*n <= 14228444387 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14228444387. -/
theorem prefix21_excl_11121112111121123121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 14228444387) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14228444387 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 14228444387 R n hRn hbound
-- Prefix-21 exclusion, case 11121112111212111124 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14195299555. (D_21-10460353203)*n <= 14195299555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14195299555. -/
theorem prefix21_excl_11121112111212111124 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14195299555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14195299555 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14195299555 R n hRn hbound
-- Prefix-21 exclusion, case 11121112111231111111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=14888211683. (D_21-10460353203)*n <= 14888211683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14888211683. -/
theorem prefix21_excl_11121112111231111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 14888211683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14888211683 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 14888211683 R n hRn hbound
-- Prefix-21 exclusion, case 11121112112111112431 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15442474211. (D_21-10460353203)*n <= 15442474211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15442474211. -/
theorem prefix21_excl_11121112112111112431 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15442474211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15442474211 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15442474211 R n hRn hbound
-- Prefix-21 exclusion, case 11121112121111242121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17536386275. (D_21-10460353203)*n <= 17536386275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17536386275. -/
theorem prefix21_excl_11121112121111242121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17536386275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17536386275 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17536386275 R n hRn hbound
-- Prefix-21 exclusion, case 11121112122111133211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18576983267. (D_21-10460353203)*n <= 18576983267 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18576983267. -/
theorem prefix21_excl_11121112122111133211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18576983267) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18576983267 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18576983267 R n hRn hbound
-- Prefix-21 exclusion, case 11121112132111211211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=18403550435. (D_21-10460353203)*n <= 18403550435 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18403550435. -/
theorem prefix21_excl_11121112132111211211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 18403550435) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18403550435 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 18403550435 R n hRn hbound
-- Prefix-21 exclusion, case 11121112211111113511 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17009728739. (D_21-10460353203)*n <= 17009728739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17009728739. -/
theorem prefix21_excl_11121112211111113511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17009728739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17009728739 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17009728739 R n hRn hbound
-- Prefix-21 exclusion, case 11121112212312111151 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=26326539491. (D_21-10460353203)*n <= 26326539491 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26326539491. -/
theorem prefix21_excl_11121112212312111151 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 26326539491) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26326539491 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 26326539491 R n hRn hbound
-- Prefix-21 exclusion, case 11121112223112121121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26153106659. (D_21-10460353203)*n <= 26153106659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26153106659. -/
theorem prefix21_excl_11121112223112121121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26153106659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26153106659 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26153106659 R n hRn hbound
-- Prefix-21 exclusion, case 11121113111111213211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15860736227. (D_21-10460353203)*n <= 15860736227 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15860736227. -/
theorem prefix21_excl_11121113111111213211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15860736227) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15860736227 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15860736227 R n hRn hbound
-- Prefix-21 exclusion, case 11121113111212111211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=16286032099. (D_21-10460353203)*n <= 16286032099 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16286032099. -/
theorem prefix21_excl_11121113111212111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 16286032099) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16286032099 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 16286032099 R n hRn hbound
-- Prefix-21 exclusion, case 11121113112111112141 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16632897763. (D_21-10460353203)*n <= 16632897763 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16632897763. -/
theorem prefix21_excl_11121113112111112141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16632897763) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16632897763 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16632897763 R n hRn hbound
-- Prefix-21 exclusion, case 11121114112111113222 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22771841251. (D_21-10460353203)*n <= 22771841251 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22771841251. -/
theorem prefix21_excl_11121114112111113222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22771841251) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22771841251 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22771841251 R n hRn hbound
-- Prefix-21 exclusion, case 11121114122111122131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=28867426531. (D_21-10460353203)*n <= 28867426531 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28867426531. -/
theorem prefix21_excl_11121114122111122131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 28867426531) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28867426531 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 28867426531 R n hRn hbound
-- Prefix-21 exclusion, case 11121114211111112112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=22866843875. (D_21-10460353203)*n <= 22866843875 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22866843875. -/
theorem prefix21_excl_11121114211111112112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 22866843875) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22866843875 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 22866843875 R n hRn hbound
-- Prefix-21 exclusion, case 11121121111111131243 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15380785123. (D_21-10460353203)*n <= 15380785123 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15380785123. -/
theorem prefix21_excl_11121121111111131243 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15380785123) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15380785123 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15380785123 R n hRn hbound
-- Prefix-21 exclusion, case 11121121111124312111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=22203246563. (D_21-10460353203)*n <= 22203246563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22203246563. -/
theorem prefix21_excl_11121121111124312111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 22203246563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22203246563 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 22203246563 R n hRn hbound
-- Prefix-21 exclusion, case 11121121111211121112 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=14184146915. (D_21-10460353203)*n <= 14184146915 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14184146915. -/
theorem prefix21_excl_11121121111211121112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 14184146915) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14184146915 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 14184146915 R n hRn hbound
-- Prefix-21 exclusion, case 11121121111223123112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20782639075. (D_21-10460353203)*n <= 20782639075 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20782639075. -/
theorem prefix21_excl_11121121111223123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20782639075) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20782639075 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20782639075 R n hRn hbound
-- Prefix-21 exclusion, case 11121121121112112431 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17994995683. (D_21-10460353203)*n <= 17994995683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17994995683. -/
theorem prefix21_excl_11121121121112112431 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17994995683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17994995683 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17994995683 R n hRn hbound
-- Prefix-21 exclusion, case 11121121121313111115 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=21596231651. (D_21-10460353203)*n <= 21596231651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21596231651. -/
theorem prefix21_excl_11121121121313111115 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 21596231651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21596231651 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 21596231651 R n hRn hbound
-- Prefix-21 exclusion, case 11121121124121113111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=27691816931. (D_21-10460353203)*n <= 27691816931 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27691816931. -/
theorem prefix21_excl_11121121124121113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 27691816931) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27691816931 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 27691816931 R n hRn hbound
-- Prefix-21 exclusion, case 11121121211214113211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25050820579. (D_21-10460353203)*n <= 25050820579 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25050820579. -/
theorem prefix21_excl_11121121211214113211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25050820579) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25050820579 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25050820579 R n hRn hbound
-- Prefix-21 exclusion, case 11121121211321113111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19995832291. (D_21-10460353203)*n <= 19995832291 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19995832291. -/
theorem prefix21_excl_11121121211321113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19995832291) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19995832291 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19995832291 R n hRn hbound
-- Prefix-21 exclusion, case 11121121212111222222 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18955235299. (D_21-10460353203)*n <= 18955235299 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18955235299. -/
theorem prefix21_excl_11121121212111222222 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18955235299) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18955235299 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18955235299 R n hRn hbound
-- Prefix-21 exclusion, case 11121121212212211311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21416439779. (D_21-10460353203)*n <= 21416439779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21416439779. -/
theorem prefix21_excl_11121121212212211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21416439779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21416439779 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21416439779 R n hRn hbound
-- Prefix-21 exclusion, case 11121121231121111221 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21433012195. (D_21-10460353203)*n <= 21433012195 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21433012195. -/
theorem prefix21_excl_11121121231121111221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21433012195) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21433012195 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21433012195 R n hRn hbound
-- Prefix-21 exclusion, case 11121121311111251122 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=26384711651. (D_21-10460353203)*n <= 26384711651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26384711651. -/
theorem prefix21_excl_11121121311111251122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 26384711651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26384711651 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 26384711651 R n hRn hbound
-- Prefix-21 exclusion, case 11121122111112121223 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16587781091. (D_21-10460353203)*n <= 16587781091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16587781091. -/
theorem prefix21_excl_11121122111112121223 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16587781091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16587781091 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16587781091 R n hRn hbound
-- Prefix-21 exclusion, case 11121122112121122331 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24070829027. (D_21-10460353203)*n <= 24070829027 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24070829027. -/
theorem prefix21_excl_11121122112121122331 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24070829027) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24070829027 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24070829027 R n hRn hbound
-- Prefix-21 exclusion, case 11121122112231112122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24830850019. (D_21-10460353203)*n <= 24830850019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24830850019. -/
theorem prefix21_excl_11121122112231112122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24830850019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24830850019 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24830850019 R n hRn hbound
-- Prefix-21 exclusion, case 11121122212122113111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26511606755. (D_21-10460353203)*n <= 26511606755 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26511606755. -/
theorem prefix21_excl_11121122212122113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26511606755) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26511606755 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26511606755 R n hRn hbound
-- Prefix-21 exclusion, case 11121131112111111212 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17247066595. (D_21-10460353203)*n <= 17247066595 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17247066595. -/
theorem prefix21_excl_11121131112111111212 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17247066595) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17247066595 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17247066595 R n hRn hbound
-- Prefix-21 exclusion, case 11121131122111112141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20965947875. (D_21-10460353203)*n <= 20965947875 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20965947875. -/
theorem prefix21_excl_11121131122111112141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20965947875) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20965947875 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20965947875 R n hRn hbound
-- Prefix-21 exclusion, case 11121131211111111141 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=18636745187. (D_21-10460353203)*n <= 18636745187 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18636745187. -/
theorem prefix21_excl_11121131211111111141 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 18636745187) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18636745187 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 18636745187 R n hRn hbound
-- Prefix-21 exclusion, case 11121132112111121111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=21775397347. (D_21-10460353203)*n <= 21775397347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21775397347. -/
theorem prefix21_excl_11121132112111121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 21775397347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21775397347 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 21775397347 R n hRn hbound
-- Prefix-21 exclusion, case 11121141212211113121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=38826155491. (D_21-10460353203)*n <= 38826155491 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>38826155491. -/
theorem prefix21_excl_11121141212211113121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 38826155491) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 38826155491 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 38826155491 R n hRn hbound
-- Prefix-21 exclusion, case 11121211111111151123 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=15754978403. (D_21-10460353203)*n <= 15754978403 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15754978403. -/
theorem prefix21_excl_11121211111111151123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 15754978403) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15754978403 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 15754978403 R n hRn hbound
-- Prefix-21 exclusion, case 11121211112151111313 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24551490659. (D_21-10460353203)*n <= 24551490659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24551490659. -/
theorem prefix21_excl_11121211112151111313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24551490659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24551490659 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24551490659 R n hRn hbound
-- Prefix-21 exclusion, case 11121211112322221112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27392705635. (D_21-10460353203)*n <= 27392705635 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27392705635. -/
theorem prefix21_excl_11121211112322221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27392705635) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27392705635 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27392705635 R n hRn hbound
-- Prefix-21 exclusion, case 11121211121112122223 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17295447139. (D_21-10460353203)*n <= 17295447139 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17295447139. -/
theorem prefix21_excl_11121211121112122223 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17295447139) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17295447139 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17295447139 R n hRn hbound
-- Prefix-21 exclusion, case 11121211121121332113 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22977877091. (D_21-10460353203)*n <= 22977877091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22977877091. -/
theorem prefix21_excl_11121211121121332113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22977877091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22977877091 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22977877091 R n hRn hbound
-- Prefix-21 exclusion, case 11121211122121141111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19946656867. (D_21-10460353203)*n <= 19946656867 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19946656867. -/
theorem prefix21_excl_11121211122121141111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19946656867) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19946656867 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19946656867 R n hRn hbound
-- Prefix-21 exclusion, case 11121211123122111141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24084763747. (D_21-10460353203)*n <= 24084763747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24084763747. -/
theorem prefix21_excl_11121211123122111141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24084763747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24084763747 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24084763747 R n hRn hbound
-- Prefix-21 exclusion, case 11121211131111132123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18856342627. (D_21-10460353203)*n <= 18856342627 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18856342627. -/
theorem prefix21_excl_11121211131111132123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18856342627) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18856342627 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18856342627 R n hRn hbound
-- Prefix-21 exclusion, case 11121211211113112231 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17842531427. (D_21-10460353203)*n <= 17842531427 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17842531427. -/
theorem prefix21_excl_11121211211113112231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17842531427) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17842531427 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17842531427 R n hRn hbound
-- Prefix-21 exclusion, case 11121211212213211112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23938116707. (D_21-10460353203)*n <= 23938116707 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23938116707. -/
theorem prefix21_excl_11121211212213211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23938116707) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23938116707 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23938116707 R n hRn hbound
-- Prefix-21 exclusion, case 11121211221312113112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26605898851. (D_21-10460353203)*n <= 26605898851 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26605898851. -/
theorem prefix21_excl_11121211221312113112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26605898851) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26605898851 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26605898851 R n hRn hbound
-- Prefix-21 exclusion, case 11121211311213112121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23851400291. (D_21-10460353203)*n <= 23851400291 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23851400291. -/
theorem prefix21_excl_11121211311213112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23851400291) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23851400291 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23851400291 R n hRn hbound
-- Prefix-21 exclusion, case 11121211321211213112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=28179512419. (D_21-10460353203)*n <= 28179512419 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28179512419. -/
theorem prefix21_excl_11121211321211213112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 28179512419) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28179512419 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 28179512419 R n hRn hbound
-- Prefix-21 exclusion, case 11121212111112111121 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=16290885731. (D_21-10460353203)*n <= 16290885731 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16290885731. -/
theorem prefix21_excl_11121212111112111121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 16290885731) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16290885731 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 16290885731 R n hRn hbound
-- Prefix-21 exclusion, case 11121212111121223312 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23718146147. (D_21-10460353203)*n <= 23718146147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23718146147. -/
theorem prefix21_excl_11121212111121223312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23718146147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23718146147 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23718146147 R n hRn hbound
-- Prefix-21 exclusion, case 11121212112121311313 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23371280483. (D_21-10460353203)*n <= 23371280483 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23371280483. -/
theorem prefix21_excl_11121212112121311313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23371280483) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23371280483 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23371280483 R n hRn hbound
-- Prefix-21 exclusion, case 11121212113121121221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=22677549155. (D_21-10460353203)*n <= 22677549155 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22677549155. -/
theorem prefix21_excl_11121212113121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 22677549155) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22677549155 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 22677549155 R n hRn hbound
-- Prefix-21 exclusion, case 11121212121111112112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17583345763. (D_21-10460353203)*n <= 17583345763 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17583345763. -/
theorem prefix21_excl_11121212121111112112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17583345763) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17583345763 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17583345763 R n hRn hbound
-- Prefix-21 exclusion, case 11121212221111121124 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22557687907. (D_21-10460353203)*n <= 22557687907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22557687907. -/
theorem prefix21_excl_11121212221111121124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22557687907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22557687907 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22557687907 R n hRn hbound
-- Prefix-21 exclusion, case 11121212311121111212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24564883555. (D_21-10460353203)*n <= 24564883555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24564883555. -/
theorem prefix21_excl_11121212311121111212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24564883555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24564883555 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24564883555 R n hRn hbound
-- Prefix-21 exclusion, case 11121213111111111311 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=19466537059. (D_21-10460353203)*n <= 19466537059 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19466537059. -/
theorem prefix21_excl_11121213111111111311 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 19466537059) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19466537059 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 19466537059 R n hRn hbound
-- Prefix-21 exclusion, case 11121213112311211212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=33268320355. (D_21-10460353203)*n <= 33268320355 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33268320355. -/
theorem prefix21_excl_11121213112311211212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 33268320355) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33268320355 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 33268320355 R n hRn hbound
-- Prefix-21 exclusion, case 11121221111114111111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=18684499555. (D_21-10460353203)*n <= 18684499555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18684499555. -/
theorem prefix21_excl_11121221111114111111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 18684499555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18684499555 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 18684499555 R n hRn hbound
-- Prefix-21 exclusion, case 11121221111141113111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21323568739. (D_21-10460353203)*n <= 21323568739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21323568739. -/
theorem prefix21_excl_11121221111141113111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21323568739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21323568739 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21323568739 R n hRn hbound
-- Prefix-21 exclusion, case 11121221112211121133 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20753552995. (D_21-10460353203)*n <= 20753552995 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20753552995. -/
theorem prefix21_excl_11121221112211121133 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20753552995) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20753552995 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20753552995 R n hRn hbound
-- Prefix-21 exclusion, case 11121221113113211321 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=32184702563. (D_21-10460353203)*n <= 32184702563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32184702563. -/
theorem prefix21_excl_11121221113113211321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 32184702563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32184702563 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 32184702563 R n hRn hbound
-- Prefix-21 exclusion, case 11121221211211131141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23888062051. (D_21-10460353203)*n <= 23888062051 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23888062051. -/
theorem prefix21_excl_11121221211211131141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23888062051) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23888062051 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23888062051 R n hRn hbound
-- Prefix-21 exclusion, case 11121221212113112222 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=28876760675. (D_21-10460353203)*n <= 28876760675 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28876760675. -/
theorem prefix21_excl_11121221212113112222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 28876760675) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28876760675 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 28876760675 R n hRn hbound
-- Prefix-21 exclusion, case 11121221222121111112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=29066765923. (D_21-10460353203)*n <= 29066765923 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29066765923. -/
theorem prefix21_excl_11121221222121111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 29066765923) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29066765923 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 29066765923 R n hRn hbound
-- Prefix-21 exclusion, case 11121222121131112112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29229985379. (D_21-10460353203)*n <= 29229985379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29229985379. -/
theorem prefix21_excl_11121222121131112112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29229985379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29229985379 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29229985379 R n hRn hbound
-- Prefix-21 exclusion, case 11121231211112311212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=33071618659. (D_21-10460353203)*n <= 33071618659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33071618659. -/
theorem prefix21_excl_11121231211112311212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 33071618659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33071618659 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 33071618659 R n hRn hbound
-- Prefix-21 exclusion, case 11121311111221122131 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21468794723. (D_21-10460353203)*n <= 21468794723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21468794723. -/
theorem prefix21_excl_11121311111221122131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21468794723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21468794723 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21468794723 R n hRn hbound
-- Prefix-21 exclusion, case 11121311121322112131 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=37054623587. (D_21-10460353203)*n <= 37054623587 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>37054623587. -/
theorem prefix21_excl_11121311121322112131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 37054623587) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 37054623587 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 37054623587 R n hRn hbound
-- Prefix-21 exclusion, case 11121311221121114111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=28518260579. (D_21-10460353203)*n <= 28518260579 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28518260579. -/
theorem prefix21_excl_11121311221121114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 28518260579) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28518260579 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 28518260579 R n hRn hbound
-- Prefix-21 exclusion, case 11121312121311212212 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=40269490019. (D_21-10460353203)*n <= 40269490019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>40269490019. -/
theorem prefix21_excl_11121312121311212212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 40269490019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 40269490019 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 40269490019 R n hRn hbound
-- Prefix-21 exclusion, case 11121321111131121212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=27170976611. (D_21-10460353203)*n <= 27170976611 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27170976611. -/
theorem prefix21_excl_11121321111131121212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 27170976611) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27170976611 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 27170976611 R n hRn hbound
-- Prefix-21 exclusion, case 11121321112112114111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29698470755. (D_21-10460353203)*n <= 29698470755 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29698470755. -/
theorem prefix21_excl_11121321112112114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29698470755) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29698470755 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29698470755 R n hRn hbound
-- Prefix-21 exclusion, case 11121321211112111312 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29525037923. (D_21-10460353203)*n <= 29525037923 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29525037923. -/
theorem prefix21_excl_11121321211112111312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29525037923) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29525037923 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29525037923 R n hRn hbound
-- Prefix-21 exclusion, case 11122111111111121223 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15510961955. (D_21-10460353203)*n <= 15510961955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15510961955. -/
theorem prefix21_excl_11122111111111121223 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15510961955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15510961955 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15510961955 R n hRn hbound
-- Prefix-21 exclusion, case 11122111111135111111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=23989321507. (D_21-10460353203)*n <= 23989321507 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23989321507. -/
theorem prefix21_excl_11122111111135111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 23989321507) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23989321507 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 23989321507 R n hRn hbound
-- Prefix-21 exclusion, case 11122111111211111322 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15857827619. (D_21-10460353203)*n <= 15857827619 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15857827619. -/
theorem prefix21_excl_11122111111211111322 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15857827619) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15857827619 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15857827619 R n hRn hbound
-- Prefix-21 exclusion, case 11122111112122113411 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21982125859. (D_21-10460353203)*n <= 21982125859 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21982125859. -/
theorem prefix21_excl_11122111112122113411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21982125859) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21982125859 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21982125859 R n hRn hbound
-- Prefix-21 exclusion, case 11122111112221111221 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=17530298147. (D_21-10460353203)*n <= 17530298147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17530298147. -/
theorem prefix21_excl_11122111112221111221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 17530298147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17530298147 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 17530298147 R n hRn hbound
-- Prefix-21 exclusion, case 11122111113211141112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21321539363. (D_21-10460353203)*n <= 21321539363 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21321539363. -/
theorem prefix21_excl_11122111113211141112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21321539363) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21321539363 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21321539363 R n hRn hbound
-- Prefix-21 exclusion, case 11122111122122111211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=19165769507. (D_21-10460353203)*n <= 19165769507 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19165769507. -/
theorem prefix21_excl_11122111122122111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 19165769507) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19165769507 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 19165769507 R n hRn hbound
-- Prefix-21 exclusion, case 11122111131111211112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17807019811. (D_21-10460353203)*n <= 17807019811 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17807019811. -/
theorem prefix21_excl_11122111131111211112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17807019811) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17807019811 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17807019811 R n hRn hbound
-- Prefix-21 exclusion, case 11122111211122132312 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24623122211. (D_21-10460353203)*n <= 24623122211 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24623122211. -/
theorem prefix21_excl_11122111211122132312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24623122211) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24623122211 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24623122211 R n hRn hbound
-- Prefix-21 exclusion, case 11122111211221122311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20708165411. (D_21-10460353203)*n <= 20708165411 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20708165411. -/
theorem prefix21_excl_11122111211221122311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20708165411) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20708165411 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20708165411 R n hRn hbound
-- Prefix-21 exclusion, case 11122111212211111112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=18593826595. (D_21-10460353203)*n <= 18593826595 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18593826595. -/
theorem prefix21_excl_11122111212211111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 18593826595) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18593826595 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 18593826595 R n hRn hbound
-- Prefix-21 exclusion, case 11122111221322111121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29851543331. (D_21-10460353203)*n <= 29851543331 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29851543331. -/
theorem prefix21_excl_11122111221322111121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29851543331) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29851543331 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29851543331 R n hRn hbound
-- Prefix-21 exclusion, case 11122111311211113123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21728335651. (D_21-10460353203)*n <= 21728335651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21728335651. -/
theorem prefix21_excl_11122111311211113123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21728335651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21728335651 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21728335651 R n hRn hbound
-- Prefix-21 exclusion, case 11122112111121113221 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18373856035. (D_21-10460353203)*n <= 18373856035 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18373856035. -/
theorem prefix21_excl_11122112111121113221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18373856035) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18373856035 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18373856035 R n hRn hbound
-- Prefix-21 exclusion, case 11122112121111312223 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22842256163. (D_21-10460353203)*n <= 22842256163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22842256163. -/
theorem prefix21_excl_11122112121111312223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22842256163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22842256163 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22842256163 R n hRn hbound
-- Prefix-21 exclusion, case 11122112221112121311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=25803332387. (D_21-10460353203)*n <= 25803332387 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25803332387. -/
theorem prefix21_excl_11122112221112121311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 25803332387) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25803332387 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 25803332387 R n hRn hbound
-- Prefix-21 exclusion, case 11122121111113213112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21124837667. (D_21-10460353203)*n <= 21124837667 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21124837667. -/
theorem prefix21_excl_11122121111113213112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21124837667) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21124837667 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21124837667 R n hRn hbound
-- Prefix-21 exclusion, case 11122121113111111113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20666396963. (D_21-10460353203)*n <= 20666396963 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20666396963. -/
theorem prefix21_excl_11122121113111111113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20666396963) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20666396963 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20666396963 R n hRn hbound
-- Prefix-21 exclusion, case 11122121121112311212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=22685733155. (D_21-10460353203)*n <= 22685733155 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22685733155. -/
theorem prefix21_excl_11122121121112311212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 22685733155) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22685733155 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 22685733155 R n hRn hbound
-- Prefix-21 exclusion, case 11122121122222111221 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=33803161891. (D_21-10460353203)*n <= 33803161891 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33803161891. -/
theorem prefix21_excl_11122121122222111221 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 33803161891) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33803161891 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 33803161891 R n hRn hbound
-- Prefix-21 exclusion, case 11122121212111113114 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23532470563. (D_21-10460353203)*n <= 23532470563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23532470563. -/
theorem prefix21_excl_11122121212111113114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23532470563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23532470563 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23532470563 R n hRn hbound
-- Prefix-21 exclusion, case 11122121222111123111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=30701797667. (D_21-10460353203)*n <= 30701797667 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30701797667. -/
theorem prefix21_excl_11122121222111123111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 30701797667) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30701797667 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 30701797667 R n hRn hbound
-- Prefix-21 exclusion, case 11122121311111112131 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24969650467. (D_21-10460353203)*n <= 24969650467 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24969650467. -/
theorem prefix21_excl_11122121311111112131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24969650467) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24969650467 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24969650467 R n hRn hbound
-- Prefix-21 exclusion, case 11122122112221121111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=30451861795. (D_21-10460353203)*n <= 30451861795 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30451861795. -/
theorem prefix21_excl_11122122112221121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 30451861795) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30451861795 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 30451861795 R n hRn hbound
-- Prefix-21 exclusion, case 11122131112111411121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=30048245027. (D_21-10460353203)*n <= 30048245027 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30048245027. -/
theorem prefix21_excl_11122131112111411121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 30048245027) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30048245027 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 30048245027 R n hRn hbound
-- Prefix-21 exclusion, case 11122131122112221112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=38291313955. (D_21-10460353203)*n <= 38291313955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>38291313955. -/
theorem prefix21_excl_11122131122112221112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 38291313955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 38291313955 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 38291313955 R n hRn hbound
-- Prefix-21 exclusion, case 11122211111123112112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21650074147. (D_21-10460353203)*n <= 21650074147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21650074147. -/
theorem prefix21_excl_11122211111123112112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21650074147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21650074147 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21650074147 R n hRn hbound
-- Prefix-21 exclusion, case 11122211122221112111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=29182839331. (D_21-10460353203)*n <= 29182839331 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29182839331. -/
theorem prefix21_excl_11122211122221112111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 29182839331) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29182839331 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 29182839331 R n hRn hbound
-- Prefix-21 exclusion, case 11122211211141211121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=30343297571. (D_21-10460353203)*n <= 30343297571 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30343297571. -/
theorem prefix21_excl_11122211211141211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 30343297571) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30343297571 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 30343297571 R n hRn hbound
-- Prefix-21 exclusion, case 11122221111321211112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=33951567395. (D_21-10460353203)*n <= 33951567395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33951567395. -/
theorem prefix21_excl_11122221111321211112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 33951567395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33951567395 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 33951567395 R n hRn hbound
-- Prefix-21 exclusion, case 11131111111111332131 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19127822147. (D_21-10460353203)*n <= 19127822147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19127822147. -/
theorem prefix21_excl_11131111111111332131 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19127822147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19127822147 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19127822147 R n hRn hbound
-- Prefix-21 exclusion, case 11131111111112151214 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=20961584963. (D_21-10460353203)*n <= 20961584963 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20961584963. -/
theorem prefix21_excl_11131111111112151214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 20961584963) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20961584963 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 20961584963 R n hRn hbound
-- Prefix-21 exclusion, case 11131111111214111413 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22695913283. (D_21-10460353203)*n <= 22695913283 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22695913283. -/
theorem prefix21_excl_11131111111214111413 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22695913283) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22695913283 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22695913283 R n hRn hbound
-- Prefix-21 exclusion, case 11131111111241112212 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21308450627. (D_21-10460353203)*n <= 21308450627 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21308450627. -/
theorem prefix21_excl_11131111111241112212 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21308450627) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21308450627 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21308450627 R n hRn hbound
-- Prefix-21 exclusion, case 11131111111432121111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=31665858371. (D_21-10460353203)*n <= 31665858371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31665858371. -/
theorem prefix21_excl_11131111111432121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 31665858371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31665858371 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 31665858371 R n hRn hbound
-- Prefix-21 exclusion, case 11131111112121111113 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17589569347. (D_21-10460353203)*n <= 17589569347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17589569347. -/
theorem prefix21_excl_11131111112121111113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17589569347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17589569347 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17589569347 R n hRn hbound
-- Prefix-21 exclusion, case 11131111113123111123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23282501443. (D_21-10460353203)*n <= 23282501443 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23282501443. -/
theorem prefix21_excl_11131111113123111123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23282501443) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23282501443 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23282501443 R n hRn hbound
-- Prefix-21 exclusion, case 11131111121111122113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=17715500867. (D_21-10460353203)*n <= 17715500867 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17715500867. -/
theorem prefix21_excl_11131111121111122113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 17715500867) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17715500867 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 17715500867 R n hRn hbound
-- Prefix-21 exclusion, case 11131111121211112322 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19214538563. (D_21-10460353203)*n <= 19214538563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19214538563. -/
theorem prefix21_excl_11131111121211112322 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19214538563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19214538563 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19214538563 R n hRn hbound
-- Prefix-21 exclusion, case 11131111211111242121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21215375171. (D_21-10460353203)*n <= 21215375171 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21215375171. -/
theorem prefix21_excl_11131111211111242121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21215375171) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21215375171 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21215375171 R n hRn hbound
-- Prefix-21 exclusion, case 11131111211121113113 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18754170691. (D_21-10460353203)*n <= 18754170691 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18754170691. -/
theorem prefix21_excl_11131111211121113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18754170691) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18754170691 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18754170691 R n hRn hbound
-- Prefix-21 exclusion, case 11131111211411132111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26964094787. (D_21-10460353203)*n <= 26964094787 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26964094787. -/
theorem prefix21_excl_11131111211411132111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26964094787) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26964094787 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26964094787 R n hRn hbound
-- Prefix-21 exclusion, case 11131111212124111231 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=32365948739. (D_21-10460353203)*n <= 32365948739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32365948739. -/
theorem prefix21_excl_11131111212124111231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 32365948739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32365948739 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 32365948739 R n hRn hbound
-- Prefix-21 exclusion, case 11131111221111314122 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=26443796291. (D_21-10460353203)*n <= 26443796291 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26443796291. -/
theorem prefix21_excl_11131111221111314122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 26443796291) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26443796291 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 26443796291 R n hRn hbound
-- Prefix-21 exclusion, case 11131111231211122112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26790661955. (D_21-10460353203)*n <= 26790661955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26790661955. -/
theorem prefix21_excl_11131111231211122112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26790661955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26790661955 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26790661955 R n hRn hbound
-- Prefix-21 exclusion, case 11131112111111131133 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19261076291. (D_21-10460353203)*n <= 19261076291 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19261076291. -/
theorem prefix21_excl_11131112111111131133 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19261076291) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19261076291 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19261076291 R n hRn hbound
-- Prefix-21 exclusion, case 11131112111211121211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=19283718979. (D_21-10460353203)*n <= 19283718979 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19283718979. -/
theorem prefix21_excl_11131112111211121211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 19283718979) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19283718979 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 19283718979 R n hRn hbound
-- Prefix-21 exclusion, case 11131112112113231121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=28891607875. (D_21-10460353203)*n <= 28891607875 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28891607875. -/
theorem prefix21_excl_11131112112113231121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 28891607875) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28891607875 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 28891607875 R n hRn hbound
-- Prefix-21 exclusion, case 11131112122121211311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26570691395. (D_21-10460353203)*n <= 26570691395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26570691395. -/
theorem prefix21_excl_11131112122121211311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26570691395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26570691395 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26570691395 R n hRn hbound
-- Prefix-21 exclusion, case 11131113112121141111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=31272454979. (D_21-10460353203)*n <= 31272454979 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31272454979. -/
theorem prefix21_excl_11131113112121141111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 31272454979) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31272454979 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 31272454979 R n hRn hbound
-- Prefix-21 exclusion, case 11131121111121411123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23085799747. (D_21-10460353203)*n <= 23085799747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23085799747. -/
theorem prefix21_excl_11131121111121411123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23085799747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23085799747 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23085799747 R n hRn hbound
-- Prefix-21 exclusion, case 11131121112121111242 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22738934083. (D_21-10460353203)*n <= 22738934083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22738934083. -/
theorem prefix21_excl_11131121112121111242 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22738934083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22738934083 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22738934083 R n hRn hbound
-- Prefix-21 exclusion, case 11131121121111124312 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=27554199875. (D_21-10460353203)*n <= 27554199875 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27554199875. -/
theorem prefix21_excl_11131121121111124312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 27554199875) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27554199875 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 27554199875 R n hRn hbound
-- Prefix-21 exclusion, case 11131121211121112122 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=22652217667. (D_21-10460353203)*n <= 22652217667 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22652217667. -/
theorem prefix21_excl_11131121211121112122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 22652217667) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22652217667 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 22652217667 R n hRn hbound
-- Prefix-21 exclusion, case 11131122111211122132 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26127233347. (D_21-10460353203)*n <= 26127233347 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26127233347. -/
theorem prefix21_excl_11131122111211122132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26127233347) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26127233347 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26127233347 R n hRn hbound
-- Prefix-21 exclusion, case 11131131121111121411 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29514857795. (D_21-10460353203)*n <= 29514857795 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29514857795. -/
theorem prefix21_excl_11131131121111121411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29514857795) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29514857795 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29514857795 R n hRn hbound
-- Prefix-21 exclusion, case 11131211112111211121 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=21698843203. (D_21-10460353203)*n <= 21698843203 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21698843203. -/
theorem prefix21_excl_11131211112111211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 21698843203) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21698843203 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 21698843203 R n hRn hbound
-- Prefix-21 exclusion, case 11131211121211121112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=23516033603. (D_21-10460353203)*n <= 23516033603 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23516033603. -/
theorem prefix21_excl_11131211121211121112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 23516033603) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23516033603 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 23516033603 R n hRn hbound
-- Prefix-21 exclusion, case 11131212111211111432 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=29023103555. (D_21-10460353203)*n <= 29023103555 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29023103555. -/
theorem prefix21_excl_11131212111211111432 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 29023103555) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29023103555 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 29023103555 R n hRn hbound
-- Prefix-21 exclusion, case 11131212113211131113 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=41214274115. (D_21-10460353203)*n <= 41214274115 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>41214274115. -/
theorem prefix21_excl_11131212113211131113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 41214274115) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 41214274115 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 41214274115 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111111111112 with a21>=13 (run 718): P_21=10460353203, D_21=2^(22+a)>=34359738368, S_21=13557619963. (D_21-10460353203)*n <= 13557619963 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13557619963. -/
theorem prefix21_excl_11211111111111111112 (a R n : Nat) (ha : 13 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (22 + a) - 10460353203) * n <= 13557619963) := by
  have hD : (34359738368 : Nat) <= 2 ^ (22 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (22 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 22 + a)
  have hd : 23899385165 <= 2 ^ (22 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (22 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13557619963 < (2 ^ (22 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (22 + a)) 13557619963 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111111332131 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14794087675. (D_21-10460353203)*n <= 14794087675 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14794087675. -/
theorem prefix21_excl_11211111111111332131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14794087675) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14794087675 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14794087675 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111112151214 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=15710969083. (D_21-10460353203)*n <= 15710969083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15710969083. -/
theorem prefix21_excl_11211111111112151214 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 15710969083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15710969083 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 15710969083 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111122111123 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=13865065723. (D_21-10460353203)*n <= 13865065723 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>13865065723. -/
theorem prefix21_excl_11211111111122111123 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 13865065723) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 13865065723 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 13865065723 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111131224112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16437845243. (D_21-10460353203)*n <= 16437845243 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16437845243. -/
theorem prefix21_excl_11211111111131224112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16437845243) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16437845243 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16437845243 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111211251111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15459106043. (D_21-10460353203)*n <= 15459106043 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15459106043. -/
theorem prefix21_excl_11211111111211251111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15459106043) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15459106043 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15459106043 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111214111413 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=16578133243. (D_21-10460353203)*n <= 16578133243 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16578133243. -/
theorem prefix21_excl_11211111111214111413 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 16578133243) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16578133243 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 16578133243 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111241112212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15884401915. (D_21-10460353203)*n <= 15884401915 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15884401915. -/
theorem prefix21_excl_11211111111241112212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15884401915) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15884401915 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15884401915 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111432121111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21063105787. (D_21-10460353203)*n <= 21063105787 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21063105787. -/
theorem prefix21_excl_11211111111432121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21063105787) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21063105787 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21063105787 R n hRn hbound
-- Prefix-21 exclusion, case 11211111111511121143 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=19138772219. (D_21-10460353203)*n <= 19138772219 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19138772219. -/
theorem prefix21_excl_11211111111511121143 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 19138772219) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19138772219 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 19138772219 R n hRn hbound
-- Prefix-21 exclusion, case 11211111112112312321 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16351128827. (D_21-10460353203)*n <= 16351128827 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16351128827. -/
theorem prefix21_excl_11211111112112312321 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16351128827) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16351128827 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16351128827 R n hRn hbound
-- Prefix-21 exclusion, case 11211111112121111113 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=14024961275. (D_21-10460353203)*n <= 14024961275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14024961275. -/
theorem prefix21_excl_11211111112121111113 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 14024961275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14024961275 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 14024961275 R n hRn hbound
-- Prefix-21 exclusion, case 11211111112132111112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=14986308859. (D_21-10460353203)*n <= 14986308859 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14986308859. -/
theorem prefix21_excl_11211111112132111112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 14986308859) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14986308859 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 14986308859 R n hRn hbound
-- Prefix-21 exclusion, case 11211111112311112221 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=15198956795. (D_21-10460353203)*n <= 15198956795 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15198956795. -/
theorem prefix21_excl_11211111112311112221 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 15198956795) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15198956795 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 15198956795 R n hRn hbound
-- Prefix-21 exclusion, case 11211111113123111123 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16871427323. (D_21-10460353203)*n <= 16871427323 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16871427323. -/
theorem prefix21_excl_11211111113123111123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16871427323) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16871427323 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16871427323 R n hRn hbound
-- Prefix-21 exclusion, case 11211111113222121211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18325179643. (D_21-10460353203)*n <= 18325179643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18325179643. -/
theorem prefix21_excl_11211111113222121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18325179643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18325179643 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18325179643 R n hRn hbound
-- Prefix-21 exclusion, case 11211111115111131122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19052055803. (D_21-10460353203)*n <= 19052055803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19052055803. -/
theorem prefix21_excl_11211111115111131122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19052055803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19052055803 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19052055803 R n hRn hbound
-- Prefix-21 exclusion, case 11211111121111122113 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=14087927035. (D_21-10460353203)*n <= 14087927035 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14087927035. -/
theorem prefix21_excl_11211111121111122113 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 14087927035) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14087927035 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 14087927035 R n hRn hbound
-- Prefix-21 exclusion, case 11211111121113213311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17398084859. (D_21-10460353203)*n <= 17398084859 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17398084859. -/
theorem prefix21_excl_11211111121113213311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17398084859) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17398084859 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17398084859 R n hRn hbound
-- Prefix-21 exclusion, case 11211111121211112322 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14837445883. (D_21-10460353203)*n <= 14837445883 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14837445883. -/
theorem prefix21_excl_11211111121211112322 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14837445883) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14837445883 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14837445883 R n hRn hbound
-- Prefix-21 exclusion, case 11211111123111111112 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=15356925179. (D_21-10460353203)*n <= 15356925179 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15356925179. -/
theorem prefix21_excl_11211111123111111112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 15356925179) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15356925179 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 15356925179 R n hRn hbound
-- Prefix-21 exclusion, case 11211111131112311411 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18178532603. (D_21-10460353203)*n <= 18178532603 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18178532603. -/
theorem prefix21_excl_11211111131112311411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18178532603) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18178532603 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18178532603 R n hRn hbound
-- Prefix-21 exclusion, case 11211111131311114122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19632284923. (D_21-10460353203)*n <= 19632284923 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19632284923. -/
theorem prefix21_excl_11211111131311114122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19632284923) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19632284923 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19632284923 R n hRn hbound
-- Prefix-21 exclusion, case 11211111132222111113 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21052892411. (D_21-10460353203)*n <= 21052892411 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21052892411. -/
theorem prefix21_excl_11211111132222111113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21052892411) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21052892411 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21052892411 R n hRn hbound
-- Prefix-21 exclusion, case 11211111151111112231 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20532593915. (D_21-10460353203)*n <= 20532593915 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20532593915. -/
theorem prefix21_excl_11211111151111112231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20532593915) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20532593915 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20532593915 R n hRn hbound
-- Prefix-21 exclusion, case 11211111211111242121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=15837864187. (D_21-10460353203)*n <= 15837864187 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15837864187. -/
theorem prefix21_excl_11211111211111242121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 15837864187) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15837864187 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 15837864187 R n hRn hbound
-- Prefix-21 exclusion, case 11211111211121113113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=14607261947. (D_21-10460353203)*n <= 14607261947 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14607261947. -/
theorem prefix21_excl_11211111211121113113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 14607261947) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14607261947 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 14607261947 R n hRn hbound
-- Prefix-21 exclusion, case 11211111211411132111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18712223995. (D_21-10460353203)*n <= 18712223995 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18712223995. -/
theorem prefix21_excl_11211111211411132111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18712223995) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18712223995 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18712223995 R n hRn hbound
-- Prefix-21 exclusion, case 11211111212124111231 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21413150971. (D_21-10460353203)*n <= 21413150971 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21413150971. -/
theorem prefix21_excl_11211111212124111231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21413150971) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21413150971 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21413150971 R n hRn hbound
-- Prefix-21 exclusion, case 11211111214111231121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21446295803. (D_21-10460353203)*n <= 21446295803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21446295803. -/
theorem prefix21_excl_11211111214111231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21446295803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21446295803 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21446295803 R n hRn hbound
-- Prefix-21 exclusion, case 11211111221111314122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18452074747. (D_21-10460353203)*n <= 18452074747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18452074747. -/
theorem prefix21_excl_11211111221111314122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18452074747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18452074747 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18452074747 R n hRn hbound
-- Prefix-21 exclusion, case 11211111231211122112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18625507579. (D_21-10460353203)*n <= 18625507579 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18625507579. -/
theorem prefix21_excl_11211111231211122112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18625507579) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18625507579 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18625507579 R n hRn hbound
-- Prefix-21 exclusion, case 11211111313111331131 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=29456001275. (D_21-10460353203)*n <= 29456001275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29456001275. -/
theorem prefix21_excl_11211111313111331131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 29456001275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29456001275 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 29456001275 R n hRn hbound
-- Prefix-21 exclusion, case 11211112111111131133 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=14860714747. (D_21-10460353203)*n <= 14860714747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14860714747. -/
theorem prefix21_excl_11211112111111131133 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 14860714747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14860714747 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 14860714747 R n hRn hbound
-- Prefix-21 exclusion, case 11211112111113131214 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=16694477563. (D_21-10460353203)*n <= 16694477563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16694477563. -/
theorem prefix21_excl_11211112111113131214 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 16694477563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16694477563 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 16694477563 R n hRn hbound
-- Prefix-21 exclusion, case 11211112111124211122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18461950715. (D_21-10460353203)*n <= 18461950715 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18461950715. -/
theorem prefix21_excl_11211112111124211122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18461950715) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18461950715 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18461950715 R n hRn hbound
-- Prefix-21 exclusion, case 11211112111211121211 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=14872036091. (D_21-10460353203)*n <= 14872036091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>14872036091. -/
theorem prefix21_excl_11211112111211121211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 14872036091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 14872036091 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 14872036091 R n hRn hbound
-- Prefix-21 exclusion, case 11211112112113231121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19675980539. (D_21-10460353203)*n <= 19675980539 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19675980539. -/
theorem prefix21_excl_11211112112113231121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19675980539) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19675980539 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19675980539 R n hRn hbound
-- Prefix-21 exclusion, case 11211112113111212212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16867910395. (D_21-10460353203)*n <= 16867910395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16867910395. -/
theorem prefix21_excl_11211112113111212212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16867910395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16867910395 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16867910395 R n hRn hbound
-- Prefix-21 exclusion, case 11211112122121211311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18515522299. (D_21-10460353203)*n <= 18515522299 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18515522299. -/
theorem prefix21_excl_11211112122121211311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18515522299) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18515522299 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18515522299 R n hRn hbound
-- Prefix-21 exclusion, case 11211112123121222211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27485467387. (D_21-10460353203)*n <= 27485467387 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27485467387. -/
theorem prefix21_excl_11211112123121222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27485467387) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27485467387 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27485467387 R n hRn hbound
-- Prefix-21 exclusion, case 11211112141113221113 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=30566404859. (D_21-10460353203)*n <= 30566404859 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30566404859. -/
theorem prefix21_excl_11211112141113221113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 30566404859) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30566404859 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 30566404859 R n hRn hbound
-- Prefix-21 exclusion, case 11211112212111241212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21656390395. (D_21-10460353203)*n <= 21656390395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21656390395. -/
theorem prefix21_excl_11211112212111241212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21656390395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21656390395 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21656390395 R n hRn hbound
-- Prefix-21 exclusion, case 11211112231121121221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23597296379. (D_21-10460353203)*n <= 23597296379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23597296379. -/
theorem prefix21_excl_11211112231121121221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23597296379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23597296379 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23597296379 R n hRn hbound
-- Prefix-21 exclusion, case 11211112411111121125 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24551176955. (D_21-10460353203)*n <= 24551176955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24551176955. -/
theorem prefix21_excl_11211112411111121125 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24551176955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24551176955 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24551176955 R n hRn hbound
-- Prefix-21 exclusion, case 11211113111312112412 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=25037655803. (D_21-10460353203)*n <= 25037655803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25037655803. -/
theorem prefix21_excl_11211113111312112412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 25037655803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25037655803 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 25037655803 R n hRn hbound
-- Prefix-21 exclusion, case 11211113112121141111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20866404091. (D_21-10460353203)*n <= 20866404091 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20866404091. -/
theorem prefix21_excl_11211113112121141111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20866404091) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20866404091 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20866404091 R n hRn hbound
-- Prefix-21 exclusion, case 11211113113122111142 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=26078252795. (D_21-10460353203)*n <= 26078252795 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26078252795. -/
theorem prefix21_excl_11211113113122111142 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 26078252795) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26078252795 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 26078252795 R n hRn hbound
-- Prefix-21 exclusion, case 11211113211121121332 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23464042235. (D_21-10460353203)*n <= 23464042235 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23464042235. -/
theorem prefix21_excl_11211113211121121332 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23464042235) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23464042235 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23464042235 R n hRn hbound
-- Prefix-21 exclusion, case 11211121111111361221 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=27130484219. (D_21-10460353203)*n <= 27130484219 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27130484219. -/
theorem prefix21_excl_11211121111111361221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 27130484219) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27130484219 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 27130484219 R n hRn hbound
-- Prefix-21 exclusion, case 11211121111121411123 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16773076475. (D_21-10460353203)*n <= 16773076475 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16773076475. -/
theorem prefix21_excl_11211121111121411123 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16773076475) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16773076475 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16773076475 R n hRn hbound
-- Prefix-21 exclusion, case 11211121111312311122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18953704955. (D_21-10460353203)*n <= 18953704955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18953704955. -/
theorem prefix21_excl_11211121111312311122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18953704955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18953704955 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18953704955 R n hRn hbound
-- Prefix-21 exclusion, case 11211121112121111242 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=16599643643. (D_21-10460353203)*n <= 16599643643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16599643643. -/
theorem prefix21_excl_11211121112121111242 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 16599643643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16599643643 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 16599643643 R n hRn hbound
-- Prefix-21 exclusion, case 11211121121111124312 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19007276539. (D_21-10460353203)*n <= 19007276539 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19007276539. -/
theorem prefix21_excl_11211121121111124312 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19007276539) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19007276539 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19007276539 R n hRn hbound
-- Prefix-21 exclusion, case 11211121211121112122 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=16556285435. (D_21-10460353203)*n <= 16556285435 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16556285435. -/
theorem prefix21_excl_11211121211121112122 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 16556285435) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16556285435 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 16556285435 R n hRn hbound
-- Prefix-21 exclusion, case 11211121231211112311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=25129647611. (D_21-10460353203)*n <= 25129647611 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25129647611. -/
theorem prefix21_excl_11211121231211112311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 25129647611) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25129647611 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 25129647611 R n hRn hbound
-- Prefix-21 exclusion, case 11211121321112112114 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23448890875. (D_21-10460353203)*n <= 23448890875 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23448890875. -/
theorem prefix21_excl_11211121321112112114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23448890875) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23448890875 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23448890875 R n hRn hbound
-- Prefix-21 exclusion, case 11211122111111135111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20821287419. (D_21-10460353203)*n <= 20821287419 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20821287419. -/
theorem prefix21_excl_11211122111111135111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20821287419) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20821287419 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20821287419 R n hRn hbound
-- Prefix-21 exclusion, case 11211122111211122132 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18293793275. (D_21-10460353203)*n <= 18293793275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18293793275. -/
theorem prefix21_excl_11211122111211122132 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18293793275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18293793275 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18293793275 R n hRn hbound
-- Prefix-21 exclusion, case 11211122112321131211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=32285581819. (D_21-10460353203)*n <= 32285581819 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32285581819. -/
theorem prefix21_excl_11211122112321131211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 32285581819) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32285581819 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 32285581819 R n hRn hbound
-- Prefix-21 exclusion, case 11211122121112111211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=18533515771. (D_21-10460353203)*n <= 18533515771 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18533515771. -/
theorem prefix21_excl_11211122121112111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 18533515771) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18533515771 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 18533515771 R n hRn hbound
-- Prefix-21 exclusion, case 11211122311212111121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=27887325691. (D_21-10460353203)*n <= 27887325691 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27887325691. -/
theorem prefix21_excl_11211122311212111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 27887325691) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27887325691 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 27887325691 R n hRn hbound
-- Prefix-21 exclusion, case 11211123112121111131 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=23705860603. (D_21-10460353203)*n <= 23705860603 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23705860603. -/
theorem prefix21_excl_11211123112121111131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 23705860603) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23705860603 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 23705860603 R n hRn hbound
-- Prefix-21 exclusion, case 11211123211121114111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29438007803. (D_21-10460353203)*n <= 29438007803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29438007803. -/
theorem prefix21_excl_11211123211121114111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29438007803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29438007803 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29438007803 R n hRn hbound
-- Prefix-21 exclusion, case 11211131112121112113 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19467307003. (D_21-10460353203)*n <= 19467307003 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19467307003. -/
theorem prefix21_excl_11211131112121112113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19467307003) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19467307003 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19467307003 R n hRn hbound
-- Prefix-21 exclusion, case 11211131112411111121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=27297220603. (D_21-10460353203)*n <= 27297220603 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27297220603. -/
theorem prefix21_excl_11211131112411111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 27297220603) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27297220603 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 27297220603 R n hRn hbound
-- Prefix-21 exclusion, case 11211131121111121411 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19987605499. (D_21-10460353203)*n <= 19987605499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19987605499. -/
theorem prefix21_excl_11211131121111121411 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19987605499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19987605499 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19987605499 R n hRn hbound
-- Prefix-21 exclusion, case 11211131123211121114 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=33029367803. (D_21-10460353203)*n <= 33029367803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33029367803. -/
theorem prefix21_excl_11211131123211121114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 33029367803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33029367803 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 33029367803 R n hRn hbound
-- Prefix-21 exclusion, case 11211131211121111131 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20454332411. (D_21-10460353203)*n <= 20454332411 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20454332411. -/
theorem prefix21_excl_11211131211121111131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20454332411) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20454332411 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20454332411 R n hRn hbound
-- Prefix-21 exclusion, case 11211141111121331211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=32875686907. (D_21-10460353203)*n <= 32875686907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32875686907. -/
theorem prefix21_excl_11211141111121331211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 32875686907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32875686907 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 32875686907 R n hRn hbound
-- Prefix-21 exclusion, case 11211211111121321211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=16878834299. (D_21-10460353203)*n <= 16878834299 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16878834299. -/
theorem prefix21_excl_11211211111121321211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 16878834299) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16878834299 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 16878834299 R n hRn hbound
-- Prefix-21 exclusion, case 11211211111243121111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=28611564155. (D_21-10460353203)*n <= 28611564155 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28611564155. -/
theorem prefix21_excl_11211211111243121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 28611564155) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28611564155 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 28611564155 R n hRn hbound
-- Prefix-21 exclusion, case 11211211112111211121 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=16079598203. (D_21-10460353203)*n <= 16079598203 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16079598203. -/
theorem prefix21_excl_11211211112111211121 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 16079598203) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16079598203 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 16079598203 R n hRn hbound
-- Prefix-21 exclusion, case 11211211112121131125 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=19121320571. (D_21-10460353203)*n <= 19121320571 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19121320571. -/
theorem prefix21_excl_11211211112121131125 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 19121320571) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19121320571 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 19121320571 R n hRn hbound
-- Prefix-21 exclusion, case 11211211121111131242 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=18307727995. (D_21-10460353203)*n <= 18307727995 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18307727995. -/
theorem prefix21_excl_11211211121111131242 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 18307727995) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18307727995 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 18307727995 R n hRn hbound
-- Prefix-21 exclusion, case 11211211121211121112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=16988193403. (D_21-10460353203)*n <= 16988193403 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16988193403. -/
theorem prefix21_excl_11211211121211121112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 16988193403) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16988193403 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 16988193403 R n hRn hbound
-- Prefix-21 exclusion, case 11211211211121124312 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23909800571. (D_21-10460353203)*n <= 23909800571 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23909800571. -/
theorem prefix21_excl_11211211211121124312 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23909800571) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23909800571 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23909800571 R n hRn hbound
-- Prefix-21 exclusion, case 11211211212122221111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=22489193083. (D_21-10460353203)*n <= 22489193083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22489193083. -/
theorem prefix21_excl_11211211212122221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 22489193083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22489193083 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 22489193083 R n hRn hbound
-- Prefix-21 exclusion, case 11211211221111251121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26230717051. (D_21-10460353203)*n <= 26230717051 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26230717051. -/
theorem prefix21_excl_11211211221111251121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26230717051) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26230717051 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26230717051 R n hRn hbound
-- Prefix-21 exclusion, case 11211212111111121214 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17437384315. (D_21-10460353203)*n <= 17437384315 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17437384315. -/
theorem prefix21_excl_11211212111111121214 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17437384315) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17437384315 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17437384315 R n hRn hbound
-- Prefix-21 exclusion, case 11211212111211111432 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19741728379. (D_21-10460353203)*n <= 19741728379 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19741728379. -/
theorem prefix21_excl_11211212111211111432 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19741728379) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19741728379 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19741728379 R n hRn hbound
-- Prefix-21 exclusion, case 11211212113211131113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25837313659. (D_21-10460353203)*n <= 25837313659 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25837313659. -/
theorem prefix21_excl_11211212113211131113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25837313659) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25837313659 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25837313659 R n hRn hbound
-- Prefix-21 exclusion, case 11211212122122113111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=27431353979. (D_21-10460353203)*n <= 27431353979 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27431353979. -/
theorem prefix21_excl_11211212122122113111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 27431353979) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27431353979 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 27431353979 R n hRn hbound
-- Prefix-21 exclusion, case 11211212212211111323 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=26824339067. (D_21-10460353203)*n <= 26824339067 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26824339067. -/
theorem prefix21_excl_11211212212211111323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 26824339067) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26824339067 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 26824339067 R n hRn hbound
-- Prefix-21 exclusion, case 11211212311211112211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=27187777147. (D_21-10460353203)*n <= 27187777147 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27187777147. -/
theorem prefix21_excl_11211212311211112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 27187777147) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27187777147 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 27187777147 R n hRn hbound
-- Prefix-21 exclusion, case 11211221111121212232 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20725236859. (D_21-10460353203)*n <= 20725236859 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20725236859. -/
theorem prefix21_excl_11211221111121212232 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20725236859) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20725236859 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20725236859 R n hRn hbound
-- Prefix-21 exclusion, case 11211221112121212122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21452113019. (D_21-10460353203)*n <= 21452113019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21452113019. -/
theorem prefix21_excl_11211221112121212122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21452113019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21452113019 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21452113019 R n hRn hbound
-- Prefix-21 exclusion, case 11211221121111111141 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=19556492411. (D_21-10460353203)*n <= 19556492411 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19556492411. -/
theorem prefix21_excl_11211221121111111141 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 19556492411) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19556492411 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 19556492411 R n hRn hbound
-- Prefix-21 exclusion, case 11211222111111112215 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22379207803. (D_21-10460353203)*n <= 22379207803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22379207803. -/
theorem prefix21_excl_11211222111111112215 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22379207803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22379207803 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22379207803 R n hRn hbound
-- Prefix-21 exclusion, case 11211222121221131112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=35610975355. (D_21-10460353203)*n <= 35610975355 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35610975355. -/
theorem prefix21_excl_11211222121221131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 35610975355) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35610975355 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 35610975355 R n hRn hbound
-- Prefix-21 exclusion, case 11211311112111311121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=21217328507. (D_21-10460353203)*n <= 21217328507 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21217328507. -/
theorem prefix21_excl_11211311112111311121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 21217328507) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21217328507 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 21217328507 R n hRn hbound
-- Prefix-21 exclusion, case 11211311211111321112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=23278095739. (D_21-10460353203)*n <= 23278095739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23278095739. -/
theorem prefix21_excl_11211311211111321112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 23278095739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23278095739 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 23278095739 R n hRn hbound
-- Prefix-21 exclusion, case 11211312211112211221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=30404064635. (D_21-10460353203)*n <= 30404064635 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30404064635. -/
theorem prefix21_excl_11211312211112211221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 30404064635) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30404064635 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 30404064635 R n hRn hbound
-- Prefix-21 exclusion, case 11211321111111211341 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27109515643. (D_21-10460353203)*n <= 27109515643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27109515643. -/
theorem prefix21_excl_11211321111111211341 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27109515643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27109515643 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27109515643 R n hRn hbound
-- Prefix-21 exclusion, case 11212111111111511231 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=18939161915. (D_21-10460353203)*n <= 18939161915 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18939161915. -/
theorem prefix21_excl_11212111111111511231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 18939161915) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18939161915 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 18939161915 R n hRn hbound
-- Prefix-21 exclusion, case 11212111111113111131 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=16836963643. (D_21-10460353203)*n <= 16836963643 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16836963643. -/
theorem prefix21_excl_11212111111113111131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 16836963643) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16836963643 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 16836963643 R n hRn hbound
-- Prefix-21 exclusion, case 11212111112213111211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=19347885371. (D_21-10460353203)*n <= 19347885371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19347885371. -/
theorem prefix21_excl_11212111112213111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 19347885371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19347885371 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 19347885371 R n hRn hbound
-- Prefix-21 exclusion, case 11212111121211231223 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22247103803. (D_21-10460353203)*n <= 22247103803 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22247103803. -/
theorem prefix21_excl_11212111121211231223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22247103803) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22247103803 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22247103803 R n hRn hbound
-- Prefix-21 exclusion, case 11212111121312311111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24171437371. (D_21-10460353203)*n <= 24171437371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24171437371. -/
theorem prefix21_excl_11212111121312311111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24171437371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24171437371 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24171437371 R n hRn hbound
-- Prefix-21 exclusion, case 11212111211213321131 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=31384122683. (D_21-10460353203)*n <= 31384122683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31384122683. -/
theorem prefix21_excl_11212111211213321131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 31384122683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31384122683 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 31384122683 R n hRn hbound
-- Prefix-21 exclusion, case 11212111212111311111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=19382957371. (D_21-10460353203)*n <= 19382957371 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19382957371. -/
theorem prefix21_excl_11212111212111311111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 19382957371) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19382957371 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 19382957371 R n hRn hbound
-- Prefix-21 exclusion, case 11212111221211411111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24958244155. (D_21-10460353203)*n <= 24958244155 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24958244155. -/
theorem prefix21_excl_11212111221211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24958244155) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24958244155 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24958244155 R n hRn hbound
-- Prefix-21 exclusion, case 11212111222112113311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27262588219. (D_21-10460353203)*n <= 27262588219 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27262588219. -/
theorem prefix21_excl_11212111222112113311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27262588219) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27262588219 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27262588219 R n hRn hbound
-- Prefix-21 exclusion, case 11212111231221111411 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31970710843. (D_21-10460353203)*n <= 31970710843 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31970710843. -/
theorem prefix21_excl_11212111231221111411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31970710843) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31970710843 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31970710843 R n hRn hbound
-- Prefix-21 exclusion, case 11212111311111321231 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24128079163. (D_21-10460353203)*n <= 24128079163 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24128079163. -/
theorem prefix21_excl_11212111311111321231 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24128079163) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24128079163 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24128079163 R n hRn hbound
-- Prefix-21 exclusion, case 11212112111131122313 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23681104187. (D_21-10460353203)*n <= 23681104187 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23681104187. -/
theorem prefix21_excl_11212112111131122313 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23681104187) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23681104187 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23681104187 R n hRn hbound
-- Prefix-21 exclusion, case 11212112112112112311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20649883963. (D_21-10460353203)*n <= 20649883963 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20649883963. -/
theorem prefix21_excl_11212112112112112311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20649883963) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20649883963 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20649883963 R n hRn hbound
-- Prefix-21 exclusion, case 11212112121122111121 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=21438617915. (D_21-10460353203)*n <= 21438617915 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21438617915. -/
theorem prefix21_excl_11212112121122111121 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 21438617915) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21438617915 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 21438617915 R n hRn hbound
-- Prefix-21 exclusion, case 11212112122132111122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31750740283. (D_21-10460353203)*n <= 31750740283 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31750740283. -/
theorem prefix21_excl_11212112122132111122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31750740283) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31750740283 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31750740283 R n hRn hbound
-- Prefix-21 exclusion, case 11212112132212121111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=38920067387. (D_21-10460353203)*n <= 38920067387 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>38920067387. -/
theorem prefix21_excl_11212112132212121111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 38920067387) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 38920067387 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 38920067387 R n hRn hbound
-- Prefix-21 exclusion, case 11212112211112111111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=20630276411. (D_21-10460353203)*n <= 20630276411 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20630276411. -/
theorem prefix21_excl_11212112211112111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 20630276411) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20630276411 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 20630276411 R n hRn hbound
-- Prefix-21 exclusion, case 11212112213121131121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=35752413499. (D_21-10460353203)*n <= 35752413499 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35752413499. -/
theorem prefix21_excl_11212112213121131121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 35752413499) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35752413499 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 35752413499 R n hRn hbound
-- Prefix-21 exclusion, case 11212112312121111311 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=33431497019. (D_21-10460353203)*n <= 33431497019 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33431497019. -/
theorem prefix21_excl_11212112312121111311 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 33431497019) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33431497019 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 33431497019 R n hRn hbound
-- Prefix-21 exclusion, case 11212113111122213131 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=31777526075. (D_21-10460353203)*n <= 31777526075 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31777526075. -/
theorem prefix21_excl_11212113111122213131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 31777526075) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31777526075 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 31777526075 R n hRn hbound
-- Prefix-21 exclusion, case 11212113112131121211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=31083794747. (D_21-10460353203)*n <= 31083794747 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31083794747. -/
theorem prefix21_excl_11212113112131121211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 31083794747) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31083794747 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 31083794747 R n hRn hbound
-- Prefix-21 exclusion, case 11212113211131113212 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=37352812859. (D_21-10460353203)*n <= 37352812859 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>37352812859. -/
theorem prefix21_excl_11212113211131113212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 37352812859) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 37352812859 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 37352812859 R n hRn hbound
-- Prefix-21 exclusion, case 11212121111111221413 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21063376699. (D_21-10460353203)*n <= 21063376699 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21063376699. -/
theorem prefix21_excl_11212121111111221413 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21063376699) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21063376699 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21063376699 R n hRn hbound
-- Prefix-21 exclusion, case 11212121112111122122 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20493360955. (D_21-10460353203)*n <= 20493360955 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20493360955. -/
theorem prefix21_excl_11212121112111122122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20493360955) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20493360955 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20493360955 R n hRn hbound
-- Prefix-21 exclusion, case 11212121211111121121 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=21211950907. (D_21-10460353203)*n <= 21211950907 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21211950907. -/
theorem prefix21_excl_11212121211111121121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 21211950907) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21211950907 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 21211950907 R n hRn hbound
-- Prefix-21 exclusion, case 11212122122113111113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=35949115195. (D_21-10460353203)*n <= 35949115195 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35949115195. -/
theorem prefix21_excl_11212122122113111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 35949115195) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35949115195 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 35949115195 R n hRn hbound
-- Prefix-21 exclusion, case 11212122211111211241 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=29680097083. (D_21-10460353203)*n <= 29680097083 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29680097083. -/
theorem prefix21_excl_11212122211111211241 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 29680097083) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29680097083 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 29680097083 R n hRn hbound
-- Prefix-21 exclusion, case 11212131111111113113 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24238064443. (D_21-10460353203)*n <= 24238064443 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24238064443. -/
theorem prefix21_excl_11212131111111113113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24238064443) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24238064443 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24238064443 R n hRn hbound
-- Prefix-21 exclusion, case 11212211111141111112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=22930790459. (D_21-10460353203)*n <= 22930790459 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22930790459. -/
theorem prefix21_excl_11212211111141111112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 22930790459) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22930790459 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 22930790459 R n hRn hbound
-- Prefix-21 exclusion, case 11212211122111211331 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26973894715. (D_21-10460353203)*n <= 26973894715 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26973894715. -/
theorem prefix21_excl_11212211122111211331 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26973894715) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26973894715 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26973894715 R n hRn hbound
-- Prefix-21 exclusion, case 11212211211111151111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=25449998395. (D_21-10460353203)*n <= 25449998395 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25449998395. -/
theorem prefix21_excl_11212211211111151111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 25449998395) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25449998395 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 25449998395 R n hRn hbound
-- Prefix-21 exclusion, case 11212212121131122221 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=40232448059. (D_21-10460353203)*n <= 40232448059 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>40232448059. -/
theorem prefix21_excl_11212212121131122221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 40232448059) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 40232448059 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 40232448059 R n hRn hbound
-- Prefix-21 exclusion, case 11212221111111111111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=24852233275. (D_21-10460353203)*n <= 24852233275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24852233275. -/
theorem prefix21_excl_11212221111111111111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 24852233275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24852233275 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 24852233275 R n hRn hbound
-- Prefix-21 exclusion, case 11212221111211231123 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=31742622779. (D_21-10460353203)*n <= 31742622779 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31742622779. -/
theorem prefix21_excl_11212221111211231123 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 31742622779) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31742622779 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 31742622779 R n hRn hbound
-- Prefix-21 exclusion, case 11221111111111112211 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=17757738331. (D_21-10460353203)*n <= 17757738331 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17757738331. -/
theorem prefix21_excl_11221111111111112211 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 17757738331) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17757738331 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 17757738331 R n hRn hbound
-- Prefix-21 exclusion, case 11221111111221212112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=19099506011. (D_21-10460353203)*n <= 19099506011 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19099506011. -/
theorem prefix21_excl_11221111111221212112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 19099506011) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19099506011 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 19099506011 R n hRn hbound
-- Prefix-21 exclusion, case 11221111112131111333 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22494164315. (D_21-10460353203)*n <= 22494164315 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22494164315. -/
theorem prefix21_excl_11221111112131111333 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22494164315) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22494164315 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22494164315 R n hRn hbound
-- Prefix-21 exclusion, case 11221111121331211222 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=31724258651. (D_21-10460353203)*n <= 31724258651 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31724258651. -/
theorem prefix21_excl_11221111121331211222 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 31724258651) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31724258651 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 31724258651 R n hRn hbound
-- Prefix-21 exclusion, case 11221111122211112212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21333706075. (D_21-10460353203)*n <= 21333706075 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21333706075. -/
theorem prefix21_excl_11221111122211112212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21333706075) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21333706075 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21333706075 R n hRn hbound
-- Prefix-21 exclusion, case 11221111212112112131 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21030198619. (D_21-10460353203)*n <= 21030198619 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21030198619. -/
theorem prefix21_excl_11221111212112112131 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21030198619) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21030198619 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21030198619 R n hRn hbound
-- Prefix-21 exclusion, case 11221111231113221113 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=34245393755. (D_21-10460353203)*n <= 34245393755 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>34245393755. -/
theorem prefix21_excl_11221111231113221113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 34245393755) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 34245393755 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 34245393755 R n hRn hbound
-- Prefix-21 exclusion, case 11221111311112111126 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=23627836763. (D_21-10460353203)*n <= 23627836763 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23627836763. -/
theorem prefix21_excl_11221111311112111126 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 23627836763) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23627836763 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 23627836763 R n hRn hbound
-- Prefix-21 exclusion, case 11221111313121121122 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=32911502683. (D_21-10460353203)*n <= 32911502683 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32911502683. -/
theorem prefix21_excl_11221111313121121122 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 32911502683) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32911502683 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 32911502683 R n hRn hbound
-- Prefix-21 exclusion, case 11221112111115212112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=28863291739. (D_21-10460353203)*n <= 28863291739 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28863291739. -/
theorem prefix21_excl_11221112111115212112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 28863291739) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28863291739 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 28863291739 R n hRn hbound
-- Prefix-21 exclusion, case 11221112112211223111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26368942427. (D_21-10460353203)*n <= 26368942427 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26368942427. -/
theorem prefix21_excl_11221112112211223111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26368942427) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26368942427 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26368942427 R n hRn hbound
-- Prefix-21 exclusion, case 11221112211211212412 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=29503451483. (D_21-10460353203)*n <= 29503451483 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29503451483. -/
theorem prefix21_excl_11221112211211212412 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 29503451483) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29503451483 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 29503451483 R n hRn hbound
-- Prefix-21 exclusion, case 11221112212112222211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=32344666459. (D_21-10460353203)*n <= 32344666459 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32344666459. -/
theorem prefix21_excl_11221112212112222211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 32344666459) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32344666459 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 32344666459 R n hRn hbound
-- Prefix-21 exclusion, case 11221112311112212121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=30023749979. (D_21-10460353203)*n <= 30023749979 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30023749979. -/
theorem prefix21_excl_11221112311112212121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 30023749979) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30023749979 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 30023749979 R n hRn hbound
-- Prefix-21 exclusion, case 11221113112211121112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=27989768539. (D_21-10460353203)*n <= 27989768539 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27989768539. -/
theorem prefix21_excl_11221113112211121112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 27989768539) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27989768539 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 27989768539 R n hRn hbound
-- Prefix-21 exclusion, case 11221121111211132213 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23404349275. (D_21-10460353203)*n <= 23404349275 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23404349275. -/
theorem prefix21_excl_11221121111211132213 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23404349275) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23404349275 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23404349275 R n hRn hbound
-- Prefix-21 exclusion, case 11221121112113111251 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=28046182235. (D_21-10460353203)*n <= 28046182235 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28046182235. -/
theorem prefix21_excl_11221121112113111251 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 28046182235) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28046182235 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 28046182235 R n hRn hbound
-- Prefix-21 exclusion, case 11221121213111231212 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=38316873563. (D_21-10460353203)*n <= 38316873563 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>38316873563. -/
theorem prefix21_excl_11221121213111231212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 38316873563) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 38316873563 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 38316873563 R n hRn hbound
-- Prefix-21 exclusion, case 11221122111121211211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=25215180635. (D_21-10460353203)*n <= 25215180635 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25215180635. -/
theorem prefix21_excl_11221122111121211211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 25215180635) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25215180635 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 25215180635 R n hRn hbound
-- Prefix-21 exclusion, case 11221122121111111232 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=27172659035. (D_21-10460353203)*n <= 27172659035 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27172659035. -/
theorem prefix21_excl_11221122121111111232 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 27172659035) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27172659035 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 27172659035 R n hRn hbound
-- Prefix-21 exclusion, case 11221211111112321111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=23549575259. (D_21-10460353203)*n <= 23549575259 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23549575259. -/
theorem prefix21_excl_11221211111112321111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 23549575259) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23549575259 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 23549575259 R n hRn hbound
-- Prefix-21 exclusion, case 11221211111311111211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=23392714843. (D_21-10460353203)*n <= 23392714843 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23392714843. -/
theorem prefix21_excl_11221211111311111211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 23392714843) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23392714843 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 23392714843 R n hRn hbound
-- Prefix-21 exclusion, case 11221211114111112114 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=29488300123. (D_21-10460353203)*n <= 29488300123 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29488300123. -/
theorem prefix21_excl_11221211114111112114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 29488300123) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29488300123 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 29488300123 R n hRn hbound
-- Prefix-21 exclusion, case 11221211131111111131 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=25903636571. (D_21-10460353203)*n <= 25903636571 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25903636571. -/
theorem prefix21_excl_11221211131111111131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 25903636571) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25903636571 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 25903636571 R n hRn hbound
-- Prefix-21 exclusion, case 11221211211123112121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29335294043. (D_21-10460353203)*n <= 29335294043 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29335294043. -/
theorem prefix21_excl_11221211211123112121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29335294043) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29335294043 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29335294043 R n hRn hbound
-- Prefix-21 exclusion, case 11221212121111131141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31142271067. (D_21-10460353203)*n <= 31142271067 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31142271067. -/
theorem prefix21_excl_11221212121111131141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31142271067) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31142271067 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31142271067 R n hRn hbound
-- Prefix-21 exclusion, case 11221221111221311321 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=39832314971. (D_21-10460353203)*n <= 39832314971 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>39832314971. -/
theorem prefix21_excl_11221221111221311321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 39832314971) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 39832314971 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 39832314971 R n hRn hbound
-- Prefix-21 exclusion, case 11221221122211211111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=40716051547. (D_21-10460353203)*n <= 40716051547 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>40716051547. -/
theorem prefix21_excl_11221221122211211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 40716051547) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 40716051547 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 40716051547 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111111324221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17609400863. (D_21-10460353203)*n <= 17609400863 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17609400863. -/
theorem prefix21_excl_12111111111111324221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17609400863) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17609400863 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17609400863 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111112131111 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=15338611231. (D_21-10460353203)*n <= 15338611231 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15338611231. -/
theorem prefix21_excl_12111111111112131111 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 15338611231) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15338611231 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 15338611231 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111113321311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17229390367. (D_21-10460353203)*n <= 17229390367 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17229390367. -/
theorem prefix21_excl_12111111111113321311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17229390367) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17229390367 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17229390367 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111121512141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19410018847. (D_21-10460353203)*n <= 19410018847 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19410018847. -/
theorem prefix21_excl_12111111111121512141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19410018847) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19410018847 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19410018847 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111123111112 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=15630098975. (D_21-10460353203)*n <= 15630098975 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15630098975. -/
theorem prefix21_excl_12111111111123111112 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 15630098975) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15630098975 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 15630098975 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111222121113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=16060645919. (D_21-10460353203)*n <= 16060645919 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16060645919. -/
theorem prefix21_excl_12111111111222121113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 16060645919) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16060645919 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 16060645919 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111312241121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=19963462175. (D_21-10460353203)*n <= 19963462175 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19963462175. -/
theorem prefix21_excl_12111111111312241121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 19963462175) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19963462175 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 19963462175 R n hRn hbound
-- Prefix-21 exclusion, case 12111111111321131111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=16653304351. (D_21-10460353203)*n <= 16653304351 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16653304351. -/
theorem prefix21_excl_12111111111321131111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 16653304351) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16653304351 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 16653304351 R n hRn hbound
-- Prefix-21 exclusion, case 12111111112121115122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17175818783. (D_21-10460353203)*n <= 17175818783 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17175818783. -/
theorem prefix21_excl_12111111112121115122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17175818783) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17175818783 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17175818783 R n hRn hbound
-- Prefix-21 exclusion, case 12111111112141114132 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=21784506911. (D_21-10460353203)*n <= 21784506911 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21784506911. -/
theorem prefix21_excl_12111111112141114132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 21784506911) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21784506911 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 21784506911 R n hRn hbound
-- Prefix-21 exclusion, case 12111111112411122124 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=20743909919. (D_21-10460353203)*n <= 20743909919 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20743909919. -/
theorem prefix21_excl_12111111112411122124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 20743909919) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20743909919 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 20743909919 R n hRn hbound
-- Prefix-21 exclusion, case 12111111113111131215 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=17316106783. (D_21-10460353203)*n <= 17316106783 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17316106783. -/
theorem prefix21_excl_12111111113111131215 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 17316106783) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17316106783 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 17316106783 R n hRn hbound
-- Prefix-21 exclusion, case 12111111114321211111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=26632917535. (D_21-10460353203)*n <= 26632917535 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26632917535. -/
theorem prefix21_excl_12111111114321211111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 26632917535) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26632917535 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 26632917535 R n hRn hbound
-- Prefix-21 exclusion, case 12111111121111121112 with a21>=11 (run 718): P_21=10460353203, D_21=2^(24+a)>=34359738368, S_21=15527508511. (D_21-10460353203)*n <= 15527508511 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15527508511. -/
theorem prefix21_excl_12111111121111121112 (a R n : Nat) (ha : 11 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (24 + a) - 10460353203) * n <= 15527508511) := by
  have hD : (34359738368 : Nat) <= 2 ^ (24 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (24 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 24 + a)
  have hd : 23899385165 <= 2 ^ (24 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (24 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15527508511 < (2 ^ (24 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (24 + a)) 15527508511 R n hRn hbound
-- Prefix-21 exclusion, case 12111111121123123212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20370258463. (D_21-10460353203)*n <= 20370258463 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20370258463. -/
theorem prefix21_excl_12111111121123123212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20370258463) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20370258463 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20370258463 R n hRn hbound
-- Prefix-21 exclusion, case 12111111121134112113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=21757721119. (D_21-10460353203)*n <= 21757721119 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21757721119. -/
theorem prefix21_excl_12111111121134112113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 21757721119) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21757721119 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 21757721119 R n hRn hbound
-- Prefix-21 exclusion, case 12111111121211111131 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=15840819743. (D_21-10460353203)*n <= 15840819743 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15840819743. -/
theorem prefix21_excl_12111111121211111131 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 15840819743) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15840819743 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 15840819743 R n hRn hbound
-- Prefix-21 exclusion, case 12111111121311222124 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=19957103135. (D_21-10460353203)*n <= 19957103135 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19957103135. -/
theorem prefix21_excl_12111111121311222124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 19957103135) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19957103135 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 19957103135 R n hRn hbound
-- Prefix-21 exclusion, case 12111111122221131121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19056794143. (D_21-10460353203)*n <= 19056794143 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19056794143. -/
theorem prefix21_excl_12111111122221131121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19056794143) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19056794143 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19056794143 R n hRn hbound
-- Prefix-21 exclusion, case 12111111123211112111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=18418850335. (D_21-10460353203)*n <= 18418850335 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18418850335. -/
theorem prefix21_excl_12111111123211112111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 18418850335) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18418850335 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 18418850335 R n hRn hbound
-- Prefix-21 exclusion, case 12111111131112211112 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=16833096223. (D_21-10460353203)*n <= 16833096223 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16833096223. -/
theorem prefix21_excl_12111111131112211112 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 16833096223) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16833096223 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 16833096223 R n hRn hbound
-- Prefix-21 exclusion, case 12111111131231111233 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22224448031. (D_21-10460353203)*n <= 22224448031 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22224448031. -/
theorem prefix21_excl_12111111131231111233 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22224448031) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22224448031 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22224448031 R n hRn hbound
-- Prefix-21 exclusion, case 12111111211111221131 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=15968822815. (D_21-10460353203)*n <= 15968822815 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>15968822815. -/
theorem prefix21_excl_12111111211111221131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 15968822815) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 15968822815 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 15968822815 R n hRn hbound
-- Prefix-21 exclusion, case 12111111211212221151 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19536913951. (D_21-10460353203)*n <= 19536913951 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19536913951. -/
theorem prefix21_excl_12111111211212221151 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19536913951) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19536913951 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19536913951 R n hRn hbound
-- Prefix-21 exclusion, case 12111111211411211122 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18843182623. (D_21-10460353203)*n <= 18843182623 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18843182623. -/
theorem prefix21_excl_12111111211411211122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18843182623) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18843182623 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18843182623 R n hRn hbound
-- Prefix-21 exclusion, case 12111111212111123222 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17562863135. (D_21-10460353203)*n <= 17562863135 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17562863135. -/
theorem prefix21_excl_12111111212111123222 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17562863135) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17562863135 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17562863135 R n hRn hbound
-- Prefix-21 exclusion, case 12111111231211221111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20635514399. (D_21-10460353203)*n <= 20635514399 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20635514399. -/
theorem prefix21_excl_12111111231211221111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20635514399) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20635514399 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20635514399 R n hRn hbound
-- Prefix-21 exclusion, case 12111111311111121211 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=16915525151. (D_21-10460353203)*n <= 16915525151 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16915525151. -/
theorem prefix21_excl_12111111311111121211 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 16915525151) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16915525151 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 16915525151 R n hRn hbound
-- Prefix-21 exclusion, case 12111111311123114112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23111364127. (D_21-10460353203)*n <= 23111364127 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23111364127. -/
theorem prefix21_excl_12111111311123114112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23111364127) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23111364127 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23111364127 R n hRn hbound
-- Prefix-21 exclusion, case 12111111412211111224 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=25832717855. (D_21-10460353203)*n <= 25832717855 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25832717855. -/
theorem prefix21_excl_12111111412211111224 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 25832717855) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25832717855 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 25832717855 R n hRn hbound
-- Prefix-21 exclusion, case 12111111511211112132 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27806768671. (D_21-10460353203)*n <= 27806768671 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27806768671. -/
theorem prefix21_excl_12111111511211112132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27806768671) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27806768671 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27806768671 R n hRn hbound
-- Prefix-21 exclusion, case 12111112111111144111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18212898847. (D_21-10460353203)*n <= 18212898847 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18212898847. -/
theorem prefix21_excl_12111112111111144111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18212898847) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18212898847 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18212898847 R n hRn hbound
-- Prefix-21 exclusion, case 12111112111112421214 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=20674103327. (D_21-10460353203)*n <= 20674103327 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20674103327. -/
theorem prefix21_excl_12111112111112421214 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 20674103327) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20674103327 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 20674103327 R n hRn hbound
-- Prefix-21 exclusion, case 12111112111132214112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=22127855647. (D_21-10460353203)*n <= 22127855647 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22127855647. -/
theorem prefix21_excl_12111112111132214112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 22127855647) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22127855647 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 22127855647 R n hRn hbound
-- Prefix-21 exclusion, case 12111112111211131132 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=16949151775. (D_21-10460353203)*n <= 16949151775 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>16949151775. -/
theorem prefix21_excl_12111112111211131132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 16949151775) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 16949151775 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 16949151775 R n hRn hbound
-- Prefix-21 exclusion, case 12111112111311121211 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=17240229919. (D_21-10460353203)*n <= 17240229919 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17240229919. -/
theorem prefix21_excl_12111112111311121211 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 17240229919) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17240229919 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 17240229919 R n hRn hbound
-- Prefix-21 exclusion, case 12111112113213211211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=25902524447. (D_21-10460353203)*n <= 25902524447 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25902524447. -/
theorem prefix21_excl_12111112113213211211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 25902524447) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25902524447 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 25902524447 R n hRn hbound
-- Prefix-21 exclusion, case 12111112114111321112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23375030303. (D_21-10460353203)*n <= 23375030303 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23375030303. -/
theorem prefix21_excl_12111112114111321112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23375030303) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23375030303 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23375030303 R n hRn hbound
-- Prefix-21 exclusion, case 12111112121112151311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24048334879. (D_21-10460353203)*n <= 24048334879 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24048334879. -/
theorem prefix21_excl_12111112121112151311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24048334879) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24048334879 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24048334879 R n hRn hbound
-- Prefix-21 exclusion, case 12111112122121111114 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=18646480927. (D_21-10460353203)*n <= 18646480927 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18646480927. -/
theorem prefix21_excl_12111112122121111114 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 18646480927) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18646480927 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 18646480927 R n hRn hbound
-- Prefix-21 exclusion, case 12111112123123111111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=27616426015. (D_21-10460353203)*n <= 27616426015 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27616426015. -/
theorem prefix21_excl_12111112123123111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 27616426015) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27616426015 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 27616426015 R n hRn hbound
-- Prefix-21 exclusion, case 12111112131111122112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=18629908511. (D_21-10460353203)*n <= 18629908511 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18629908511. -/
theorem prefix21_excl_12111112131111122112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 18629908511) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18629908511 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 18629908511 R n hRn hbound
-- Prefix-21 exclusion, case 12111112211322111112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=22827946015. (D_21-10460353203)*n <= 22827946015 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22827946015. -/
theorem prefix21_excl_12111112211322111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 22827946015) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22827946015 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 22827946015 R n hRn hbound
-- Prefix-21 exclusion, case 12111112213111211141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21721059359. (D_21-10460353203)*n <= 21721059359 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21721059359. -/
theorem prefix21_excl_12111112213111211141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21721059359) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21721059359 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21721059359 R n hRn hbound
-- Prefix-21 exclusion, case 12111112312111221123 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23781826591. (D_21-10460353203)*n <= 23781826591 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23781826591. -/
theorem prefix21_excl_12111112312111221123 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23781826591) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23781826591 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23781826591 R n hRn hbound
-- Prefix-21 exclusion, case 12111112411111231111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=26829619231. (D_21-10460353203)*n <= 26829619231 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26829619231. -/
theorem prefix21_excl_12111112411111231111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 26829619231) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26829619231 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 26829619231 R n hRn hbound
-- Prefix-21 exclusion, case 12111113111121212411 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20807357471. (D_21-10460353203)*n <= 20807357471 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20807357471. -/
theorem prefix21_excl_12111113111121212411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20807357471) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20807357471 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20807357471 R n hRn hbound
-- Prefix-21 exclusion, case 12111113121111111131 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=19101742111. (D_21-10460353203)*n <= 19101742111 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19101742111. -/
theorem prefix21_excl_12111113121111111131 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 19101742111) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19101742111 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 19101742111 R n hRn hbound
-- Prefix-21 exclusion, case 12111113221111114111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24478737439. (D_21-10460353203)*n <= 24478737439 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24478737439. -/
theorem prefix21_excl_12111113221111114111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24478737439) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24478737439 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24478737439 R n hRn hbound
-- Prefix-21 exclusion, case 12111114111111112222 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21387586591. (D_21-10460353203)*n <= 21387586591 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21387586591. -/
theorem prefix21_excl_12111114111111112222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21387586591) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21387586591 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21387586591 R n hRn hbound
-- Prefix-21 exclusion, case 12111121111111311332 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=17597766431. (D_21-10460353203)*n <= 17597766431 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17597766431. -/
theorem prefix21_excl_12111121111111311332 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 17597766431) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17597766431 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 17597766431 R n hRn hbound
-- Prefix-21 exclusion, case 12111121111121311132 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=17440906015. (D_21-10460353203)*n <= 17440906015 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17440906015. -/
theorem prefix21_excl_12111121111121311132 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 17440906015) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17440906015 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 17440906015 R n hRn hbound
-- Prefix-21 exclusion, case 12111121111215131112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26534566687. (D_21-10460353203)*n <= 26534566687 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26534566687. -/
theorem prefix21_excl_12111121111215131112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26534566687) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26534566687 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26534566687 R n hRn hbound
-- Prefix-21 exclusion, case 12111121111242111221 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=22999620383. (D_21-10460353203)*n <= 22999620383 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22999620383. -/
theorem prefix21_excl_12111121111242111221 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 22999620383) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22999620383 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 22999620383 R n hRn hbound
-- Prefix-21 exclusion, case 12111121112111212111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=17111431967. (D_21-10460353203)*n <= 17111431967 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17111431967. -/
theorem prefix21_excl_12111121112111212111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 17111431967) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17111431967 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 17111431967 R n hRn hbound
-- Prefix-21 exclusion, case 12111121112121121113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=17535908639. (D_21-10460353203)*n <= 17535908639 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17535908639. -/
theorem prefix21_excl_12111121112121121113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 17535908639) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17535908639 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 17535908639 R n hRn hbound
-- Prefix-21 exclusion, case 12111121121132311211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=24820665119. (D_21-10460353203)*n <= 24820665119 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24820665119. -/
theorem prefix21_excl_12111121121132311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 24820665119) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24820665119 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 24820665119 R n hRn hbound
-- Prefix-21 exclusion, case 12111121122113122212 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23400057631. (D_21-10460353203)*n <= 23400057631 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23400057631. -/
theorem prefix21_excl_12111121122113122212 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23400057631) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23400057631 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23400057631 R n hRn hbound
-- Prefix-21 exclusion, case 12111121211111211181 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22906544927. (D_21-10460353203)*n <= 22906544927 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22906544927. -/
theorem prefix21_excl_12111121211111211181 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22906544927) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22906544927 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22906544927 R n hRn hbound
-- Prefix-21 exclusion, case 12111121221111212411 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=21692515103. (D_21-10460353203)*n <= 21692515103 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21692515103. -/
theorem prefix21_excl_12111121221111212411 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 21692515103) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21692515103 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 21692515103 R n hRn hbound
-- Prefix-21 exclusion, case 12111121221212113112 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23079977759. (D_21-10460353203)*n <= 23079977759 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23079977759. -/
theorem prefix21_excl_12111121221212113112 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23079977759) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23079977759 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23079977759 R n hRn hbound
-- Prefix-21 exclusion, case 12111121312311111122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=29609145119. (D_21-10460353203)*n <= 29609145119 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29609145119. -/
theorem prefix21_excl_12111121312311111122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 29609145119) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29609145119 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 29609145119 R n hRn hbound
-- Prefix-21 exclusion, case 12111121411311121111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=33193808671. (D_21-10460353203)*n <= 33193808671 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33193808671. -/
theorem prefix21_excl_12111121411311121111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 33193808671) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33193808671 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 33193808671 R n hRn hbound
-- Prefix-21 exclusion, case 12111122111111123112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=18536326943. (D_21-10460353203)*n <= 18536326943 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18536326943. -/
theorem prefix21_excl_12111122111111123112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 18536326943) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18536326943 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 18536326943 R n hRn hbound
-- Prefix-21 exclusion, case 12111122121121112311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21439399711. (D_21-10460353203)*n <= 21439399711 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21439399711. -/
theorem prefix21_excl_12111122121121112311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21439399711) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21439399711 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21439399711 R n hRn hbound
-- Prefix-21 exclusion, case 12111122311211212211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=30702638879. (D_21-10460353203)*n <= 30702638879 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30702638879. -/
theorem prefix21_excl_12111122311211212211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 30702638879) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30702638879 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 30702638879 R n hRn hbound
-- Prefix-21 exclusion, case 12111123111121121212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=22919937823. (D_21-10460353203)*n <= 22919937823 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22919937823. -/
theorem prefix21_excl_12111123111121121212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 22919937823) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22919937823 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 22919937823 R n hRn hbound
-- Prefix-21 exclusion, case 12111123111231121131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31196151583. (D_21-10460353203)*n <= 31196151583 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31196151583. -/
theorem prefix21_excl_12111123111231121131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31196151583) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31196151583 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31196151583 R n hRn hbound
-- Prefix-21 exclusion, case 12111123211122211121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=32790191903. (D_21-10460353203)*n <= 32790191903 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32790191903. -/
theorem prefix21_excl_12111123211122211121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 32790191903) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32790191903 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 32790191903 R n hRn hbound
-- Prefix-21 exclusion, case 12111131111111432121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=26164432159. (D_21-10460353203)*n <= 26164432159 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26164432159. -/
theorem prefix21_excl_12111131111111432121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 26164432159) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26164432159 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 26164432159 R n hRn hbound
-- Prefix-21 exclusion, case 12111131121211411111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=26337864991. (D_21-10460353203)*n <= 26337864991 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26337864991. -/
theorem prefix21_excl_12111131121211411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 26337864991) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26337864991 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 26337864991 R n hRn hbound
-- Prefix-21 exclusion, case 12111131221111121212 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24690253087. (D_21-10460353203)*n <= 24690253087 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24690253087. -/
theorem prefix21_excl_12111131221111121212 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24690253087) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24690253087 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24690253087 R n hRn hbound
-- Prefix-21 exclusion, case 12111132111111111511 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=23209714975. (D_21-10460353203)*n <= 23209714975 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23209714975. -/
theorem prefix21_excl_12111132111111111511 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 23209714975) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23209714975 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 23209714975 R n hRn hbound
-- Prefix-21 exclusion, case 12111132111211213321 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=32113370399. (D_21-10460353203)*n <= 32113370399 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32113370399. -/
theorem prefix21_excl_12111132111211213321 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 32113370399) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32113370399 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 32113370399 R n hRn hbound
-- Prefix-21 exclusion, case 12111211111111332211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19045701535. (D_21-10460353203)*n <= 19045701535 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19045701535. -/
theorem prefix21_excl_12111211111111332211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19045701535) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19045701535 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19045701535 R n hRn hbound
-- Prefix-21 exclusion, case 12111211111214111231 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20466309023. (D_21-10460353203)*n <= 20466309023 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20466309023. -/
theorem prefix21_excl_12111211111214111231 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20466309023) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20466309023 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20466309023 R n hRn hbound
-- Prefix-21 exclusion, case 12111211111321112124 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=20086298527. (D_21-10460353203)*n <= 20086298527 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20086298527. -/
theorem prefix21_excl_12111211111321112124 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 20086298527) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20086298527 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 20086298527 R n hRn hbound
-- Prefix-21 exclusion, case 12111211112111223114 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=19566000031. (D_21-10460353203)*n <= 19566000031 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19566000031. -/
theorem prefix21_excl_12111211112111223114 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 19566000031) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19566000031 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 19566000031 R n hRn hbound
-- Prefix-21 exclusion, case 12111211121111122111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=17901815711. (D_21-10460353203)*n <= 17901815711 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>17901815711. -/
theorem prefix21_excl_12111211121111122111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 17901815711) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 17901815711 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 17901815711 R n hRn hbound
-- Prefix-21 exclusion, case 12111211121211112421 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20206159775. (D_21-10460353203)*n <= 20206159775 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20206159775. -/
theorem prefix21_excl_12111211121211112421 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20206159775) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20206159775 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20206159775 R n hRn hbound
-- Prefix-21 exclusion, case 12111211131121111121 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=19999582111. (D_21-10460353203)*n <= 19999582111 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19999582111. -/
theorem prefix21_excl_12111211131121111121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 19999582111) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19999582111 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 19999582111 R n hRn hbound
-- Prefix-21 exclusion, case 12111211211111243121 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=24354480031. (D_21-10460353203)*n <= 24354480031 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24354480031. -/
theorem prefix21_excl_12111211211111243121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 24354480031) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24354480031 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 24354480031 R n hRn hbound
-- Prefix-21 exclusion, case 12111211222111211521 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=29516611487. (D_21-10460353203)*n <= 29516611487 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29516611487. -/
theorem prefix21_excl_12111211222111211521 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 29516611487) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29516611487 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 29516611487 R n hRn hbound
-- Prefix-21 exclusion, case 12111212111211121222 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=19872687007. (D_21-10460353203)*n <= 19872687007 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>19872687007. -/
theorem prefix21_excl_12111212111211121222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 19872687007) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 19872687007 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 19872687007 R n hRn hbound
-- Prefix-21 exclusion, case 12111212111311111321 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21260149663. (D_21-10460353203)*n <= 21260149663 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21260149663. -/
theorem prefix21_excl_12111212111311111321 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21260149663) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21260149663 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21260149663 R n hRn hbound
-- Prefix-21 exclusion, case 12111212113212112131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=29189497759. (D_21-10460353203)*n <= 29189497759 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>29189497759. -/
theorem prefix21_excl_12111212113212112131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 29189497759) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 29189497759 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 29189497759 R n hRn hbound
-- Prefix-21 exclusion, case 12111212121121213113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23961076639. (D_21-10460353203)*n <= 23961076639 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23961076639. -/
theorem prefix21_excl_12111212121121213113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23961076639) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23961076639 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23961076639 R n hRn hbound
-- Prefix-21 exclusion, case 12111212131111111113 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=22965765023. (D_21-10460353203)*n <= 22965765023 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22965765023. -/
theorem prefix21_excl_12111212131111111113 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 22965765023) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22965765023 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 22965765023 R n hRn hbound
-- Prefix-21 exclusion, case 12111212311212221211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=38593024927. (D_21-10460353203)*n <= 38593024927 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>38593024927. -/
theorem prefix21_excl_12111212311212221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 38593024927) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 38593024927 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 38593024927 R n hRn hbound
-- Prefix-21 exclusion, case 12111212312111123112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=33538036639. (D_21-10460353203)*n <= 33538036639 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33538036639. -/
theorem prefix21_excl_12111212312111123112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 33538036639) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33538036639 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 33538036639 R n hRn hbound
-- Prefix-21 exclusion, case 12111213211121121141 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31016901535. (D_21-10460353203)*n <= 31016901535 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31016901535. -/
theorem prefix21_excl_12111213211121121141 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31016901535) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31016901535 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31016901535 R n hRn hbound
-- Prefix-21 exclusion, case 12111221111111351111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26538625439. (D_21-10460353203)*n <= 26538625439 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26538625439. -/
theorem prefix21_excl_12111221111111351111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26538625439) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26538625439 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26538625439 R n hRn hbound
-- Prefix-21 exclusion, case 12111221112111221323 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=24357996959. (D_21-10460353203)*n <= 24357996959 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24357996959. -/
theorem prefix21_excl_12111221112111221323 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 24357996959) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24357996959 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 24357996959 R n hRn hbound
-- Prefix-21 exclusion, case 12111221112411221211 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=38002919839. (D_21-10460353203)*n <= 38002919839 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>38002919839. -/
theorem prefix21_excl_12111221112411221211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 38002919839) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 38002919839 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 38002919839 R n hRn hbound
-- Prefix-21 exclusion, case 12111221121211113122 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23490832799. (D_21-10460353203)*n <= 23490832799 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23490832799. -/
theorem prefix21_excl_12111221121211113122 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23490832799) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23490832799 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23490832799 R n hRn hbound
-- Prefix-21 exclusion, case 12111221211411111124 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=32547494303. (D_21-10460353203)*n <= 32547494303 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32547494303. -/
theorem prefix21_excl_12111221211411111124 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 32547494303) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32547494303 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 32547494303 R n hRn hbound
-- Prefix-21 exclusion, case 12111222111211122211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=25508241823. (D_21-10460353203)*n <= 25508241823 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25508241823. -/
theorem prefix21_excl_12111222111211122211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 25508241823) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25508241823 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 25508241823 R n hRn hbound
-- Prefix-21 exclusion, case 12111222211113212111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=35155345823. (D_21-10460353203)*n <= 35155345823 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35155345823. -/
theorem prefix21_excl_12111222211113212111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 35155345823) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35155345823 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 35155345823 R n hRn hbound
-- Prefix-21 exclusion, case 12111231121211111311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=30597049759. (D_21-10460353203)*n <= 30597049759 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30597049759. -/
theorem prefix21_excl_12111231121211111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 30597049759) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30597049759 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 30597049759 R n hRn hbound
-- Prefix-21 exclusion, case 12111311112111211131 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=22153593503. (D_21-10460353203)*n <= 22153593503 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22153593503. -/
theorem prefix21_excl_12111311112111211131 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 22153593503) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22153593503 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 22153593503 R n hRn hbound
-- Prefix-21 exclusion, case 12111311131121211411 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=32415998623. (D_21-10460353203)*n <= 32415998623 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32415998623. -/
theorem prefix21_excl_12111311131121211411 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 32415998623) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32415998623 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 32415998623 R n hRn hbound
-- Prefix-21 exclusion, case 12111311211111214111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=25019667103. (D_21-10460353203)*n <= 25019667103 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25019667103. -/
theorem prefix21_excl_12111311211111214111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 25019667103) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25019667103 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 25019667103 R n hRn hbound
-- Prefix-21 exclusion, case 12111312122122111113 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=38951525023. (D_21-10460353203)*n <= 38951525023 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>38951525023. -/
theorem prefix21_excl_12111312122122111113 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 38951525023) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 38951525023 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 38951525023 R n hRn hbound
-- Prefix-21 exclusion, case 12111321121211221111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=34029790879. (D_21-10460353203)*n <= 34029790879 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>34029790879. -/
theorem prefix21_excl_12111321121211221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 34029790879) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 34029790879 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 34029790879 R n hRn hbound
-- Prefix-21 exclusion, case 12112111111151111311 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21911335519. (D_21-10460353203)*n <= 21911335519 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21911335519. -/
theorem prefix21_excl_12112111111151111311 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21911335519) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21911335519 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21911335519 R n hRn hbound
-- Prefix-21 exclusion, case 12112111111213212111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20222292575. (D_21-10460353203)*n <= 20222292575 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20222292575. -/
theorem prefix21_excl_12112111111213212111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20222292575) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20222292575 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20222292575 R n hRn hbound
-- Prefix-21 exclusion, case 12112111111322221111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=23868813919. (D_21-10460353203)*n <= 23868813919 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23868813919. -/
theorem prefix21_excl_12112111111322221111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 23868813919) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23868813919 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 23868813919 R n hRn hbound
-- Prefix-21 exclusion, case 12112111112111323114 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=22811644511. (D_21-10460353203)*n <= 22811644511 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22811644511. -/
theorem prefix21_excl_12112111112111323114 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 22811644511) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22811644511 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 22811644511 R n hRn hbound
-- Prefix-21 exclusion, case 12112111121112111212 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=18956329567. (D_21-10460353203)*n <= 18956329567 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>18956329567. -/
theorem prefix21_excl_12112111121112111212 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 18956329567) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 18956329567 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 18956329567 R n hRn hbound
-- Prefix-21 exclusion, case 12112111121131112122 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=20387439199. (D_21-10460353203)*n <= 20387439199 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20387439199. -/
theorem prefix21_excl_12112111121131112122 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 20387439199) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20387439199 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 20387439199 R n hRn hbound
-- Prefix-21 exclusion, case 12112111211111312421 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=23305157215. (D_21-10460353203)*n <= 23305157215 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23305157215. -/
theorem prefix21_excl_12112111211111312421 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 23305157215) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23305157215 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 23305157215 R n hRn hbound
-- Prefix-21 exclusion, case 12112111212111211121 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=20319222367. (D_21-10460353203)*n <= 20319222367 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20319222367. -/
theorem prefix21_excl_12112111212111211121 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 20319222367) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20319222367 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 20319222367 R n hRn hbound
-- Prefix-21 exclusion, case 12112111221211121112 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=22136412767. (D_21-10460353203)*n <= 22136412767 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22136412767. -/
theorem prefix21_excl_12112111221211121112 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 22136412767) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22136412767 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 22136412767 R n hRn hbound
-- Prefix-21 exclusion, case 12112111231121211111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=26286660191. (D_21-10460353203)*n <= 26286660191 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26286660191. -/
theorem prefix21_excl_12112111231121211111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 26286660191) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26286660191 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 26286660191 R n hRn hbound
-- Prefix-21 exclusion, case 12112112112112311113 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23465197151. (D_21-10460353203)*n <= 23465197151 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23465197151. -/
theorem prefix21_excl_12112112112112311113 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23465197151) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23465197151 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23465197151 R n hRn hbound
-- Prefix-21 exclusion, case 12112121111111212141 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=21194335327. (D_21-10460353203)*n <= 21194335327 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>21194335327. -/
theorem prefix21_excl_12112121111111212141 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 21194335327) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 21194335327 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 21194335327 R n hRn hbound
-- Prefix-21 exclusion, case 12112121111212112312 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=22961808479. (D_21-10460353203)*n <= 22961808479 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22961808479. -/
theorem prefix21_excl_12112121111212112312 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 22961808479) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22961808479 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 22961808479 R n hRn hbound
-- Prefix-21 exclusion, case 12112121112111114321 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25456157791. (D_21-10460353203)*n <= 25456157791 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25456157791. -/
theorem prefix21_excl_12112121112111114321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25456157791) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25456157791 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25456157791 R n hRn hbound
-- Prefix-21 exclusion, case 12112121122111121111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=24074765407. (D_21-10460353203)*n <= 24074765407 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24074765407. -/
theorem prefix21_excl_12112121122111121111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 24074765407) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24074765407 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 24074765407 R n hRn hbound
-- Prefix-21 exclusion, case 12112121132111311132 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=35673277535. (D_21-10460353203)*n <= 35673277535 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35673277535. -/
theorem prefix21_excl_12112121132111311132 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 35673277535) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35673277535 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 35673277535 R n hRn hbound
-- Prefix-21 exclusion, case 12112121211111112214 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23221957727. (D_21-10460353203)*n <= 23221957727 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23221957727. -/
theorem prefix21_excl_12112121211111112214 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23221957727) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23221957727 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23221957727 R n hRn hbound
-- Prefix-21 exclusion, case 12112121221221131111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=36453725279. (D_21-10460353203)*n <= 36453725279 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>36453725279. -/
theorem prefix21_excl_12112121221221131111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 36453725279) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 36453725279 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 36453725279 R n hRn hbound
-- Prefix-21 exclusion, case 12112122112111111511 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=27837004895. (D_21-10460353203)*n <= 27837004895 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27837004895. -/
theorem prefix21_excl_12112122112111111511 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 27837004895) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27837004895 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 27837004895 R n hRn hbound
-- Prefix-21 exclusion, case 12112122122111113231 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=37153815647. (D_21-10460353203)*n <= 37153815647 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>37153815647. -/
theorem prefix21_excl_12112122122111113231 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 37153815647) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 37153815647 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 37153815647 R n hRn hbound
-- Prefix-21 exclusion, case 12112122211111111111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=27864898655. (D_21-10460353203)*n <= 27864898655 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27864898655. -/
theorem prefix21_excl_12112122211111111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 27864898655) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27864898655 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 27864898655 R n hRn hbound
-- Prefix-21 exclusion, case 12112211112211221112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=25444523359. (D_21-10460353203)*n <= 25444523359 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25444523359. -/
theorem prefix21_excl_12112211112211221112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 25444523359) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25444523359 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 25444523359 R n hRn hbound
-- Prefix-21 exclusion, case 12112211311112211223 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=33394298207. (D_21-10460353203)*n <= 33394298207 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>33394298207. -/
theorem prefix21_excl_12112211311112211223 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 33394298207) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 33394298207 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 33394298207 R n hRn hbound
-- Prefix-21 exclusion, case 12112212111141111121 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=30889735519. (D_21-10460353203)*n <= 30889735519 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>30889735519. -/
theorem prefix21_excl_12112212111141111121 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 30889735519) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 30889735519 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 30889735519 R n hRn hbound
-- Prefix-21 exclusion, case 12112221111211112213 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=28652355935. (D_21-10460353203)*n <= 28652355935 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>28652355935. -/
theorem prefix21_excl_12112221111211112213 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 28652355935) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 28652355935 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 28652355935 R n hRn hbound
-- Prefix-21 exclusion, case 12121111111111113242 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=20271061631. (D_21-10460353203)*n <= 20271061631 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20271061631. -/
theorem prefix21_excl_12121111111111113242 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 20271061631) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20271061631 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 20271061631 R n hRn hbound
-- Prefix-21 exclusion, case 12121111111131111312 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20159486591. (D_21-10460353203)*n <= 20159486591 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20159486591. -/
theorem prefix21_excl_12121111111131111312 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20159486591) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20159486591 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20159486591 R n hRn hbound
-- Prefix-21 exclusion, case 12121111111211341121 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=23839152767. (D_21-10460353203)*n <= 23839152767 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23839152767. -/
theorem prefix21_excl_12121111111211341121 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 23839152767) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23839152767 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 23839152767 R n hRn hbound
-- Prefix-21 exclusion, case 12121111111221413111 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=25672915583. (D_21-10460353203)*n <= 25672915583 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25672915583. -/
theorem prefix21_excl_12121111111221413111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 25672915583) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25672915583 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 25672915583 R n hRn hbound
-- Prefix-21 exclusion, case 12121111112112122211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=20791360127. (D_21-10460353203)*n <= 20791360127 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>20791360127. -/
theorem prefix21_excl_12121111112112122211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 20791360127) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 20791360127 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 20791360127 R n hRn hbound
-- Prefix-21 exclusion, case 12121111112312112211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=23855725183. (D_21-10460353203)*n <= 23855725183 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23855725183. -/
theorem prefix21_excl_12121111112312112211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 23855725183) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23855725183 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 23855725183 R n hRn hbound
-- Prefix-21 exclusion, case 12121111114122111112 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=26506934911. (D_21-10460353203)*n <= 26506934911 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26506934911. -/
theorem prefix21_excl_12121111114122111112 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 26506934911) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26506934911 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 26506934911 R n hRn hbound
-- Prefix-21 exclusion, case 12121111121221211111 with a21>=9 (run 718): P_21=10460353203, D_21=2^(26+a)>=34359738368, S_21=22102608511. (D_21-10460353203)*n <= 22102608511 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>22102608511. -/
theorem prefix21_excl_12121111121221211111 (a R n : Nat) (ha : 9 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (26 + a) - 10460353203) * n <= 22102608511) := by
  have hD : (34359738368 : Nat) <= 2 ^ (26 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (26 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 26 + a)
  have hd : 23899385165 <= 2 ^ (26 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (26 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 22102608511 < (2 ^ (26 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (26 + a)) 22102608511 R n hRn hbound
-- Prefix-21 exclusion, case 12121111122131112111 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=23925869183. (D_21-10460353203)*n <= 23925869183 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23925869183. -/
theorem prefix21_excl_12121111122131112111 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 23925869183) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23925869183 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 23925869183 R n hRn hbound
-- Prefix-21 exclusion, case 12121111132211111141 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=26973661823. (D_21-10460353203)*n <= 26973661823 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26973661823. -/
theorem prefix21_excl_12121111132211111141 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 26973661823) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26973661823 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 26973661823 R n hRn hbound
-- Prefix-21 exclusion, case 12121111211112151311 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27727323775. (D_21-10460353203)*n <= 27727323775 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27727323775. -/
theorem prefix21_excl_12121111211112151311 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27727323775) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27727323775 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27727323775 R n hRn hbound
-- Prefix-21 exclusion, case 12121111213123111111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=31295414911. (D_21-10460353203)*n <= 31295414911 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31295414911. -/
theorem prefix21_excl_12121111213123111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 31295414911) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31295414911 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 31295414911 R n hRn hbound
-- Prefix-21 exclusion, case 12121111231112311211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=31155126911. (D_21-10460353203)*n <= 31155126911 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31155126911. -/
theorem prefix21_excl_12121111231112311211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 31155126911) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31155126911 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 31155126911 R n hRn hbound
-- Prefix-21 exclusion, case 12121112112211113132 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=25426159231. (D_21-10460353203)*n <= 25426159231 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25426159231. -/
theorem prefix21_excl_12121112112211113132 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 25426159231) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25426159231 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 25426159231 R n hRn hbound
-- Prefix-21 exclusion, case 12121112121113111113 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=24112694911. (D_21-10460353203)*n <= 24112694911 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>24112694911. -/
theorem prefix21_excl_12121112121113111113 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 24112694911) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 24112694911 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 24112694911 R n hRn hbound
-- Prefix-21 exclusion, case 12121112212114111111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=32475625087. (D_21-10460353203)*n <= 32475625087 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32475625087. -/
theorem prefix21_excl_12121112212114111111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 32475625087) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32475625087 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 32475625087 R n hRn hbound
-- Prefix-21 exclusion, case 12121113211212112211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=35463487103. (D_21-10460353203)*n <= 35463487103 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>35463487103. -/
theorem prefix21_excl_12121113211212112211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 35463487103) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 35463487103 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 35463487103 R n hRn hbound
-- Prefix-21 exclusion, case 12121121111134111211 with a21>=6 (run 718): P_21=10460353203, D_21=2^(29+a)>=34359738368, S_21=31745231999. (D_21-10460353203)*n <= 31745231999 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31745231999. -/
theorem prefix21_excl_12121121111134111211 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (29 + a) - 10460353203) * n <= 31745231999) := by
  have hD : (34359738368 : Nat) <= 2 ^ (29 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (29 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 29 + a)
  have hd : 23899385165 <= 2 ^ (29 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (29 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31745231999 < (2 ^ (29 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (29 + a)) 31745231999 R n hRn hbound
-- Prefix-21 exclusion, case 12121121121121123111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=26013084799. (D_21-10460353203)*n <= 26013084799 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26013084799. -/
theorem prefix21_excl_12121121121121123111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 26013084799) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26013084799 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 26013084799 R n hRn hbound
-- Prefix-21 exclusion, case 12121121211221111211 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=27061967999. (D_21-10460353203)*n <= 27061967999 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27061967999. -/
theorem prefix21_excl_12121121211221111211 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 27061967999) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27061967999 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 27061967999 R n hRn hbound
-- Prefix-21 exclusion, case 12121122111121111111 with a21>=10 (run 718): P_21=10460353203, D_21=2^(25+a)>=34359738368, S_21=25748792447. (D_21-10460353203)*n <= 25748792447 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25748792447. -/
theorem prefix21_excl_12121122111121111111 (a R n : Nat) (ha : 10 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (25 + a) - 10460353203) * n <= 25748792447) := by
  have hD : (34359738368 : Nat) <= 2 ^ (25 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (25 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 25 + a)
  have hd : 23899385165 <= 2 ^ (25 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (25 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25748792447 < (2 ^ (25 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (25 + a)) 25748792447 R n hRn hbound
-- Prefix-21 exclusion, case 12121122121111411111 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=32672326783. (D_21-10460353203)*n <= 32672326783 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>32672326783. -/
theorem prefix21_excl_12121122121111411111 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 32672326783) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 32672326783 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 32672326783 R n hRn hbound
-- Prefix-21 exclusion, case 12121131212111121211 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=36200239231. (D_21-10460353203)*n <= 36200239231 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>36200239231. -/
theorem prefix21_excl_12121131212111121211 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 36200239231) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 36200239231 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 36200239231 R n hRn hbound
-- Prefix-21 exclusion, case 12121211111112214131 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=27438630271. (D_21-10460353203)*n <= 27438630271 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>27438630271. -/
theorem prefix21_excl_12121211111112214131 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 27438630271) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 27438630271 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 27438630271 R n hRn hbound
-- Prefix-21 exclusion, case 12121211111121121222 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=23994254719. (D_21-10460353203)*n <= 23994254719 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>23994254719. -/
theorem prefix21_excl_12121211111121121222 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 23994254719) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 23994254719 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 23994254719 R n hRn hbound
-- Prefix-21 exclusion, case 12121211121111221221 with a21>=7 (run 718): P_21=10460353203, D_21=2^(28+a)>=34359738368, S_21=25778300287. (D_21-10460353203)*n <= 25778300287 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>25778300287. -/
theorem prefix21_excl_12121211121111221221 (a R n : Nat) (ha : 7 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (28 + a) - 10460353203) * n <= 25778300287) := by
  have hD : (34359738368 : Nat) <= 2 ^ (28 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (28 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 28 + a)
  have hd : 23899385165 <= 2 ^ (28 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (28 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 25778300287 < (2 ^ (28 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (28 + a)) 25778300287 R n hRn hbound
-- Prefix-21 exclusion, case 12121211211122211321 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=31613736319. (D_21-10460353203)*n <= 31613736319 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>31613736319. -/
theorem prefix21_excl_12121211211122211321 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 31613736319) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 31613736319 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 31613736319 R n hRn hbound
-- Prefix-21 exclusion, case 12121211311131111421 with a21>=4 (run 718): P_21=10460353203, D_21=2^(31+a)>=34359738368, S_21=41483990399. (D_21-10460353203)*n <= 41483990399 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>41483990399. -/
theorem prefix21_excl_12121211311131111421 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (31 + a) - 10460353203) * n <= 41483990399) := by
  have hD : (34359738368 : Nat) <= 2 ^ (31 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (31 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 31 + a)
  have hd : 23899385165 <= 2 ^ (31 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (31 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 41483990399 < (2 ^ (31 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (31 + a)) 41483990399 R n hRn hbound
-- Prefix-21 exclusion, case 12121212111111211212 with a21>=8 (run 718): P_21=10460353203, D_21=2^(27+a)>=34359738368, S_21=26721967487. (D_21-10460353203)*n <= 26721967487 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>26721967487. -/
theorem prefix21_excl_12121212111111211212 (a R n : Nat) (ha : 8 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (27 + a) - 10460353203) * n <= 26721967487) := by
  have hD : (34359738368 : Nat) <= 2 ^ (27 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (27 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 27 + a)
  have hd : 23899385165 <= 2 ^ (27 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (27 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 26721967487 < (2 ^ (27 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (27 + a)) 26721967487 R n hRn hbound
-- Prefix-21 exclusion, case 12121212111412112112 with a21>=5 (run 718): P_21=10460353203, D_21=2^(30+a)>=34359738368, S_21=41977503103. (D_21-10460353203)*n <= 41977503103 impossible for n>=2 since D_21-10460353203>=23899385165 and 23899385165*2=47798770330>41977503103. -/
theorem prefix21_excl_12121212111412112112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (30 + a) - 10460353203) * n <= 41977503103) := by
  have hD : (34359738368 : Nat) <= 2 ^ (30 + a) := by
    calc (34359738368 : Nat) = 2 ^ 35 := by decide
    _ <= 2 ^ (30 + a) := Nat.pow_le_pow_right (by omega) (by omega : 35 <= 30 + a)
  have hd : 23899385165 <= 2 ^ (30 + a) - 10460353203 := by omega
  have hdiff : 23899385165 * R <= (2 ^ (30 + a) - 10460353203) * R := Nat.mul_le_mul_right R hd
  have hbound : 41977503103 < (2 ^ (30 + a) - 10460353203) * R := by omega
  exact fullU_exclusion 10460353203 (2 ^ (30 + a)) 41977503103 R n hRn hbound
-- Prefix-21 residual (run 718): surviving prefixes have A_21 in (24, 25, 26, 27, 28, 29, 30, 31, 32, 33), D_21 < 10460353203 = P_21: no eligible bound at prefix 21. Residual count in run 718 census: 870 of 954. -/
theorem prefix21_residual (A : Nat) (hA : A = 24 ∨ A = 25 ∨ A = 26 ∨ A = 27 ∨ A = 28 ∨ A = 29 ∨ A = 30 ∨ A = 31 ∨ A = 32 ∨ A = 33) : 2 ^ A < 10460353203 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
