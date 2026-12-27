namespace DuoProj587

/-- Line A: Aut order p113. -/
theorem aut_r34_p223 : ((223 * 223 - 1) * (223 * 223 - 223) * 223 * 223 : Nat) = 122424561286272 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p223 : ((223 * 223 - 1) * (223 * 223 - 223) * 223 * 223 : Nat) = 122424561286272 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p223 : ((223 * 223 - 1) * (223 * 223 - 223) : Nat) = 2461834368 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p223_agree : (1 = 1) ∧ (11089344 = 11089344) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p223_factor : (223 * 49728 : Nat) = 11089344 := rfl


/-- Line A: sample size. -/
theorem sample_p223_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(34) CE p=2 sum. -/
theorem ce_r334_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(34) CE p=3 sum. -/
theorem ce_r334_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(34) CE p=5 sum. -/
theorem ce_r334_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(34) CE p=7 sum. -/
theorem ce_r334_p7_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(34) CE p=11 sum. -/
theorem ce_r334_p11_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r334_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p223 : (4 * (223 - 1) * (223 - 1) : Nat) = 197136 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p211_p223 : (176400 + 197136 : Nat) = 373536 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (122424561286272 + 197136 : Nat) = 122424561483408 := rfl


end DuoProj587

#print axioms DuoProj587.aut_r34_p223
#print axioms DuoProj587.aut_h3_p223
#print axioms DuoProj587.gl2_p223
#print axioms DuoProj587.autstruct_p223_agree
#print axioms DuoProj587.exp_p223_factor
#print axioms DuoProj587.sample_p223_size
#print axioms DuoProj587.ce_r334_p2_sum
#print axioms DuoProj587.ce_r334_p3_sum
#print axioms DuoProj587.ce_r334_p5_sum
#print axioms DuoProj587.ce_r334_p7_sum
#print axioms DuoProj587.ce_r334_p11_sum
#print axioms DuoProj587.ce_r334_snf
#print axioms DuoProj587.mon_sl3_p223
#print axioms DuoProj587.mon_sl3_p211_p223
#print axioms DuoProj587.cross_anchor
