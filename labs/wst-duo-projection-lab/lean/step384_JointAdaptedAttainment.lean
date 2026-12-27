/-
Step 384: joint task-adapted attainment + overlap accounting.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-384). Depends on steps 381-383.

Abstract form: r = rank of stack, r1/r2 = ranks with task 1/2,
rj = joint rank. Needs a = r1 - r, b = r2 - r, joint j = rj - r.
(1) step384_joint_attains: j satisfies rj <= r + j (attainment of
    the joint adapted minimum, given r <= rj).
(2) step384_joint_least: any joint determining cost c (rj <= r + c)
    satisfies j <= c -- joint adapted minimum EQUALS joint need.
(3) step384_overlap_nonneg: under subadditivity rj <= r1 + r2 - r,
    the overlap a + b - j >= 0 (as j <= a + b).
(4) step384_overlap_eq: overlap is exactly r1 + r2 - rj - r
    (arithmetic identity from the definitions, given r <= r1,
    r <= r2, r <= rj, rj <= r1 + r2 - r).
(5) step384_overlap_full_parallel: if rj = r1 (second task adds
    nothing beyond the first), overlap = b: j = a.
Engine: step384_engine_counts.json (300 random LTI chains, 300
joint task pairs: greedy over T1+T2 attains joint need exactly,
size = joint need, overlap identity exact, random smaller sets
never close the joint gap; parallel family overlap = need, n=2..5).
Classification: computationally verified within stated bounds
(exact rational arithmetic); Lean theorems analytically
established as written proofs, unresolved as compiled artifacts
until the prod4 queue runs. First-compile checks: omega.
-/

theorem step384_joint_attains (r rj : Nat) (h : r <= rj) :
    rj <= r + (rj - r) := by omega

theorem step384_joint_least (r rj c : Nat) (h : r <= rj)
    (hcost : rj <= r + c) : rj - r <= c := by omega

theorem step384_overlap_nonneg (r r1 r2 rj : Nat)
    (hsub : rj <= r1 + r2 - r) (h1 : r <= r1) (hj : r <= rj) :
    rj - r <= (r1 - r) + (r2 - r) := by omega

theorem step384_overlap_eq (r r1 r2 rj : Nat)
    (h1 : r <= r1) (h2 : r <= r2) (hj : r <= rj)
    (hsub : rj <= r1 + r2 - r) :
    (r1 - r) + (r2 - r) - (rj - r) = r1 + r2 - rj - r := by omega

theorem step384_overlap_full_parallel (r r1 r2 rj : Nat)
    (h1 : r <= r1) (hj : r <= rj) (hpar : rj = r1) :
    rj - r = r1 - r := by omega
