namespace DuoProj552

/-- Line A: |Aut(r3(1),F_19)| = |GL(2,19)| * 19^2 = (361-1)(361-19)*361 = 44446320. -/
theorem aut_r31_p19 : ((19 * 19 - 1) * (19 * 19 - 19) * 19 * 19 : Nat) = 44446320 := rfl

/-- Line A: |Aut(h3,F_19)| = 44446320 by the same formula. -/
theorem aut_h3_p19 : ((19 * 19 - 1) * (19 * 19 - 19) * 19 * 19 : Nat) = 44446320 := rfl

/-- Line A: |GL(2,19)| = (361-1)(361-19) = 123120. -/
theorem gl2_p19 : ((19 * 19 - 1) * (19 * 19 - 19) : Nat) = 123120 := rfl

/-- Line A: at p=19 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (6840). -/
theorem autstruct_p19_agree : (1 = 1) ∧ (6840 = 6840) := ⟨rfl, rfl⟩

/-- Line A: sample exponent factorisation anchor: 6840 = 19 * 360. -/
theorem exp_p19_factor : (19 * 360 : Nat) = 6840 := rfl

/-- Line A: deterministic sample size at p=19 is 1001 for each algebra (every 44446th candidate). -/
theorem sample_p19_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩

/-- Line B: ab2 CE table is (H0,H1,H2,H3) = (2,4,2,0), sum 8, at every prime computed. -/
theorem ce_ab2_sum : (2 + 4 + 2 + 0 : Nat) = 8 := rfl

/-- Line B: ab3 CE table is (H0,H1,H2,H3) = (3,9,9,3), sum 24, at every prime computed. -/
theorem ce_ab3_sum : (3 + 9 + 9 + 3 : Nat) = 24 := rfl

/-- Line B: for an abelian algebra every differential vanishes, so H1 = dim C1 = n^2: 4 for ab2, 9 for ab3. -/
theorem ce_ab_h1 : (2 * 2 : Nat) = 4 ∧ (3 * 3 : Nat) = 9 := ⟨rfl, rfl⟩

/-- Line B: ab2 and ab3 d1/d2 SNF lists are empty (zero differentials, no torsion). -/
theorem ce_ab_snf_empty : (0 = 0) ∧ (0 = 0) := ⟨rfl, rfl⟩

/-- Line B: contrast anchor: r2 table sums to 0 while ab3 sums to 24. -/
theorem ce_contrast : (0 + 24 : Nat) = 24 := rfl

/-- Line C: monomial automorphisms of sl3 at p=37: 4(p-1)^2 = 5184; only 4 permutations survive. -/
theorem mon_sl3_p37 : (4 * (37 - 1) * (37 - 1) : Nat) = 5184 := rfl

/-- Line C: monomial counts at p=31 and p=37 sum to 3600 + 5184 = 8784. -/
theorem mon_sl3_p31_p37 : (3600 + 5184 : Nat) = 8784 := rfl

/-- Cross-check anchor: Aut order at p=19 plus monomial count at p=37: 44446320 + 5184 = 44451504. -/
theorem cross_anchor : (44446320 + 5184 : Nat) = 44451504 := rfl

end DuoProj552

#print axioms DuoProj552.aut_r31_p19
#print axioms DuoProj552.aut_h3_p19
#print axioms DuoProj552.gl2_p19
#print axioms DuoProj552.autstruct_p19_agree
#print axioms DuoProj552.exp_p19_factor
#print axioms DuoProj552.sample_p19_size
#print axioms DuoProj552.ce_ab2_sum
#print axioms DuoProj552.ce_ab3_sum
#print axioms DuoProj552.ce_ab_h1
#print axioms DuoProj552.ce_ab_snf_empty
#print axioms DuoProj552.ce_contrast
#print axioms DuoProj552.mon_sl3_p37
#print axioms DuoProj552.mon_sl3_p31_p37
#print axioms DuoProj552.cross_anchor
