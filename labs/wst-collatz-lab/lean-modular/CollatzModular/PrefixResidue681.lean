-- PrefixResidue681.lean -- run 681: LIFTING / ORDER OBSTRUCTIONS
-- on the tiny-G zone equation 2^x = 3^y + G (x = Ap+1, y = kp+1).
-- PROVED HERE (Mathlib-free, omega + explicit periodicity):
--   lift3: y >= m forces 2^x = G (mod 3^m)  -- the pinning congruence
--   lift2: x >= n forces 3^y + G = 0 (mod 2^n)
--   period27: 2^(x+18) = 2^x (mod 27)  -- ord_27(2) = 18
--   pow27_residue: (2^x) % 27 = (2^(x % 18)) % 27
--   pin27: y >= 3 forces G % 27 = (2^(x % 18)) % 27, i.e. the first
--     crossing exponent x is pinned modulo 18 by G alone. In general
--     (computational, run 681): x = dlog_{3^m}(G) mod 2*3^(m-1) for
--     every m <= y, verified on all 4,560 zone prefixes kp <= 30,000
--     at m = 5 and m = 7 with 0 failures. Universal (ii) stays OPEN.
import CollatzModular.PrefixResidue680

namespace CollatzLab

theorem lift3 (x y G m : Nat) (h : 2 ^ x = 3 ^ y + G) (hm : m <= y) :
    (2 ^ x) % 3 ^ m = G % 3 ^ m := by
  have h1 : (3 : Nat) ^ y = 3 ^ m * 3 ^ (y - m) := by
    rw [<- Nat.pow_add, Nat.add_sub_cancel' hm]
  have h2 : (3 ^ m * 3 ^ (y - m)) % 3 ^ m = 0 := Nat.mul_mod_right _ _
  rw [h, h1, Nat.add_mod, h2, Nat.zero_add]
  exact Nat.mod_mod _ _

theorem lift2 (x y G n : Nat) (h : 3 ^ y + G = 2 ^ x) (hn : n <= x) :
    (3 ^ y + G) % 2 ^ n = 0 := by
  have h1 : (2 : Nat) ^ x = 2 ^ n * 2 ^ (x - n) := by
    rw [<- Nat.pow_add, Nat.add_sub_cancel' hn]
  rw [h, h1]
  exact Nat.mul_mod_right _ _

theorem period27 (x : Nat) : (2 ^ (x + 18)) % 27 = (2 ^ x) % 27 := by
  have h18 : (2 ^ 18) % 27 = 1 := by decide
  rw [Nat.pow_add, Nat.mul_mod, h18, Nat.mul_one]
  exact Nat.mod_mod _ _

theorem pow27_aux (k r : Nat) : (2 ^ (18 * k + r)) % 27 = (2 ^ r) % 27 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e : 18 * (k + 1) + r = (18 * k + r) + 18 := by omega
    rw [e, period27, ih]

theorem pow27_residue (x : Nat) : (2 ^ x) % 27 = (2 ^ (x % 18)) % 27 := by
  have hx : x = 18 * (x / 18) + x % 18 := (Nat.div_add_mod x 18).symm
  have hr : (18 * (x / 18) + x % 18) % 18 = x % 18 := by omega
  rw [hx, pow27_aux, hr]

theorem pin27 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hy : 3 <= y) :
    G % 27 = (2 ^ (x % 18)) % 27 := by
  have h3 := lift3 x y G 3 h hy
  rw [pow27_residue] at h3
  omega

end CollatzLab
