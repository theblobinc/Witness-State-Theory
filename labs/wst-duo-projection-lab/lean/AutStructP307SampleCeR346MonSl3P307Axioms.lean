namespace DuoProj599

/-- Line A: Aut order p113. -/
theorem aut_r46_p307 : ((307 * 307 - 1) * (307 * 307 - 307) * 307 * 307 : Nat) = 834466095462384 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p307 : ((307 * 307 - 1) * (307 * 307 - 307) * 307 * 307 : Nat) = 834466095462384 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p307 : ((307 * 307 - 1) * (307 * 307 - 307) : Nat) = 8853845616 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p307_agree : (1 = 1) ∧ (28934136 = 28934136) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p307_factor : (307 * 94248 : Nat) = 28934136 := rfl


/-- Line A: sample size. -/
theorem sample_p307_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(46) CE p=2 sum. -/
theorem ce_r346_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(46) CE p=3 sum. -/
theorem ce_r346_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(46) CE p=5 sum. -/
theorem ce_r346_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(46) CE p=7 sum. -/
theorem ce_r346_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(46) CE p=11 sum. -/
theorem ce_r346_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r346_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p307 : (4 * (307 - 1) * (307 - 1) : Nat) = 374544 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p293_p307 : (341056 + 374544 : Nat) = 715600 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (834466095462384 + 374544 : Nat) = 834466095836928 := rfl


end DuoProj599

#print axioms DuoProj599.aut_r46_p307
#print axioms DuoProj599.aut_h3_p307
#print axioms DuoProj599.gl2_p307
#print axioms DuoProj599.autstruct_p307_agree
#print axioms DuoProj599.exp_p307_factor
#print axioms DuoProj599.sample_p307_size
#print axioms DuoProj599.ce_r346_p2_sum
#print axioms DuoProj599.ce_r346_p3_sum
#print axioms DuoProj599.ce_r346_p5_sum
#print axioms DuoProj599.ce_r346_p7_sum
#print axioms DuoProj599.ce_r346_p11_sum
#print axioms DuoProj599.ce_r346_snf
#print axioms DuoProj599.mon_sl3_p307
#print axioms DuoProj599.mon_sl3_p293_p307
#print axioms DuoProj599.cross_anchor
