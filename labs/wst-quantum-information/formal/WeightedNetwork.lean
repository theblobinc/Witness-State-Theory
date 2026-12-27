import Lean

namespace WeightedNetwork

-- Decoded arithmetic only; this lemma does not certify the Python wire.
def affine (a b x : Nat) : Nat := a*x+b

theorem affine_compose (a b c d x : Nat) :
    affine c d (affine a b x) = affine (c*a) (c*b+d) x := by
  simp [affine, Nat.mul_add, Nat.mul_assoc, Nat.add_assoc]

theorem carried_path (f g h : Nat → Nat) (x : Nat) :
    (h ∘ g ∘ f) x = h (g (f x)) := rfl

-- Agreement at a single point is weaker than agreement as functions.
theorem point_match_not_function_match :
    (fun x : Nat => x) 0 = (fun x : Nat => x*x) 0 ∧
    (fun x : Nat => x) ≠ (fun x : Nat => x*x) := by
  constructor
  · decide
  · intro h
    have e := congrFun h 2
    contradiction

end WeightedNetwork
