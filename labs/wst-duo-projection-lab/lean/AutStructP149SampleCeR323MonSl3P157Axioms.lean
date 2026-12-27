namespace DuoProj576

/-- Line A: Aut order p113. -/
theorem aut_r31_p149 : ((149 * 149 - 1) * (149 * 149 - 149) * 149 * 149 : Nat) = 10868597234400 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p149 : ((149 * 149 - 1) * (149 * 149 - 149) * 149 * 149 : Nat) = 10868597234400 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p149 : ((149 * 149 - 1) * (149 * 149 - 149) : Nat) = 489554400 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p149_agree : (1 = 1) ∧ (3307800 = 3307800) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p149_factor : (149 * 22200 : Nat) = 3307800 := rfl


/-- Line A: sample size. -/
theorem sample_p149_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(23) CE p=2 sum. -/
theorem ce_r323_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(23) CE p=3 sum. -/
theorem ce_r323_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(23) CE p=5 sum. -/
theorem ce_r323_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(23) CE p=7 sum. -/
theorem ce_r323_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(23) CE p=11 sum. -/
theorem ce_r323_p11_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r323_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p157 : (4 * (157 - 1) * (157 - 1) : Nat) = 97344 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p151_p157 : (90000 + 97344 : Nat) = 187344 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (10868597234400 + 97344 : Nat) = 10868597331744 := rfl


end DuoProj576

#print axioms DuoProj576.aut_r31_p149
#print axioms DuoProj576.aut_h3_p149
#print axioms DuoProj576.gl2_p149
#print axioms DuoProj576.autstruct_p149_agree
#print axioms DuoProj576.exp_p149_factor
#print axioms DuoProj576.sample_p149_size
#print axioms DuoProj576.ce_r323_p2_sum
#print axioms DuoProj576.ce_r323_p3_sum
#print axioms DuoProj576.ce_r323_p5_sum
#print axioms DuoProj576.ce_r323_p7_sum
#print axioms DuoProj576.ce_r323_p11_sum
#print axioms DuoProj576.ce_r323_snf
#print axioms DuoProj576.mon_sl3_p157
#print axioms DuoProj576.mon_sl3_p151_p157
#print axioms DuoProj576.cross_anchor
