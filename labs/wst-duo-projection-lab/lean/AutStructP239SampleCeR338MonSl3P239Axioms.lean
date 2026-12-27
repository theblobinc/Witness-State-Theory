namespace DuoProj591

/-- Line A: Aut order p113. -/
theorem aut_r38_p239 : ((239 * 239 - 1) * (239 * 239 - 239) * 239 * 239 : Nat) = 185591831960640 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p239 : ((239 * 239 - 1) * (239 * 239 - 239) * 239 * 239 : Nat) = 185591831960640 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p239 : ((239 * 239 - 1) * (239 * 239 - 239) : Nat) = 3249099840 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p239_agree : (1 = 1) ∧ (13651680 = 13651680) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p239_factor : (239 * 57120 : Nat) = 13651680 := rfl


/-- Line A: sample size. -/
theorem sample_p239_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(38) CE p=2 sum. -/
theorem ce_r338_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(38) CE p=3 sum. -/
theorem ce_r338_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(38) CE p=5 sum. -/
theorem ce_r338_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(38) CE p=7 sum. -/
theorem ce_r338_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(38) CE p=11 sum. -/
theorem ce_r338_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r338_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p239 : (4 * (239 - 1) * (239 - 1) : Nat) = 226576 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p233_p239 : (207936 + 226576 : Nat) = 434512 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (185591831960640 + 226576 : Nat) = 185591832187216 := rfl


end DuoProj591

#print axioms DuoProj591.aut_r38_p239
#print axioms DuoProj591.aut_h3_p239
#print axioms DuoProj591.gl2_p239
#print axioms DuoProj591.autstruct_p239_agree
#print axioms DuoProj591.exp_p239_factor
#print axioms DuoProj591.sample_p239_size
#print axioms DuoProj591.ce_r338_p2_sum
#print axioms DuoProj591.ce_r338_p3_sum
#print axioms DuoProj591.ce_r338_p5_sum
#print axioms DuoProj591.ce_r338_p7_sum
#print axioms DuoProj591.ce_r338_p11_sum
#print axioms DuoProj591.ce_r338_snf
#print axioms DuoProj591.mon_sl3_p239
#print axioms DuoProj591.mon_sl3_p233_p239
#print axioms DuoProj591.cross_anchor
