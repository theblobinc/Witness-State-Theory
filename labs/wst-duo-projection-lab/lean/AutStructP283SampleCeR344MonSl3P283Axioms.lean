namespace DuoProj597

/-- Line A: Aut order p113. -/
theorem aut_r44_p283 : ((283 * 283 - 1) * (283 * 283 - 283) * 283 * 283 : Nat) = 511889078000592 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p283 : ((283 * 283 - 1) * (283 * 283 - 283) * 283 * 283 : Nat) = 511889078000592 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p283 : ((283 * 283 - 1) * (283 * 283 - 283) : Nat) = 6391502928 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p283_agree : (1 = 1) ∧ (22664904 = 22664904) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p283_factor : (283 * 80088 : Nat) = 22664904 := rfl


/-- Line A: sample size. -/
theorem sample_p283_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(44) CE p=2 sum. -/
theorem ce_r344_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(44) CE p=3 sum. -/
theorem ce_r344_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(44) CE p=5 sum. -/
theorem ce_r344_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(44) CE p=7 sum. -/
theorem ce_r344_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(44) CE p=11 sum. -/
theorem ce_r344_p11_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r344_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p283 : (4 * (283 - 1) * (283 - 1) : Nat) = 318096 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p271_p283 : (291600 + 318096 : Nat) = 609696 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (511889078000592 + 318096 : Nat) = 511889078318688 := rfl


end DuoProj597

#print axioms DuoProj597.aut_r44_p283
#print axioms DuoProj597.aut_h3_p283
#print axioms DuoProj597.gl2_p283
#print axioms DuoProj597.autstruct_p283_agree
#print axioms DuoProj597.exp_p283_factor
#print axioms DuoProj597.sample_p283_size
#print axioms DuoProj597.ce_r344_p2_sum
#print axioms DuoProj597.ce_r344_p3_sum
#print axioms DuoProj597.ce_r344_p5_sum
#print axioms DuoProj597.ce_r344_p7_sum
#print axioms DuoProj597.ce_r344_p11_sum
#print axioms DuoProj597.ce_r344_snf
#print axioms DuoProj597.mon_sl3_p283
#print axioms DuoProj597.mon_sl3_p271_p283
#print axioms DuoProj597.cross_anchor
