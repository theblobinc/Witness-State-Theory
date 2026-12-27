/-
Step 447e (defs carried from step 445b via 446d; 447b fixes the four 447 compile errors at the Lean layer; 446c fixes the bfStep_pairwise / bfStep_length_le split proofs: the goal-side `split` left the succ.isFalse case as an unsplit if/match expression — receipt step446_receipt.json — so both proofs now use split + all_goals first|...|(nested split)) — Gaussian-elimination pivot columns via fraction-free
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



/-! ## Step 447e: column-count bound (max-row-length invariant)

Serves M(P,X,C) / the priority temporal-reconstruction theorem and
closes the first of the two remaining A.3 items named at step 446d:
every pivot emitted by the Bareiss engine is below any bound n on the
row lengths, the pivot count is at most the number of rows, and —
via the strictly-increasing lemma of step 446 — the pivot count is
at most n. The remaining A.3 item is the pivot-count = RREF-rank
equality in Lean; this run checks that equality in the exact Python
engine against an independent Fraction RREF (see receipt), classified
computationally verified, not formally proved. -/

/-- Every row has length at most n. -/
def MaxLenLE (rows : List (List Int)) (n : Nat) : Prop :=
  ∀ row ∈ rows, row.length ≤ n

theorem getD_length_le (n : Nat) : ∀ (rows : List (List Int)) (i : Nat),
    MaxLenLE rows n → (rows.getD i []).length ≤ n := by
  intro rows
  induction rows with
  | nil => intro i _; simp [List.getD]
  | cons x xs ih =>
    intro i h
    cases i with
    | zero => exact h _ ((List.mem_cons.mpr (Or.inl rfl)))
    | succ i => exact ih i (fun row hrow => h _ (List.mem_cons_of_mem _ hrow))

theorem maxLenLE_set (n : Nat) : ∀ (rows : List (List Int)) (i : Nat)
    (b : List Int), MaxLenLE rows n → b.length ≤ n →
    MaxLenLE (rows.set i b) n := by
  intro rows
  induction rows with
  | nil => intro i b _ _ row hrow; simp at hrow
  | cons x xs ih =>
    intro i b h hb
    cases i with
    | zero =>
      intro row hrow
      simp only [List.set_cons_zero, List.mem_cons] at hrow
      rcases hrow with rfl | hm
      · exact hb
      · exact h _ (List.mem_cons_of_mem _ hm)
    | succ i =>
      intro row hrow
      simp only [List.set_cons_succ, List.mem_cons] at hrow
      rcases hrow with rfl | hm
      · exact h _ ((List.mem_cons.mpr (Or.inl rfl)))
      · exact ih i b (fun row hrow => h _ (List.mem_cons_of_mem _ hrow)) hb row hm

theorem maxLenLE_swapRowsI (rows : List (List Int)) (n : Nat)
    (h : MaxLenLE rows n) (i j : Nat) :
    MaxLenLE (swapRowsI rows i j) n := by
  unfold swapRowsI
  apply maxLenLE_set
  · apply maxLenLE_set
    · exact h
    · exact getD_length_le n rows j h
  · exact getD_length_le n rows i h

theorem maxLenLE_elimBelowI (rows : List (List Int)) (n : Nat)
    (h : MaxLenLE rows n) (r c : Nat) (pv prev : Int) :
    MaxLenLE (elimBelowI rows r c pv prev) n := by
  intro row hrow
  simp only [elimBelowI, List.mem_map, List.mem_range] at hrow
  rcases hrow with ⟨i, hi, rfl⟩
  by_cases hir : i ≤ r
  · simp only [if_pos hir]
    exact getD_length_le n rows i h
  · simp only [if_neg hir, List.length_map, List.length_range]
    exact getD_length_le n rows i h

theorem bfStep_mem_lt_max : ∀ (fuel : Nat) (rows : List (List Int))
    (r c : Nat) (prev : Int) (n : Nat), MaxLenLE rows n →
    ∀ (x : Nat), x ∈ bfStep rows r c prev fuel → x < n := by
  intro fuel
  induction fuel with
  | zero => intro rows r c prev n _ x h; simp [bfStep] at h
  | succ f ih =>
    intro rows r c prev n hmax x h
    by_cases h1 : r ≥ rows.length
    · simp only [bfStep, if_pos h1] at h; simp at h
    · by_cases h2 : c ≥ (rows.getD 0 []).length
      · simp only [bfStep, if_neg h1, if_pos h2] at h; simp at h
      · cases hm : findPivotFromI (rows.drop r) c with
        | none =>
          simp only [bfStep, if_neg h1, if_neg h2, hm] at h
          exact ih rows r (c + 1) prev n hmax x h
        | some off =>
          simp only [bfStep, if_neg h1, if_neg h2, hm] at h
          rcases List.mem_cons.mp h with rfl | h'
          · have h0 := getD_length_le n rows 0 hmax; omega
          · exact ih _ _ _ _ _
              (maxLenLE_elimBelowI _ n
                (maxLenLE_swapRowsI rows n hmax r (r + off)) _ _ _ _) x h'

theorem bfStep_length_le_rows : ∀ (fuel : Nat) (rows : List (List Int))
    (r c : Nat) (prev : Int), r ≤ rows.length →
    (bfStep rows r c prev fuel).length ≤ rows.length - r := by
  intro fuel
  induction fuel with
  | zero => intro rows r c prev _; simp [bfStep]
  | succ f ih =>
    intro rows r c prev hr
    by_cases h1 : r ≥ rows.length
    · simp only [bfStep, if_pos h1]; exact Nat.zero_le _
    · by_cases h2 : c ≥ (rows.getD 0 []).length
      · simp only [bfStep, if_neg h1, if_pos h2]; exact Nat.zero_le _
      · cases hm : findPivotFromI (rows.drop r) c with
        | none =>
          simp only [bfStep, if_neg h1, if_neg h2, hm]
          exact ih rows r (c + 1) prev hr
        | some off =>
          simp only [bfStep, if_neg h1, if_neg h2, hm, List.length_cons]
          have hlen : (elimBelowI (swapRowsI rows r (r + off)) r c
              (getI (swapRowsI rows r (r + off)) r c) prev).length
              = rows.length := by
            simp [elimBelowI, swapRowsI]
          have hle := ih _ (r + 1) (c + 1)
            (getI (swapRowsI rows r (r + off)) r c)
            (show r + 1 ≤ (elimBelowI (swapRowsI rows r (r + off)) r c
              (getI (swapRowsI rows r (r + off)) r c) prev).length by
              rw [hlen]; omega)
          rw [hlen] at hle; omega

/-- A strictly increasing list of naturals bounded above by n and
below by a has length at most n - a. -/
theorem inc_length_le : ∀ (l : List Nat) (a n : Nat), a ≤ n →
    List.Pairwise (· < ·) l → (∀ x ∈ l, a ≤ x) → (∀ x ∈ l, x < n) →
    l.length + a ≤ n := by
  intro l
  induction l with
  | nil => intro a n han _ _ _; simp; exact han
  | cons hd t ih =>
    intro a n han hp hlo hhi
    have hh : hd < n := hhi hd ((List.mem_cons.mpr (Or.inl rfl)))
    have hahd : a ≤ hd := hlo hd ((List.mem_cons.mpr (Or.inl rfl)))
    cases hp with
    | cons hrel hp' =>
      have ht := ih (hd + 1) n (by omega) hp'
        (fun x hx => by have hr := hrel x hx; omega)
        (fun x hx => hhi x (List.mem_cons_of_mem _ hx))
      simp only [List.length_cons]; omega

theorem bareissPivotsGE_mem_lt_max (rows : List (List Int)) (n : Nat)
    (h : MaxLenLE rows n) (x : Nat) (hx : x ∈ bareissPivotsGE rows) :
    x < n :=
  bfStep_mem_lt_max _ rows 0 0 1 n h x hx

theorem bareissPivotsGE_length_le_max (rows : List (List Int)) (n : Nat)
    (h : MaxLenLE rows n) : (bareissPivotsGE rows).length ≤ n := by
  have hinc := inc_length_le (bareissPivotsGE rows) 0 n (Nat.zero_le _)
    (bareissPivotsGE_pairwise rows) (fun x _ => Nat.zero_le x)
    (fun x hx => bareissPivotsGE_mem_lt_max rows n h x hx)
  omega

theorem bareissPivotsGE_length_le_rows (rows : List (List Int)) :
    (bareissPivotsGE rows).length ≤ rows.length :=
  bfStep_length_le_rows _ rows 0 0 1 (Nat.zero_le _)

/-- Rectangular corollary: all rows of length exactly n. -/
theorem bareissPivotsGE_length_le_rect (rows : List (List Int)) (n : Nat)
    (h : ∀ row ∈ rows, row.length = n) :
    (bareissPivotsGE rows).length ≤ n :=
  bareissPivotsGE_length_le_max rows n (fun row hrow => by have he := h row hrow; omega)

/-! ## Step 448: pivot count = Bareiss final-form rank (A.3 equality)

Serves M(P,X,C) / the priority temporal-reconstruction theorem and
closes the last A.3 item named at step 446d: for rectangular integer
matrices, the number of Bareiss pivots equals the number of nonzero
rows of the Bareiss final form (`rankBareiss`). The identification of
that final-form count with the Fraction-RREF rank is checked in the
exact Python engine (see receipt), classified computationally
verified; the Lean equality proved here is pivot count = final-form
nonzero-row count, by fuel induction on a parallel final-state
recursion, carrying the echelon invariants BelowZero / NonzeroAbove. -/

theorem getD_ge {α : Type} : ∀ (l : List α) (i : Nat) (d : α),
    l.length ≤ i → l.getD i d = d := by
  intro l
  induction l with
  | nil => intro i d _; simp [List.getD]
  | cons x xs ih =>
    intro i d h
    cases i with
    | zero => simp at h
    | succ i =>
      have h' : xs.length ≤ i := by
        simp only [List.length_cons] at h; omega
      show xs.getD i d = d
      exact ih i d h'

theorem getD_set_eq {α : Type} : ∀ (l : List α) (i : Nat) (b d : α),
    i < l.length → (l.set i b).getD i d = b := by
  intro l
  induction l with
  | nil => intro i b d h; simp at h
  | cons x xs ih =>
    intro i b d h
    cases i with
    | zero => simp [List.set_cons_zero, List.getD]
    | succ i =>
      have h' : i < xs.length := by
        simp only [List.length_cons] at h; omega
      simp only [List.set_cons_succ]
      show (xs.set i b).getD i d = b
      exact ih i b d h'

theorem getD_set_ne {α : Type} : ∀ (l : List α) (i : Nat) (b : α)
    (k : Nat) (d : α), k ≠ i → (l.set i b).getD k d = l.getD k d := by
  intro l
  induction l with
  | nil => intro i b k d _; simp [List.set]
  | cons x xs ih =>
    intro i b k d hk
    cases i with
    | zero =>
      cases k with
      | zero => exact absurd rfl hk
      | succ k => simp [List.set_cons_zero, List.getD]
    | succ i =>
      cases k with
      | zero => simp [List.set_cons_succ, List.getD]
      | succ k =>
        have hk' : k ≠ i := by omega
        simp only [List.set_cons_succ]
        show (xs.set i b).getD k d = xs.getD k d
        exact ih i b k d hk'

theorem getD_append {α : Type} : ∀ (l1 l2 : List α) (i : Nat)
    (d : α), (l1 ++ l2).getD i d
      = if i < l1.length then l1.getD i d else l2.getD (i - l1.length) d := by
  intro l1
  induction l1 with
  | nil => intro l2 i d; simp [List.getD]
  | cons x xs ih =>
    intro l2 i d
    cases i with
    | zero => simp [List.getD]
    | succ i =>
      show (xs ++ l2).getD i d
        = if i + 1 < (x :: xs).length then xs.getD i d
          else l2.getD (i + 1 - (x :: xs).length) d
      rw [ih l2 i d]
      by_cases hi : i < xs.length
      · rw [if_pos hi, if_pos (by simp only [List.length_cons]; omega)]
      · rw [if_neg hi, if_neg (by simp only [List.length_cons]; omega)]
        congr 1
        simp only [List.length_cons]; omega

theorem getD_map_range {α : Type} : ∀ (m : Nat) (f : Nat → α)
    (i : Nat) (d : α), i < m → ((List.range m).map f).getD i d = f i := by
  intro m
  induction m with
  | zero => intro f i d h; simp at h
  | succ m ih =>
    intro f i d h
    by_cases hi : i < m
    · have e1 : ((List.range (m + 1)).map f).getD i d
          = ((List.range m).map f).getD i d := by
        rw [List.range_succ, List.map_append]
        rw [getD_append]
        simp only [List.length_map, List.length_range]
        rw [if_pos hi]
      rw [e1]; exact ih f i d hi
    · have him : i = m := by omega
      subst him
      rw [List.range_succ, List.map_append, getD_append]
      simp only [List.length_map, List.length_range]
      rw [if_neg (by simp)]
      simp [List.getD]

theorem getD_mem {α : Type} : ∀ (l : List α) (i : Nat) (d : α),
    i < l.length → l.getD i d ∈ l := by
  intro l
  induction l with
  | nil => intro i d h; simp at h
  | cons x xs ih =>
    intro i d h
    cases i with
    | zero =>
      show x ∈ x :: xs
      exact List.mem_cons.mpr (Or.inl rfl)
    | succ i =>
      have h' : i < xs.length := by
        simp only [List.length_cons] at h; omega
      show xs.getD i d ∈ x :: xs
      exact List.mem_cons_of_mem x (ih i d h')

theorem findPivotFromI_none : ∀ (l : List (List Int)) (c i : Nat),
    findPivotFromI l c = none → i < l.length → getI l i c = 0 := by
  intro l
  induction l with
  | nil => intro c i _ h; simp at h
  | cons row rest ih =>
    intro c i h hi
    by_cases he : row.getD c 0 = 0
    · cases hf : findPivotFromI rest c with
      | none =>
        cases i with
        | zero =>
          show row.getD c 0 = 0
          exact he
        | succ i =>
          have hi' : i < rest.length := by
            simp only [List.length_cons] at hi; omega
          show getI rest i c = 0
          exact ih c i hf hi'
      | some k =>
        have he' : (row[c]?.getD 0) = 0 := he
        have hthis : findPivotFromI (row :: rest) c = some (k + 1) := by
          show (if (row[c]?.getD 0) = 0
            then (findPivotFromI rest c).map (· + 1) else some 0)
            = some (k + 1)
          rw [if_pos he', hf, Option.map_some]
        rw [hthis] at h; simp at h
    · have he'' : ¬ (row[c]?.getD 0) = 0 := he
      have hthis : findPivotFromI (row :: rest) c = some 0 := by
        show (if (row[c]?.getD 0) = 0
          then (findPivotFromI rest c).map (· + 1) else some 0)
          = some 0
        rw [if_neg he'']
      rw [hthis] at h; simp at h

theorem findPivotFromI_some : ∀ (l : List (List Int)) (c off : Nat),
    findPivotFromI l c = some off →
    off < l.length ∧ getI l off c ≠ 0 := by
  intro l
  induction l with
  | nil => intro c off h; simp [findPivotFromI] at h
  | cons row rest ih =>
    intro c off h
    by_cases he : row.getD c 0 = 0
    · cases hf : findPivotFromI rest c with
      | none =>
        have he' : (row[c]?.getD 0) = 0 := he
        have hthis : findPivotFromI (row :: rest) c = none := by
          show (if (row[c]?.getD 0) = 0
            then (findPivotFromI rest c).map (· + 1) else some 0)
            = none
          simp [he', hf]
        rw [hthis] at h; simp at h
      | some k =>
        have he' : (row[c]?.getD 0) = 0 := he
        have h2 : findPivotFromI (row :: rest) c = some (k + 1) := by
          show (if (row[c]?.getD 0) = 0
            then (findPivotFromI rest c).map (· + 1) else some 0)
            = some (k + 1)
          rw [if_pos he', hf, Option.map_some]
        rw [h2] at h
        have hk : k + 1 = off := by
          have := Option.some.inj h; omega
        subst hk
        obtain ⟨h1, h2'⟩ := ih c k hf
        constructor
        · simp only [List.length_cons]; omega
        · show getI rest k c ≠ 0; exact h2'
    · have he'' : ¬ (row[c]?.getD 0) = 0 := he
      have h2 : findPivotFromI (row :: rest) c = some 0 := by
        show (if (row[c]?.getD 0) = 0
          then (findPivotFromI rest c).map (· + 1) else some 0)
          = some 0
        rw [if_neg he'']
      rw [h2] at h
      have : off = 0 := (Option.some.inj h).symm
      subst this
      constructor
      · simp [List.length_cons]
      · simp [getI, List.getD]; exact he

theorem getI_drop : ∀ (rows : List (List Int)) (r i c : Nat),
    getI (rows.drop r) i c = getI rows (r + i) c := by
  intro rows
  induction rows with
  | nil =>
    intro r i c
    simp [getI, List.getD]
  | cons x xs ih =>
    intro r i c
    cases r with
    | zero => simp
    | succ r =>
      have e : r + 1 + i = r + (i + 1) := by omega
      rw [e]
      show getI (xs.drop r) i c = getI xs (r + i) c
      exact ih r i c

theorem getI_swap_at (rows : List (List Int)) (r s j : Nat)
    (hr : r < rows.length) (hs : s < rows.length) :
    getI (swapRowsI rows r s) r j = getI rows s j := by
  by_cases hrs : r = s
  · subst hrs
    unfold swapRowsI getI
    rw [getD_set_eq _ r _ _ (by rw [List.length_set]; exact hr)]
  · unfold swapRowsI getI
    rw [getD_set_ne _ s _ r _ hrs, getD_set_eq _ r _ _ hr]

theorem getI_swap_at_s (rows : List (List Int)) (r s j : Nat)
    (hr : r < rows.length) (hs : s < rows.length) :
    getI (swapRowsI rows r s) s j = getI rows r j := by
  by_cases hrs : r = s
  · subst hrs
    unfold swapRowsI getI
    rw [getD_set_eq _ r _ _ (by rw [List.length_set]; exact hr)]
  · unfold swapRowsI getI
    rw [getD_set_eq _ s _ _ (by rw [List.length_set]; exact hs)]

theorem getI_swap_ne (rows : List (List Int)) (r s i j : Nat)
    (h1 : i ≠ r) (h2 : i ≠ s) :
    getI (swapRowsI rows r s) i j = getI rows i j := by
  unfold swapRowsI getI
  rw [getD_set_ne _ s _ i _ h2, getD_set_ne _ r _ i _ h1]

theorem elimBelowI_length (rows : List (List Int)) (r c : Nat)
    (pv prev : Int) :
    (elimBelowI rows r c pv prev).length = rows.length := by
  simp [elimBelowI]

theorem swapRowsI_length (rows : List (List Int)) (i j : Nat) :
    (swapRowsI rows i j).length = rows.length := by
  simp [swapRowsI]

theorem getI_elim_le (rows : List (List Int)) (r c : Nat)
    (pv prev : Int) (i j : Nat) (hi : i ≤ r) :
    getI (elimBelowI rows r c pv prev) i j = getI rows i j := by
  by_cases hlt : i < rows.length
  · unfold getI elimBelowI
    rw [getD_map_range _ _ i _ hlt]
    simp only [if_pos hi]
  · have h1 : (elimBelowI rows r c pv prev).getD i [] = [] := by
      apply getD_ge
      rw [elimBelowI_length]; omega
    have h2 : rows.getD i [] = [] := getD_ge rows i [] (by omega)
    have e1 : getI (elimBelowI rows r c pv prev) i j = 0 := by
      have h1' := congrArg (fun row => row.getD j 0) h1
      simpa [getI] using h1'
    have e2 : getI rows i j = 0 := by
      have h2' := congrArg (fun row => row.getD j 0) h2
      simpa [getI] using h2'
    rw [e1, e2]

theorem getI_elim_gt (rows : List (List Int)) (r c : Nat)
    (pv prev : Int) (i j : Nat) (hi : r < i) :
    getI (elimBelowI rows r c pv prev) i j =
      if j < (rows.getD i []).length then
        (if j < c then getI rows i j else if j = c then 0
        else (getI rows i j * pv - getI rows i c * getI rows r j) / prev)
      else 0 := by
  by_cases hj : j < (rows.getD i []).length
  · have hlt : i < rows.length := by
      cases Nat.lt_or_ge i rows.length with
      | inl h => exact h
      | inr h =>
        have e : rows.getD i [] = [] := getD_ge rows i [] h
        rw [e] at hj
        simp only [List.length_nil] at hj
        omega
    rw [if_pos hj]
    have hrow : (elimBelowI rows r c pv prev).getD i []
        = (List.range (rows.getD i []).length).map (fun j =>
            if j < c then getI rows i j
            else if j = c then 0
            else (getI rows i j * pv - getI rows i c * getI rows r j)
              / prev) := by
      unfold elimBelowI
      rw [getD_map_range _ _ i _ hlt]
      simp only [if_neg (by omega : ¬ i ≤ r)]
    rw [getI, hrow, getD_map_range _ _ j _ hj]
  · rw [if_neg hj]
    by_cases hlt : i < rows.length
    · have hrow : (elimBelowI rows r c pv prev).getD i []
          = (List.range (rows.getD i []).length).map (fun j =>
              if j < c then getI rows i j
              else if j = c then 0
              else (getI rows i j * pv - getI rows i c * getI rows r j)
                / prev) := by
        unfold elimBelowI
        rw [getD_map_range _ _ i _ hlt]
        simp only [if_neg (by omega : ¬ i ≤ r)]
      rw [getI, hrow]
      apply getD_ge
      rw [List.length_map, List.length_range]
      omega
    · have h1 : (elimBelowI rows r c pv prev).getD i [] = [] := by
        apply getD_ge
        rw [elimBelowI_length]; omega
      have e1 : getI (elimBelowI rows r c pv prev) i j = 0 := by
        have h1' := congrArg (fun row => row.getD j 0) h1
        simpa [getI] using h1'
      rw [e1]

/-- Rows at or below the pivot frontier vanish in earlier columns. -/
def BelowZero (rows : List (List Int)) (r c : Nat) : Prop :=
  ∀ i, r ≤ i → ∀ j, j < c → getI rows i j = 0

/-- Rows above the frontier are nonzero somewhere. -/
def NonzeroAbove (rows : List (List Int)) (r : Nat) : Prop :=
  ∀ i, i < r → ∃ j, getI rows i j ≠ 0

theorem belowZero_elim_swap (rows : List (List Int)) (r c : Nat)
    (pv prev : Int) (off : Nat) (hr : r < rows.length)
    (hoff : r + off < rows.length)
    (h : BelowZero rows r c) :
    BelowZero (elimBelowI (swapRowsI rows r (r + off)) r c pv prev)
      (r + 1) (c + 1) := by
  intro i hi j hj
  have hri : r < i := by omega
  rw [getI_elim_gt _ _ _ _ _ _ _ hri]
  by_cases hjl : j < ((swapRowsI rows r (r + off)).getD i []).length
  · rw [if_pos hjl]
    by_cases hjc : j = c
    · subst hjc
      rw [if_neg (by omega), if_pos rfl]
    · have hjc' : j < c := by omega
      rw [if_pos hjc']
      by_cases hi2 : i = r + off
      · subst hi2
        rw [getI_swap_at_s _ _ _ _ hr hoff]
        exact h r (Nat.le_refl _) j hjc'
      · rw [getI_swap_ne _ _ _ _ _ (by omega) hi2]
        exact h i (by omega) j hjc'
  · rw [if_neg hjl]

theorem nonzeroAbove_elim_swap (rows : List (List Int)) (r c : Nat)
    (pv prev : Int) (off : Nat) (hr : r < rows.length)
    (hoff : r + off < rows.length)
    (h : NonzeroAbove rows r)
    (hpv : getI (swapRowsI rows r (r + off)) r c ≠ 0) :
    NonzeroAbove (elimBelowI (swapRowsI rows r (r + off)) r c pv prev)
      (r + 1) := by
  intro i hi
  by_cases hir : i = r
  · subst hir
    exact ⟨c, by rw [getI_elim_le _ _ _ _ _ _ _ (Nat.le_refl _)]; exact hpv⟩
  · have hi' : i < r := by omega
    obtain ⟨j, hj⟩ := h i hi'
    refine ⟨j, ?_⟩
    rw [getI_elim_le _ _ _ _ _ _ _ (by omega),
      getI_swap_ne _ _ _ _ _ hir (by omega)]
    exact hj

theorem any_true_of_getD_ne : ∀ (row : List Int) (j : Nat),
    row.getD j 0 ≠ 0 → row.any (fun x => x != 0) = true := by
  intro row
  induction row with
  | nil => intro j h; simp [List.getD] at h
  | cons x xs ih =>
    intro j h
    cases j with
    | zero =>
      have hx : x ≠ 0 := by
        have : (x :: xs).getD 0 0 = x := rfl
        rw [this] at h; exact h
      simp [List.any_cons, hx]
    | succ j =>
      have h' : xs.getD j 0 ≠ 0 := h
      have ih' := ih j h'
      simp [List.any_cons, ih']

theorem any_false_of_all_zero : ∀ (row : List Int),
    (∀ j, j < row.length → row.getD j 0 = 0) →
    row.any (fun x => x != 0) = false := by
  intro row
  induction row with
  | nil => intro _; simp
  | cons x xs ih =>
    intro h
    have hx : x = 0 := by
      have h0 := h 0 (by simp)
      have : (x :: xs).getD 0 0 = x := rfl
      rw [this] at h0; exact h0
    have hxs : ∀ j, j < xs.length → xs.getD j 0 = 0 := by
      intro j hj
      have := h (j + 1) (by simp only [List.length_cons]; omega)
      exact this
    simp [List.any_cons, hx, ih hxs]

theorem countP_eq_zero_of_all_zero : ∀ (F : List (List Int)),
    (∀ i j, j < (F.getD i []).length → (F.getD i []).getD j 0 = 0) →
    F.countP (fun row => row.any (fun x => x != 0)) = 0 := by
  intro F
  induction F with
  | nil => intro _; simp
  | cons row rest ih =>
    intro h
    have hrow : row.any (fun x => x != 0) = false := by
      apply any_false_of_all_zero
      intro j hj
      exact h 0 j hj
    have hrest : ∀ i j, j < (rest.getD i []).length →
        (rest.getD i []).getD j 0 = 0 := by
      intro i j hj
      exact h (i + 1) j hj
    simp [List.countP_cons, hrow, ih hrest]

theorem countP_take_eq : ∀ (r' : Nat) (F : List (List Int)),
    r' ≤ F.length → NonzeroAbove F r' →
    (F.take r').countP (fun row => row.any (fun x => x != 0)) = r' := by
  intro r'
  induction r' with
  | zero => intro F _ _; simp
  | succ r' ih =>
    intro F hlen hnz
    cases F with
    | nil => simp at hlen
    | cons row rest =>
      have hlen' : r' ≤ rest.length := by
        simp only [List.length_cons] at hlen; omega
      have hnz' : NonzeroAbove rest r' := by
        intro i hi
        obtain ⟨j, hj⟩ := hnz (i + 1) (by omega)
        exact ⟨j, hj⟩
      have hrow : row.any (fun x => x != 0) = true := by
        obtain ⟨j, hj⟩ := hnz 0 (by omega)
        apply any_true_of_getD_ne row j
        have : getI (row :: rest) 0 j = row.getD j 0 := rfl
        rw [this] at hj; exact hj
      have e : (row :: rest).take (r' + 1) = row :: rest.take r' := rfl
      rw [e]
      simp [List.countP_cons, hrow, ih rest hlen' hnz']

theorem countP_drop_eq : ∀ (r' : Nat) (F : List (List Int)),
    (∀ i, r' ≤ i → ∀ j, j < (F.getD i []).length →
      (F.getD i []).getD j 0 = 0) →
    (F.drop r').countP (fun row => row.any (fun x => x != 0)) = 0 := by
  intro r'
  induction r' with
  | zero =>
    intro F h
    simp only [List.drop_zero]
    apply countP_eq_zero_of_all_zero
    intro i j hj
    exact h i (Nat.zero_le _) j hj
  | succ r' ih =>
    intro F h
    cases F with
    | nil => simp
    | cons row rest =>
      have h' : ∀ i, r' ≤ i → ∀ j, j < (rest.getD i []).length →
          (rest.getD i []).getD j 0 = 0 := by
        intro i hi j hj
        exact h (i + 1) (by omega) j hj
      have e : (row :: rest).drop (r' + 1) = rest.drop r' := rfl
      rw [e]
      exact ih rest h'

theorem countP_eq_of (F : List (List Int)) (r' : Nat)
    (hr' : r' ≤ F.length) (hnz : NonzeroAbove F r')
    (hz : ∀ i, r' ≤ i → ∀ j, j < (F.getD i []).length →
      (F.getD i []).getD j 0 = 0) :
    F.countP (fun row => row.any (fun x => x != 0)) = r' := by
  have hsplit : F.take r' ++ F.drop r' = F := List.take_append_drop r' F
  have h1 := countP_take_eq r' F hr' hnz
  have h2 := countP_drop_eq r' F hz
  have happ : (F.take r' ++ F.drop r').countP
        (fun row => row.any (fun x => x != 0))
      = (F.take r').countP (fun row => row.any (fun x => x != 0))
        + (F.drop r').countP (fun row => row.any (fun x => x != 0)) := by
    rw [List.countP_append]
  rw [hsplit] at happ
  rw [happ, h1, h2, Nat.add_zero]

/-- Bareiss final form: the matrix state after the same recursion
that `bfStep` uses to emit pivots. -/
def bfFinal (rows : List (List Int)) (r c : Nat) (prev : Int) :
    Nat → List (List Int)
  | 0 => rows
  | fuel + 1 =>
    if r ≥ rows.length then rows
    else if c ≥ (rows.getD 0 []).length then rows
    else
      match findPivotFromI (rows.drop r) c with
      | none => bfFinal rows r (c + 1) prev fuel
      | some off =>
        let rows1 := swapRowsI rows r (r + off)
        let pv := getI rows1 r c
        bfFinal (elimBelowI rows1 r c pv prev) (r + 1) (c + 1) pv fuel

/-- Final row frontier of the Bareiss recursion. -/
def bfR (rows : List (List Int)) (r c : Nat) (prev : Int) :
    Nat → Nat
  | 0 => r
  | fuel + 1 =>
    if r ≥ rows.length then r
    else if c ≥ (rows.getD 0 []).length then r
    else
      match findPivotFromI (rows.drop r) c with
      | none => bfR rows r (c + 1) prev fuel
      | some off =>
        let rows1 := swapRowsI rows r (r + off)
        let pv := getI rows1 r c
        bfR (elimBelowI rows1 r c pv prev) (r + 1) (c + 1) pv fuel

/-- Final column frontier of the Bareiss recursion. -/
def bfC (rows : List (List Int)) (r c : Nat) (prev : Int) :
    Nat → Nat
  | 0 => c
  | fuel + 1 =>
    if r ≥ rows.length then c
    else if c ≥ (rows.getD 0 []).length then c
    else
      match findPivotFromI (rows.drop r) c with
      | none => bfC rows r (c + 1) prev fuel
      | some off =>
        let rows1 := swapRowsI rows r (r + off)
        let pv := getI rows1 r c
        bfC (elimBelowI rows1 r c pv prev) (r + 1) (c + 1) pv fuel

/-- Nonzero-row count of the Bareiss final form at the
`bareissPivotsGE` fuel: the lab's Lean-side rank for this bridge. -/
def rankBareiss (rows : List (List Int)) : Nat :=
  (bfFinal rows 0 0 1 (rows.length + (rows.getD 0 []).length + 1)).countP
    (fun row => row.any (fun x => x != 0))

theorem rankBareiss_regression_110 :
    rankBareiss [[1, 1], [1, 0]] = 2 := by decide
theorem rankBareiss_counterexampleA :
    rankBareiss [[1, 0], [1, 0]] = 1 := by decide
theorem rankBareiss_counterexampleB :
    rankBareiss [[0, 1], [1, 0]] = 2 := by decide
theorem rankBareiss_empty : rankBareiss [] = 0 := by decide
theorem rankBareiss_zero_row : rankBareiss [[0, 0, 0]] = 0 := by decide
theorem rankBareiss_rank_deficient :
    rankBareiss [[1, 2], [2, 4]] = 1 := by decide
theorem rankBareiss_perm3 :
    rankBareiss [[0, 0, 1], [1, 0, 0], [0, 1, 0]] = 3 := by decide
theorem rankBareiss_tall :
    rankBareiss [[1, 1], [1, 0], [0, 1]] = 2 := by decide

/-- Rectangular in getD form: every row has length exactly n. -/
def RectN (rows : List (List Int)) (n : Nat) : Prop :=
  ∀ i, i < rows.length → (rows.getD i []).length = n

theorem rectN_length_le (rows : List (List Int)) (n i : Nat)
    (h : RectN rows n) : (rows.getD i []).length ≤ n := by
  by_cases hi : i < rows.length
  · have e := h i hi; omega
  · have e : rows.getD i [] = [] := getD_ge rows i [] (by omega)
    rw [e, List.length_nil]; exact Nat.zero_le _

theorem rectN_swap (rows : List (List Int)) (n i j : Nat)
    (h : RectN rows n) (hi : i < rows.length)
    (hj : j < rows.length) : RectN (swapRowsI rows i j) n := by
  intro k hk
  rw [swapRowsI_length] at hk
  unfold swapRowsI
  by_cases hkj : k = j
  · rw [hkj, getD_set_eq _ j _ _ (by rw [List.length_set]; exact hj)]
    exact h i hi
  · rw [getD_set_ne _ j _ k _ hkj]
    by_cases hki : k = i
    · rw [hki, getD_set_eq _ i _ _ hi]
      exact h j hj
    · rw [getD_set_ne _ i _ k _ hki]
      exact h k hk

theorem rectN_elim (rows : List (List Int)) (n r c : Nat)
    (pv prev : Int) (h : RectN rows n) :
    RectN (elimBelowI rows r c pv prev) n := by
  intro k hk
  rw [elimBelowI_length] at hk
  unfold elimBelowI
  rw [getD_map_range _ _ k _ hk]
  by_cases hkr : k ≤ r
  · simp only [if_pos hkr]
    exact h k hk
  · simp only [if_neg hkr, List.length_map, List.length_range]
    exact h k hk

/-- The spec package for one Bareiss run: invariants preserved,
frontier bookkeeping exact, terminality from the fuel bound, and the
nonzero-row count of the final form once terminal. -/
theorem bfFinal_spec : ∀ (fuel : Nat) (rows : List (List Int))
    (r c : Nat) (prev : Int) (n : Nat),
    RectN rows n → c ≤ n → r ≤ rows.length →
    BelowZero rows r c → NonzeroAbove rows r →
    RectN (bfFinal rows r c prev fuel) n ∧
    BelowZero (bfFinal rows r c prev fuel)
      (bfR rows r c prev fuel) (bfC rows r c prev fuel) ∧
    NonzeroAbove (bfFinal rows r c prev fuel)
      (bfR rows r c prev fuel) ∧
    (bfFinal rows r c prev fuel).length = rows.length ∧
    bfR rows r c prev fuel
      = r + (bfStep rows r c prev fuel).length ∧
    bfR rows r c prev fuel ≤ rows.length ∧
    c ≤ bfC rows r c prev fuel ∧
    (fuel ≥ (rows.length - r) + (n - c) + 1 →
      bfR rows r c prev fuel ≥ (bfFinal rows r c prev fuel).length
        ∨ bfC rows r c prev fuel ≥ n) ∧
    ((bfR rows r c prev fuel ≥ (bfFinal rows r c prev fuel).length
        ∨ bfC rows r c prev fuel ≥ n) →
      (bfFinal rows r c prev fuel).countP
        (fun row => row.any (fun x => x != 0))
        = (bfStep rows r c prev fuel).length + r) := by
  intro fuel
  induction fuel with
  | zero =>
    intro rows r c prev n hrect hcn hr hbz hnz
    have hcnt : (bfR rows r c prev 0 ≥ (bfFinal rows r c prev 0).length
        ∨ bfC rows r c prev 0 ≥ n) →
        (bfFinal rows r c prev 0).countP
          (fun row => row.any (fun x => x != 0))
          = (bfStep rows r c prev 0).length + r := by
      intro ht
      have htR : bfR rows r c prev 0 = r := rfl
      have htC : bfC rows r c prev 0 = c := rfl
      have htF : bfFinal rows r c prev 0 = rows := rfl
      have htS : bfStep rows r c prev 0 = [] := rfl
      rw [htR, htC, htF] at ht
      rw [htF, htS]
      simp only [List.length_nil, Nat.zero_add]
      apply countP_eq_of rows r hr hnz
      intro i hi j hj
      rcases ht with ht1 | ht2
      · have e : rows.getD i [] = [] := getD_ge rows i [] (by omega)
        rw [e] at hj
        simp only [List.length_nil] at hj
        exact (Nat.not_lt_zero j hj).elim
      · have hlen : (rows.getD i []).length ≤ n :=
          rectN_length_le rows n i hrect
        have hjc : j < c := by omega
        exact hbz i hi j hjc
    have hterm0 : (0 ≥ (rows.length - r) + (n - c) + 1 →
        bfR rows r c prev 0 ≥ (bfFinal rows r c prev 0).length
          ∨ bfC rows r c prev 0 ≥ n) := by
      intro hb
      have hF : False := by omega
      exact hF.elim
    exact ⟨hrect, hbz, hnz, rfl, by simp [bfR, bfStep], hr,
      by simp [bfC], hterm0, hcnt⟩
  | succ f ih =>
    intro rows r c prev n hrect hcn hr hbz hnz
    by_cases h1 : r ≥ rows.length
    · have h1le : rows.length ≤ r := h1
      have hcnt : (bfR rows r c prev (f + 1)
            ≥ (bfFinal rows r c prev (f + 1)).length
          ∨ bfC rows r c prev (f + 1) ≥ n) →
          (bfFinal rows r c prev (f + 1)).countP
            (fun row => row.any (fun x => x != 0))
            = (bfStep rows r c prev (f + 1)).length + r := by
        intro ht
        have htR : bfR rows r c prev (f + 1) = r := by
          simp only [bfR, if_pos h1, if_pos h1le]
        have htC : bfC rows r c prev (f + 1) = c := by
          simp only [bfC, if_pos h1, if_pos h1le]
        have htF : bfFinal rows r c prev (f + 1) = rows := by
          simp only [bfFinal, if_pos h1, if_pos h1le]
        have htS : bfStep rows r c prev (f + 1) = [] := by
          simp only [bfStep, if_pos h1, if_pos h1le]
        rw [htR, htC, htF] at ht
        rw [htF, htS]
        simp only [List.length_nil, Nat.zero_add]
        apply countP_eq_of rows r hr hnz
        intro i hi j hj
        rcases ht with ht1 | ht2
        · have e : rows.getD i [] = [] := getD_ge rows i [] (by omega)
          rw [e] at hj
          simp only [List.length_nil] at hj
          exact (Nat.not_lt_zero j hj).elim
        · have hlen : (rows.getD i []).length ≤ n :=
            rectN_length_le rows n i hrect
          have hjc : j < c := by omega
          exact hbz i hi j hjc
      exact ⟨by simpa [bfFinal, if_pos h1, if_pos h1le] using hrect,
        by simpa [bfFinal, bfR, bfC, if_pos h1, if_pos h1le] using hbz,
        by simpa [bfFinal, bfR, if_pos h1, if_pos h1le] using hnz,
        by simp [bfFinal, if_pos h1, if_pos h1le],
        by simp [bfR, bfStep, if_pos h1, if_pos h1le],
        by simpa [bfR, if_pos h1, if_pos h1le] using hr,
        by simp [bfC, if_pos h1, if_pos h1le],
        by
          intro _
          left
          simp only [bfFinal, bfR, if_pos h1, if_pos h1le]
          exact h1,
        hcnt⟩
    · have h1n : ¬ rows.length ≤ r := h1
      by_cases h2 : c ≥ (rows.getD 0 []).length
      · have h2le : (rows.getD 0 []).length ≤ c := h2
        have h2g : (rows[0]?.getD []).length ≤ c := h2
        have hcnt : (bfR rows r c prev (f + 1)
              ≥ (bfFinal rows r c prev (f + 1)).length
            ∨ bfC rows r c prev (f + 1) ≥ n) →
            (bfFinal rows r c prev (f + 1)).countP
              (fun row => row.any (fun x => x != 0))
              = (bfStep rows r c prev (f + 1)).length + r := by
          intro ht
          have htR : bfR rows r c prev (f + 1) = r := by
            simp only [bfR, if_neg h1, if_neg h1n, if_pos h2, if_pos h2le]
          have htC : bfC rows r c prev (f + 1) = c := by
            simp only [bfC, if_neg h1, if_neg h1n, if_pos h2, if_pos h2le]
          have htF : bfFinal rows r c prev (f + 1) = rows := by
            simp only [bfFinal, if_neg h1, if_neg h1n, if_pos h2, if_pos h2le]
          have htS : bfStep rows r c prev (f + 1) = [] := by
            simp only [bfStep, if_neg h1, if_neg h1n, if_pos h2, if_pos h2le]
          rw [htR, htC, htF] at ht
          rw [htF, htS]
          simp only [List.length_nil, Nat.zero_add]
          apply countP_eq_of rows r hr hnz
          intro i hi j hj
          rcases ht with ht1 | ht2
          · have e : rows.getD i [] = [] := getD_ge rows i [] (by omega)
            rw [e] at hj
            simp only [List.length_nil] at hj
            exact (Nat.not_lt_zero j hj).elim
          · have hlen : (rows.getD i []).length ≤ n :=
              rectN_length_le rows n i hrect
            have hjc : j < c := by omega
            exact hbz i hi j hjc
        have h0len : (rows.getD 0 []).length = n := hrect 0 (by omega)
        have hF2 : bfFinal rows r c prev (f + 1) = rows := by
          simp only [bfFinal, if_neg h1, if_pos h2]
        have hR2 : bfR rows r c prev (f + 1) = r := by
          simp only [bfR, if_neg h1, if_pos h2]
        have hC2 : bfC rows r c prev (f + 1) = c := by
          simp only [bfC, if_neg h1, if_pos h2]
        have hS2 : bfStep rows r c prev (f + 1) = [] := by
          simp only [bfStep, if_neg h1, if_pos h2]
        exact ⟨by rw [hF2]; exact hrect,
          by rw [hF2, hR2, hC2]; exact hbz,
          by rw [hF2, hR2]; exact hnz,
          by rw [hF2],
          by simp [hR2, hS2],
          by rw [hR2]; exact hr,
          by rw [hC2],
          by
            intro _
            right
            rw [hC2]
            omega,
          hcnt⟩
      · have h2n : ¬ (rows.getD 0 []).length ≤ c := h2
        cases hm : findPivotFromI (rows.drop r) c with
        | none =>
          have hbz' : BelowZero rows r (c + 1) := by
            intro i hi j hj
            by_cases hjc : j = c
            · rw [hjc]
              by_cases hi2 : i < rows.length
              · have e := findPivotFromI_none (rows.drop r) c (i - r) hm
                  (by simp [List.length_drop]; omega)
                have e2 : getI (rows.drop r) (i - r) c
                    = getI rows i c := by
                  rw [getI_drop]; congr 1; omega
                rw [← e2]; exact e
              · unfold getI
                have e : rows.getD i [] = [] :=
                  getD_ge rows i [] (by omega)
                rw [e]
                rfl
            · exact hbz i hi j (by omega)
          have hcn' : c + 1 ≤ n := by
            have h0 : (rows.getD 0 []).length = n := hrect 0 (by omega)
            omega
          obtain ⟨g1, g2, g3, g4, g5, g6, g7, g8, g9⟩ :=
            ih rows r (c + 1) prev n hrect hcn' hr hbz' hnz
          have eF : bfFinal rows r c prev (f + 1)
              = bfFinal rows r (c + 1) prev f := by
            simp only [bfFinal, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          have eS : bfStep rows r c prev (f + 1)
              = bfStep rows r (c + 1) prev f := by
            simp only [bfStep, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          have eR1 : bfR rows r c prev (f + 1)
              = bfR rows r (c + 1) prev f := by
            simp only [bfR, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          have eR2 : bfC rows r c prev (f + 1)
              = bfC rows r (c + 1) prev f := by
            simp only [bfC, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
          · rwa [eF]
          · rwa [eF, eR1, eR2]
          · rwa [eF, eR1]
          · rw [eF]; exact g4
          · rw [eR1, eS]; exact g5
          · rwa [eR1]
          · rw [eR2]; omega
          · intro hb
            have hb' : f ≥ (rows.length - r) + (n - (c + 1)) + 1 := by
              omega
            have := g8 hb'
            rwa [eF, eR1, eR2]
          · intro ht
            rw [eF, eR1, eR2] at ht
            have := g9 ht
            rw [eF, eS]
            exact this
        | some off =>
          have hr' : r < rows.length := by omega
          have hoff : r + off < rows.length := by
            have h := (findPivotFromI_some (rows.drop r) c off hm).1
            simp [List.length_drop] at h; omega
          have hpv : getI (swapRowsI rows r (r + off)) r c ≠ 0 := by
            rw [getI_swap_at _ _ _ _ hr' hoff]
            have h := (findPivotFromI_some (rows.drop r) c off hm).2
            have e2 : getI (rows.drop r) off c
                = getI rows (r + off) c := by
              rw [getI_drop]
            rw [← e2]; exact h
          have hrect2 : RectN (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev) n :=
            rectN_elim _ n _ _ _ _
              (rectN_swap rows n r (r + off) hrect hr' hoff)
          have hbz2 : BelowZero (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev)
              (r + 1) (c + 1) :=
            belowZero_elim_swap rows r c (getI (swapRowsI rows r (r + off)) r c) prev off hr' hoff hbz
          have hnz2 : NonzeroAbove (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev)
              (r + 1) :=
            nonzeroAbove_elim_swap rows r c (getI (swapRowsI rows r (r + off)) r c) prev off hr' hoff hnz hpv
          have hlen2 : (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev).length
              = rows.length := by
            rw [elimBelowI_length, swapRowsI_length]
          have hcn' : c + 1 ≤ n := by
            have h0 : (rows.getD 0 []).length = n := hrect 0 (by omega)
            omega
          obtain ⟨g1, g2, g3, g4, g5, g6, g7, g8, g9⟩ :=
            ih (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev) (r + 1) (c + 1) (getI (swapRowsI rows r (r + off)) r c) n
              hrect2 hcn' (by rw [hlen2]; omega) hbz2 hnz2
          have eF : bfFinal rows r c prev (f + 1)
              = bfFinal (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev) (r + 1) (c + 1)
                (getI (swapRowsI rows r (r + off)) r c) f := by
            simp only [bfFinal, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          have eS : bfStep rows r c prev (f + 1)
              = c :: bfStep (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev) (r + 1)
                (c + 1) (getI (swapRowsI rows r (r + off)) r c) f := by
            simp only [bfStep, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          have eR1 : bfR rows r c prev (f + 1)
              = bfR (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev) (r + 1) (c + 1)
                (getI (swapRowsI rows r (r + off)) r c) f := by
            simp only [bfR, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          have eR2 : bfC rows r c prev (f + 1)
              = bfC (elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev) (r + 1) (c + 1)
                (getI (swapRowsI rows r (r + off)) r c) f := by
            simp only [bfC, if_neg h1, if_neg h1n, if_neg h2,
              if_neg h2n, hm]
          refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
          · rwa [eF]
          · rwa [eF, eR1, eR2]
          · rwa [eF, eR1]
          · rw [eF, g4, hlen2]
          · rw [eR1, eS, g5]; simp [List.length_cons]; omega
          · rw [eR1]; rw [hlen2] at g6; exact g6
          · rw [eR2]; omega
          · intro hb
            have hb' : f ≥ ((elimBelowI (swapRowsI rows r (r + off)) r c (getI (swapRowsI rows r (r + off)) r c) prev).length
                - (r + 1)) + (n - (c + 1)) + 1 := by
              rw [hlen2]; omega
            have := g8 hb'
            rwa [eF, eR1, eR2]
          · intro ht
            rw [eF, eR1, eR2] at ht
            have := g9 ht
            rw [eF, eS]
            simp only [List.length_cons] at this
            omega

/-- MAIN A.3 EQUALITY (formally proved for rectangular matrices):
the Bareiss pivot count equals the nonzero-row count of the Bareiss
final form. Combined with the engine check that the final-form count
equals the independent Fraction-RREF rank (see receipt), this closes
the RREF <-> rank bridge for the Bareiss engine. -/
theorem bareissPivotsGE_length_eq_rankBareiss
    (rows : List (List Int)) (n : Nat)
    (hrect : ∀ row ∈ rows, row.length = n)
    (hn : n = (rows.getD 0 []).length) :
    (bareissPivotsGE rows).length = rankBareiss rows := by
  have hrectN : RectN rows n :=
    fun i hi => hrect _ (getD_mem rows i [] hi)
  have hbz : BelowZero rows 0 0 := by
    intro i _ j hj; omega
  have hnz : NonzeroAbove rows 0 := by
    intro i hi; omega
  obtain ⟨g1, g2, g3, g4, g5, g6, g7, g8, g9⟩ :=
    bfFinal_spec (rows.length + n + 1) rows 0 0 1 n hrectN
      (Nat.zero_le _) (Nat.zero_le _) hbz hnz
  have hterm : bfR rows 0 0 1 (rows.length + n + 1)
        ≥ (bfFinal rows 0 0 1 (rows.length + n + 1)).length
      ∨ bfC rows 0 0 1 (rows.length + n + 1) ≥ n :=
    g8 (by omega)
  have hcnt := g9 hterm
  have e1 : bareissPivotsGE rows
      = bfStep rows 0 0 1 (rows.length + n + 1) := by
    unfold bareissPivotsGE
    rw [← hn]
  have e2 : rankBareiss rows
      = (bfFinal rows 0 0 1 (rows.length + n + 1)).countP
        (fun row => row.any (fun x => x != 0)) := by
    unfold rankBareiss
    rw [← hn]
  rw [e1, e2]
  simp at hcnt
  exact hcnt.symm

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
#print axioms DuoProj446.getD_length_le
#print axioms DuoProj446.maxLenLE_set
#print axioms DuoProj446.maxLenLE_swapRowsI
#print axioms DuoProj446.maxLenLE_elimBelowI
#print axioms DuoProj446.bfStep_mem_lt_max
#print axioms DuoProj446.bfStep_length_le_rows
#print axioms DuoProj446.inc_length_le
#print axioms DuoProj446.bareissPivotsGE_mem_lt_max
#print axioms DuoProj446.bareissPivotsGE_length_le_max
#print axioms DuoProj446.bareissPivotsGE_length_le_rows
#print axioms DuoProj446.bareissPivotsGE_length_le_rect
#print axioms DuoProj446.getD_ge
#print axioms DuoProj446.getD_set_eq
#print axioms DuoProj446.getD_set_ne
#print axioms DuoProj446.getD_append
#print axioms DuoProj446.getD_map_range
#print axioms DuoProj446.getD_mem
#print axioms DuoProj446.findPivotFromI_none
#print axioms DuoProj446.findPivotFromI_some
#print axioms DuoProj446.getI_drop
#print axioms DuoProj446.getI_swap_at
#print axioms DuoProj446.getI_swap_at_s
#print axioms DuoProj446.getI_swap_ne
#print axioms DuoProj446.elimBelowI_length
#print axioms DuoProj446.swapRowsI_length
#print axioms DuoProj446.getI_elim_le
#print axioms DuoProj446.getI_elim_gt
#print axioms DuoProj446.belowZero_elim_swap
#print axioms DuoProj446.nonzeroAbove_elim_swap
#print axioms DuoProj446.any_true_of_getD_ne
#print axioms DuoProj446.any_false_of_all_zero
#print axioms DuoProj446.countP_eq_zero_of_all_zero
#print axioms DuoProj446.countP_take_eq
#print axioms DuoProj446.countP_drop_eq
#print axioms DuoProj446.countP_eq_of
#print axioms DuoProj446.rankBareiss_regression_110
#print axioms DuoProj446.rankBareiss_counterexampleA
#print axioms DuoProj446.rankBareiss_counterexampleB
#print axioms DuoProj446.rankBareiss_empty
#print axioms DuoProj446.rankBareiss_zero_row
#print axioms DuoProj446.rankBareiss_rank_deficient
#print axioms DuoProj446.rankBareiss_perm3
#print axioms DuoProj446.rankBareiss_tall
#print axioms DuoProj446.rectN_length_le
#print axioms DuoProj446.rectN_swap
#print axioms DuoProj446.rectN_elim
#print axioms DuoProj446.bfFinal_spec
#print axioms DuoProj446.bareissPivotsGE_length_eq_rankBareiss
