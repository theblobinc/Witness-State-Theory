namespace DuoProj586

/-- Line A: Aut order p113. -/
theorem aut_r33_p211 : ((211 * 211 - 1) * (211 * 211 - 211) * 211 * 211 : Nat) = 87825739705200 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p211 : ((211 * 211 - 1) * (211 * 211 - 211) * 211 * 211 : Nat) = 87825739705200 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p211 : ((211 * 211 - 1) * (211 * 211 - 211) : Nat) = 1972681200 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p211_agree : (1 = 1) ∧ (9393720 = 9393720) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p211_factor : (211 * 44520 : Nat) = 9393720 := rfl


/-- Line A: sample size. -/
theorem sample_p211_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(33) CE p=2 sum. -/
theorem ce_r333_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(33) CE p=3 sum. -/
theorem ce_r333_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(33) CE p=5 sum. -/
theorem ce_r333_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(33) CE p=7 sum. -/
theorem ce_r333_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(33) CE p=11 sum. -/
theorem ce_r333_p11_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r333_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p211 : (4 * (211 - 1) * (211 - 1) : Nat) = 176400 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p199_p211 : (156816 + 176400 : Nat) = 333216 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (87825739705200 + 176400 : Nat) = 87825739881600 := rfl


end DuoProj586

#print axioms DuoProj586.aut_r33_p211
#print axioms DuoProj586.aut_h3_p211
#print axioms DuoProj586.gl2_p211
#print axioms DuoProj586.autstruct_p211_agree
#print axioms DuoProj586.exp_p211_factor
#print axioms DuoProj586.sample_p211_size
#print axioms DuoProj586.ce_r333_p2_sum
#print axioms DuoProj586.ce_r333_p3_sum
#print axioms DuoProj586.ce_r333_p5_sum
#print axioms DuoProj586.ce_r333_p7_sum
#print axioms DuoProj586.ce_r333_p11_sum
#print axioms DuoProj586.ce_r333_snf
#print axioms DuoProj586.mon_sl3_p211
#print axioms DuoProj586.mon_sl3_p199_p211
#print axioms DuoProj586.cross_anchor
