import Lean

namespace WeightedPolygonIdentity

-- The proof uses conventional decoded natural arithmetic, not a native wire.
def observe (a b c : Nat × Nat) : Nat :=
  a.1 * a.2 + b.1 * b.2 + c.1 * c.2

theorem rotate_invariant (a b c : Nat × Nat) :
    observe a b c = observe b c a := by
  unfold observe
  omega

theorem reflect_invariant (a b c : Nat × Nat) :
    observe a b c = observe c b a := by
  unfold observe
  omega

-- Different complete records with the same decoded observation.
theorem collision :
    observe (2, 1) (4, 1) (6, 0) = observe (2, 0) (4, 0) (6, 1) := by decide

theorem value_only_permutation_not_invariant :
    observe (2, 1) (4, 1) (6, 0) ≠ observe (2, 0) (4, 1) (6, 1) := by decide

end WeightedPolygonIdentity
