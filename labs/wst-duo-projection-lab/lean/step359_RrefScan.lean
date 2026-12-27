/-
Step 359 (A.3 completion): the column-scan shape of RREF pivots.
Engine (step359_engine_counts.json, exact rational, 1,000 matrices + 400
observability stacks, 0 disagreements): scanning columns left to right,
column c is an RREF pivot iff it strictly increases the rank of the
submatrix of earlier columns. RREF pivots are therefore the subsequence
of the increasing scan [0, ..., n-1] selected by that rank-increase test.
Formal content below: selection from a strictly increasing list by ANY
predicate preserves strict increase — the scan theorem the stack model
(step 342/346 blockwise hypotheses) consumes. strictInc here mirrors
DuoProj.strictInc (head-bound form). No sorry/admit, no custom axioms.
First compile checks (prod4): List.filter_cons equation-lemma name and the
beta-reduced if_pos/if_neg hypotheses (fallback: simp only [List.filter_cons]);
decide on strictInc359 concrete lists (fallback: constructor with
List.mem_singleton / not_mem_nil eliminations, then omega).
-/
def strictInc359 : List Nat -> Prop
  | [] => True
  | x :: xs => (forall y, y ∈ xs -> x < y) /\ strictInc359 xs

theorem strictInc359_filter (p : Nat -> Bool) :
    forall {l : List Nat}, strictInc359 l -> strictInc359 (l.filter (fun x => p x = true)) := by
  intro l
  induction l with
  | nil => intro _; trivial
  | cons x xs ih =>
    intro h
    have hhead : forall y, y ∈ xs -> x < y := h.1
    have htail : strictInc359 xs := h.2
    by_cases hp : p x = true
    · rw [List.filter_cons, if_pos (show decide (p x = true) = true by simp [hp])]
      constructor
      · intro y hy
        have hym : y ∈ xs := (List.mem_filter.mp hy).1
        exact hhead y hym
      · exact ih htail
    · rw [List.filter_cons, if_neg (show ¬ (decide (p x = true) = true) by simp [hp])]
      exact ih htail

theorem step359_cexA_scan_pivots_ok : strictInc359 [0] := ⟨fun y hy => (List.not_mem_nil hy).elim, trivial⟩
theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] := ⟨fun y hy => by rw [List.mem_singleton] at hy; omega, ⟨fun y hy => (List.not_mem_nil hy).elim, trivial⟩⟩
theorem step359_filter_example : strictInc359 (([0, 1, 2, 3] : List Nat).filter (fun x => (x != 1) = true)) := by
  apply strictInc359_filter
  refine ⟨fun y hy => by simp at hy; omega, ⟨fun y hy => by simp at hy; omega, ⟨fun y hy => by simp at hy; omega, ⟨fun y hy => (List.not_mem_nil hy).elim, trivial⟩⟩⟩⟩
