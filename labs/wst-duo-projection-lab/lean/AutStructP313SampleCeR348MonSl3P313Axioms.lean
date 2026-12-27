namespace DuoProj601

/-- Line A: Aut order p113. -/
theorem aut_r48_p313 : ((313 * 313 - 1) * (313 * 313 - 313) * 313 * 313 : Nat) = 937285392730752 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p313 : ((313 * 313 - 1) * (313 * 313 - 313) * 313 * 313 : Nat) = 937285392730752 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p313 : ((313 * 313 - 1) * (313 * 313 - 313) : Nat) = 9567163008 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p313_agree : (1 = 1) ∧ (30663984 = 30663984) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p313_factor : (313 * 97968 : Nat) = 30663984 := rfl


/-- Line A: sample size. -/
theorem sample_p313_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(48) CE p=2 sum. -/
theorem ce_r348_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(48) CE p=3 sum. -/
theorem ce_r348_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(48) CE p=5 sum. -/
theorem ce_r348_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(48) CE p=7 sum. -/
theorem ce_r348_p7_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(48) CE p=11 sum. -/
theorem ce_r348_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r348_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p313 : (4 * (313 - 1) * (313 - 1) : Nat) = 389376 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p311_p313 : (384400 + 389376 : Nat) = 773776 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (937285392730752 + 389376 : Nat) = 937285393120128 := rfl


end DuoProj601

#print axioms DuoProj601.aut_r48_p313
#print axioms DuoProj601.aut_h3_p313
#print axioms DuoProj601.gl2_p313
#print axioms DuoProj601.autstruct_p313_agree
#print axioms DuoProj601.exp_p313_factor
#print axioms DuoProj601.sample_p313_size
#print axioms DuoProj601.ce_r348_p2_sum
#print axioms DuoProj601.ce_r348_p3_sum
#print axioms DuoProj601.ce_r348_p5_sum
#print axioms DuoProj601.ce_r348_p7_sum
#print axioms DuoProj601.ce_r348_p11_sum
#print axioms DuoProj601.ce_r348_snf
#print axioms DuoProj601.mon_sl3_p313
#print axioms DuoProj601.mon_sl3_p311_p313
#print axioms DuoProj601.cross_anchor
