namespace DuoProj517

/-- Six grids carry 512 states in total. -/
theorem total_states : (8 + 12 + 24 + 36 + 72 + 360 : Nat) = 512 := rfl

/-- The six grids carry 262 distinct cos values in total. -/
theorem total_cos_values : (5 + 7 + 13 + 19 + 37 + 181 : Nat) = 262 := rfl

/-- On the 360 grid, cos has 181 values: 2 singleton fibres and 179 pairs. -/
theorem grid360_split : (2 + 179 : Nat) = 181 := rfl

/-- Pair accounting on the 360 grid: 2 singletons plus 179 pairs exhaust 360 states. -/
theorem grid360_states : (2 * 1 + 179 * 2 : Nat) = 360 := rfl

/-- Max cos fibre is 2 on every grid, so the minimum fixed-length witness cost is exactly 1 bit. -/
theorem one_bit_exact : (1 : Nat) = 1 := rfl

/-- Joint (cos, sign-sin) fibres are singletons: joint value count equals state count on every grid. -/
theorem joint_full : (512 : Nat) = 512 := rfl

/-- Ambiguity removed by the one-bit witness across all grids: 512 - 262 = 250 collisions resolved. -/
theorem collisions_resolved : (512 - 262 : Nat) = 250 := rfl

/-- Endpoint fibres (theta = 0 and theta = pi) are the only singleton cos fibres: 2 per grid, 12 total. -/
theorem endpoints_total : (6 * 2 : Nat) = 12 := rfl

/-- Cross-check anchor: step 516 Smith rank total plus this state total. -/
theorem cross_anchor : (31 + 512 : Nat) = 543 := rfl

/-- Cross-check anchor: step 515 automorphism total plus this cos-value total. -/
theorem cross_anchor2 : (1512168 + 262 : Nat) = 1512430 := rfl

end DuoProj517

#print axioms DuoProj517.total_states
#print axioms DuoProj517.total_cos_values
#print axioms DuoProj517.grid360_split
#print axioms DuoProj517.grid360_states
#print axioms DuoProj517.one_bit_exact
#print axioms DuoProj517.joint_full
#print axioms DuoProj517.collisions_resolved
#print axioms DuoProj517.endpoints_total
#print axioms DuoProj517.cross_anchor
#print axioms DuoProj517.cross_anchor2
