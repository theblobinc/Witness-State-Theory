import Mathlib

/-!
# The signed Kalmár boundary: an all-orders coefficient identity

This file proves the coefficientwise inverse identity behind the z = -1
Kalmár boundary. It is arithmetic only: it does not construct an algebraic
cycle, prove a Picard--Fuchs/PDE correspondence, or transport classes from the
signed Kummer boundary to the unsigned Kalmár surface.

For a prime p, the coefficients of

    G_p(X) = (1 - X) / (1 - p X)

are φ(p^n). The coefficients of its formal inverse

    A_p(X) = (1 - p X) / (1 - X)

are 1 in degree zero and 1-p in every positive degree. The theorem
kalmar_boundary_convolution proves the corresponding two-variable
coefficient identity for all bidegrees, not just for a finite truncation.
-/

namespace WST.Hodge.KalmarBoundary

/-- Coefficient of (1-X)/(1-pX), written in a form valid over ℤ. -/
def geometricWeight (p : ℤ) (n : ℕ) : ℤ :=
  if n = 0 then 1 else (p - 1) * p ^ (n - 1)

/-- Coefficient of (1-pX)/(1-X). -/
def inverseGeometricCoeff (p : ℤ) (n : ℕ) : ℤ :=
  if n = 0 then 1 else 1 - p

/-- The one-variable convolution of the two coefficient sequences. -/
def oneConvolution (p : ℤ) (n : ℕ) : ℤ :=
  ∑ a ∈ Finset.range (n + 1),
    geometricWeight p a * inverseGeometricCoeff p (n - a)

/-- Geometric weights sum to a single power. -/
theorem geometricWeight_sum (p : ℤ) (n : ℕ) :
    (∑ a ∈ Finset.range (n + 1), geometricWeight p a) = p ^ n := by
  induction n with
  | zero =>
      simp [geometricWeight]
  | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      have hsub : n + 1 - 1 = n := by omega
      simp only [geometricWeight, Nat.succ_ne_zero, if_false, hsub]
      rw [pow_succ]
      ring

/-- The two one-variable coefficient series are exact convolution inverses. -/
theorem oneConvolution_eq_delta (p : ℤ) (n : ℕ) :
    oneConvolution p n = if n = 0 then 1 else 0 := by
  cases n with
  | zero =>
      simp [oneConvolution, geometricWeight, inverseGeometricCoeff]
  | succ n =>
      simp only [oneConvolution, Nat.succ_ne_zero, if_false]
      rw [Finset.sum_range_succ]
      have hprefix :
          (∑ a ∈ Finset.range (n + 1),
            geometricWeight p a * inverseGeometricCoeff p (n + 1 - a)) =
          (∑ a ∈ Finset.range (n + 1), geometricWeight p a) * (1 - p) := by
        calc
          _ = ∑ a ∈ Finset.range (n + 1), geometricWeight p a * (1 - p) := by
            apply Finset.sum_congr rfl
            intro a ha
            have hlt : a < n + 1 := Finset.mem_range.mp ha
            have hpos : 0 < n + 1 - a := by omega
            simp [inverseGeometricCoeff, Nat.ne_of_gt hpos]
          _ = _ := by
            rw [← Finset.sum_mul]
      rw [hprefix, geometricWeight_sum]
      have hsub : n + 1 - 1 = n := by omega
      simp [geometricWeight, inverseGeometricCoeff, hsub]
      ring

/-- The bivariate product coefficient for G_p G_q · A_p A_q. -/
def twoConvolution (p q : ℤ) (i j : ℕ) : ℤ :=
  ∑ a ∈ Finset.range (i + 1),
    ∑ b ∈ Finset.range (j + 1),
      geometricWeight p a * geometricWeight q b *
        inverseGeometricCoeff p (i - a) * inverseGeometricCoeff q (j - b)

/-- The bivariate convolution factors as the product of the two
one-variable convolutions. -/
theorem twoConvolution_factor (p q : ℤ) (i j : ℕ) :
    twoConvolution p q i j = oneConvolution p i * oneConvolution q j := by
  unfold twoConvolution oneConvolution
  calc
    _ = ∑ a ∈ Finset.range (i + 1),
          (geometricWeight p a * inverseGeometricCoeff p (i - a)) *
            (∑ b ∈ Finset.range (j + 1),
              geometricWeight q b * inverseGeometricCoeff q (j - b)) := by
        apply Finset.sum_congr rfl
        intro a ha
        calc
          (∑ b ∈ Finset.range (j + 1),
              geometricWeight p a * geometricWeight q b *
                inverseGeometricCoeff p (i - a) * inverseGeometricCoeff q (j - b))
              =
            ∑ b ∈ Finset.range (j + 1),
              (geometricWeight p a * inverseGeometricCoeff p (i - a)) *
                (geometricWeight q b * inverseGeometricCoeff q (j - b)) := by
                  apply Finset.sum_congr rfl
                  intro b hb
                  ring
          _ = _ := by rw [Finset.mul_sum]
    _ = _ := by rw [← Finset.sum_mul]

/-- All bivariate coefficients of G_p(X)G_q(Y)A_p(X)A_q(Y) are those
of the constant series 1. -/
theorem twoConvolution_eq_delta (p q : ℤ) (i j : ℕ) :
    twoConvolution p q i j =
      (if i = 0 then 1 else 0) * (if j = 0 then 1 else 0) := by
  rw [twoConvolution_factor,
    oneConvolution_eq_delta p i, oneConvolution_eq_delta q j]

/-- The geometric coefficient formula is exactly Euler's totient formula
for positive prime powers (with the exponent-zero case handled separately). -/
theorem geometricWeight_eq_totient (p : ℕ) (hp : p.Prime) (n : ℕ) :
    geometricWeight (p : ℤ) n = (Nat.totient (p ^ n) : ℤ) := by
  cases n with
  | zero =>
      simp [geometricWeight]
  | succ n =>
      have hp1 : 1 ≤ p := by omega
      rw [Nat.totient_prime_pow hp (by omega : 0 < n + 1)]
      simp only [geometricWeight, Nat.succ_ne_zero, if_false]
      rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_sub hp1]
      have hsub : n + 1 - 1 = n := by omega
      rw [hsub]
      ring

/-- Multiplicativity identifies the bivariate weights with the actual
Euler-totient weights of p^a q^b. -/
theorem totient_product_prime_powers
    (p q : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hcop : Nat.Coprime p q) (a b : ℕ) :
    (Nat.totient (p ^ a * q ^ b) : ℤ) =
      geometricWeight (p : ℤ) a * geometricWeight (q : ℤ) b := by
  rw [Nat.totient_mul (Nat.Coprime.pow_left a (Nat.Coprime.pow_right b hcop)),
    Nat.cast_mul,
    ← geometricWeight_eq_totient p hp a,
    ← geometricWeight_eq_totient q hq b]

/-- The actual prime-pair totient convolution against the proposed boundary
coefficients. -/
def kalmarBoundaryConvolution (p q : ℕ) (i j : ℕ) : ℤ :=
  ∑ a ∈ Finset.range (i + 1),
    ∑ b ∈ Finset.range (j + 1),
      (Nat.totient (p ^ a * q ^ b) : ℤ) *
        inverseGeometricCoeff (p : ℤ) (i - a) *
        inverseGeometricCoeff (q : ℤ) (j - b)

/-- All-orders signed Kalmár boundary identity.
For coprime prime bases, the actual Euler-totient divisor weights convolve
with the boundary coefficients to 1 in bidegree (0,0) and 0 in every other
bidegree. -/
theorem kalmar_boundary_convolution
    (p q : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hcop : Nat.Coprime p q) (i j : ℕ) :
    kalmarBoundaryConvolution p q i j =
      (if i = 0 then 1 else 0) * (if j = 0 then 1 else 0) := by
  have hident :
      kalmarBoundaryConvolution p q i j =
        twoConvolution (p : ℤ) (q : ℤ) i j := by
    unfold kalmarBoundaryConvolution twoConvolution
    apply Finset.sum_congr rfl
    intro a ha
    apply Finset.sum_congr rfl
    intro b hb
    rw [totient_product_prime_powers p q hp hq hcop a b]
    ring
  rw [hident]
  exact twoConvolution_eq_delta (p : ℤ) (q : ℤ) i j

/-- The first five coefficients are precisely the truncated boundary row
[1, 1-p, 1-p, 1-p, 1-p], the coefficient list of
A_p(X) = 1 + (1-p)(X + X^2 + X^3 + X^4) through degree four. -/
theorem first_five_boundary_coefficients (p : ℤ) :
    (fun n : Fin 5 => inverseGeometricCoeff p n.1) =
      ![1, 1 - p, 1 - p, 1 - p, 1 - p] := by
  funext n
  fin_cases n <;> simp [inverseGeometricCoeff]

#print axioms geometricWeight_sum
#print axioms oneConvolution_eq_delta
#print axioms twoConvolution_eq_delta
#print axioms geometricWeight_eq_totient
#print axioms totient_product_prime_powers
#print axioms kalmar_boundary_convolution
#print axioms first_five_boundary_coefficients

end WST.Hodge.KalmarBoundary
