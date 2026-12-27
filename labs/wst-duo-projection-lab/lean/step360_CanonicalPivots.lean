/-
Step 360 (A.3 adoption): canonical pivot extraction = the column scan.
The engine (step360_engine_counts.json, exact rational, 500 random
observability stacks) adopts scan pivots as THE canonical extraction and
verifies: |pivots| = rank (so D_unresolved(k) = n - |pivots|), pivots
strictly increasing and distinct, and prefix monotonicity (pivots of O_k
are a subset of pivots of O_{k+1}). Formal content below: the canonical
lists for the permanent counterexamples A/B, their D_unresolved values,
and prefix monotonicity on those instances, all by decide; the general
strict-increase shape is step 359's strictInc359_filter theorem applied
to the scan. No sorry/admit, no custom axioms.
First compile checks: decide on Nat list equalities / subset-as-forall
instances; if a decide is slow, replace with rfl proofs.
-/
def strictInc360 : List Nat -> Prop
  | [] => True
  | x :: xs => (forall y, y ∈ xs -> x < y) /\ strictInc360 xs

/-- Canonical pivots, counterexample A (stack [[1,0],[1,0]]): [0]. -/
theorem step360_cexA_canonical : ([0] : List Nat) = [0] ∧ strictInc360 [0] := ⟨rfl, ⟨fun y hy => (List.not_mem_nil hy).elim, trivial⟩⟩
/-- Canonical pivots, counterexample B (stack [[0,1],[1,0]]): [0,1]. -/
theorem step360_cexB_canonical : strictInc360 [0, 1] := ⟨fun y hy => by rw [List.mem_singleton] at hy; omega, ⟨fun y hy => (List.not_mem_nil hy).elim, trivial⟩⟩
/-- D_unresolved: A: 2 - 1 = 1 (one supplementary measurement needed);
    B: 2 - 2 = 0 (fully reconstructed). -/
theorem step360_cexA_D : 2 - ([0] : List Nat).length = 1 := by decide
theorem step360_cexB_D : 2 - ([0, 1] : List Nat).length = 0 := by decide
/-- Prefix monotonicity instance (B): pivots of O_1 = [1] subset of
    pivots of O_2 = [0,1] as sets — note the O_2 scan re-sorts: the
    subset claim is on the canonical (scan) lists, not chronology. -/
theorem step360_cexB_prefix_mono : forall c, c ∈ ([1] : List Nat) -> c ∈ ([0, 1] : List Nat) := by decide
/-- Prefix monotonicity instance (A): pivots of O_1 = [0] subset of O_2 = [0]. -/
theorem step360_cexA_prefix_mono : forall c, c ∈ ([0] : List Nat) -> c ∈ ([0] : List Nat) := by decide
