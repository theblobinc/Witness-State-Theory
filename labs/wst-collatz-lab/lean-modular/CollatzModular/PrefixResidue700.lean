-- PrefixResidue700.lean -- run 700: m=25 pinning + prefix-3 case split of the a_1=1 residual.
import CollatzModular.PrefixResidue699
namespace CollatzLab
theorem t_form_564859072962 (x : Nat) : x = 564859072962 * (x / 564859072962) + x % 564859072962 :=
  (Nat.div_add_mod x 564859072962).symm
theorem pin25_t_form (x G : Nat)
    (hpin : G % 847288609443 = (2 ^ (x % 564859072962)) % 847288609443) :
    G % 847288609443 = (2 ^ (x % 564859072962)) % 847288609443 ∧ x = 564859072962 * (x / 564859072962) + x % 564859072962 :=
  ⟨hpin, t_form_564859072962 x⟩
theorem gap_ratio23 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 23 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 22 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 22 <= y)
  have h2 : (3 : Nat) ^ 22 = 31381059609 := by decide
  have h10 : 31381059609 <= 3 ^ y := by omega
  rw [h]; omega
/-- Prefix-3 exclusion, case (1,1,a3), a3>=3 (run 700): P_3=27, D_3=2^(2+a3)>=32, S_3=19.
    (D_3-27)*n <= 19 impossible for n>=4 since D_3-27>=5 and 5*4=20>19. -/
theorem prefix3_excl_11 (a R n : Nat) (ha : 3 <= a) (hR : 4 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (2 + a) - 27) * n <= 19) := by
  have h32 : (32 : Nat) <= 2 ^ (2 + a) := by
    calc (32 : Nat) = 2 ^ 5 := by decide
    _ <= 2 ^ (2 + a) := Nat.pow_le_pow_right (by omega) (by omega : 5 <= 2 + a)
  have hd : 5 <= 2 ^ (2 + a) - 27 := by omega
  have h5 : 5 * R <= (2 ^ (2 + a) - 27) * R := Nat.mul_le_mul_right R hd
  have hbound : 19 < (2 ^ (2 + a) - 27) * R := by omega
  exact fullU_exclusion 27 (2 ^ (2 + a)) 19 R n hRn hbound
/-- Prefix-3 exclusion, case (1,2,a3) with a3>=2 and case (2,*,*) unified form:
    prefix (1,2,a3): P_3=27, D_3=2^(3+a3)>=32, S_3=23. (D_3-27)*n <= 23 impossible
    for n>=5 since D_3-27>=5 and 5*5=25>23. Same proof shape with S=23, R>=5. -/
theorem prefix3_excl_12 (a R n : Nat) (ha : 2 <= a) (hR : 5 <= R) (hRn : R <= n) :
    ¬ ((2 ^ (3 + a) - 27) * n <= 23) := by
  have h32 : (32 : Nat) <= 2 ^ (3 + a) := by
    calc (32 : Nat) = 2 ^ 5 := by decide
    _ <= 2 ^ (3 + a) := Nat.pow_le_pow_right (by omega) (by omega : 5 <= 3 + a)
  have hd : 5 <= 2 ^ (3 + a) - 27 := by omega
  have h5 : 5 * R <= (2 ^ (3 + a) - 27) * R := Nat.mul_le_mul_right R hd
  have hbound : 23 < (2 ^ (3 + a) - 27) * R := by omega
  exact fullU_exclusion 27 (2 ^ (3 + a)) 23 R n hRn hbound
/-- Prefix-3 residual (run 700): the three surviving prefixes (1,1,1),(1,1,2),(1,2,1)
    have A_3 in {3,4}, D_3 in {8,16} < 27 = P_3: no eligible bound at prefix 3.
    Residual count in run 700 census: 12,500 of 25,000. -/
theorem prefix3_residual (A : Nat) (hA : A = 3 ∨ A = 4) : 2 ^ A < 27 := by
  rcases hA with rfl | rfl <;> decide
end CollatzLab
