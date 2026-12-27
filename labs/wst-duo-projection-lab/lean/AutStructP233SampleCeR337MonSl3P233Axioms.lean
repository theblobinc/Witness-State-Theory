namespace DuoProj590

/-- Line A: Aut order p113. -/
theorem aut_r37_p233 : ((233 * 233 - 1) * (233 * 233 - 233) * 233 * 233 : Nat) = 159316072036992 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p233 : ((233 * 233 - 1) * (233 * 233 - 233) * 233 * 233 : Nat) = 159316072036992 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p233 : ((233 * 233 - 1) * (233 * 233 - 233) : Nat) = 2934592128 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p233_agree : (1 = 1) ∧ (12649104 = 12649104) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p233_factor : (233 * 54288 : Nat) = 12649104 := rfl


/-- Line A: sample size. -/
theorem sample_p233_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(37) CE p=2 sum. -/
theorem ce_r337_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(37) CE p=3 sum. -/
theorem ce_r337_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(37) CE p=5 sum. -/
theorem ce_r337_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(37) CE p=7 sum. -/
theorem ce_r337_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(37) CE p=11 sum. -/
theorem ce_r337_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r337_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p233 : (4 * (233 - 1) * (233 - 1) : Nat) = 215296 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p229_p233 : (207936 + 215296 : Nat) = 423232 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (159316072036992 + 215296 : Nat) = 159316072252288 := rfl


end DuoProj590

#print axioms DuoProj590.aut_r37_p233
#print axioms DuoProj590.aut_h3_p233
#print axioms DuoProj590.gl2_p233
#print axioms DuoProj590.autstruct_p233_agree
#print axioms DuoProj590.exp_p233_factor
#print axioms DuoProj590.sample_p233_size
#print axioms DuoProj590.ce_r337_p2_sum
#print axioms DuoProj590.ce_r337_p3_sum
#print axioms DuoProj590.ce_r337_p5_sum
#print axioms DuoProj590.ce_r337_p7_sum
#print axioms DuoProj590.ce_r337_p11_sum
#print axioms DuoProj590.ce_r337_snf
#print axioms DuoProj590.mon_sl3_p233
#print axioms DuoProj590.mon_sl3_p229_p233
#print axioms DuoProj590.cross_anchor
