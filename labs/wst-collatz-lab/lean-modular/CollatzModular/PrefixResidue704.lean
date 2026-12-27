-- PrefixResidue704.lean -- run 704: m=29 pinning + prefix-7 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue703
namespace CollatzLab
theorem t_form_45753584909922 (x : Nat) : x = 45753584909922 * (x / 45753584909922) + x % 45753584909922 :=
  (Nat.div_add_mod x 45753584909922).symm
theorem pin29_t_form (x G : Nat)
    (hpin : G % 68630377364883 = (2 ^ (x % 45753584909922)) % 68630377364883) :
    G % 68630377364883 = (2 ^ (x % 45753584909922)) % 68630377364883 ∧ x = 45753584909922 * (x / 45753584909922) + x % 45753584909922 :=
  ⟨hpin, t_form_45753584909922 x⟩
theorem gap_ratio27 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 27 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 26 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 26 <= y)
  have h2 : (3 : Nat) ^ 26 = 2541865828329 := by decide
  have h10 : 2541865828329 <= 3 ^ y := by omega
  rw [h]; omega

/-- Prefix-7 exclusion, case 111111 with a7>=6 (run 704): P_7=2187, D_7=2^(6+a)>=4096, S_7=2059.
    (D_7-2187)*n <= 2059 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2059. -/
theorem prefix7_excl_111111 (a R n : Nat) (ha : 6 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (6 + a) - 2187) * n <= 2059) := by
  have h4096 : (4096 : Nat) <= 2 ^ (6 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (6 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 6 + a)
  have hd : 1909 <= 2 ^ (6 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (6 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2059 < (2 ^ (6 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (6 + a)) 2059 R n hRn hbound

/-- Prefix-7 exclusion, case 111112 with a7>=5 (run 704): P_7=2187, D_7=2^(7+a)>=4096, S_7=2123.
    (D_7-2187)*n <= 2123 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2123. -/
theorem prefix7_excl_111112 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 2187) * n <= 2123) := by
  have h4096 : (4096 : Nat) <= 2 ^ (7 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 7 + a)
  have hd : 1909 <= 2 ^ (7 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (7 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2123 < (2 ^ (7 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (7 + a)) 2123 R n hRn hbound

/-- Prefix-7 exclusion, case 111113 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2251.
    (D_7-2187)*n <= 2251 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2251. -/
theorem prefix7_excl_111113 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2251) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2251 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2251 R n hRn hbound

/-- Prefix-7 exclusion, case 111114 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=2507.
    (D_7-2187)*n <= 2507 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2507. -/
theorem prefix7_excl_111114 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 2507) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2507 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 2507 R n hRn hbound

/-- Prefix-7 exclusion, case 111121 with a7>=5 (run 704): P_7=2187, D_7=2^(7+a)>=4096, S_7=2219.
    (D_7-2187)*n <= 2219 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2219. -/
theorem prefix7_excl_111121 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 2187) * n <= 2219) := by
  have h4096 : (4096 : Nat) <= 2 ^ (7 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 7 + a)
  have hd : 1909 <= 2 ^ (7 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (7 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2219 < (2 ^ (7 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (7 + a)) 2219 R n hRn hbound

/-- Prefix-7 exclusion, case 111122 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2347.
    (D_7-2187)*n <= 2347 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2347. -/
theorem prefix7_excl_111122 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2347) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2347 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2347 R n hRn hbound

/-- Prefix-7 exclusion, case 111123 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=2603.
    (D_7-2187)*n <= 2603 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2603. -/
theorem prefix7_excl_111123 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 2603) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2603 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 2603 R n hRn hbound

/-- Prefix-7 exclusion, case 111131 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2539.
    (D_7-2187)*n <= 2539 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2539. -/
theorem prefix7_excl_111131 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2539) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2539 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2539 R n hRn hbound

/-- Prefix-7 exclusion, case 111132 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=2795.
    (D_7-2187)*n <= 2795 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2795. -/
theorem prefix7_excl_111132 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 2795) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2795 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 2795 R n hRn hbound

/-- Prefix-7 exclusion, case 111211 with a7>=5 (run 704): P_7=2187, D_7=2^(7+a)>=4096, S_7=2363.
    (D_7-2187)*n <= 2363 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2363. -/
theorem prefix7_excl_111211 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 2187) * n <= 2363) := by
  have h4096 : (4096 : Nat) <= 2 ^ (7 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 7 + a)
  have hd : 1909 <= 2 ^ (7 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (7 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2363 < (2 ^ (7 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (7 + a)) 2363 R n hRn hbound

/-- Prefix-7 exclusion, case 111212 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2491.
    (D_7-2187)*n <= 2491 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2491. -/
theorem prefix7_excl_111212 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2491) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2491 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2491 R n hRn hbound

/-- Prefix-7 exclusion, case 111213 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=2747.
    (D_7-2187)*n <= 2747 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2747. -/
theorem prefix7_excl_111213 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 2747) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2747 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 2747 R n hRn hbound

/-- Prefix-7 exclusion, case 111221 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2683.
    (D_7-2187)*n <= 2683 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2683. -/
theorem prefix7_excl_111221 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2683) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2683 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2683 R n hRn hbound

/-- Prefix-7 exclusion, case 111222 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=2939.
    (D_7-2187)*n <= 2939 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2939. -/
theorem prefix7_excl_111222 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 2939) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2939 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 2939 R n hRn hbound

/-- Prefix-7 exclusion, case 111311 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2971.
    (D_7-2187)*n <= 2971 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2971. -/
theorem prefix7_excl_111311 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2971) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2971 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2971 R n hRn hbound

/-- Prefix-7 exclusion, case 111312 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=3227.
    (D_7-2187)*n <= 3227 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3227. -/
theorem prefix7_excl_111312 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 3227) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3227 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 3227 R n hRn hbound

/-- Prefix-7 exclusion, case 112111 with a7>=5 (run 704): P_7=2187, D_7=2^(7+a)>=4096, S_7=2579.
    (D_7-2187)*n <= 2579 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2579. -/
theorem prefix7_excl_112111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 2187) * n <= 2579) := by
  have h4096 : (4096 : Nat) <= 2 ^ (7 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 7 + a)
  have hd : 1909 <= 2 ^ (7 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (7 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2579 < (2 ^ (7 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (7 + a)) 2579 R n hRn hbound

/-- Prefix-7 exclusion, case 112112 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2707.
    (D_7-2187)*n <= 2707 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2707. -/
theorem prefix7_excl_112112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2707) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2707 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2707 R n hRn hbound

/-- Prefix-7 exclusion, case 112113 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=2963.
    (D_7-2187)*n <= 2963 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2963. -/
theorem prefix7_excl_112113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 2963) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2963 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 2963 R n hRn hbound

/-- Prefix-7 exclusion, case 112121 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=2899.
    (D_7-2187)*n <= 2899 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2899. -/
theorem prefix7_excl_112121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 2899) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2899 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 2899 R n hRn hbound

/-- Prefix-7 exclusion, case 112122 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=3155.
    (D_7-2187)*n <= 3155 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3155. -/
theorem prefix7_excl_112122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 3155) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3155 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 3155 R n hRn hbound

/-- Prefix-7 exclusion, case 112211 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=3187.
    (D_7-2187)*n <= 3187 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3187. -/
theorem prefix7_excl_112211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 3187) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3187 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 3187 R n hRn hbound

/-- Prefix-7 exclusion, case 112212 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=3443.
    (D_7-2187)*n <= 3443 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3443. -/
theorem prefix7_excl_112212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 3443) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3443 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 3443 R n hRn hbound

/-- Prefix-7 exclusion, case 121111 with a7>=5 (run 704): P_7=2187, D_7=2^(7+a)>=4096, S_7=2903.
    (D_7-2187)*n <= 2903 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>2903. -/
theorem prefix7_excl_121111 (a R n : Nat) (ha : 5 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (7 + a) - 2187) * n <= 2903) := by
  have h4096 : (4096 : Nat) <= 2 ^ (7 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (7 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 7 + a)
  have hd : 1909 <= 2 ^ (7 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (7 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 2903 < (2 ^ (7 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (7 + a)) 2903 R n hRn hbound

/-- Prefix-7 exclusion, case 121112 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=3031.
    (D_7-2187)*n <= 3031 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3031. -/
theorem prefix7_excl_121112 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 3031) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3031 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 3031 R n hRn hbound

/-- Prefix-7 exclusion, case 121113 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=3287.
    (D_7-2187)*n <= 3287 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3287. -/
theorem prefix7_excl_121113 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 3287) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3287 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 3287 R n hRn hbound

/-- Prefix-7 exclusion, case 121121 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=3223.
    (D_7-2187)*n <= 3223 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3223. -/
theorem prefix7_excl_121121 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 3223) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3223 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 3223 R n hRn hbound

/-- Prefix-7 exclusion, case 121122 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=3479.
    (D_7-2187)*n <= 3479 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3479. -/
theorem prefix7_excl_121122 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 3479) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3479 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 3479 R n hRn hbound

/-- Prefix-7 exclusion, case 121211 with a7>=4 (run 704): P_7=2187, D_7=2^(8+a)>=4096, S_7=3511.
    (D_7-2187)*n <= 3511 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3511. -/
theorem prefix7_excl_121211 (a R n : Nat) (ha : 4 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (8 + a) - 2187) * n <= 3511) := by
  have h4096 : (4096 : Nat) <= 2 ^ (8 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (8 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 8 + a)
  have hd : 1909 <= 2 ^ (8 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (8 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3511 < (2 ^ (8 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (8 + a)) 3511 R n hRn hbound

/-- Prefix-7 exclusion, case 121212 with a7>=3 (run 704): P_7=2187, D_7=2^(9+a)>=4096, S_7=3767.
    (D_7-2187)*n <= 3767 impossible for n>=2 since D_7-2187>=1909 and 1909*2=3818>3767. -/
theorem prefix7_excl_121212 (a R n : Nat) (ha : 3 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (9 + a) - 2187) * n <= 3767) := by
  have h4096 : (4096 : Nat) <= 2 ^ (9 + a) := by
    calc (4096 : Nat) = 2 ^ 12 := by decide
    _ <= 2 ^ (9 + a) := Nat.pow_le_pow_right (by omega) (by omega : 12 <= 9 + a)
  have hd : 1909 <= 2 ^ (9 + a) - 2187 := by omega
  have h1909 : 1909 * R <= (2 ^ (9 + a) - 2187) * R := Nat.mul_le_mul_right R hd
  have hbound : 3767 < (2 ^ (9 + a) - 2187) * R := by omega
  exact fullU_exclusion 2187 (2 ^ (9 + a)) 3767 R n hRn hbound

/-- Prefix-7 residual (run 704): surviving prefixes have A_7 in {7,8,9,10,11}, D_7 in {128,256,512,1024,2048} < 2187 = P_7:
    no eligible bound at prefix 7. Residual count in run 704 census: 5,519 of 6,250. -/
theorem prefix7_residual (A : Nat) (hA : A = 7 ∨ A = 8 ∨ A = 9 ∨ A = 10 ∨ A = 11) : 2 ^ A < 2187 := by
  rcases hA with rfl | rfl | rfl | rfl | rfl <;> decide
end CollatzLab
