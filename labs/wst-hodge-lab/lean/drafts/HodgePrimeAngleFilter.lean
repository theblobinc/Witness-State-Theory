import Mathlib

namespace WST.HodgePrimeAngleFilter

def UniversalPrime (Closed : ℕ → Prop) (p : ℕ) : Prop :=
  p.Prime ∧ ∀ k : ℕ, 1 ≤ k → Closed (p * k)

/-- The descent hypothesis is a separate geometric theorem. -/
theorem all_closed_of_one_universal
    (Closed : ℕ → Prop) (p : ℕ)
    (hDown : ∀ m n : ℕ, 2 ≤ m → m ∣ n → Closed n → Closed m)
    (h : UniversalPrime Closed p) :
    ∀ m : ℕ, 2 ≤ m → Closed m := by
  intro m hm
  apply hDown m (p*m) hm
  · exact ⟨p, Nat.mul_comm p m⟩
  · exact h.2 m (by omega)

/-- A genuine failed degree excludes every universal prime under descent.
An arithmetic wall alone is not a proof of this premise. -/
theorem no_universal_of_failed_degree
    (Closed : ℕ → Prop) (m : ℕ) (hm : 2 ≤ m) (hf : ¬ Closed m)
    (hDown : ∀ m n : ℕ, 2 ≤ m → m ∣ n → Closed n → Closed m) :
    ∀ p, ¬ UniversalPrime Closed p := by
  intro p hp
  exact hf (all_closed_of_one_universal Closed p hDown hp m hm)

section Filters
variable {R : Type*} [CommRing R]

theorem complement_idempotent (a : R) (ha : a*a = a) :
    (1-a)*(1-a) = 1-a := by
  calc
    (1-a)*(1-a) = 1 - 2*a + a*a := by ring
    _ = 1-a := by rw [ha]; ring

theorem complementary_average_zero (a : R) (ha : a*a = a) :
    a*(1-a) = 0 := by
  rw [mul_sub, mul_one, ha, sub_self]

theorem heat_factor_preserves_kernel (a q : R) (ha : a*a = a) :
    (1+(q-1)*a)*(1-a) = 1-a := by
  rw [add_mul, one_mul, mul_assoc, complementary_average_zero a ha, mul_zero, add_zero]

theorem two_prime_filter_idempotent (a b : R) (ha : a*a=a) (hb : b*b=b) :
    ((1-a)*(1-b))*((1-a)*(1-b)) = (1-a)*(1-b) := by
  calc
    _ = ((1-a)*(1-a))*((1-b)*(1-b)) := by ring
    _ = _ := by rw [complement_idempotent a ha, complement_idempotent b hb]

theorem two_prime_filter_heat_endpoint (a b q : R) (ha : a*a=a) (hb : b*b=b) :
    ((1+(q-1)*a)*(1+(q-1)*b))*((1-a)*(1-b)) = (1-a)*(1-b) := by
  calc
    _ = ((1+(q-1)*a)*(1-a))*((1+(q-1)*b)*(1-b)) := by ring
    _ = _ := by rw [heat_factor_preserves_kernel a q ha, heat_factor_preserves_kernel b q hb]
end Filters

end WST.HodgePrimeAngleFilter

#print axioms WST.HodgePrimeAngleFilter.all_closed_of_one_universal
#print axioms WST.HodgePrimeAngleFilter.no_universal_of_failed_degree
#print axioms WST.HodgePrimeAngleFilter.complement_idempotent
#print axioms WST.HodgePrimeAngleFilter.complementary_average_zero
#print axioms WST.HodgePrimeAngleFilter.heat_factor_preserves_kernel
#print axioms WST.HodgePrimeAngleFilter.two_prime_filter_idempotent
#print axioms WST.HodgePrimeAngleFilter.two_prime_filter_heat_endpoint
