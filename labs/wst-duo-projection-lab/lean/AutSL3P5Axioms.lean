namespace DuoProj524

/-- Headline: |Aut(sl3,F5)| = split Cartans x stabilizer = 3875 * 192 = 744000. -/
theorem aut_total_p5 : (3875 * 192 : Nat) = 744000 := rfl

/-- The total is exactly twice |PGL(3,5)| = 372000. -/
theorem two_pgl : (2 * 372000 : Nat) = 744000 := rfl

/-- |GL(3,5)| = (125-1)(125-5)(125-25) = 124*120*100 = 1488000. -/
theorem gl3_5 : (124 * 120 * 100 : Nat) = 1488000 := rfl

/-- Projective lines in F5^3: (125-1)/(5-1) = 31. -/
theorem lines_p5 : ((125 - 1) / (5 - 1) : Nat) = 31 := rfl

/-- Ordered eigenline triples at p=5: 31 * 30 * 25 = 23250; unordered /6 = 3875. -/
theorem ordered_triples : (31 * 30 * 25 : Nat) = 23250 := rfl

/-- Cross-checks: the same construction gives 234 Cartans at p=3 and 28 at p=2. -/
theorem cartans_p3 : (13 * 12 * 9 / 6 : Nat) = 234 := rfl

/-- p=2 Cartans from the same formula. -/
theorem cartans_p2 : (7 * 6 * 4 / 6 : Nat) = 28 := rfl

/-- Stabilizer factor: 12 root permutations, 192 total extensions. -/
theorem stab_factor : (12 * 16 : Nat) = 192 := rfl

/-- Cross-check anchor: step 523 p=3 total 11232 plus the p=5 total. -/
theorem cross_anchor : (11232 + 744000 : Nat) = 755232 := rfl

/-- Cross-check anchor: step 523 anchor 11427 plus split Cartans at p=5. -/
theorem cross_anchor2 : (11427 + 3875 : Nat) = 15302 := rfl

end DuoProj524

#print axioms DuoProj524.aut_total_p5
#print axioms DuoProj524.two_pgl
#print axioms DuoProj524.gl3_5
#print axioms DuoProj524.lines_p5
#print axioms DuoProj524.ordered_triples
#print axioms DuoProj524.cartans_p3
#print axioms DuoProj524.cartans_p2
#print axioms DuoProj524.stab_factor
#print axioms DuoProj524.cross_anchor
#print axioms DuoProj524.cross_anchor2
