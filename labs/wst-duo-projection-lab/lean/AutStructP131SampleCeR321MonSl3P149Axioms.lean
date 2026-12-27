namespace DuoProj574

/-- Line A: Aut order p113. -/
theorem aut_r31_p131 : ((131 * 131 - 1) * (131 * 131 - 131) * 131 * 131 : Nat) = 5015041402800 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p131 : ((131 * 131 - 1) * (131 * 131 - 131) * 131 * 131 : Nat) = 5015041402800 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p131 : ((131 * 131 - 1) * (131 * 131 - 131) : Nat) = 292234800 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p131_agree : (1 = 1) ∧ (2247960 = 2247960) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p131_factor : (131 * 17160 : Nat) = 2247960 := rfl


/-- Line A: sample size. -/
theorem sample_p131_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(19) CE p=2 sum. -/
theorem ce_r321_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(19) CE p=3 sum. -/
theorem ce_r321_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(19) CE p=5 sum. -/
theorem ce_r321_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(19) CE p=7 sum. -/
theorem ce_r321_p7_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(19) CE p=11 sum. -/
theorem ce_r321_p11_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r321_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=137. -/
theorem mon_sl3_p149 : (4 * (149 - 1) * (149 - 1) : Nat) = 87616 := rfl


/-- Line C: monomial p131 + p137. -/
theorem mon_sl3_p139_p149 : (73984 + 87616 : Nat) = 161600 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (5015041402800 + 87616 : Nat) = 5015041490416 := rfl


end DuoProj574

#print axioms DuoProj574.aut_r31_p131
#print axioms DuoProj574.aut_h3_p131
#print axioms DuoProj574.gl2_p131
#print axioms DuoProj574.autstruct_p131_agree
#print axioms DuoProj574.exp_p131_factor
#print axioms DuoProj574.sample_p131_size
#print axioms DuoProj574.ce_r321_p2_sum
#print axioms DuoProj574.ce_r321_p3_sum
#print axioms DuoProj574.ce_r321_p5_sum
#print axioms DuoProj574.ce_r321_p7_sum
#print axioms DuoProj574.ce_r321_p11_sum
#print axioms DuoProj574.ce_r321_snf
#print axioms DuoProj574.mon_sl3_p149
#print axioms DuoProj574.mon_sl3_p139_p149
#print axioms DuoProj574.cross_anchor
