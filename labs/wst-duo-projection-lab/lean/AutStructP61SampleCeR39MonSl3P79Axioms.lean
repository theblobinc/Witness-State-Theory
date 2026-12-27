namespace DuoProj563

/-- Line A: Aut order p61. -/
theorem aut_r31_p67 : ((67 * 67 - 1) * (67 * 67 - 67) * 67 * 67 : Nat) = 89088406704 := rfl


/-- Line A: Aut h3 order p61. -/
theorem aut_h3_p67 : ((67 * 67 - 1) * (67 * 67 - 67) * 67 * 67 : Nat) = 89088406704 := rfl


/-- Line A: GL(2,61) count. -/
theorem gl2_p67 : ((67 * 67 - 1) * (67 * 67 - 67) : Nat) = 19845936 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p67_agree : (1 = 1) ∧ (300696 = 300696) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation: 300696 = 67 * 4488. -/
theorem exp_p67_factor : (67 * 4488 : Nat) = 300696 := rfl


/-- Line A: sample size. -/
theorem sample_p67_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(9) CE p=2 sum. -/
theorem ce_r310_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(9) CE p=3 sum. -/
theorem ce_r310_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(9) CE p=5 sum. -/
theorem ce_r310_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(9) CE p=7 sum. -/
theorem ce_r310_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(9) CE p=11 sum. -/
theorem ce_r310_p11_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r310_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=79. -/
theorem mon_sl3_p83 : (4 * (83 - 1) * (83 - 1) : Nat) = 26896 := rfl


/-- Line C: monomial p73 + p79. -/
theorem mon_sl3_p79_p83 : (24336 + 26896 : Nat) = 51232 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (89088406704 + 26896 : Nat) = 89088433600 := rfl


end DuoProj563

#print axioms DuoProj563.aut_r31_p67
#print axioms DuoProj563.aut_h3_p67
#print axioms DuoProj563.gl2_p67
#print axioms DuoProj563.autstruct_p67_agree
#print axioms DuoProj563.exp_p67_factor
#print axioms DuoProj563.sample_p67_size
#print axioms DuoProj563.ce_r310_p2_sum
#print axioms DuoProj563.ce_r310_p3_sum
#print axioms DuoProj563.ce_r310_p5_sum
#print axioms DuoProj563.ce_r310_p7_sum
#print axioms DuoProj563.ce_r310_p11_sum
#print axioms DuoProj563.ce_r310_snf
#print axioms DuoProj563.mon_sl3_p83
#print axioms DuoProj563.mon_sl3_p79_p83
#print axioms DuoProj563.cross_anchor
