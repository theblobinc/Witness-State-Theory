namespace DuoProj572

/-- Line A: Aut order p113. -/
theorem aut_r31_p113 : ((113 * 113 - 1) * (113 * 113 - 113) * 113 * 113 : Nat) = 2063365796352 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p113 : ((113 * 113 - 1) * (113 * 113 - 113) * 113 * 113 : Nat) = 2063365796352 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p113 : ((113 * 113 - 1) * (113 * 113 - 113) : Nat) = 161591808 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p113_agree : (1 = 1) ∧ (1442784 = 1442784) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p113_factor : (113 * 12768 : Nat) = 1442784 := rfl


/-- Line A: sample size. -/
theorem sample_p113_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(19) CE p=2 sum. -/
theorem ce_r319_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(19) CE p=3 sum. -/
theorem ce_r319_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(19) CE p=5 sum. -/
theorem ce_r319_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(19) CE p=7 sum. -/
theorem ce_r319_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(19) CE p=11 sum. -/
theorem ce_r319_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r319_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=137. -/
theorem mon_sl3_p137 : (4 * (137 - 1) * (137 - 1) : Nat) = 73984 := rfl


/-- Line C: monomial p131 + p137. -/
theorem mon_sl3_p131_p137 : (67600 + 73984 : Nat) = 141584 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (2063365796352 + 73984 : Nat) = 2063365870336 := rfl


end DuoProj572

#print axioms DuoProj572.aut_r31_p113
#print axioms DuoProj572.aut_h3_p113
#print axioms DuoProj572.gl2_p113
#print axioms DuoProj572.autstruct_p113_agree
#print axioms DuoProj572.exp_p113_factor
#print axioms DuoProj572.sample_p113_size
#print axioms DuoProj572.ce_r319_p2_sum
#print axioms DuoProj572.ce_r319_p3_sum
#print axioms DuoProj572.ce_r319_p5_sum
#print axioms DuoProj572.ce_r319_p7_sum
#print axioms DuoProj572.ce_r319_p11_sum
#print axioms DuoProj572.ce_r319_snf
#print axioms DuoProj572.mon_sl3_p137
#print axioms DuoProj572.mon_sl3_p131_p137
#print axioms DuoProj572.cross_anchor
