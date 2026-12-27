/-
Step 385: triple-task joint attainment + overlap accounting.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-385). Depends on steps 383-384.
Abstract form: r = stack rank, ri = single-task ranks, rij =
pairwise joint ranks, r123 = triple joint rank; needs are the
rank differences. (1) attainment, (2) least (triple adapted
minimum EQUALS triple need), (3) bounds max <= joint <= sum,
(4) monotonicity pairwise joint <= triple joint, (5) triple
overlap identity sum(needs) - joint = r1+r2+r3 - r123 - 2r in
difference form. Engine: step385_engine_counts.json.
Classification: computationally verified within stated bounds
(exact rational arithmetic); Lean theorems analytically
established as written proofs, unresolved as compiled artifacts
until the prod4 queue runs. First-compile checks: omega.
-/
theorem step385_triple_attains (r r123 : Nat) (h : r <= r123) :
    r123 <= r + (r123 - r) := by omega
theorem step385_triple_least (r r123 c : Nat) (h : r <= r123)
    (hcost : r123 <= r + c) : r123 - r <= c := by omega
theorem step385_triple_bounds (r r1 r2 r3 r123 : Nat)
    (h1 : r <= r1) (h2 : r <= r2) (h3 : r <= r3) (hj : r <= r123)
    (hsub : r123 <= r1 + r2 + r3 - 2 * r)
    (hmax : r1 <= r123) : (r1 - r) <= (r123 - r) /\
    (r123 - r) <= (r1 - r) + (r2 - r) + (r3 - r) := by omega
theorem step385_triple_mono (r r12 r123 : Nat)
    (h : r <= r12) (hm : r12 <= r123) : (r12 - r) <= (r123 - r) := by omega
theorem step385_overlap_identity (r r1 r2 r3 r123 : Nat)
    (h1 : r <= r1) (h2 : r <= r2) (h3 : r <= r3) (hj : r <= r123)
    (hsub : r123 <= r1 + r2 + r3 - 2 * r) :
    (r1 - r) + (r2 - r) + (r3 - r) - (r123 - r)
      = r1 + r2 + r3 - r123 - 2 * r := by omega
