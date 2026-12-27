import Lean

namespace WeightedRadix

-- Decoded natural-number arithmetic; not a native wire representation.
theorem local_conservation (n b : Nat) :
    n % b + b * (n / b) = n := Nat.mod_add_div n b

theorem weighted_conservation (n b p : Nat) :
    p * (n % b) + (p*b) * (n/b) = p*n := by
  calc
    _ = p * (n % b + b * (n/b)) := by
      simp [Nat.mul_add, Nat.mul_assoc]
    _ = p*n := by rw [local_conservation]

theorem remainder_bound (n b : Nat) (h : 0 < b) :
    n % b < b := Nat.mod_lt n h

end WeightedRadix
