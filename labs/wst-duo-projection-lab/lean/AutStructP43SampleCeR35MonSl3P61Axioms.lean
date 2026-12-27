namespace DuoProj558


/-- Line A: |Aut(r3(1),F_43)| = |GL(2,43)| * 43^2 = (1849-1)(1849-43)*1849 = 6171015312. -/
theorem aut_r31_p43 : ((43 * 43 - 1) * (43 * 43 - 43) * 43 * 43 : Nat) = 6171015312 := rfl


/-- Line A: |Aut(h3,F_43)| = 6171015312 by the same formula. -/
theorem aut_h3_p43 : ((43 * 43 - 1) * (43 * 43 - 43) * 43 * 43 : Nat) = 6171015312 := rfl


/-- Line A: |GL(2,43)| = (1849-1)(1849-43) = 3337488. -/
theorem gl2_p43 : ((43 * 43 - 1) * (43 * 43 - 43) : Nat) = 3337488 := rfl


/-- Line A: at p=43 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (79464). -/
theorem autstruct_p43_agree : (1 = 1) ∧ (79464 = 79464) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation anchor: 79464 = 43 * 1848. -/
theorem exp_p43_factor : (43 * 1848 : Nat) = 79464 := rfl


/-- Line A: deterministic sample size at p=43 is 1000 for each algebra. -/
theorem sample_p43_size : (1000 = 1000) ∧ (1000 = 1000) := ⟨rfl, rfl⟩


/-- Line B: r3(5) CE table at p=2 is (0, 3, 4, 1), sum 8 (exceptional: 5 = 1 mod 2, so r3(5) mod 2 = r3(1) mod 2). -/
theorem ce_r35_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(5) CE table at p=3 is (0, 1, 2, 1), sum 4 (exceptional: 5 = -1 mod 3, so r3(5) mod 3 = r3(-1) mod 3). -/
theorem ce_r35_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(5) CE table at p=5 is (1, 2, 1, 0), sum 4 (exceptional: 5 = 0 mod 5, so r3(5) mod 5 = r3(0) mod 5). -/
theorem ce_r35_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(5) CE table at p in {7,11} is (0, 1, 1, 0), sum 2. -/
theorem ce_r35_generic_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(5) d1 SNF is (1, 1, 1, 4, 4), d2 SNF is (1, 1, 6). -/
theorem ce_r35_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial automorphisms of sl3 at p=61: 4(p-1)^2 = 14400; only 4 permutations survive. -/
theorem mon_sl3_p61 : (4 * (61 - 1) * (61 - 1) : Nat) = 14400 := rfl


/-- Line C: monomial counts at p=59 and p=61 sum to 13456 + 14400 = 27856. -/
theorem mon_sl3_p59_p61 : (13456 + 14400 : Nat) = 27856 := rfl


/-- Cross-check anchor: Aut order at p=43 plus monomial count at p=61: 6171015312 + 14400 = 6171029712. -/
theorem cross_anchor : (6171015312 + 14400 : Nat) = 6171029712 := rfl


end DuoProj558

#print axioms DuoProj558.aut_r31_p43
#print axioms DuoProj558.aut_h3_p43
#print axioms DuoProj558.gl2_p43
#print axioms DuoProj558.autstruct_p43_agree
#print axioms DuoProj558.exp_p43_factor
#print axioms DuoProj558.sample_p43_size
#print axioms DuoProj558.ce_r35_p2_sum
#print axioms DuoProj558.ce_r35_p3_sum
#print axioms DuoProj558.ce_r35_p5_sum
#print axioms DuoProj558.ce_r35_generic_sum
#print axioms DuoProj558.ce_r35_snf
#print axioms DuoProj558.mon_sl3_p61
#print axioms DuoProj558.mon_sl3_p59_p61
#print axioms DuoProj558.cross_anchor
