import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-! Numerical Riemann--Roch, Serre duality and divisor reconstruction
interface. The geometric RR and Serre duality equalities are hypotheses;
no claim of a formal geometric RR or Lefschetz theorem. -/
namespace WST.Hodge.DivisorRRBridge

theorem rr_effective_pair (h0 h1 h2 h0dual : ℕ)
    (rr : (h0 : ℤ) - h1 + h2 = 2)
    (duality : h2 = h0dual) : 0 < h0 ∨ 0 < h0dual := by omega

theorem rr_numerical (chi hdegree square : ℤ)
    (hd : hdegree = 6) (hs : square = -6)
    (rr : 2*chi = 22 + square - 2*hdegree) : chi = 2 := by omega

theorem adjunction_genus (g hdegree square : ℤ)
    (hd : hdegree = 6) (hs : square = -6)
    (adj : 2*(g-1) = square + 2*hdegree) : g=4 := by omega

variable {A : Type*} [AddCommGroup A]
theorem reconstructed_plus (D C H E : A) (h : E = D+C-H) :
    D = E-C+H := by rw [h]; abel

theorem reconstructed_minus (D C H E : A) (h : E = (3 : ℕ) • H-D-C) :
    D = (3 : ℕ) • H-C-E := by rw [h]; abel

theorem residual_pair (D C H : A) :
    (D+C-H) + ((3 : ℕ) • H-D-C) = (2 : ℕ) • H := by abel

#print axioms rr_effective_pair
#print axioms rr_numerical
#print axioms adjunction_genus
#print axioms reconstructed_plus
#print axioms reconstructed_minus
#print axioms residual_pair
end WST.Hodge.DivisorRRBridge
