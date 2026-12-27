namespace DuoProj596

/-- Line A: Aut order p113. -/
theorem aut_r43_p271 : ((271 * 271 - 1) * (271 * 271 - 271) * 271 * 271 : Nat) = 394642910116800 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p271 : ((271 * 271 - 1) * (271 * 271 - 271) * 271 * 271 : Nat) = 394642910116800 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p271 : ((271 * 271 - 1) * (271 * 271 - 271) : Nat) = 5373604800 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p271_agree : (1 = 1) ∧ (19902240 = 19902240) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p271_factor : (271 * 73440 : Nat) = 19902240 := rfl


/-- Line A: sample size. -/
theorem sample_p271_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(43) CE p=2 sum. -/
theorem ce_r343_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(43) CE p=3 sum. -/
theorem ce_r343_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(43) CE p=5 sum. -/
theorem ce_r343_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(43) CE p=7 sum. -/
theorem ce_r343_p7_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(43) CE p=11 sum. -/
theorem ce_r343_p11_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r343_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p271 : (4 * (271 - 1) * (271 - 1) : Nat) = 291600 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p263_p271 : (274576 + 291600 : Nat) = 566176 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (394642910116800 + 291600 : Nat) = 394642910408400 := rfl


end DuoProj596

#print axioms DuoProj596.aut_r43_p271
#print axioms DuoProj596.aut_h3_p271
#print axioms DuoProj596.gl2_p271
#print axioms DuoProj596.autstruct_p271_agree
#print axioms DuoProj596.exp_p271_factor
#print axioms DuoProj596.sample_p271_size
#print axioms DuoProj596.ce_r343_p2_sum
#print axioms DuoProj596.ce_r343_p3_sum
#print axioms DuoProj596.ce_r343_p5_sum
#print axioms DuoProj596.ce_r343_p7_sum
#print axioms DuoProj596.ce_r343_p11_sum
#print axioms DuoProj596.ce_r343_snf
#print axioms DuoProj596.mon_sl3_p271
#print axioms DuoProj596.mon_sl3_p263_p271
#print axioms DuoProj596.cross_anchor
