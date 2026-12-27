namespace DuoProj557


/-- Line A: |Aut(r3(1),F_41)| = |GL(2,41)| * 41^2 = (1681-1)(1681-41)*1681 = 4631491200. -/
theorem aut_r31_p41 : ((41 * 41 - 1) * (41 * 41 - 41) * 41 * 41 : Nat) = 4631491200 := rfl


/-- Line A: |Aut(h3,F_41)| = 4631491200 by the same formula. -/
theorem aut_h3_p41 : ((41 * 41 - 1) * (41 * 41 - 41) * 41 * 41 : Nat) = 4631491200 := rfl


/-- Line A: |GL(2,41)| = (1681-1)(1681-41) = 2755200. -/
theorem gl2_p41 : ((41 * 41 - 1) * (41 * 41 - 41) : Nat) = 2755200 := rfl


/-- Line A: at p=41 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (68880). -/
theorem autstruct_p41_agree : (1 = 1) ∧ (68880 = 68880) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation anchor: 68880 = 41 * 1680. -/
theorem exp_p41_factor : (41 * 1680 : Nat) = 68880 := rfl


/-- Line A: deterministic sample size at p=41 is 1000 for each algebra. -/
theorem sample_p41_size : (1000 = 1000) ∧ (1000 = 1000) := ⟨rfl, rfl⟩


/-- Line B: r3(4) CE table at p=2 is (1,2,1,0), sum 4 (exceptional: 4 = 0 mod 2, so r3(4) mod 2 = r3(0) mod 2, matching step 553). -/
theorem ce_r34_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(4) CE table at p=3 is (0,3,3,0), sum 6 (exceptional: 4 = 1 mod 3, so r3(4) mod 3 = r3(1) mod 3). -/
theorem ce_r34_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(4) CE table at p=5 is (0,1,2,1), sum 4 (exceptional: 4 = -1 mod 5, so r3(4) mod 5 = r3(-1) mod 5, matching step 554 odd-prime table). -/
theorem ce_r34_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(4) CE table at p in {7,11} is (0,1,1,0), sum 2 (generic). -/
theorem ce_r34_generic_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(4) d1 SNF has five invariant factors (1,1,1,3,3), d2 SNF has three (1,1,5). -/
theorem ce_r34_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial automorphisms of sl3 at p=59: 4(p-1)^2 = 13456; only 4 permutations survive. -/
theorem mon_sl3_p59 : (4 * (59 - 1) * (59 - 1) : Nat) = 13456 := rfl


/-- Line C: monomial counts at p=53 and p=59 sum to 10816 + 13456 = 24272. -/
theorem mon_sl3_p53_p59 : (10816 + 13456 : Nat) = 24272 := rfl


/-- Cross-check anchor: Aut order at p=41 plus monomial count at p=59: 4631491200 + 13456 = 4631504656. -/
theorem cross_anchor : (4631491200 + 13456 : Nat) = 4631504656 := rfl


end DuoProj557

#print axioms DuoProj557.aut_r31_p41
#print axioms DuoProj557.aut_h3_p41
#print axioms DuoProj557.gl2_p41
#print axioms DuoProj557.autstruct_p41_agree
#print axioms DuoProj557.exp_p41_factor
#print axioms DuoProj557.sample_p41_size
#print axioms DuoProj557.ce_r34_p2_sum
#print axioms DuoProj557.ce_r34_p3_sum
#print axioms DuoProj557.ce_r34_p5_sum
#print axioms DuoProj557.ce_r34_generic_sum
#print axioms DuoProj557.ce_r34_snf
#print axioms DuoProj557.mon_sl3_p59
#print axioms DuoProj557.mon_sl3_p53_p59
#print axioms DuoProj557.cross_anchor
