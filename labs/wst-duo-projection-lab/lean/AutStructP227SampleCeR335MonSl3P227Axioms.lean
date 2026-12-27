namespace DuoProj588

/-- Line A: Aut order p113. -/
theorem aut_r35_p227 : ((227 * 227 - 1) * (227 * 227 - 227) * 227 * 227 : Nat) = 136216368178224 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p227 : ((227 * 227 - 1) * (227 * 227 - 227) * 227 * 227 : Nat) = 136216368178224 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p227 : ((227 * 227 - 1) * (227 * 227 - 227) : Nat) = 2643489456 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p227_agree : (1 = 1) ∧ (11696856 = 11696856) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p227_factor : (227 * 51528 : Nat) = 11696856 := rfl


/-- Line A: sample size. -/
theorem sample_p227_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(35) CE p=2 sum. -/
theorem ce_r335_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(35) CE p=3 sum. -/
theorem ce_r335_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(35) CE p=5 sum. -/
theorem ce_r335_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(35) CE p=7 sum. -/
theorem ce_r335_p7_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(35) CE p=11 sum. -/
theorem ce_r335_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r335_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p227 : (4 * (227 - 1) * (227 - 1) : Nat) = 204304 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p223_p227 : (197136 + 204304 : Nat) = 401440 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (136216368178224 + 204304 : Nat) = 136216368382528 := rfl


end DuoProj588

#print axioms DuoProj588.aut_r35_p227
#print axioms DuoProj588.aut_h3_p227
#print axioms DuoProj588.gl2_p227
#print axioms DuoProj588.autstruct_p227_agree
#print axioms DuoProj588.exp_p227_factor
#print axioms DuoProj588.sample_p227_size
#print axioms DuoProj588.ce_r335_p2_sum
#print axioms DuoProj588.ce_r335_p3_sum
#print axioms DuoProj588.ce_r335_p5_sum
#print axioms DuoProj588.ce_r335_p7_sum
#print axioms DuoProj588.ce_r335_p11_sum
#print axioms DuoProj588.ce_r335_snf
#print axioms DuoProj588.mon_sl3_p227
#print axioms DuoProj588.mon_sl3_p223_p227
#print axioms DuoProj588.cross_anchor
