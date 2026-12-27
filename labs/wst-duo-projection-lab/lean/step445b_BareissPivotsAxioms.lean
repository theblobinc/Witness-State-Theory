/-
Step 445b — Gaussian-elimination pivot columns via fraction-free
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

namespace DuoProj445b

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

end DuoProj445b

#print axioms DuoProj445b.piv445b_regression_110
#print axioms DuoProj445b.piv445b_counterexampleA
#print axioms DuoProj445b.piv445b_counterexampleB
#print axioms DuoProj445b.piv445b_empty
#print axioms DuoProj445b.piv445b_zero_row
#print axioms DuoProj445b.piv445b_rank_deficient
#print axioms DuoProj445b.piv445b_perm3
#print axioms DuoProj445b.piv445b_tall
