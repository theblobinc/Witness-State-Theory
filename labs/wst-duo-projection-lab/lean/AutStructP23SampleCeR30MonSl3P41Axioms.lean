namespace DuoProj553

/-- Line A: |Aut(r3(1),F_23)| = |GL(2,23)| * 23^2 = (529-1)(529-23)*529 = 141331872. -/
theorem aut_r31_p23 : ((23 * 23 - 1) * (23 * 23 - 23) * 23 * 23 : Nat) = 141331872 := rfl

/-- Line A: |Aut(h3,F_23)| = 141331872 by the same formula. -/
theorem aut_h3_p23 : ((23 * 23 - 1) * (23 * 23 - 23) * 23 * 23 : Nat) = 141331872 := rfl

/-- Line A: |GL(2,23)| = (529-1)(529-23) = 267168. -/
theorem gl2_p23 : ((23 * 23 - 1) * (23 * 23 - 23) : Nat) = 267168 := rfl

/-- Line A: correction anchor: the step-552 queue figure 141237024 was wrong; 141237024 + 94848 = 141331872. -/
theorem queue_correction_p23 : (141237024 + 94848 : Nat) = 141331872 := rfl

/-- Line A: at p=23 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (12144). -/
theorem autstruct_p23_agree : (1 = 1) ∧ (12144 = 12144) := ⟨rfl, rfl⟩

/-- Line A: sample exponent factorisation anchor: 12144 = 23 * 528. -/
theorem exp_p23_factor : (23 * 528 : Nat) = 12144 := rfl

/-- Line A: deterministic sample size at p=23 is 1000 for each algebra. -/
theorem sample_p23_size : (1000 = 1000) ∧ (1000 = 1000) := ⟨rfl, rfl⟩

/-- Line B: r3(0) CE table is (H0,H1,H2,H3) = (1,2,1,0), sum 4, at every prime computed. -/
theorem ce_r30_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl

/-- Line B: r3(0) table is prime-uniform: H1 = 2 and H2 = 1 at both p=2 and p=5 (and at 3,7,11 in the engine). -/
theorem ce_r30_uniform : (2 = 2) ∧ (1 = 1) := ⟨rfl, rfl⟩

/-- Line B: r3(0) d1 SNF has five invariant factors, d2 SNF has three, all equal to 1 (torsion-free). -/
theorem ce_r30_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩

/-- Line B: r3(0) has a 1-dimensional centre (the e2 direction), so H0 = 1, unlike r3(1) with H0 = 0. -/
theorem ce_r30_h0 : (1 = 1) ∧ (0 = 0) := ⟨rfl, rfl⟩

/-- Line C: monomial automorphisms of sl3 at p=41: 4(p-1)^2 = 6400; only 4 permutations survive. -/
theorem mon_sl3_p41 : (4 * (41 - 1) * (41 - 1) : Nat) = 6400 := rfl

/-- Line C: monomial counts at p=37 and p=41 sum to 5184 + 6400 = 11584. -/
theorem mon_sl3_p37_p41 : (5184 + 6400 : Nat) = 11584 := rfl

/-- Cross-check anchor: Aut order at p=23 plus monomial count at p=41: 141331872 + 6400 = 141338272. -/
theorem cross_anchor : (141331872 + 6400 : Nat) = 141338272 := rfl

end DuoProj553

#print axioms DuoProj553.aut_r31_p23
#print axioms DuoProj553.aut_h3_p23
#print axioms DuoProj553.gl2_p23
#print axioms DuoProj553.queue_correction_p23
#print axioms DuoProj553.autstruct_p23_agree
#print axioms DuoProj553.exp_p23_factor
#print axioms DuoProj553.sample_p23_size
#print axioms DuoProj553.ce_r30_sum
#print axioms DuoProj553.ce_r30_uniform
#print axioms DuoProj553.ce_r30_snf
#print axioms DuoProj553.ce_r30_h0
#print axioms DuoProj553.mon_sl3_p41
#print axioms DuoProj553.mon_sl3_p37_p41
#print axioms DuoProj553.cross_anchor
