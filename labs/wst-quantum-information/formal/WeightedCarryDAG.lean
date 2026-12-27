import Lean

namespace WeightedCarryDAG

-- Decoded natural arithmetic; local conservation with two outgoing routes.
theorem split_conservation (p b u v m n q r : Nat)
    (h : u*m+v*n=p*b) :
    p*r + (u*(m*q)+v*(n*q)) = p*(r+b*q) := by
  calc
    _ = p*r + (u*m+v*n)*q := by
      simp [Nat.add_mul, Nat.mul_assoc]
    _ = p*r + (p*b)*q := by rw [h]
    _ = p*(r+b*q) := by simp [Nat.mul_add, Nat.mul_assoc]

theorem merge_conservation (p a b : Nat) :
    p*(a+b) = p*a+p*b := Nat.mul_add p a b

end WeightedCarryDAG
