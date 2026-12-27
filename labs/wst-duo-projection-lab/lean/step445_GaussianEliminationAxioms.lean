/-
Step 445 — Gaussian elimination (true RREF) over exact rationals, v2.
Core Lean 4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.
Supersedes the step-163 draft: `findPivotFrom` recurses structurally on
the dropped row list (the 163 `findPivot` recursed on the row index,
which is not structural). Distinct from `rrefPivots` echelon extraction
(Rev 158): this performs row swaps, scaling and elimination, so the
permanent regression [[1,1],[1,0]] yields [0,1], not [0].
Scope: concrete regressions proved by `decide`. The general bridge
(rrefPivotsGE length = stackRank) is NOT proved here and is not claimed;
temporal claims remain scoped per A.3 / Rev 158.
-/

namespace DuoProj445

/-- Leading (first nonzero) column index of a row, if any. -/
def leadIdx : List Rat → Option Nat
  | [] => none
  | x :: xs => if x = 0 then (leadIdx xs).map (· + 1) else some 0

/-- Offset of the first row in the list with a nonzero entry in column
`c`, if any. Structural recursion on the row list. -/
def findPivotFrom : List (List Rat) → Nat → Option Nat
  | [], _ => none
  | row :: rest, c =>
    if row.getD c 0 = 0 then (findPivotFrom rest c).map (· + 1) else some 0

/-- Swap two rows by index. -/
def swapRows (rows : List (List Rat)) (i j : Nat) : List (List Rat) :=
  let a := rows.getD i []
  let b := rows.getD j []
  (rows.set i b).set j a

/-- Scale row `i` by `s`. -/
def scaleRow (rows : List (List Rat)) (i : Nat) (s : Rat) : List (List Rat) :=
  rows.set i ((rows.getD i []).map (· * s))

/-- Add `f * row j` to row `i`. -/
def addMulRow (rows : List (List Rat)) (i j : Nat) (f : Rat) :
    List (List Rat) :=
  let src := rows.getD j []
  let dst := rows.getD i []
  rows.set i (dst.zipWith (fun d s => d + f * s) src)

/-- One elimination pass at pivot row `r`, column `c`, fuel-bounded. -/
def elimStep (rows : List (List Rat)) (r c fuel : Nat) : List (List Rat) :=
  match fuel with
  | 0 => rows
  | fuel + 1 =>
    if r ≥ rows.length then rows
    else
      match findPivotFrom (rows.drop r) c with
      | none =>
        if c + 1 < (rows.getD 0 []).length then elimStep rows r (c + 1) fuel
        else rows
      | some off =>
        let rows := swapRows rows r (r + off)
        let pv := (rows.getD r []).getD c 0
        let rows := scaleRow rows r pv⁻¹
        let rows := (List.range rows.length).foldl
          (fun acc i =>
            if i = r then acc
            else addMulRow acc i r (-(acc.getD i []).getD c 0)) rows
        elimStep rows (r + 1) (c + 1) fuel

/-- Full RREF via fuel-bounded elimination. -/
def rrefGE (rows : List (List Rat)) : List (List Rat) :=
  elimStep rows 0 0 (rows.length + (rows.getD 0 []).length + 1)

/-- Pivot columns of a matrix already in RREF. -/
def pivotsOfRREF (rows : List (List Rat)) : List Nat :=
  rows.filterMap leadIdx

/-- Gaussian-elimination pivot columns. -/
def rrefPivotsGE (rows : List (List Rat)) : List Nat :=
  pivotsOfRREF (rrefGE rows)

/-- Permanent regression (Rev 158): echelon extraction gave [0];
true RREF pivots are [0, 1]. -/
theorem rref445_regression_110 : rrefPivotsGE [[1, 1], [1, 0]] = [0, 1] := by
  decide

/-- Reviewer counterexample A stack: rows [[1,0],[1,0]], rank 1. -/
theorem rref445_counterexampleA : rrefPivotsGE [[1, 0], [1, 0]] = [0] := by
  decide

/-- Reviewer counterexample B stack: rows [[0,1],[1,0]] reduce to the
identity; chronological pivots are not the claim — RREF pivots [0, 1]. -/
theorem rref445_counterexampleB : rrefPivotsGE [[0, 1], [1, 0]] = [0, 1] := by
  decide

/-- Empty stack: no pivots. -/
theorem rref445_empty : rrefPivotsGE [] = [] := by decide

/-- Zero row: no pivots. -/
theorem rref445_zero_row : rrefPivotsGE [[0, 0, 0]] = [] := by decide

/-- Rank-deficient: [[1,2],[2,4]] has the single pivot [0]. -/
theorem rref445_rank_deficient : rrefPivotsGE [[1, 2], [2, 4]] = [0] := by
  decide

/-- Permutation matrix (two swaps needed): pivots [0, 1, 2]. -/
theorem rref445_perm3 :
    rrefPivotsGE [[0, 0, 1], [1, 0, 0], [0, 1, 0]] = [0, 1, 2] := by
  decide

/-- Tall system: [[1,1],[1,0],[0,1]] has pivots [0, 1]. -/
theorem rref445_tall : rrefPivotsGE [[1, 1], [1, 0], [0, 1]] = [0, 1] := by
  decide

end DuoProj445

#print axioms DuoProj445.rref445_regression_110
#print axioms DuoProj445.rref445_counterexampleA
#print axioms DuoProj445.rref445_counterexampleB
#print axioms DuoProj445.rref445_empty
#print axioms DuoProj445.rref445_zero_row
#print axioms DuoProj445.rref445_rank_deficient
#print axioms DuoProj445.rref445_perm3
#print axioms DuoProj445.rref445_tall
