/-
Step 446d (defs carried from step 445b; 446c fixes the bfStep_pairwise / bfStep_length_le split proofs: the goal-side `split` left the succ.isFalse case as an unsplit if/match expression — receipt step446_receipt.json — so both proofs now use split + all_goals first|...|(nested split)) — Gaussian-elimination pivot columns via fraction-free
(Bareiss) forward elimination over the integers. Core Lean 4.35.0
only; no Mathlib, no custom axioms.
Why integers: the step-445 Rat segment's `decide` theorems failed to
reduce in the kernel (Rat normalization routes through gcd, which the
kernel will not reduce on these terms — receipt
results/step445_receipt.json). Bareiss elimination keeps every entry
integral with exact division, and integer arithmetic reduces under
`decide`. Pivot columns of forward elimination are exactly the RREF
pivot columns. Scope: concrete regressions proved by `decide`; the
general bridge (pivot count = stackRank) is not proved here and is
not claimed; temporal claims remain scoped per A.3 / Rev 158.
-/

namespace DuoProj446

/-- First row at or after the head with a nonzero entry in column `c`:
offset of that row, if any. Structural recursion on the row list. -/
def findPivotFromI : List (List Int) → Nat → Option Nat
  | [], _ => none
  | row :: rest, c =>
    if row.getD c 0 = 0 then (findPivotFromI rest c).map (· + 1) else some 0

/-- Entry lookup with default 0. -/
def getI (rows : List (List Int)) (i j : Nat) : Int :=
  (rows.getD i []).getD j 0

/-- Swap two rows by index. -/
def swapRowsI (rows : List (List Int)) (i j : Nat) : List (List Int) :=
  let a := rows.getD i []
  let b := rows.getD j []
  (rows.set i b).set j a

/-- Bareiss elimination below pivot (r, c): for rows i > r,
a[i][c] := 0 and for j > c,
a[i][j] := (a[i][j] * pv - a[i][c] * a[r][j]) / prev (exact). -/
def elimBelowI (rows : List (List Int)) (r c : Nat) (pv prev : Int) :
    List (List Int) :=
  (List.range rows.length).map fun i =>
    if i ≤ r then rows.getD i []
    else
      (List.range (rows.getD i []).length).map fun j =>
        if j < c then getI rows i j
        else if j = c then 0
        else (getI rows i j * pv - getI rows i c * getI rows r j) / prev

/-- Fuel-bounded Bareiss forward elimination; returns pivot columns. -/
def bfStep (rows : List (List Int)) (r c : Nat) (prev : Int) :
    Nat → List Nat
  | 0 => []
  | fuel + 1 =>
    if r ≥ rows.length then []
    else if c ≥ (rows.getD 0 []).length then []
    else
      match findPivotFromI (rows.drop r) c with
      | none => bfStep rows r (c + 1) prev fuel
      | some off =>
        let rows := swapRowsI rows r (r + off)
        let pv := getI rows r c
        let rows := elimBelowI rows r c pv prev
        c :: bfStep rows (r + 1) (c + 1) pv fuel

/-- Gaussian-elimination (Bareiss) pivot columns. -/
def bareissPivotsGE (rows : List (List Int)) : List Nat :=
  bfStep rows 0 0 1 (rows.length + (rows.getD 0 []).length + 1)

/-- Permanent regression (Rev 158): echelon extraction gave [0];
true elimination pivots are [0, 1]. -/
theorem piv445b_regression_110 : bareissPivotsGE [[1, 1], [1, 0]] = [0, 1] := by
  decide

/-- Reviewer counterexample A stack: rows [[1,0],[1,0]], rank 1. -/
theorem piv445b_counterexampleA : bareissPivotsGE [[1, 0], [1, 0]] = [0] := by
  decide

/-- Reviewer counterexample B stack: rows [[0,1],[1,0]], pivots [0, 1]. -/
theorem piv445b_counterexampleB : bareissPivotsGE [[0, 1], [1, 0]] = [0, 1] := by
  decide

/-- Empty stack: no pivots. -/
theorem piv445b_empty : bareissPivotsGE [] = [] := by decide

/-- Zero row: no pivots. -/
theorem piv445b_zero_row : bareissPivotsGE [[0, 0, 0]] = [] := by decide

/-- Rank-deficient: [[1,2],[2,4]] has the single pivot [0]. -/
theorem piv445b_rank_deficient : bareissPivotsGE [[1, 2], [2, 4]] = [0] := by
  decide

/-- Permutation matrix (swaps needed): pivots [0, 1, 2]. -/
theorem piv445b_perm3 :
    bareissPivotsGE [[0, 0, 1], [1, 0, 0], [0, 1, 0]] = [0, 1, 2] := by
  decide

/-- Tall system: [[1,1],[1,0],[0,1]] has pivots [0, 1]. -/
theorem piv445b_tall : bareissPivotsGE [[1, 1], [1, 0], [0, 1]] = [0, 1] := by
  decide

/-! ## Step 446: structural bridge lemmas for `bfStep`

Proved by induction on fuel, generalizing rows, r, c and prev:
every pivot emitted is at least the starting column c and below
c + fuel, the pivot list is strictly increasing (List.Pairwise
(· < ·)), and its length is at most the fuel. These are the
hypotheses the abstract stack model consumes (pairwise-disjoint,
strictly increasing new pivots) for the Bareiss engine's pivot
extraction. The remaining discharge is the upper bound by the
column count (via a max-row-length invariant) and the equality
of pivot count with stackRank / RREF rank; not claimed here. -/

theorem bfStep_mem_ge : ∀ (fuel : Nat) (rows : List (List Int)) (r c : Nat)
    (prev : Int) (x : Nat), x ∈ bfStep rows r c prev fuel → c ≤ x := by
  intro fuel
  induction fuel with
  | zero => intro rows r c prev x h; simp [bfStep] at h
  | succ f ih =>
    intro rows r c prev x h
    by_cases h1 : r ≥ rows.length
    · simp only [bfStep, if_pos h1] at h; simp at h
    · by_cases h2 : c ≥ (rows.getD 0 []).length
      · simp only [bfStep, if_neg h1, if_pos h2] at h; simp at h
      · cases hm : findPivotFromI (rows.drop r) c with
        | none =>
          simp only [bfStep, if_neg h1, if_neg h2, hm] at h
          have hge := ih rows r (c + 1) prev x h; omega
        | some off =>
          simp only [bfStep, if_neg h1, if_neg h2, hm] at h
          rcases List.mem_cons.mp h with rfl | h'
          · exact Nat.le_refl _
          · have hge := ih _ _ _ _ _ h'; omega

theorem bfStep_mem_lt : ∀ (fuel : Nat) (rows : List (List Int)) (r c : Nat)
    (prev : Int) (x : Nat), x ∈ bfStep rows r c prev fuel → x < c + fuel := by
  intro fuel
  induction fuel with
  | zero => intro rows r c prev x h; simp [bfStep] at h
  | succ f ih =>
    intro rows r c prev x h
    by_cases h1 : r ≥ rows.length
    · simp only [bfStep, if_pos h1] at h; simp at h
    · by_cases h2 : c ≥ (rows.getD 0 []).length
      · simp only [bfStep, if_neg h1, if_pos h2] at h; simp at h
      · cases hm : findPivotFromI (rows.drop r) c with
        | none =>
          simp only [bfStep, if_neg h1, if_neg h2, hm] at h
          have hlt := ih rows r (c + 1) prev x h; omega
        | some off =>
          simp only [bfStep, if_neg h1, if_neg h2, hm] at h
          rcases List.mem_cons.mp h with rfl | h'
          · omega
          · have hlt := ih _ _ _ _ _ h'; omega

theorem bfStep_pairwise : ∀ (fuel : Nat) (rows : List (List Int)) (r c : Nat)
    (prev : Int), List.Pairwise (· < ·) (bfStep rows r c prev fuel) := by
  intro fuel
  induction fuel with
  | zero => intro rows r c prev; simp [bfStep]
  | succ f ih =>
    intro rows r c prev
    by_cases h1 : r ≥ rows.length
    · simp only [bfStep, if_pos h1]; exact List.Pairwise.nil
    · by_cases h2 : c ≥ (rows.getD 0 []).length
      · simp only [bfStep, if_neg h1, if_pos h2]; exact List.Pairwise.nil
      · cases h : findPivotFromI (rows.drop r) c with
        | none =>
          simp only [bfStep, if_neg h1, if_neg h2, h]
          exact ih rows r (c + 1) prev
        | some off =>
          simp only [bfStep, if_neg h1, if_neg h2, h]
          apply List.Pairwise.cons
          · intro x hx
            have hge := bfStep_mem_ge f _ _ _ _ _ hx; omega
          · exact ih _ _ _ _

theorem bfStep_length_le : ∀ (fuel : Nat) (rows : List (List Int)) (r c : Nat)
    (prev : Int), (bfStep rows r c prev fuel).length ≤ fuel := by
  intro fuel
  induction fuel with
  | zero => intro rows r c prev; simp [bfStep]
  | succ f ih =>
    intro rows r c prev
    by_cases h1 : r ≥ rows.length
    · simp only [bfStep, if_pos h1]; exact Nat.zero_le _
    · by_cases h2 : c ≥ (rows.getD 0 []).length
      · simp only [bfStep, if_neg h1, if_pos h2]; exact Nat.zero_le _
      · cases h : findPivotFromI (rows.drop r) c with
        | none =>
          simp only [bfStep, if_neg h1, if_neg h2, h]
          exact Nat.le_succ_of_le (ih rows r (c + 1) prev)
        | some off =>
          simp only [bfStep, if_neg h1, if_neg h2, h, List.length_cons]
          exact Nat.succ_le_succ (ih _ _ _ _)

theorem bareissPivotsGE_pairwise (rows : List (List Int)) :
    List.Pairwise (· < ·) (bareissPivotsGE rows) :=
  bfStep_pairwise _ rows 0 0 1

theorem bareissPivotsGE_length_le (rows : List (List Int)) :
    (bareissPivotsGE rows).length ≤
      rows.length + (rows.getD 0 []).length + 1 :=
  bfStep_length_le _ rows 0 0 1

theorem bareissPivotsGE_mem_lt (rows : List (List Int)) (x : Nat)
    (hx : x ∈ bareissPivotsGE rows) :
    x < rows.length + (rows.getD 0 []).length + 1 := by
  have h := bfStep_mem_lt _ rows 0 0 1 x hx; omega


end DuoProj446

#print axioms DuoProj446.piv445b_regression_110
#print axioms DuoProj446.piv445b_counterexampleA
#print axioms DuoProj446.piv445b_counterexampleB
#print axioms DuoProj446.piv445b_empty
#print axioms DuoProj446.piv445b_zero_row
#print axioms DuoProj446.piv445b_rank_deficient
#print axioms DuoProj446.piv445b_perm3
#print axioms DuoProj446.piv445b_tall
#print axioms DuoProj446.bfStep_mem_ge
#print axioms DuoProj446.bfStep_mem_lt
#print axioms DuoProj446.bfStep_pairwise
#print axioms DuoProj446.bfStep_length_le
#print axioms DuoProj446.bareissPivotsGE_pairwise
#print axioms DuoProj446.bareissPivotsGE_length_le
#print axioms DuoProj446.bareissPivotsGE_mem_lt
