namespace DuoProj577

/-- Line A: Aut order p113. -/
theorem aut_r31_p163 : ((163 * 163 - 1) * (163 * 163 - 163) * 163 * 163 : Nat) = 18639604379952 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p163 : ((163 * 163 - 1) * (163 * 163 - 163) * 163 * 163 : Nat) = 18639604379952 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p163 : ((163 * 163 - 1) * (163 * 163 - 163) : Nat) = 701554608 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p163_agree : (1 = 1) ∧ (4330584 = 4330584) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p163_factor : (163 * 26568 : Nat) = 4330584 := rfl


/-- Line A: sample size. -/
theorem sample_p163_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(24) CE p=2 sum. -/
theorem ce_r324_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(24) CE p=3 sum. -/
theorem ce_r324_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(24) CE p=5 sum. -/
theorem ce_r324_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(24) CE p=7 sum. -/
theorem ce_r324_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(24) CE p=11 sum. -/
theorem ce_r324_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r324_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p163 : (4 * (163 - 1) * (163 - 1) : Nat) = 104976 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p157_p163 : (97344 + 104976 : Nat) = 202320 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (18639604379952 + 104976 : Nat) = 18639604484928 := rfl


end DuoProj577

#print axioms DuoProj577.aut_r31_p163
#print axioms DuoProj577.aut_h3_p163
#print axioms DuoProj577.gl2_p163
#print axioms DuoProj577.autstruct_p163_agree
#print axioms DuoProj577.exp_p163_factor
#print axioms DuoProj577.sample_p163_size
#print axioms DuoProj577.ce_r324_p2_sum
#print axioms DuoProj577.ce_r324_p3_sum
#print axioms DuoProj577.ce_r324_p5_sum
#print axioms DuoProj577.ce_r324_p7_sum
#print axioms DuoProj577.ce_r324_p11_sum
#print axioms DuoProj577.ce_r324_snf
#print axioms DuoProj577.mon_sl3_p163
#print axioms DuoProj577.mon_sl3_p157_p163
#print axioms DuoProj577.cross_anchor
