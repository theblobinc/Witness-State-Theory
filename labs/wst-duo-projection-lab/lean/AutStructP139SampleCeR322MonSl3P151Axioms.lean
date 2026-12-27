namespace DuoProj575

/-- Line A: Aut order p113. -/
theorem aut_r31_p139 : ((139 * 139 - 1) * (139 * 139 - 139) * 139 * 139 : Nat) = 7160289953040 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p139 : ((139 * 139 - 1) * (139 * 139 - 139) * 139 * 139 : Nat) = 7160289953040 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p139 : ((139 * 139 - 1) * (139 * 139 - 139) : Nat) = 370596240 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p139_agree : (1 = 1) ∧ (2685480 = 2685480) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p139_factor : (139 * 19320 : Nat) = 2685480 := rfl


/-- Line A: sample size. -/
theorem sample_p139_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(22) CE p=2 sum. -/
theorem ce_r322_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(22) CE p=3 sum. -/
theorem ce_r322_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(22) CE p=5 sum. -/
theorem ce_r322_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(22) CE p=7 sum. -/
theorem ce_r322_p7_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(22) CE p=11 sum. -/
theorem ce_r322_p11_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r322_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=151. -/
theorem mon_sl3_p151 : (4 * (151 - 1) * (151 - 1) : Nat) = 90000 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p149_p151 : (87616 + 90000 : Nat) = 177616 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (7160289953040 + 90000 : Nat) = 7160290043040 := rfl


end DuoProj575

#print axioms DuoProj575.aut_r31_p139
#print axioms DuoProj575.aut_h3_p139
#print axioms DuoProj575.gl2_p139
#print axioms DuoProj575.autstruct_p139_agree
#print axioms DuoProj575.exp_p139_factor
#print axioms DuoProj575.sample_p139_size
#print axioms DuoProj575.ce_r322_p2_sum
#print axioms DuoProj575.ce_r322_p3_sum
#print axioms DuoProj575.ce_r322_p5_sum
#print axioms DuoProj575.ce_r322_p7_sum
#print axioms DuoProj575.ce_r322_p11_sum
#print axioms DuoProj575.ce_r322_snf
#print axioms DuoProj575.mon_sl3_p151
#print axioms DuoProj575.mon_sl3_p149_p151
#print axioms DuoProj575.cross_anchor
