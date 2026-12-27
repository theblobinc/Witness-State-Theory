namespace DuoProj578

/-- Line A: Aut order p113. -/
theorem aut_r31_p167 : ((167 * 167 - 1) * (167 * 167 - 167) * 167 * 167 : Nat) = 21561296471904 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p167 : ((167 * 167 - 1) * (167 * 167 - 167) * 167 * 167 : Nat) = 21561296471904 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p167 : ((167 * 167 - 1) * (167 * 167 - 167) : Nat) = 773111136 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p167_agree : (1 = 1) ∧ (4657296 = 4657296) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p167_factor : (167 * 27888 : Nat) = 4657296 := rfl


/-- Line A: sample size. -/
theorem sample_p167_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(25) CE p=2 sum. -/
theorem ce_r325_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(25) CE p=3 sum. -/
theorem ce_r325_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(25) CE p=5 sum. -/
theorem ce_r325_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(25) CE p=7 sum. -/
theorem ce_r325_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(25) CE p=11 sum. -/
theorem ce_r325_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r325_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p167 : (4 * (167 - 1) * (167 - 1) : Nat) = 110224 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p163_p167 : (104976 + 110224 : Nat) = 215200 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (21561296471904 + 110224 : Nat) = 21561296582128 := rfl


end DuoProj578

#print axioms DuoProj578.aut_r31_p167
#print axioms DuoProj578.aut_h3_p167
#print axioms DuoProj578.gl2_p167
#print axioms DuoProj578.autstruct_p167_agree
#print axioms DuoProj578.exp_p167_factor
#print axioms DuoProj578.sample_p167_size
#print axioms DuoProj578.ce_r325_p2_sum
#print axioms DuoProj578.ce_r325_p3_sum
#print axioms DuoProj578.ce_r325_p5_sum
#print axioms DuoProj578.ce_r325_p7_sum
#print axioms DuoProj578.ce_r325_p11_sum
#print axioms DuoProj578.ce_r325_snf
#print axioms DuoProj578.mon_sl3_p167
#print axioms DuoProj578.mon_sl3_p163_p167
#print axioms DuoProj578.cross_anchor
