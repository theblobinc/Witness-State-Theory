namespace DuoProj457

/-- Centre candidate for sl3 at p = 3: I = H1 + 2 H2 has diagonal
    (1, -1 + 2, -2); the second entry is 1 over Z. -/
theorem centre_diag_second : (-1 + 2 : Int) = 1 := rfl

/-- The third entry -2 is congruent to 1 mod 3: -2 + 3 = 1, so
    H1 + 2 H2 = diag(1,1,1) = I over F_3, and tr(I) = 3 = 0 there:
    the scalar centre of sl_3 appears exactly when 3 = 0. -/
theorem centre_diag_third_mod3 : (-2 + 3 : Int) = 1 := rfl

/-- H1 is traceless: 1 + (-1) + 0 = 0. -/
theorem trace_H1 : (1 + -1 + 0 : Int) = 0 := rfl

/-- H2 is traceless: 0 + 1 + (-1) = 0. -/
theorem trace_H2 : (0 + 1 + -1 : Int) = 0 := rfl

/-- Product of the nonzero ad_H1 eigenvalues 2, -2, -1, 1, 1, -1 is -4:
    divisible by 2 but not by 3, matching ad_H1's Smith factors
    (1,1,1,1,2,2) having 2 as their only exceptional prime (step 456). -/
theorem adH1_eigenvalue_product : (2 * -2 * -1 * 1 * 1 * -1 : Int) = -4 := rfl

end DuoProj457

#print axioms DuoProj457.centre_diag_second
#print axioms DuoProj457.centre_diag_third_mod3
#print axioms DuoProj457.trace_H1
#print axioms DuoProj457.trace_H2
#print axioms DuoProj457.adH1_eigenvalue_product
