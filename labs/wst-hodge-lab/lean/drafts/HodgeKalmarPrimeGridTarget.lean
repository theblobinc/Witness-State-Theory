import Mathlib
import HodgeKalmarTwistedRecurrence

/-!
# Kalmár prime-grid theorem target and proof

Closes the univariate-to-bivariate bridge for the signed Kalmár totient
recurrence `WST.Hodge.KalmarTwist.eval (-1)` on the two-prime power grid
`p ^ i * q ^ j` for coprime primes `p` and `q`.  This is an exact arithmetic
identity only; it makes no geometric cycle or period claim.
-/

namespace WST.Hodge.KalmarPrimeGrid

open scoped BigOperators

def signedEvalPrimeGridTarget
    (K : ℕ → ℤ) (p q i j : ℕ) : Prop :=
  K (p ^ i * q ^ j) =
    (if i = 0 then (1 : ℤ) else 1 - (p : ℤ)) *
    (if j = 0 then (1 : ℤ) else 1 - (q : ℤ))

private theorem prod_primeFactors_prime_pow
    (p : ℕ) (hp : p.Prime) (i : ℕ) :
    (∏ r ∈ (p ^ i).primeFactors, (1 - (r : ℤ))) =
      if i = 0 then (1 : ℤ) else 1 - (p : ℤ) := by
  by_cases hi : i = 0
  · subst hi
    simp
  · simp [hi, Nat.primeFactors_prime_pow hi hp]

/-- Single-prime-power specialization of `WST.Hodge.KalmarTwist.eval (-1)`. -/
theorem eval_neg_one_prime_pow
    (p : ℕ) (hp : p.Prime) (i : ℕ) :
    WST.Hodge.KalmarTwist.eval (-1) (p ^ i) =
      if i = 0 then (1 : ℤ) else 1 - (p : ℤ) := by
  rw [WST.Hodge.KalmarTwist.eval_neg_one_prime_product (p ^ i) (Nat.pow_pos hp.pos)]
  exact prod_primeFactors_prime_pow p hp i

/-- Explicit prime-grid factorization of `WST.Hodge.KalmarTwist.eval (-1)` on
`p ^ i * q ^ j` for coprime primes `p` and `q`, directly usable with `rw`. -/
theorem eval_neg_one_prime_grid
    (p q : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hcop : Nat.Coprime p q) (i j : ℕ) :
    WST.Hodge.KalmarTwist.eval (-1) (p ^ i * q ^ j) =
      (if i = 0 then (1 : ℤ) else 1 - (p : ℤ)) *
      (if j = 0 then (1 : ℤ) else 1 - (q : ℤ)) := by
  have hpos : 0 < p ^ i * q ^ j :=
    Nat.mul_pos (Nat.pow_pos hp.pos) (Nat.pow_pos hq.pos)
  have hcop_pow : Nat.Coprime (p ^ i) (q ^ j) :=
    Nat.Coprime.pow_left i (Nat.Coprime.pow_right j hcop)
  rw [WST.Hodge.KalmarTwist.eval_neg_one_prime_product (p ^ i * q ^ j) hpos,
    hcop_pow.primeFactors_mul,
    Finset.prod_union hcop_pow.disjoint_primeFactors,
    prod_primeFactors_prime_pow p hp i,
    prod_primeFactors_prime_pow q hq j]

/-- For coprime primes `p` and `q`, the signed Kalmár totient recurrence
`WST.Hodge.KalmarTwist.eval (-1)` satisfies `signedEvalPrimeGridTarget`
at every bidegree `(i, j)`. -/
theorem signedEvalPrimeGridTarget_eval
    (p q : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hcop : Nat.Coprime p q) (i j : ℕ) :
    signedEvalPrimeGridTarget (WST.Hodge.KalmarTwist.eval (-1)) p q i j :=
  eval_neg_one_prime_grid p q hp hq hcop i j

/-- Distinct primes are automatically coprime, so `signedEvalPrimeGridTarget`
holds on `p ^ i * q ^ j` whenever `p ≠ q` are prime. -/
theorem signedEvalPrimeGridTarget_ne
    (p q : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hne : p ≠ q) (i j : ℕ) :
    signedEvalPrimeGridTarget (WST.Hodge.KalmarTwist.eval (-1)) p q i j :=
  signedEvalPrimeGridTarget_eval p q hp hq
    (hp.coprime_iff_not_dvd.mpr fun hdvd =>
      ((Nat.dvd_prime hq).mp hdvd).elim hp.ne_one hne)
    i j

#print axioms eval_neg_one_prime_pow
#print axioms eval_neg_one_prime_grid
#print axioms signedEvalPrimeGridTarget_eval
#print axioms signedEvalPrimeGridTarget_ne

end WST.Hodge.KalmarPrimeGrid
