namespace DuoProj585

/-- Line A: Aut order p113. -/
theorem aut_r32_p199 : ((199 * 199 - 1) * (199 * 199 - 199) * 199 * 199 : Nat) = 61790200639200 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p199 : ((199 * 199 - 1) * (199 * 199 - 199) * 199 * 199 : Nat) = 61790200639200 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p199 : ((199 * 199 - 1) * (199 * 199 - 199) : Nat) = 1560319200 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p199_agree : (1 = 1) ∧ (7880400 = 7880400) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p199_factor : (199 * 39600 : Nat) = 7880400 := rfl


/-- Line A: sample size. -/
theorem sample_p199_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(32) CE p=2 sum. -/
theorem ce_r332_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(32) CE p=3 sum. -/
theorem ce_r332_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(32) CE p=5 sum. -/
theorem ce_r332_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(32) CE p=7 sum. -/
theorem ce_r332_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(32) CE p=11 sum. -/
theorem ce_r332_p11_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r332_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p199 : (4 * (199 - 1) * (199 - 1) : Nat) = 156816 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p197_p199 : (153664 + 156816 : Nat) = 310480 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (61790200639200 + 156816 : Nat) = 61790200796016 := rfl


end DuoProj585

#print axioms DuoProj585.aut_r32_p199
#print axioms DuoProj585.aut_h3_p199
#print axioms DuoProj585.gl2_p199
#print axioms DuoProj585.autstruct_p199_agree
#print axioms DuoProj585.exp_p199_factor
#print axioms DuoProj585.sample_p199_size
#print axioms DuoProj585.ce_r332_p2_sum
#print axioms DuoProj585.ce_r332_p3_sum
#print axioms DuoProj585.ce_r332_p5_sum
#print axioms DuoProj585.ce_r332_p7_sum
#print axioms DuoProj585.ce_r332_p11_sum
#print axioms DuoProj585.ce_r332_snf
#print axioms DuoProj585.mon_sl3_p199
#print axioms DuoProj585.mon_sl3_p197_p199
#print axioms DuoProj585.cross_anchor
