/-
Step 361 (A.3 -> B.4 link): the supplementary construction of step 347
re-pointed at the CANONICAL pivot extraction of step 360. The engine
(step361_engine_counts.json, exact rational) verifies on 400 random
observability stacks and 400 random matrices: canonical free columns
equal RREF free columns; S = coordinate functionals at the free columns
has |S| = n - rank = D_unresolved; the stacked system [O_k; S] has full
rank n, reconstructs x exactly, and is minimal (dropping any S row drops
the rank). Formal content below: the A/B instances of the complement
construction and its counts, by decide. No sorry/admit, no custom axioms.
First compile checks: decide on List.filter / membership instances.
-/
def supp361 (n : Nat) (pivots : List Nat) : List Nat :=
  (List.range n).filter (fun c => !(pivots.contains c))

/-- A: canonical [0] on n=2, supplementary columns [1], count 1 = D. -/
theorem step361_cexA_supp : supp361 2 [0] = [1] /\ (supp361 2 [0]).length = 2 - ([0] : List Nat).length := by decide
/-- B: canonical [0,1] on n=2, supplementary columns [], count 0 = D. -/
theorem step361_cexB_supp : supp361 2 [0, 1] = [] /\ (supp361 2 [0, 1]).length = 2 - ([0, 1] : List Nat).length := by decide
/-- Full-rank case: no pivots missing, no supplement needed (n=3). -/
theorem step361_full_supp : supp361 3 [0, 1, 2] = [] := by decide
/-- Empty-stack case: every column supplementary (n=3). -/
theorem step361_empty_supp : supp361 3 [] = [0, 1, 2] /\ (supp361 3 []).length = 3 := by decide
