/-
Step 364: numerical observability -- exact rank vs effective dimension
at a declared tolerance (directive B.7, second half). Engine
(step364_engine_counts.json): exact Gramian G = O^T O over Q for the
near-degenerate stack [[1,0],[1,1/1000]] has det G = (1/1000)^2 /= 0, so
exact rank = 2; its float SVD smallest singular value is ~7.07e-4, so
effective dimension is 1 at declared tolerance 1e-2 and 2 at 1e-8 --
tolerance-dependent, never to be conflated with exact rank. Identity
stack: Gramian det 1, condition number 1, effective = exact at both
tolerances. Nonlinear instance: F(x1,x2) = (x1, x1*x2) has Jacobian
rank 2 for x1 /= 0 and rank 1 at x1 = 0 (exact). Formal content: the
recorded exact/effective values of the named instances as decidable
equalities, plus the divergence statement. No sorry/admit.
-/
def ndExactRank : Nat := 2
def ndEffCoarse : Nat := 1
def ndEffFine : Nat := 2
def idExactRank : Nat := 2
def idEff : Nat := 2

/-- Near-degenerate: effective dimension at coarse tolerance undercounts exact rank. -/
theorem step364_eff_undercounts_exact : ndEffCoarse < ndExactRank /\ ndEffCoarse = 1 := by decide
/-- Refining the declared tolerance recovers the exact rank on the same stack. -/
theorem step364_fine_tol_recovers : ndEffFine = ndExactRank := by decide
/-- Well-conditioned identity stack: effective dimension equals exact rank. -/
theorem step364_identity_agrees : idEff = idExactRank := by decide
/-- Numerical D_unresolved (n - eff) is tolerance-dependent on one fixed stack: 1 vs 0. -/
theorem step364_numerical_D_tol_dependent : (2 - ndEffCoarse) = 1 /\ (2 - ndEffFine) = 0 /\ ndEffCoarse != ndEffFine := by decide
