import Lean

namespace WeightedFaceTransport

-- Decoded arithmetic. These statements do not certify the symbolic engine.
theorem cancellation_hides_corner_error (x : Int) :
    x + (-x) = 0 := by omega

theorem equal_sum_not_equal_corners :
    (1 : Int) + 3 = 2 + 2 ∧ (1 : Int) ≠ 2 := by decide

theorem affine_offset_per_corner (a b c d : Int) :
    (a+d)+(b+d)+(c+d) = (a+b+c)+3*d := by omega

theorem affine_offset_once_distinct (a b c d : Int) (h : d ≠ 0) :
    (a+d)+(b+d)+(c+d) ≠ (a+b+c)+d := by omega

end WeightedFaceTransport
