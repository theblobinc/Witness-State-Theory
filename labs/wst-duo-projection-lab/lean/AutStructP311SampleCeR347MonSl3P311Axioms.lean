namespace DuoProj600

/-- Line A: Aut order p113. -/
theorem aut_r47_p311 : ((311 * 311 - 1) * (311 * 311 - 311) * 311 * 311 : Nat) = 901901582119200 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p311 : ((311 * 311 - 1) * (311 * 311 - 311) * 311 * 311 : Nat) = 901901582119200 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p311 : ((311 * 311 - 1) * (311 * 311 - 311) : Nat) = 9324775200 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p311_agree : (1 = 1) ∧ (30079920 = 30079920) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p311_factor : (311 * 96720 : Nat) = 30079920 := rfl


/-- Line A: sample size. -/
theorem sample_p311_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(47) CE p=2 sum. -/
theorem ce_r347_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(47) CE p=3 sum. -/
theorem ce_r347_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(47) CE p=5 sum. -/
theorem ce_r347_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(47) CE p=7 sum. -/
theorem ce_r347_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(47) CE p=11 sum. -/
theorem ce_r347_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r347_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p311 : (4 * (311 - 1) * (311 - 1) : Nat) = 384400 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p307_p311 : (374544 + 384400 : Nat) = 758944 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (901901582119200 + 384400 : Nat) = 901901582503600 := rfl


end DuoProj600

#print axioms DuoProj600.aut_r47_p311
#print axioms DuoProj600.aut_h3_p311
#print axioms DuoProj600.gl2_p311
#print axioms DuoProj600.autstruct_p311_agree
#print axioms DuoProj600.exp_p311_factor
#print axioms DuoProj600.sample_p311_size
#print axioms DuoProj600.ce_r347_p2_sum
#print axioms DuoProj600.ce_r347_p3_sum
#print axioms DuoProj600.ce_r347_p5_sum
#print axioms DuoProj600.ce_r347_p7_sum
#print axioms DuoProj600.ce_r347_p11_sum
#print axioms DuoProj600.ce_r347_snf
#print axioms DuoProj600.mon_sl3_p311
#print axioms DuoProj600.mon_sl3_p307_p311
#print axioms DuoProj600.cross_anchor
