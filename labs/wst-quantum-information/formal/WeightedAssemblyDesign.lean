import Lean

namespace WeightedAssemblyDesign

-- Integer-scaled two-port equations; no division or field imports needed.
theorem symmetric_and_antisymmetric_constraints (r g : Int)
    (preserve : r+g=2) (erase : r-g=0) : r=1 ∧ g=1 := by omega

theorem missing_channel_infeasible (r : Int)
    (preserve : r=2) (erase : r=0) : False := by omega

theorem averaging_conserves_scaled (a b : Int) :
    (a+b)+(a+b)=2*(a+b) := by omega

theorem affine_offset_incompatible (h : Int)
    (zero_fixed : h=0) (forced : h=1) : False := by omega

end WeightedAssemblyDesign
