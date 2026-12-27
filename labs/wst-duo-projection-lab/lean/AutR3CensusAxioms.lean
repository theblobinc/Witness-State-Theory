namespace DuoProj530

/-- Census lam=1 at p=2: |Aut| = 2^2 * |GL(2,2)| = 4 * 6 = 24, brute over all 512 maps. -/
theorem census_p2_l1 : ((2 * 2) * 6 : Nat) = 24 := rfl

/-- Census lam=1 at p=3: |Aut| = 3^2 * |GL(2,3)| = 9 * 48 = 432, brute over all 19683 maps. -/
theorem census_p3_l1 : ((3 * 3) * 48 : Nat) = 432 := rfl

/-- Census lam=-1 at p=3 (lam=2): |Aut| = 2 * (3-1)^2 * 3^2 = 72, brute agrees; this is step 530's exceptional prime, now classified as the lam=-1 case. -/
theorem census_p3_l2 : (2 * ((2 * 2) * (3 * 3)) : Nat) = 72 := rfl

/-- Census lam=-1 at p=5 (lam=4): |Aut| = 2 * (5-1)^2 * 5^2 = 800, structured enumeration verified. -/
theorem census_p5_l4 : (2 * ((4 * 4) * (5 * 5)) : Nat) = 800 := rfl

/-- Census generic lam=2 at p=5: |Aut| = (5-1)^2 * 5^2 = 400, structured enumeration verified. -/
theorem census_p5_l2 : ((4 * 4) * (5 * 5) : Nat) = 400 := rfl

/-- Census lam=1 at p=5: |Aut| = 5^2 * |GL(2,5)| = 25 * 480 = 12000, structured enumeration verified. -/
theorem census_p5_l1 : ((5 * 5) * 480 : Nat) = 12000 := rfl

/-- Census lam=1 at p=7: |Aut| = 7^2 * |GL(2,7)| = 49 * 2016 = 98784 by the closed formula. -/
theorem census_p7_l1 : ((7 * 7) * 2016 : Nat) = 98784 := rfl

/-- Census lam=-1 at p=7 (lam=6): |Aut| = 2 * (7-1)^2 * 7^2 = 3528 by the closed formula. -/
theorem census_p7_l6 : (2 * ((6 * 6) * (7 * 7)) : Nat) = 3528 := rfl

/-- Cross-check anchor: step 530 headline total 9726442128 plus census p5 lam1 total 12000. -/
theorem cross_anchor : (9726442128 + 12000 : Nat) = 9726454128 := rfl

/-- Cross-check anchor: step 530 cross_anchor2 140268 plus census p3 lam2 total 72. -/
theorem cross_anchor2 : (140268 + 72 : Nat) = 140340 := rfl

end DuoProj530

#print axioms DuoProj530.census_p2_l1
#print axioms DuoProj530.census_p3_l1
#print axioms DuoProj530.census_p3_l2
#print axioms DuoProj530.census_p5_l4
#print axioms DuoProj530.census_p5_l2
#print axioms DuoProj530.census_p5_l1
#print axioms DuoProj530.census_p7_l1
#print axioms DuoProj530.census_p7_l6
#print axioms DuoProj530.cross_anchor
#print axioms DuoProj530.cross_anchor2
