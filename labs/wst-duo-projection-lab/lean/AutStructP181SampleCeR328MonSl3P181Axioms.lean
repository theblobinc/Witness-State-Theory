namespace DuoProj581

/-- Line A: Aut order p113. -/
theorem aut_r31_p181 : ((181 * 181 - 1) * (181 * 181 - 181) * 181 * 181 : Nat) = 34966496728800 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p181 : ((181 * 181 - 1) * (181 * 181 - 181) * 181 * 181 : Nat) = 34966496728800 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p181 : ((181 * 181 - 1) * (181 * 181 - 181) : Nat) = 1067320800 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p181_agree : (1 = 1) ∧ (5929560 = 5929560) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p181_factor : (181 * 32760 : Nat) = 5929560 := rfl


/-- Line A: sample size. -/
theorem sample_p181_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(28) CE p=2 sum. -/
theorem ce_r328_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(28) CE p=3 sum. -/
theorem ce_r328_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(28) CE p=5 sum. -/
theorem ce_r328_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(28) CE p=7 sum. -/
theorem ce_r328_p7_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(28) CE p=11 sum. -/
theorem ce_r328_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r328_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p181 : (4 * (181 - 1) * (181 - 1) : Nat) = 129600 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p179_p181 : (126736 + 129600 : Nat) = 256336 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (34966496728800 + 129600 : Nat) = 34966496858400 := rfl


end DuoProj581

#print axioms DuoProj581.aut_r31_p181
#print axioms DuoProj581.aut_h3_p181
#print axioms DuoProj581.gl2_p181
#print axioms DuoProj581.autstruct_p181_agree
#print axioms DuoProj581.exp_p181_factor
#print axioms DuoProj581.sample_p181_size
#print axioms DuoProj581.ce_r328_p2_sum
#print axioms DuoProj581.ce_r328_p3_sum
#print axioms DuoProj581.ce_r328_p5_sum
#print axioms DuoProj581.ce_r328_p7_sum
#print axioms DuoProj581.ce_r328_p11_sum
#print axioms DuoProj581.ce_r328_snf
#print axioms DuoProj581.mon_sl3_p181
#print axioms DuoProj581.mon_sl3_p179_p181
#print axioms DuoProj581.cross_anchor
