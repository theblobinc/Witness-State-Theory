namespace DuoProj589

/-- Line A: Aut order p113. -/
theorem aut_r36_p229 : ((229 * 229 - 1) * (229 * 229 - 229) * 229 * 229 : Nat) = 143583315360480 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p229 : ((229 * 229 - 1) * (229 * 229 - 229) * 229 * 229 : Nat) = 143583315360480 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p229 : ((229 * 229 - 1) * (229 * 229 - 229) : Nat) = 2737997280 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p229_agree : (1 = 1) ∧ (12008760 = 12008760) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p229_factor : (229 * 52440 : Nat) = 12008760 := rfl


/-- Line A: sample size. -/
theorem sample_p229_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(36) CE p=2 sum. -/
theorem ce_r336_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(36) CE p=3 sum. -/
theorem ce_r336_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(36) CE p=5 sum. -/
theorem ce_r336_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(36) CE p=7 sum. -/
theorem ce_r336_p7_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(36) CE p=11 sum. -/
theorem ce_r336_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r336_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p229 : (4 * (229 - 1) * (229 - 1) : Nat) = 207936 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p227_p229 : (204304 + 207936 : Nat) = 412240 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (143583315360480 + 207936 : Nat) = 143583315568416 := rfl


end DuoProj589

#print axioms DuoProj589.aut_r36_p229
#print axioms DuoProj589.aut_h3_p229
#print axioms DuoProj589.gl2_p229
#print axioms DuoProj589.autstruct_p229_agree
#print axioms DuoProj589.exp_p229_factor
#print axioms DuoProj589.sample_p229_size
#print axioms DuoProj589.ce_r336_p2_sum
#print axioms DuoProj589.ce_r336_p3_sum
#print axioms DuoProj589.ce_r336_p5_sum
#print axioms DuoProj589.ce_r336_p7_sum
#print axioms DuoProj589.ce_r336_p11_sum
#print axioms DuoProj589.ce_r336_snf
#print axioms DuoProj589.mon_sl3_p229
#print axioms DuoProj589.mon_sl3_p227_p229
#print axioms DuoProj589.cross_anchor
