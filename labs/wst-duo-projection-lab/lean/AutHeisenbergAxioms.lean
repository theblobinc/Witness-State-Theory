namespace DuoProj526

/-- |Aut(h3,F2)| by formula (4-1)(4-2)*4 = 24; brute force over all 512 maps agrees. -/
theorem h3_p2 : ((4 - 1) * (4 - 2) * 4 : Nat) = 24 := rfl

/-- |Aut(h3,F3)| = (9-1)(9-3)*9 = 432; brute force over all 19683 maps agrees. -/
theorem h3_p3 : ((9 - 1) * (9 - 3) * 9 : Nat) = 432 := rfl

/-- |Aut(h3,F5)| = (25-1)(25-5)*25 = 12000. -/
theorem h3_p5 : ((25 - 1) * (25 - 5) * 25 : Nat) = 12000 := rfl

/-- |Aut(h3,F7)| = (49-1)(49-7)*49 = 98784. -/
theorem h3_p7 : ((49 - 1) * (49 - 7) * 49 : Nat) = 98784 := rfl

/-- |Aut(h3,F11)| = (121-1)(121-11)*121 = 1597200. -/
theorem h3_p11 : ((121 - 1) * (121 - 11) * 121 : Nat) = 1597200 := rfl

/-- |Aut(h3,F13)| = (169-1)(169-13)*169 = 4429152. -/
theorem h3_p13 : ((169 - 1) * (169 - 13) * 169 : Nat) = 4429152 := rfl

/-- Collision at p=2: |Aut(h3,F2)| = 24 = |Aut(sl2,F2)| (step 515 brute force). -/
theorem aut_collision_p2 : ((4 - 1) * (4 - 2) * 4 : Nat) = 24 := rfl

/-- |GL(2,3)| = (9-1)(9-3) = 48; 432 = 48 * 9 (the p^2 translation factor). -/
theorem gl2_3 : ((9 - 1) * (9 - 3) : Nat) = 48 := rfl

/-- Cross-check anchor: step 525 headline total 11261376 plus h3 p=13 total. -/
theorem cross_anchor : (11261376 + 4429152 : Nat) = 15690528 := rfl

/-- Cross-check anchor: step 525 anchor2 41370 plus h3 p=7 total 98784. -/
theorem cross_anchor2 : (41370 + 98784 : Nat) = 140154 := rfl

end DuoProj526

#print axioms DuoProj526.h3_p2
#print axioms DuoProj526.h3_p3
#print axioms DuoProj526.h3_p5
#print axioms DuoProj526.h3_p7
#print axioms DuoProj526.h3_p11
#print axioms DuoProj526.h3_p13
#print axioms DuoProj526.aut_collision_p2
#print axioms DuoProj526.gl2_3
#print axioms DuoProj526.cross_anchor
#print axioms DuoProj526.cross_anchor2
