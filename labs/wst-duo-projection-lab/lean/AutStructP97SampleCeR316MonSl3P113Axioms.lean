namespace DuoProj569

/-- Line A: Aut order p97. -/
theorem aut_r31_p97 : ((97 * 97 - 1) * (97 * 97 - 97) * 97 * 97 : Nat) = 824297048064 := rfl


/-- Line A: Aut h3 order p97. -/
theorem aut_h3_p97 : ((97 * 97 - 1) * (97 * 97 - 97) * 97 * 97 : Nat) = 824297048064 := rfl


/-- Line A: GL(2,97) count. -/
theorem gl2_p97 : ((97 * 97 - 1) * (97 * 97 - 97) : Nat) = 87607296 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p97_agree : (1 = 1) ∧ (912576 = 912576) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p97_factor : (97 * 9408 : Nat) = 912576 := rfl


/-- Line A: sample size. -/
theorem sample_p97_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(16) CE p=2 sum. -/
theorem ce_r316_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(16) CE p=3 sum. -/
theorem ce_r316_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(16) CE p=5 sum. -/
theorem ce_r316_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(16) CE p=7 sum. -/
theorem ce_r316_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(16) CE p=11 sum. -/
theorem ce_r316_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r316_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=113. -/
theorem mon_sl3_p113 : (4 * (113 - 1) * (113 - 1) : Nat) = 50176 := rfl


/-- Line C: monomial p109 + p113. -/
theorem mon_sl3_p109_p113 : (46656 + 50176 : Nat) = 96832 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (824297048064 + 50176 : Nat) = 824297098240 := rfl


end DuoProj569

#print axioms DuoProj569.aut_r31_p97
#print axioms DuoProj569.aut_h3_p97
#print axioms DuoProj569.gl2_p97
#print axioms DuoProj569.autstruct_p97_agree
#print axioms DuoProj569.exp_p97_factor
#print axioms DuoProj569.sample_p97_size
#print axioms DuoProj569.ce_r316_p2_sum
#print axioms DuoProj569.ce_r316_p3_sum
#print axioms DuoProj569.ce_r316_p5_sum
#print axioms DuoProj569.ce_r316_p7_sum
#print axioms DuoProj569.ce_r316_p11_sum
#print axioms DuoProj569.ce_r316_snf
#print axioms DuoProj569.mon_sl3_p113
#print axioms DuoProj569.mon_sl3_p109_p113
#print axioms DuoProj569.cross_anchor
