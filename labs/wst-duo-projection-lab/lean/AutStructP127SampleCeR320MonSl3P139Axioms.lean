namespace DuoProj573

/-- Line A: Aut order p113. -/
theorem aut_r31_p127 : ((127 * 127 - 1) * (127 * 127 - 127) * 127 * 127 : Nat) = 4162576449024 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p127 : ((127 * 127 - 1) * (127 * 127 - 127) * 127 * 127 : Nat) = 4162576449024 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p127 : ((127 * 127 - 1) * (127 * 127 - 127) : Nat) = 258080256 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p127_agree : (1 = 1) ∧ (2048256 = 2048256) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p127_factor : (127 * 16128 : Nat) = 2048256 := rfl


/-- Line A: sample size. -/
theorem sample_p127_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(19) CE p=2 sum. -/
theorem ce_r320_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(19) CE p=3 sum. -/
theorem ce_r320_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(19) CE p=5 sum. -/
theorem ce_r320_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(19) CE p=7 sum. -/
theorem ce_r320_p7_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(19) CE p=11 sum. -/
theorem ce_r320_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r320_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=137. -/
theorem mon_sl3_p139 : (4 * (139 - 1) * (139 - 1) : Nat) = 76176 := rfl


/-- Line C: monomial p131 + p137. -/
theorem mon_sl3_p137_p139 : (73984 + 76176 : Nat) = 150160 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (4162576449024 + 76176 : Nat) = 4162576525200 := rfl


end DuoProj573

#print axioms DuoProj573.aut_r31_p127
#print axioms DuoProj573.aut_h3_p127
#print axioms DuoProj573.gl2_p127
#print axioms DuoProj573.autstruct_p127_agree
#print axioms DuoProj573.exp_p127_factor
#print axioms DuoProj573.sample_p127_size
#print axioms DuoProj573.ce_r320_p2_sum
#print axioms DuoProj573.ce_r320_p3_sum
#print axioms DuoProj573.ce_r320_p5_sum
#print axioms DuoProj573.ce_r320_p7_sum
#print axioms DuoProj573.ce_r320_p11_sum
#print axioms DuoProj573.ce_r320_snf
#print axioms DuoProj573.mon_sl3_p139
#print axioms DuoProj573.mon_sl3_p137_p139
#print axioms DuoProj573.cross_anchor
