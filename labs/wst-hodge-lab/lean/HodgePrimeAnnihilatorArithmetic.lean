import Lean

/-! Exact integer Bezout construction for the sextic's two bad primes.
No Mathlib, matrices, quotient, compiler-trust axiom or geometric premise.
The coefficients apply to any two integer determinants with the stated residues. -/
namespace WST.Hodge.PrimeAnnihilatorArithmetic

def geom (q : Int) : Nat → Int
  | 0 => 0
  | n+1 => 1 + q * geom q n

theorem geom_identity (q : Int) (n : Nat) :
    (1-q) * geom q n = 1-q^n := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    simp only [geom, Int.mul_add, Int.mul_one]
    have he : (1-q)*(q*geom q n) = q*((1-q)*geom q n) := by ac_rfl
    rw [he, ih, Int.mul_sub, Int.mul_one, Int.pow_succ]
    rw [Int.mul_comm q (q^n)]
    omega

theorem int_mul_pow (a b : Int) (n : Nat) :
    (a*b)^n = a^n*b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [Int.pow_succ, ih]
    ac_rfl

-- Explicit coefficients, rather than an existential appeal to a gcd.
def c2 (t2 t3 : Int) : Int := (3^9 * t3^9) * geom (2*t2) 10
def c3 (t3 : Int) : Int := geom (3*t3) 9
def cA (t2 t3 : Int) : Int := t2^10 * t3^9

theorem sextic_bezout (t2 t3 : Int) :
    (1-2*t2)*c2 t2 t3 + (1-3*t3)*c3 t3 + 20155392*cA t2 t3 = 1 := by
  have h2 := geom_identity (2*t2) 10
  have h3 := geom_identity (3*t3) 9
  rw [int_mul_pow] at h2 h3
  have hA : (20155392 : Int) = (2:Int)^10 * 3^9 := by decide
  simp only [c2,c3,cA]
  have hswap : (1-2*t2)*(3^9*t3^9*geom (2*t2) 10) =
      (3^9*t3^9)*((1-2*t2)*geom (2*t2) 10) := by ac_rfl
  rw [hswap,h2,h3,hA,Int.mul_sub,Int.mul_one]
  have hcross : (3^9*t3^9)*((2:Int)^10*t2^10) =
      ((2:Int)^10*3^9)*(t2^10*t3^9) := by ac_rfl
  rw [hcross]
  omega

-- The determinant modulo 3 may be 2, not just 1.
theorem determinant_bezout (D2 D3 t2 t3 : Int)
    (h2 : D2 = 1-2*t2) (h3 : D3 = 1-3*t3 ∨ D3 = 2-3*t3) :
    ∃ u v w : Int, D2*u + D3*v + 20155392*w = 1 := by
  rcases h3 with h3 | h3
  · exact ⟨c2 t2 t3,c3 t3,cA t2 t3,by rw [h2,h3]; exact sextic_bezout t2 t3⟩
  · let s := 2*t3-1
    have hs : 2*D3 = 1-3*s := by simp only [s]; rw [h3]; omega
    refine ⟨c2 t2 s, 2*c3 s, cA t2 s, ?_⟩
    have hx : D3*(2*c3 s) = (2*D3)*c3 s := by ac_rfl
    rw [hx,h2,hs]
    exact sextic_bezout t2 s

#print axioms geom_identity
#print axioms int_mul_pow
#print axioms sextic_bezout
#print axioms determinant_bezout
end WST.Hodge.PrimeAnnihilatorArithmetic
