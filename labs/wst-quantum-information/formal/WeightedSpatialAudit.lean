import Lean

namespace WeightedSpatialAudit

theorem separated_projection (a b x : Int)
    (gap : a < b) (left : x ≤ a) (right : b ≤ x) : False := by omega

theorem touching_projection (a x : Int)
    (left : x ≤ a) (right : a ≤ x) : x = a := by omega

theorem opposite_open_halfplanes (a x : Int)
    (left : x < a) (right : a < x) : False := by omega

theorem joint_minimum (feasible : Nat → Prop) (m : Nat)
    (h : feasible m) (exclude : ∀ k, k < m → ¬ feasible k) :
    feasible m ∧ ∀ k, feasible k → m ≤ k := by
  refine ⟨h, ?_⟩
  intro k hk
  exact Nat.le_of_not_gt (fun hn => exclude k hn hk)

end WeightedSpatialAudit
