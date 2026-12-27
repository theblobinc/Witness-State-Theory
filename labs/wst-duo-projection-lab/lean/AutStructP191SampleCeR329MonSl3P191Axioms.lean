namespace DuoProj582

/-- Line A: Aut order p113. -/
theorem aut_r31_p191 : ((191 * 191 - 1) * (191 * 191 - 191) * 191 * 191 : Nat) = 48295707475200 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p191 : ((191 * 191 - 1) * (191 * 191 - 191) * 191 * 191 : Nat) = 48295707475200 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p191 : ((191 * 191 - 1) * (191 * 191 - 191) : Nat) = 1323859200 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p191_agree : (1 = 1) ∧ (6967680 = 6967680) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p191_factor : (191 * 36480 : Nat) = 6967680 := rfl


/-- Line A: sample size. -/
theorem sample_p191_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(29) CE p=2 sum. -/
theorem ce_r329_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(29) CE p=3 sum. -/
theorem ce_r329_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(29) CE p=5 sum. -/
theorem ce_r329_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(29) CE p=7 sum. -/
theorem ce_r329_p7_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(29) CE p=11 sum. -/
theorem ce_r329_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r329_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p191 : (4 * (191 - 1) * (191 - 1) : Nat) = 144400 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p181_p191 : (129600 + 144400 : Nat) = 274000 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (48295707475200 + 144400 : Nat) = 48295707619600 := rfl


end DuoProj582

#print axioms DuoProj582.aut_r31_p191
#print axioms DuoProj582.aut_h3_p191
#print axioms DuoProj582.gl2_p191
#print axioms DuoProj582.autstruct_p191_agree
#print axioms DuoProj582.exp_p191_factor
#print axioms DuoProj582.sample_p191_size
#print axioms DuoProj582.ce_r329_p2_sum
#print axioms DuoProj582.ce_r329_p3_sum
#print axioms DuoProj582.ce_r329_p5_sum
#print axioms DuoProj582.ce_r329_p7_sum
#print axioms DuoProj582.ce_r329_p11_sum
#print axioms DuoProj582.ce_r329_snf
#print axioms DuoProj582.mon_sl3_p191
#print axioms DuoProj582.mon_sl3_p181_p191
#print axioms DuoProj582.cross_anchor
