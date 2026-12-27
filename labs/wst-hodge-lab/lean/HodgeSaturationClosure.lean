import Mathlib.Tactic.Ring

/-! Abstract finite-quotient closure at two possible bad primes. The
geometric lattice identification and modular rank certificates are
separate inputs, not axioms or claims of this module. -/
namespace WST.Hodge.SaturationClosure

variable {A : Type*} [AddCommGroup A]

theorem surj_pow_nsmul (p : ℕ)
    (h : Function.Surjective (fun x : A => p • x)) (n : ℕ) :
    Function.Surjective (fun x : A => p^n • x) := by
  induction n with
  | zero =>
    intro x
    exact ⟨x, by change (p^0 : ℕ) • x = x; rw [pow_zero, one_nsmul]⟩
  | succ n ih =>
    intro x
    obtain ⟨y,hy⟩ := h x
    obtain ⟨z,hz⟩ := ih y
    refine ⟨z, ?_⟩
    change (p^(n+1) : ℕ) • z = x
    change (p^n : ℕ) • z = y at hz
    change p • y = x at hy
    rw [pow_succ, mul_nsmul, hz, hy]

theorem two_prime_quotient_trivial (a b : ℕ)
    (hkill : ∀ x : A, (2^a*3^b : ℕ) • x = 0)
    (h2 : Function.Surjective (fun x : A => (2 : ℕ) • x))
    (h3 : Function.Surjective (fun x : A => (3 : ℕ) • x)) :
    ∀ x : A, x=0 := by
  intro x
  obtain ⟨y,hy⟩ := surj_pow_nsmul 2 h2 a x
  obtain ⟨z,hz⟩ := surj_pow_nsmul 3 h3 b y
  have he : (2^a*3^b : ℕ) • z = x := by
    change (3^b : ℕ) • z = y at hz
    change (2^a : ℕ) • y = x at hy
    rw [Nat.mul_comm (2^a) (3^b),mul_nsmul,hz,hy]
  rw [hkill] at he
  exact he.symm

#print axioms surj_pow_nsmul
#print axioms two_prime_quotient_trivial
end WST.Hodge.SaturationClosure
