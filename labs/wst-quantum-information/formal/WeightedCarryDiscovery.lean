import Lean

namespace WeightedCarryDiscovery

-- Decoded natural arithmetic; the implementation additionally bounds search.
theorem no_allocation_above_target (w q t : Nat)
    (hw : 0 < w) (h : w*q ≤ t) : q ≤ t := by
  have hq : 1*q ≤ w*q := Nat.mul_le_mul_right q (by omega)
  simp at hq
  omega

theorem two_route_balance (p b u v m n q : Nat)
    (h : u*m+v*n=p*b) :
    u*(m*q)+v*(n*q)=p*b*q := by
  calc
    _ = (u*m+v*n)*q := by simp [Nat.add_mul, Nat.mul_assoc]
    _ = p*b*q := by rw [h]

theorem strict_order_no_two_cycle (a b : Nat) :
    ¬ (a < b ∧ b < a) := by omega

end WeightedCarryDiscovery
