-- PrefixResidue682.lean -- run 682: GENERAL PERIODICITY + pin243.
-- period_gen: ANY modulus M and period n with (2^n) % M = 1 pins
-- (2^x) % M = (2^(x % n)) % M for all x. Instantiated at M=243, n=162
-- (ord_243(2) = 162, base fact by decide) and combined with lift3
-- (run 681) to give pin243: y >= 5 forces G % 243 = (2^(x % 162)) % 243
-- -- the crossing exponent x is pinned modulo 162 by G alone.
-- Universal (ii) stays OPEN.
import CollatzModular.PrefixResidue681

namespace CollatzLab

theorem period_step (M n x : Nat) (h : (2 ^ n) % M = 1) :
    (2 ^ (x + n)) % M = (2 ^ x) % M := by
  rw [Nat.pow_add, Nat.mul_mod, h, Nat.mul_one]
  exact Nat.mod_mod _ _

theorem period_aux (M n k r : Nat) (h : (2 ^ n) % M = 1) :
    (2 ^ (n * k + r)) % M = (2 ^ r) % M := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hmul : n * (k + 1) = n * k + n := by rw [Nat.mul_add, Nat.mul_one]
    have e : n * (k + 1) + r = (n * k + r) + n := by omega
    rw [e, period_step M n _ h, ih]

theorem period_gen (M n x : Nat) (h : (2 ^ n) % M = 1) (hn : 0 < n) :
    (2 ^ x) % M = (2 ^ (x % n)) % M := by
  have hx : x = n * (x / n) + x % n := (Nat.div_add_mod x n).symm
  have hm : (n * (x / n)) % n = 0 := Nat.mul_mod_right _ _
  have hr : (n * (x / n) + x % n) % n = x % n := by
    rw [Nat.add_mod, hm, Nat.zero_add, Nat.mod_mod]
    exact Nat.mod_eq_of_lt (Nat.mod_lt _ hn)
  rw [hx, period_aux M n _ _ h, hr]

theorem base243 : (2 ^ 162) % 243 = 1 := by decide

theorem pow243_residue (x : Nat) : (2 ^ x) % 243 = (2 ^ (x % 162)) % 243 :=
  period_gen 243 162 x base243 (by omega)

theorem pin243 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hy : 5 <= y) :
    G % 243 = (2 ^ (x % 162)) % 243 := by
  have h3 := lift3 x y G 5 h hy
  rw [pow243_residue] at h3
  omega

end CollatzLab
