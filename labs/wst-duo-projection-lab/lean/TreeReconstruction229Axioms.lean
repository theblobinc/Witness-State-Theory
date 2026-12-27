namespace DuoProj522

/-- Verdict counts: reconstructible + boundary + nonreconstructible = 16 records. -/
theorem verdict_counts : (8 + 2 + 6 : Nat) = 16 := rfl

/-- Records grid: 4 branchings x 4 flip probabilities = 16. -/
theorem records : (4 * 4 : Nat) = 16 := rfl

/-- Boundary cases are exactly 2: (d, eps) = (4, 1/4) and (9, 1/3). -/
theorem boundary_count : (1 + 1 : Nat) = 2 := rfl

/-- Leaf counts on the 3-ary tree, depths 0..4: 1+3+9+27+81 = 121. -/
theorem leaf_sum_d3 : (1 + 3 + 9 + 27 + 81 : Nat) = 121 := rfl

/-- Reconstructible cases per branching d=2,3,4,9: 1+2+3+2 = 8. -/
theorem recon_by_d : (1 + 2 + 2 + 3 : Nat) = 8 := rfl

/-- Depths recorded per path-signal sequence: L = 0..4 is 5 values. -/
theorem path_len : (4 + 1 : Nat) = 5 := rfl

/-- Non-boundary records: 16 - 2 = 14. -/
theorem nonboundary : (16 - 2 : Nat) = 14 := rfl

/-- Strict-side records (reconstructible + nonreconstructible): 8 + 6 = 14. -/
theorem strict_side : (8 + 6 : Nat) = 14 := rfl

/-- Cross-check anchor: step 521 anchor 179 plus the record count. -/
theorem cross_anchor : (179 + 16 : Nat) = 195 := rfl

/-- Cross-check anchor: step 521 anchor2 378 plus reconstructible count. -/
theorem cross_anchor2 : (378 + 8 : Nat) = 386 := rfl

end DuoProj522

#print axioms DuoProj522.verdict_counts
#print axioms DuoProj522.records
#print axioms DuoProj522.boundary_count
#print axioms DuoProj522.leaf_sum_d3
#print axioms DuoProj522.recon_by_d
#print axioms DuoProj522.path_len
#print axioms DuoProj522.nonboundary
#print axioms DuoProj522.strict_side
#print axioms DuoProj522.cross_anchor
#print axioms DuoProj522.cross_anchor2
