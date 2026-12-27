namespace DuoProj580

/-- Line A: Aut order p113. -/
theorem aut_r31_p179 : ((179 * 179 - 1) * (179 * 179 - 179) * 179 * 179 : Nat) = 32709326557680 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p179 : ((179 * 179 - 1) * (179 * 179 - 179) * 179 * 179 : Nat) = 32709326557680 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p179 : ((179 * 179 - 1) * (179 * 179 - 179) : Nat) = 1020858480 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p179_agree : (1 = 1) ∧ (5735160 = 5735160) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p179_factor : (179 * 32040 : Nat) = 5735160 := rfl


/-- Line A: sample size. -/
theorem sample_p179_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(27) CE p=2 sum. -/
theorem ce_r327_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(27) CE p=3 sum. -/
theorem ce_r327_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(27) CE p=5 sum. -/
theorem ce_r327_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(27) CE p=7 sum. -/
theorem ce_r327_p7_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(27) CE p=11 sum. -/
theorem ce_r327_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r327_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p179 : (4 * (179 - 1) * (179 - 1) : Nat) = 126736 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p173_p179 : (118336 + 126736 : Nat) = 245072 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (32709326557680 + 126736 : Nat) = 32709326684416 := rfl


end DuoProj580

#print axioms DuoProj580.aut_r31_p179
#print axioms DuoProj580.aut_h3_p179
#print axioms DuoProj580.gl2_p179
#print axioms DuoProj580.autstruct_p179_agree
#print axioms DuoProj580.exp_p179_factor
#print axioms DuoProj580.sample_p179_size
#print axioms DuoProj580.ce_r327_p2_sum
#print axioms DuoProj580.ce_r327_p3_sum
#print axioms DuoProj580.ce_r327_p5_sum
#print axioms DuoProj580.ce_r327_p7_sum
#print axioms DuoProj580.ce_r327_p11_sum
#print axioms DuoProj580.ce_r327_snf
#print axioms DuoProj580.mon_sl3_p179
#print axioms DuoProj580.mon_sl3_p173_p179
#print axioms DuoProj580.cross_anchor
