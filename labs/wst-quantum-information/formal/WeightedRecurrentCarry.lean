import Lean

namespace WeightedRecurrentCarry

-- Decoded natural arithmetic, not the native WST wire representation.
def tick (p : Nat × Nat) : Nat × Nat :=
  (p.1 % 2 + 2*(p.2/2), p.2 % 2 + 2*(p.1/2))

theorem conservation (p : Nat × Nat) :
    (tick p).1 + (tick p).2 = p.1 + p.2 := by
  have ha := Nat.mod_add_div p.1 2
  have hb := Nat.mod_add_div p.2 2
  simp only [tick]
  omega

theorem active_fixed : tick (2,2) = (2,2) := by decide

theorem period_two :
    tick (2,0) ≠ (2,0) ∧ tick (tick (2,0)) = (2,0) := by decide

theorem quiescent_example : tick (1,1) = (1,1) := by decide

end WeightedRecurrentCarry
