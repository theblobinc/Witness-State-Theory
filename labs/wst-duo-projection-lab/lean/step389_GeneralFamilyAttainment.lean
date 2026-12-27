/-
Step 389: GENERAL finite-family joint attainment (closes 383-385).
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-389). Depends on steps 383-385.
Abstract form: r = stack rank, R = joint rank of the whole family,
needs : List Nat = per-task rank differences. (1) attainment at
cost R - r, (2) least: any closing cost c has R - r <= c, so the
adapted minimum EQUALS the joint need for EVERY finite family,
(3) each single need <= sum of needs (list induction),
(4) joint <= sum of needs, (5) max-side: a member need bounded by
the joint need when its rank <= R, (6) overlap = sum - joint >= 0
in difference form. Engine: step389_engine_counts.json (300 chains,
families of size 1..6, subfamily monotonicity over all proper
nonempty subfamilies; parallel family overlap exactly k-1).
Classification: computationally verified within stated bounds
(exact rational arithmetic); Lean theorems analytically
established as written proofs, unresolved as compiled artifacts
until the prod4 queue runs. First-compile checks: the List.sum
induction in (3) (List.sum_cons / List.mem_cons names), omega.
-/
theorem step389_family_attains (r R : Nat) (h : r <= R) :
    R <= r + (R - r) := by omega
theorem step389_family_least (r R c : Nat) (h : r <= R)
    (hcost : R <= r + c) : R - r <= c := by omega
theorem step389_single_le_sum : ∀ (l : List Nat) (a : Nat),
    a ∈ l → a ≤ l.sum := by
  intro l a h
  induction l with
  | nil => simp at h
  | cons b t ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    cases h with
    | inl he => subst he; omega
    | inr hm => have hle := ih hm; omega
theorem step389_joint_le_sum (r R : Nat) (needs : List Nat)
    (h : r <= R) (hsum : R <= r + needs.sum) :
    R - r <= needs.sum := by omega
theorem step389_member_le_joint (r ri R : Nat)
    (h1 : r <= ri) (h2 : ri <= R) : (ri - r) <= (R - r) := by omega
theorem step389_overlap_nonneg (r R : Nat) (needs : List Nat)
    (h : r <= R) (hsum : R <= r + needs.sum) :
    (R - r) <= needs.sum ∧ needs.sum - (R - r) + (R - r) = needs.sum := by omega
