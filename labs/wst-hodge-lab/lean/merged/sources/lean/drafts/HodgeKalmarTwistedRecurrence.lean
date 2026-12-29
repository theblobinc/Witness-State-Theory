import Mathlib

/-! Constructive total signed totient recurrence.  This is arithmetic only. -/
namespace WST.Hodge.KalmarTwist

def eval (z : ℤ) (n : ℕ) : ℤ :=
  if hn : 1 < n then
    ∑ d ∈ Finset.range (n + 1),
      if hd : 1 < d ∧ d ∣ n then z * (Nat.totient d : ℤ) * eval z (n / d) else 0
  else if n = 1 then 1 else 0
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) hd.1

theorem eval_zero (z : ℤ) : eval z 0 = 0 := by
  rw [eval]
  simp

theorem eval_one (z : ℤ) : eval z 1 = 1 := by
  rw [eval]
  simp

theorem eval_recurrence (z : ℤ) (n : ℕ) (hn : 1 < n) :
    eval z n =
      ∑ d ∈ (Finset.range (n + 1)).filter (fun d => 1 < d ∧ d ∣ n),
        z * (Nat.totient d : ℤ) * eval z (n / d) := by
  rw [eval]
  simp only [dif_pos hn, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro d _
  by_cases h : 1 < d ∧ d ∣ n <;> simp [h]

theorem eval_unique (z : ℤ) (f : ℕ → ℤ)
    (h0 : f 0 = 0) (h1 : f 1 = 1)
    (hrec : ∀ n, 1 < n →
      f n = ∑ d ∈ (Finset.range (n + 1)).filter (fun d => 1 < d ∧ d ∣ n),
        z * (Nat.totient d : ℤ) * f (n / d)) :
    f = eval z := by
  funext n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn0 : n = 0
    · subst n
      rw [h0, eval_zero]
    by_cases hn1 : n = 1
    · subst n
      rw [h1, eval_one]
    have hn : 1 < n := by omega
    rw [hrec n hn, eval_recurrence z n hn]
    apply Finset.sum_congr rfl
    intro d hd
    have hgt := (Finset.mem_filter.mp hd).2.1
    rw [ih (n/d) (Nat.div_lt_self (by omega) hgt)]

#print axioms eval_recurrence
#print axioms eval_unique
end WST.Hodge.KalmarTwist

/-!
# Global inverse for the signed Kalmár totient recurrence
This is an exact arithmetic theorem, not geometric realization.
-/
namespace WST.Hodge.KalmarTwist
open ArithmeticFunction Finset Nat
open scoped BigOperators zeta Moebius

private def phiZ : ArithmeticFunction ℤ :=
  ⟨fun n => (Nat.totient n : ℤ), by simp⟩

private def idZ : ArithmeticFunction ℤ :=
  (ArithmeticFunction.id : ArithmeticFunction ℕ)

private def muI : ArithmeticFunction ℤ :=
  idZ.pmul μ

private def weight : ArithmeticFunction ℤ :=
  (ζ : ArithmeticFunction ℤ) * muI

private theorem phiZ_zeta : phiZ * (ζ : ArithmeticFunction ℤ) = idZ := by
  ext n
  rw [coe_mul_zeta_apply]
  change (∑ d ∈ n.divisors, (Nat.totient d : ℤ)) = (n : ℤ)
  exact_mod_cast Nat.sum_totient n

private theorem idZ_muI : idZ * muI = 1 := by
  ext n
  have h := congrArg (fun f : ArithmeticFunction ℤ => f n) coe_zeta_mul_moebius
  change ((ζ : ArithmeticFunction ℤ) * μ) n = (1 : ArithmeticFunction ℤ) n at h
  rw [ArithmeticFunction.mul_apply] at h ⊢
  calc
    _ = ∑ d ∈ n.divisorsAntidiagonal, (n : ℤ) * (((ζ : ArithmeticFunction ℤ) d.1) * μ d.2) := by
      apply Finset.sum_congr rfl
      intro d hd
      rcases Nat.mem_divisorsAntidiagonal.mp hd with ⟨hp, hn⟩
      have h1 : d.1 ≠ 0 := by
        intro hz
        simp [hz] at hp
        exact hn hp.symm
      have hprod : (d.1 : ℤ) * (d.2 : ℤ) = n := by exact_mod_cast hp
      simp only [muI, pmul_apply, idZ, natCoe_apply, id_apply, zeta_apply_ne h1, Nat.cast_one, one_mul]
      rw [← hprod]
      ring
    _ = (1 : ArithmeticFunction ℤ) n := by
      rw [← Finset.mul_sum, h]
      by_cases hn : n = 1
      · simp [hn]
      · simp [ArithmeticFunction.one_apply, hn]

private theorem phiZ_weight : phiZ * weight = 1 := by
  rw [weight, ← mul_assoc, phiZ_zeta, idZ_muI]

private theorem weight_eq_eval : (fun n => weight n) = eval (-1) := by
  apply eval_unique
  · exact weight.map_zero
  · simp [weight, muI, idZ, pmul_apply]
  · intro n hn
    have hne : n ≠ 0 := by omega
    have hne1 : n ≠ 1 := by omega
    have hc := congrArg (fun f : ArithmeticFunction ℤ => f n) phiZ_weight
    change (phiZ * weight) n = (1 : ArithmeticFunction ℤ) n at hc
    rw [ArithmeticFunction.mul_apply, Nat.sum_divisorsAntidiagonal (fun x y => phiZ x * weight y)] at hc
    rw [ArithmeticFunction.one_apply, if_neg hne1] at hc
    have h1 : 1 ∈ n.divisors := Nat.mem_divisors.mpr ⟨one_dvd n, hne⟩
    have hsplit := Finset.sum_erase_add (s := n.divisors) (a := 1)
      (f := fun d => phiZ d * weight (n / d)) h1
    rw [hc] at hsplit
    have hset : (n.divisors.erase 1) = (Finset.range (n+1)).filter (fun d => 1 < d ∧ d ∣ n) := by
      ext d
      simp only [Finset.mem_erase, Nat.mem_divisors, Finset.mem_filter, Finset.mem_range]
      constructor
      · rintro ⟨hd1, hd, _⟩
        have hd0 : d ≠ 0 := by
          intro h
          subst d
          simp at hd
          omega
        have hle := Nat.le_of_dvd (by omega : 0 < n) hd
        exact ⟨by omega, by omega, hd⟩
      · rintro ⟨_, hd1, hd⟩
        exact ⟨by omega, hd, hne⟩
    simp [phiZ] at hsplit
    rw [← hset]
    simp only [phiZ, neg_mul, one_mul]
    rw [Finset.sum_neg_distrib]
    omega

/-- For every natural number, the signed recurrence equals the Dirichlet inverse
of Euler's totient. This formulation includes zero with the standard arithmetic
function convention. -/
theorem eval_neg_one_eq_weight (n : ℕ) : eval (-1) n = weight n := by
  exact (congrFun weight_eq_eval n).symm

private theorem weight_mult : weight.IsMultiplicative := by
  apply IsMultiplicative.mul
  · exact isMultiplicative_zeta.natCast
  · apply IsMultiplicative.pmul
    · exact isMultiplicative_id.natCast
    · exact isMultiplicative_moebius

private def primeProduct : ArithmeticFunction ℤ :=
  prodPrimeFactors (fun p => 1 - (p : ℤ))

private theorem weight_primeProduct : weight = primeProduct := by
  apply (IsMultiplicative.eq_iff_eq_on_prime_powers weight weight_mult primeProduct
    (IsMultiplicative.prodPrimeFactors _)).mpr
  intro p k hp
  by_cases hk : k = 0
  · simp [hk, weight_mult.map_one, primeProduct, prodPrimeFactors_apply]
  · rw [weight, coe_zeta_mul_apply, primeProduct, prodPrimeFactors_apply (pow_ne_zero _ hp.ne_zero)]
    rw [Nat.primeFactors_prime_pow hk hp]
    simp only [Finset.prod_singleton]
    rw [Nat.sum_divisors_prime_pow hp]
    have hterm : ∀ i ∈ range (k+1), muI (p^i) =
      if i = 0 then 1 else if i = 1 then -(p : ℤ) else 0 := by
      intro i hi
      by_cases hi0 : i = 0
      · simp [hi0, muI, pmul_apply, idZ]
      · rw [muI, pmul_apply, moebius_apply_prime_pow hp hi0]
        by_cases hi1 : i = 1 <;> simp [hi0, hi1, idZ]
    rw [Finset.sum_congr rfl hterm]
    have hlt : 1 < k+1 := by omega
    simp [Finset.sum_ite, hlt, hk, sub_eq_add_neg]

/-- Global formula, with no cutoff: for every positive n, the signed recurrence
is the product over its distinct prime divisors. -/
theorem eval_neg_one_prime_product (n : ℕ) (hn : 0 < n) :
    eval (-1) n = ∏ p ∈ n.primeFactors, (1 - (p : ℤ)) := by
  rw [eval_neg_one_eq_weight, weight_primeProduct, primeProduct,
    prodPrimeFactors_apply (by omega)]

#print axioms eval_neg_one_eq_weight
#print axioms eval_neg_one_prime_product
end WST.Hodge.KalmarTwist
