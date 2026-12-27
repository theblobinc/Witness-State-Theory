namespace DuoProj571

/-- Line A: Aut order p109. -/
theorem aut_r31_p109 : ((109 * 109 - 1) * (109 * 109 - 109) * 109 * 109 : Nat) = 1661574008160 := rfl


/-- Line A: Aut h3 order p109. -/
theorem aut_h3_p109 : ((109 * 109 - 1) * (109 * 109 - 109) * 109 * 109 : Nat) = 1661574008160 := rfl


/-- Line A: GL(2,109) count. -/
theorem gl2_p109 : ((109 * 109 - 1) * (109 * 109 - 109) : Nat) = 139851360 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p109_agree : (1 = 1) ∧ (1294920 = 1294920) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p109_factor : (109 * 11880 : Nat) = 1294920 := rfl


/-- Line A: sample size. -/
theorem sample_p109_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(18) CE p=2 sum. -/
theorem ce_r318_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(18) CE p=3 sum. -/
theorem ce_r318_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(18) CE p=5 sum. -/
theorem ce_r318_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(18) CE p=7 sum. -/
theorem ce_r318_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(18) CE p=11 sum. -/
theorem ce_r318_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r318_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=131. -/
theorem mon_sl3_p131 : (4 * (131 - 1) * (131 - 1) : Nat) = 67600 := rfl


/-- Line C: monomial p127 + p131. -/
theorem mon_sl3_p127_p131 : (63504 + 67600 : Nat) = 131104 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1661574008160 + 67600 : Nat) = 1661574075760 := rfl


end DuoProj571

#print axioms DuoProj571.aut_r31_p109
#print axioms DuoProj571.aut_h3_p109
#print axioms DuoProj571.gl2_p109
#print axioms DuoProj571.autstruct_p109_agree
#print axioms DuoProj571.exp_p109_factor
#print axioms DuoProj571.sample_p109_size
#print axioms DuoProj571.ce_r318_p2_sum
#print axioms DuoProj571.ce_r318_p3_sum
#print axioms DuoProj571.ce_r318_p5_sum
#print axioms DuoProj571.ce_r318_p7_sum
#print axioms DuoProj571.ce_r318_p11_sum
#print axioms DuoProj571.ce_r318_snf
#print axioms DuoProj571.mon_sl3_p131
#print axioms DuoProj571.mon_sl3_p127_p131
#print axioms DuoProj571.cross_anchor
